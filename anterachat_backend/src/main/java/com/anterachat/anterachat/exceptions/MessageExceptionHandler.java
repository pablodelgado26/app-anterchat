package com.anterachat.anterachat.exceptions;

import lombok.Builder;
import lombok.Data;

import java.util.Date;
import java.util.List;

@Data
@Builder
public class MessageExceptionHandler {
    private Date timestamp;
    private Integer status;
    private String message;
    private List<FieldAndErrorHandler> errors;

    @Data
    @Builder
    public static class FieldAndErrorHandler {
        private String field;
        private String error;

        public FieldAndErrorHandler(){}

        public FieldAndErrorHandler(String field, String error) {
            this.field = field;
            this.error = error;
        }
    }
}