package com.gaam.gaamasset.infrastructure.adapters.inbound.rest.request;

import java.io.Serializable;

import io.swagger.v3.oas.annotations.media.Schema;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Schema(description = "Filter and Pagination request")
public class PaginationRequest implements Serializable{
    
    private static final long serialVersionUID = 134235236234634L;

    private int currentPage; // pagina actual en la que estamos (nos viene en la peticion)
    private int totalPages; // cantida de paginas posibles (totalRows / pageSize)
    private int totalRows; // cantidad de registros en toda la tabla (habria que calcularlo)
    private int pageSize;   // numero de elemntos por pagina (nos viene en la peticion)

}
