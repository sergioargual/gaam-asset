package com.gaam.gaamasset.infrastructure.configuration.jackson;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.stereotype.Component;

import com.fasterxml.jackson.core.type.TypeReference;


public interface JacksonSerializer<T> {

    String getObjectAsString(T objectToConvert);

    String getStringObjectFromFile(String filePath, Class<T> clazz);

    T getObjectFromString(String objectAsString, Class<?> returnType);

    T getObjectFromString(String objectAsString, TypeReference<T> typeReference);

    T getObjectFromFile(String filePath, Class<T> clazz);

    T getObjectFromFile(String filePath, TypeReference<T> typeReference);

}
