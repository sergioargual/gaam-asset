package com.gaam.gaamasset.infrastructure.configuration.message;

import java.util.List;

import com.gaam.gaamasset.infrastructure.configuration.exceptions.entity.SubErrors;

public interface MessageErrorMetadata {
  String getErrorCode();

  void setErrorCode(String messageClass);

  Integer getStatus();

  void setStatus(Integer status);

  String getDescription();

  void setDescription(String description);

  String getDetail();

  void setDetail(String detail);

  List<SubErrors> getSubErrors();

  void addSubErrors(List<SubErrors> subErrors);
}
