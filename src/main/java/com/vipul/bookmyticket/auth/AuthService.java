package com.vipul.bookmyticket.auth;

import com.vipul.bookmyticket.auth.internal.UserRepository;
import com.vipul.bookmyticket.auth.internal.dto.RegisterRequest;
import com.vipul.bookmyticket.auth.internal.dto.RegisterResponse;
import org.springframework.stereotype.Service;

@Service
public class AuthService {

    private final UserRepository userRepository;

    AuthService(UserRepository userRepository) {
        this.userRepository = userRepository;
    }

    public RegisterResponse register(RegisterRequest request){

    }
}
