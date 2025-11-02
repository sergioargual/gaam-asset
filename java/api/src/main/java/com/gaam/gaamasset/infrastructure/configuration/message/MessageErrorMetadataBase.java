package com.gaam.gaamasset.infrastructure.configuration.message;

import java.util.ArrayList;
import java.util.List;

import com.gaam.gaamasset.infrastructure.configuration.exceptions.entity.SubErrors;

import lombok.Generated;

public class MessageErrorMetadataBase implements MessageErrorMetadata {
  private static final long serialVersionUID = 88765803844888L;
  private String errorCode;
  private Integer status;
  private String description;
  private String detail;
  private List<SubErrors> subErrors = new ArrayList();

  public List<SubErrors> getSubErrors() {
    return this.subErrors;
  }

  public void addSubErrors(List<SubErrors> subErrors) {
    if (subErrors != null) {
      this.subErrors.addAll(subErrors);
    }

  }

  @Generated
  public String getErrorCode() {
    return this.errorCode;
  }

  @Generated
  public Integer getStatus() {
    return this.status;
  }

  @Generated
  public String getDescription() {
    return this.description;
  }

  @Generated
  public String getDetail() {
    return this.detail;
  }

  @Generated
  public void setErrorCode(final String errorCode) {
    this.errorCode = errorCode;
  }

  @Generated
  public void setStatus(final Integer status) {
    this.status = status;
  }

  @Generated
  public void setDescription(final String description) {
    this.description = description;
  }

  @Generated
  public void setDetail(final String detail) {
    this.detail = detail;
  }

  @Generated
  public void setSubErrors(final List<SubErrors> subErrors) {
    this.subErrors = subErrors;
  }

  @Generated
  public boolean equals(final Object o) {
    if (o == this) {
      return true;
    } else if (!(o instanceof MessageErrorMetadataBase)) {
      return false;
    } else {
      MessageErrorMetadataBase other = (MessageErrorMetadataBase)o;
      if (!other.canEqual(this)) {
        return false;
      } else {
        label71: {
          Object this$status = this.getStatus();
          Object other$status = other.getStatus();
          if (this$status == null) {
            if (other$status == null) {
              break label71;
            }
          } else if (this$status.equals(other$status)) {
            break label71;
          }

          return false;
        }

        Object this$errorCode = this.getErrorCode();
        Object other$errorCode = other.getErrorCode();
        if (this$errorCode == null) {
          if (other$errorCode != null) {
            return false;
          }
        } else if (!this$errorCode.equals(other$errorCode)) {
          return false;
        }

        label57: {
          Object this$description = this.getDescription();
          Object other$description = other.getDescription();
          if (this$description == null) {
            if (other$description == null) {
              break label57;
            }
          } else if (this$description.equals(other$description)) {
            break label57;
          }

          return false;
        }

        Object this$detail = this.getDetail();
        Object other$detail = other.getDetail();
        if (this$detail == null) {
          if (other$detail != null) {
            return false;
          }
        } else if (!this$detail.equals(other$detail)) {
          return false;
        }

        Object this$subErrors = this.getSubErrors();
        Object other$subErrors = other.getSubErrors();
        if (this$subErrors == null) {
          if (other$subErrors == null) {
            return true;
          }
        } else if (this$subErrors.equals(other$subErrors)) {
          return true;
        }

        return false;
      }
    }
  }

  @Generated
  protected boolean canEqual(final Object other) {
    return other instanceof MessageErrorMetadataBase;
  }

  @Generated
  public int hashCode() {
    boolean PRIME = true;
    int result = 1;
    Object $status = this.getStatus();
    result = result * 59 + ($status == null ? 43 : $status.hashCode());
    Object $errorCode = this.getErrorCode();
    result = result * 59 + ($errorCode == null ? 43 : $errorCode.hashCode());
    Object $description = this.getDescription();
    result = result * 59 + ($description == null ? 43 : $description.hashCode());
    Object $detail = this.getDetail();
    result = result * 59 + ($detail == null ? 43 : $detail.hashCode());
    Object $subErrors = this.getSubErrors();
    result = result * 59 + ($subErrors == null ? 43 : $subErrors.hashCode());
    return result;
  }

  @Generated
  public String toString() {
    String var10000 = this.getErrorCode();
    return "MessageErrorMetadataBase(errorCode=" + var10000 + ", status=" + this.getStatus() + ", description=" + this.getDescription() + ", detail=" + this.getDetail() + ", subErrors=" + this.getSubErrors() + ")";
  }

  @Generated
  public MessageErrorMetadataBase(final String errorCode, final Integer status, final String description, final String detail, final List<SubErrors> subErrors) {
    this.errorCode = errorCode;
    this.status = status;
    this.description = description;
    this.detail = detail;
    this.subErrors = subErrors;
  }

  @Generated
  public MessageErrorMetadataBase() {
  }
}
