package com.smartcare.clinic.controller;

import com.smartcare.clinic.model.User;
import com.smartcare.clinic.repository.UserRepository;
import com.smartcare.clinic.security.JwtUtils;
import lombok.Data;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.Optional;

@RestController
@RequestMapping("/api/auth")
@CrossOrigin(origins = "*")
public class AuthController {

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private JwtUtils jwtUtils;

    @PostMapping("/login")
    public ResponseEntity<?> authenticateUser(@RequestBody LoginRequest loginRequest) {
        Optional<User> userOptional = userRepository.findByEmail(loginRequest.getEmail());

        if (userOptional.isPresent()) {
            User user = userOptional.get();
            // Validate password explicitly since we bypass spring security default dao
            if (user.getPassword().equals(loginRequest.getPassword())) {
                String jwt = jwtUtils.generateJwtToken(user.getEmail());
                return ResponseEntity.ok(new LoginResponse(jwt, user));
            }
        }
        return ResponseEntity.status(401).body("Error: Invalid email or password");
    }
}

@Data
class LoginRequest {
    private String email;
    private String password;
}

@Data
class LoginResponse {
    private String token;
    private User user;

    public LoginResponse(String token, User user) {
        this.token = token;
        this.user = user;
    }
}
