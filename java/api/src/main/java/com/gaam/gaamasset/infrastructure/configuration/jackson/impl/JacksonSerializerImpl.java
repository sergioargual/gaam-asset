package com.gaam.gaamasset.infrastructure.configuration.jackson.impl;


import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.gaam.gaamasset.infrastructure.configuration.exceptions.InternalServerErrorRuntimeException;
import com.gaam.gaamasset.infrastructure.configuration.jackson.JacksonSerializer;
import org.springframework.context.annotation.Scope;
import org.springframework.stereotype.Component;

@Component
@Scope("prototype")
public class JacksonSerializerImpl<T> implements JacksonSerializer<T> {

  private ObjectMapper objectMapper;

  public JacksonSerializerImpl(ObjectMapper objectMapper) {
        this.objectMapper = objectMapper;
    }

  public String getObjectAsString(T objectToConvert) {
    try {
      return this.objectMapper.writeValueAsString(objectToConvert);
    } catch (Exception var3) {
      throw new InternalServerErrorRuntimeException(var3);
    }
  }

  @Override
  public String getStringObjectFromFile(String filePath, Class<T> clazz) {
    // TODO Auto-generated method stub
    throw new UnsupportedOperationException("Unimplemented method 'getStringObjectFromFile'");
  }

  @Override
  public T getObjectFromString(String objectAsString, Class<?> returnType) {
    // TODO Auto-generated method stub
    throw new UnsupportedOperationException("Unimplemented method 'getObjectFromString'");
  }

  @Override
  public T getObjectFromString(String objectAsString, TypeReference<T> typeReference) {
    // TODO Auto-generated method stub
    throw new UnsupportedOperationException("Unimplemented method 'getObjectFromString'");
  }

  @Override
  public T getObjectFromFile(String filePath, Class<T> clazz) {
    // TODO Auto-generated method stub
    throw new UnsupportedOperationException("Unimplemented method 'getObjectFromFile'");
  }

  @Override
  public T getObjectFromFile(String filePath, TypeReference<T> typeReference) {
    // TODO Auto-generated method stub
    throw new UnsupportedOperationException("Unimplemented method 'getObjectFromFile'");
  }

}

