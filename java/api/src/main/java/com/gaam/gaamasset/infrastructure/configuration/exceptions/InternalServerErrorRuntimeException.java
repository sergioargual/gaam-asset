package com.gaam.gaamasset.infrastructure.configuration.exceptions;

import org.springframework.web.bind.annotation.ResponseStatus;
import org.springframework.http.HttpStatus;

@ResponseStatus(HttpStatus.INTERNAL_SERVER_ERROR)
public class InternalServerErrorRuntimeException extends RuntimeException {
    private static final long serialVersionUID = -56238765827368756L;

    public InternalServerErrorRuntimeException(Throwable cause) {
        super(cause);
    }
}
