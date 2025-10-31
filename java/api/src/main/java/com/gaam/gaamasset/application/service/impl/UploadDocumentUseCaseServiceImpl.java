package com.gaam.gaamasset.application.service.impl;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.io.Serializable;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;

import javax.validation.Valid;
import javax.validation.constraints.NotNull;

import org.springframework.http.HttpHeaders;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.FileCopyUtils;
import org.springframework.util.StringUtils;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.multipart.MultipartFile;

import com.gaam.gaamasset.application.mapper.AppDocumentMapper;
import com.gaam.gaamasset.application.model.command.UploadDocumentCommand;
import com.gaam.gaamasset.application.model.event.UploadDocumentEvent;
import com.gaam.gaamasset.application.model.message.UploadDocumentMessage;
import com.gaam.gaamasset.application.ports.inbound.UploadDocumentUseCaseServicePort;
import com.gaam.gaamasset.infrastructure.configuration.event.DomainEventBuilderImpl;
import com.gaam.gaamasset.infrastructure.configuration.jackson.JacksonSerializer;
import com.gaam.gaamasset.infrastructure.configuration.message.MessageStatus;
import com.gaam.gaamasset.infrastructure.configuration.platform.UseCaseService;

import lombok.AllArgsConstructor;
import lombok.extern.slf4j.Slf4j;

@UseCaseService
@AllArgsConstructor
@Slf4j
@Validated
public class UploadDocumentUseCaseServiceImpl 
    implements UploadDocumentUseCaseServicePort{
        
    private final JacksonSerializer<Serializable> jacksonSerializer;
    private final AppDocumentMapper appDocumentMapper;

    @Override
    public UploadDocumentEvent handle(@Valid @NotNull UploadDocumentCommand command) {
        
        log.info("[START] - UploadDocumentUseCaseServiceImpl.handle - "
            + "Command Id: {} - Message Request ID: {}",
            command.getId(), 
            jacksonSerializer.getObjectAsString((Serializable) command.getMessage().getId())
        );

       
        uploadDocument(command.getMessage().getInputfileRequest());

        UploadDocumentMessage eventMessage = 
            appDocumentMapper.uploadDocumentRequestToEventMessage(command.getMessage());

        UploadDocumentEvent domainEvent = 
            new DomainEventBuilderImpl<UploadDocumentEvent, UploadDocumentMessage>()
                .fromClass(UploadDocumentEvent.class)
                .withId(command.getId())
                .withMessage(eventMessage)
                .withMessageStatus(MessageStatus.DONE)
                .build();

        log.info(
            "[END] - UploadDocumentUseCaseServiceImpl.handle - "
            + "Domain Event Id: {} - Message: {}",
            domainEvent.getId(), 
            domainEvent.getMessage());
        
        return domainEvent;
    }

    @Transactional
    public void uploadDocument(MultipartFile inputfileRequest) {

        String fileName = StringUtils.cleanPath(inputfileRequest.getOriginalFilename());
        String filePath = "C:/Files/SP/GaamAsset/bucket/files/";

        // Asegurar que el directorio existe
        File directory = new File(filePath);
        if (!directory.exists()) {
            directory.mkdirs();
        }

        File outputFile = new File(directory, fileName);

        try {

            InputStream inputStream = inputfileRequest.getInputStream();
            OutputStream outputStream = new FileOutputStream(outputFile);
            FileCopyUtils.copy(inputStream, outputStream);
            log.info("[SUCCESS] Archivo guardado exitosamente: " + outputFile.getAbsolutePath());
            
        } catch (IOException | IllegalStateException e) {
            throw new RuntimeException("Error al transferir el archivo", e);
        }
    }
}
