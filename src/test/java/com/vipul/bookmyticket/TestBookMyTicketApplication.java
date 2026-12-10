package com.vipul.bookmyticket;

import org.springframework.boot.SpringApplication;

public class TestBookMyTicketApplication {

    public static void main(String[] args) {
        SpringApplication.from(BookMyTicketApplication::main).with(TestcontainersConfiguration.class).run(args);
    }

}
