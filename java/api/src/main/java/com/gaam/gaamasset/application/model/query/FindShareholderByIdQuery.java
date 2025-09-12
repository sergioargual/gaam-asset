package com.gaam.gaamasset.application.model.query;

import lombok.AllArgsConstructor;
import lombok.Data;

@Data
@AllArgsConstructor
public class FindShareholderByIdQuery {
    
    private final String shareholderId;
}
