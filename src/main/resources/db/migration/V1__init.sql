-- ============ USERS ============
CREATE TABLE users (
                       id            BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
                       name          VARCHAR(100) NOT NULL,
                       email         VARCHAR(255) NOT NULL UNIQUE,          -- login name, must be unique
                       password_hash VARCHAR(100) NOT NULL,                 -- BCrypt output (60 chars), never the raw password
                       role          VARCHAR(20)  NOT NULL DEFAULT 'USER'
                           CHECK (role IN ('USER', 'ADMIN')),
                       phone         VARCHAR(15),                           -- optional
                       created_at    TIMESTAMPTZ  NOT NULL DEFAULT now()
);

-- ============ EVENTS ============
CREATE TABLE events (
                        id          BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
                        title       VARCHAR(200) NOT NULL,
                        description TEXT,
                        venue       VARCHAR(200) NOT NULL,
                        starts_at   TIMESTAMPTZ  NOT NULL,                   -- date + time in one column, stored in UTC
                        poster_url  VARCHAR(500),
                        created_at  TIMESTAMPTZ  NOT NULL DEFAULT now()
);

-- ============ EVENT SEATS (one row per seat, per event) ============
CREATE TABLE event_seats (
                             id          BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
                             event_id    BIGINT        NOT NULL REFERENCES events(id) ON DELETE CASCADE,
                             seat_row    VARCHAR(2)    NOT NULL,                  -- 'A', 'B', ... ("row" is a reserved word)
                             seat_number INT           NOT NULL CHECK (seat_number > 0),
                             category    VARCHAR(20)   NOT NULL CHECK (category IN ('SILVER', 'GOLD')),
                             price       NUMERIC(10,2) NOT NULL CHECK (price >= 0), -- money: NUMERIC, never FLOAT
                             status      VARCHAR(20)   NOT NULL DEFAULT 'AVAILABLE'
                                 CHECK (status IN ('AVAILABLE', 'HELD', 'BOOKED')),
                             version     BIGINT        NOT NULL DEFAULT 0,        -- @Version: optimistic locking
                             UNIQUE (event_id, seat_row, seat_number)             -- no two "A1"s in the same event
);

-- ============ BOOKINGS ============
CREATE TABLE bookings (
                          id           BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
                          user_id      BIGINT        NOT NULL REFERENCES users(id),
                          event_id     BIGINT        NOT NULL REFERENCES events(id),
                          total_amount NUMERIC(10,2) NOT NULL CHECK (total_amount >= 0),
                          status       VARCHAR(20)   NOT NULL DEFAULT 'PENDING'
                              CHECK (status IN ('PENDING', 'CONFIRMED', 'EXPIRED', 'CANCELLED')),
                          created_at   TIMESTAMPTZ   NOT NULL DEFAULT now(),
                          expires_at   TIMESTAMPTZ   NOT NULL                  -- created_at + 5 minutes
);

-- ============ BOOKING <-> SEATS (one booking has many seats) ============
CREATE TABLE booking_seats (
                               booking_id BIGINT NOT NULL REFERENCES bookings(id) ON DELETE CASCADE,
                               seat_id    BIGINT NOT NULL REFERENCES event_seats(id),
                               PRIMARY KEY (booking_id, seat_id)                    -- same seat can't appear twice in one booking
);

-- ============ INDEXES for the queries you'll actually run ============
CREATE INDEX idx_bookings_user           ON bookings (user_id);            -- "My bookings"
CREATE INDEX idx_bookings_status_expires ON bookings (status, expires_at); -- the expiry cleanup job
CREATE INDEX idx_booking_seats_seat      ON booking_seats (seat_id);