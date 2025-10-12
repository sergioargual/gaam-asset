package com.gaam.gaamasset.infrastructure.adapters.inbound.rest.response;

import io.swagger.v3.oas.annotations.media.Schema;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;

@Data
@Builder
@AllArgsConstructor
@Schema(description = "Pagination constants response")
public class PaginationResponse {
    
    private int currentPage; // pagina actual en la que estamos (nos viene en la peticion)
    private int totalPages; // cantida de paginas posibles (totalRows / pageSize)
    private int totalRows; // cantidad de registros en toda la tabla (habria que calcularlo)
    private int pageSize;   // numero de elemntos por pagina (nos viene en la peticion)
}
