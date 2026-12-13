package com.vipul.bookmyticket.auth.internal;

import com.vipul.bookmyticket.auth.AuthService;
import com.vipul.bookmyticket.auth.internal.dto.RegisterRequest;
import com.vipul.bookmyticket.auth.internal.dto.RegisterResponse;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/auth")
public class AuthController {

    AuthService authService;

    AuthController(AuthService authService){
        this.authService = authService;
    }

    @PostMapping("/register")
    public ResponseEntity<RegisterResponse> register(@RequestBody RegisterRequest request){
        RegisterResponse response = authService.register(request);

        return ResponseEntity.ok(response);
    }
}
