package com.gaam.gaamasset.application.service.impl;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.io.Serializable;
import java.math.BigInteger;
import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.util.Optional;

import javax.validation.Valid;
import javax.validation.constraints.NotNull;

import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.FileCopyUtils;
import org.springframework.util.MimeType;
import org.springframework.util.StringUtils;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.multipart.MultipartFile;

import com.gaam.gaamasset.application.constant.ExportFormatEnum;
import com.gaam.gaamasset.application.constant.FormatConstants;
import com.gaam.gaamasset.application.mapper.AppDocumentMapper;
import com.gaam.gaamasset.application.model.command.UploadDocumentCommand;
import com.gaam.gaamasset.application.model.event.UploadDocumentEvent;
import com.gaam.gaamasset.application.model.message.UploadDocumentMessage;
import com.gaam.gaamasset.application.ports.inbound.UploadDocumentUseCaseServicePort;
import com.gaam.gaamasset.application.ports.outbound.BucketRepositoryPort;
import com.gaam.gaamasset.application.ports.outbound.DocumentRepositoryPort;
import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.entity.Bucket;
import com.gaam.gaamasset.infrastructure.adapters.outbound.persistence.entity.Document;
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
    private final DocumentRepositoryPort documentRepositoryPort;
    private final BucketRepositoryPort bucketRepositoryPort;

    @Override
    public UploadDocumentEvent handle(@Valid @NotNull UploadDocumentCommand command) throws Exception {
        
        log.info("[START] - UploadDocumentUseCaseServiceImpl.handle - "
            + "Command Id: {} - Message Request ID: {}",
            command.getId(), 
            jacksonSerializer.getObjectAsString((Serializable) command.getMessage().getId())
        );

       
        uploadDocument(command.getMessage().getInputfileRequest(), 1);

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
    public void uploadDocument(MultipartFile inputfileRequest, int bucketId) throws Exception {

        Optional<Bucket> optBucket = bucketRepositoryPort.findById(bucketId);
        if (!optBucket.isPresent()) {
            throw new Exception("[ERROR] DDBB - Bucket Not Found");
        }
        String fileName = StringUtils.cleanPath(inputfileRequest.getOriginalFilename());
        String extension = getFileExtension(fileName).toLowerCase();
        String filePath = "C:/Files/SP/GaamAsset/bucket/files/" + optBucket.get().getBucketPath();

        // Asegurar que el directorio existe
        File directory = new File(filePath);
        if (!directory.exists()) {
            directory.mkdirs();
        }

        File outputFile = new File(directory, fileName);

        String mimeType;

        switch (extension) {
            case FormatConstants.FORMAT_PDF:
                mimeType = ExportFormatEnum.PDF.getMediaType();
                break;
            case FormatConstants.FORMAT_XLSX:
                mimeType = ExportFormatEnum.XLSX.getMediaType();
                break;
            case FormatConstants.FORMAT_TXT:
                mimeType = ExportFormatEnum.TXT.getMediaType();
                break;
            default:
                mimeType = null;
        }

        try {

            InputStream inputStream = inputfileRequest.getInputStream();
            OutputStream outputStream = new FileOutputStream(outputFile);
            FileCopyUtils.copy(inputStream, outputStream);

            Document document = new Document();
            document.setName(fileName);
            document.setBucket(optBucket.get());
            document.setMimeType(mimeType);
            document.setSizeByte(BigInteger.valueOf(inputfileRequest.getSize()));
            document.setUploadDate(Timestamp.valueOf(LocalDateTime.now()));

            documentRepositoryPort.save(document);
            log.info("[SUCCESS] Archivo guardado exitosamente: " + outputFile.getAbsolutePath());
            
        } catch (IOException | IllegalStateException e) {
            throw new RuntimeException("Error al transferir el archivo", e);
        }
    }

    private String getFileExtension(String fileName) {
        int lastDotIndex = fileName.lastIndexOf('.');
        if (lastDotIndex > 0 && lastDotIndex < fileName.length() - 1) {
            return fileName.substring(lastDotIndex + 1);
        }
        return "";
    }
}
