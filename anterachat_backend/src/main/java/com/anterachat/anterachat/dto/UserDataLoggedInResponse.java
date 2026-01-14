package com.anterachat.anterachat.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class UserDataLoggedInResponse {

    private boolean success;
    private String message;
    private UserData data;

    @Data
    @AllArgsConstructor
    @NoArgsConstructor
    @Builder
    public static class UserData {
        private String token;
        private String firstName;
        private String lastName;
        private String email;
        private String nickname;
        private String phoneNumber;
    }
}