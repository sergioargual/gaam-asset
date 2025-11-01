package com.gaam.gaamasset.application.constant;

import lombok.AllArgsConstructor;
import lombok.Getter;

@AllArgsConstructor
@Getter
public enum ExportFormatEnum {
    
    PDF(FormatConstants.FORMAT_PDF, "application/pdf"),
    XLSX(FormatConstants.FORMAT_XLSX, "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet"),
    ZIP(FormatConstants.FORMAT_ZIP, "application/zip"),
    TXT(FormatConstants.FORMAT_TXT, "text/plain");

    private final String exportFormat;

    private final String mediaType;


 
}
