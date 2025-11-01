package com.gaam.gaamasset.application.mapper;

import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

import com.gaam.gaamasset.application.model.message.DownloadDocumentMessage;
import com.gaam.gaamasset.application.model.message.DownloadDocumentRequestMessage;
import com.gaam.gaamasset.application.model.message.UploadDocumentMessage;
import com.gaam.gaamasset.application.model.message.UploadDocumentRequestMessage;

@Mapper(componentModel = "spring")
public interface AppDocumentMapper {
    
    @Mapping(target = "inputfileRequest", source = "inputfileRequest")
    UploadDocumentMessage uploadDocumentRequestToEventMessage(
        UploadDocumentRequestMessage message);

    @Mapping(target = "pagination", source = "pagination")
    DownloadDocumentMessage downloadDocumentRequestToEventMessage(
        DownloadDocumentRequestMessage message);
}
