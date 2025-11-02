package com.gaam.gaamasset.infrastructure.configuration.exceptions.entity;


import java.io.Serializable;
import java.util.UUID;
import lombok.Generated;

public class SubErrors implements Serializable {
  private static final long serialVersionUID = 4061605304388885766L;
  private final UUID id;
  private final String code;
  private final String description;

  public SubErrors(String code, String description) {
    this.id = UUID.randomUUID();
    this.code = code;
    this.description = description;
  }

  @Generated
  public UUID getId() {
    return this.id;
  }

  @Generated
  public String getCode() {
    return this.code;
  }

  @Generated
  public String getDescription() {
    return this.description;
  }

  @Generated
  public boolean equals(final Object o) {
    if (o == this) {
      return true;
    } else if (!(o instanceof SubErrors)) {
      return false;
    } else {
      SubErrors other = (SubErrors)o;
      if (!other.canEqual(this)) {
        return false;
      } else {
        label47: {
          Object this$id = this.getId();
          Object other$id = other.getId();
          if (this$id == null) {
            if (other$id == null) {
              break label47;
            }
          } else if (this$id.equals(other$id)) {
            break label47;
          }

          return false;
        }

        Object this$code = this.getCode();
        Object other$code = other.getCode();
        if (this$code == null) {
          if (other$code != null) {
            return false;
          }
        } else if (!this$code.equals(other$code)) {
          return false;
        }

        Object this$description = this.getDescription();
        Object other$description = other.getDescription();
        if (this$description == null) {
          if (other$description != null) {
            return false;
          }
        } else if (!this$description.equals(other$description)) {
          return false;
        }

        return true;
      }
    }
  }

  @Generated
  protected boolean canEqual(final Object other) {
    return other instanceof SubErrors;
  }

  @Generated
  public int hashCode() {
    boolean PRIME = true;
    int result = 1;
    Object $id = this.getId();
    result = result * 59 + ($id == null ? 43 : $id.hashCode());
    Object $code = this.getCode();
    result = result * 59 + ($code == null ? 43 : $code.hashCode());
    Object $description = this.getDescription();
    result = result * 59 + ($description == null ? 43 : $description.hashCode());
    return result;
  }

  @Generated
  public String toString() {
    UUID var10000 = this.getId();
    return "SubErrors(id=" + var10000 + ", code=" + this.getCode() + ", description=" + this.getDescription() + ")";
  }

  @Generated
  private SubErrors() {
    this.id = null;
    this.code = null;
    this.description = null;
  }
}



