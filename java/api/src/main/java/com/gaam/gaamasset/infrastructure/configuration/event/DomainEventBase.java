package com.gaam.gaamasset.infrastructure.configuration.event;

import com.fasterxml.jackson.databind.annotation.JsonDeserialize;
import com.gaam.gaamasset.infrastructure.configuration.message.Message;
import com.gaam.gaamasset.infrastructure.configuration.message.MessageApplicationMetadata;
import com.gaam.gaamasset.infrastructure.configuration.message.MessageApplicationMetadataBase;
import com.gaam.gaamasset.infrastructure.configuration.message.MessageContextMetadata;
import com.gaam.gaamasset.infrastructure.configuration.message.MessageContextMetadataBase;
import com.gaam.gaamasset.infrastructure.configuration.message.MessageMetadata;
import com.gaam.gaamasset.infrastructure.configuration.message.MessageMetadataBase;

import java.util.UUID;
import lombok.Generated;

public class DomainEventBase<M extends Message<?>> implements DomainEvent<M> {
  private static final long serialVersionUID = 876549501803844709L;
  protected UUID id = UUID.randomUUID();
  @JsonDeserialize(
    as = MessageApplicationMetadataBase.class
  )
  protected MessageApplicationMetadata messageApplicationMetadata = new MessageApplicationMetadataBase();
  @JsonDeserialize(
    as = MessageMetadataBase.class
  )
  protected MessageMetadata messageMetadata = new MessageMetadataBase();
  @JsonDeserialize(
    as = MessageContextMetadataBase.class
  )
  protected MessageContextMetadata messageContextMetadata = new MessageContextMetadataBase();
  protected M message;

  @Generated
  public UUID getId() {
    return this.id;
  }

  @Generated
  public MessageApplicationMetadata getMessageApplicationMetadata() {
    return this.messageApplicationMetadata;
  }

  @Generated
  public MessageMetadata getMessageMetadata() {
    return this.messageMetadata;
  }

  @Generated
  public MessageContextMetadata getMessageContextMetadata() {
    return this.messageContextMetadata;
  }

  @Generated
  public M getMessage() {
    return this.message;
  }

  @Generated
  public void setId(final UUID id) {
    this.id = id;
  }

  @JsonDeserialize(
    as = MessageApplicationMetadataBase.class
  )
  @Generated
  public void setMessageApplicationMetadata(final MessageApplicationMetadata messageApplicationMetadata) {
    this.messageApplicationMetadata = messageApplicationMetadata;
  }

  @JsonDeserialize(
    as = MessageMetadataBase.class
  )
  @Generated
  public void setMessageMetadata(final MessageMetadata messageMetadata) {
    this.messageMetadata = messageMetadata;
  }

  @JsonDeserialize(
    as = MessageContextMetadataBase.class
  )
  @Generated
  public void setMessageContextMetadata(final MessageContextMetadata messageContextMetadata) {
    this.messageContextMetadata = messageContextMetadata;
  }

  @Generated
  public void setMessage(final M message) {
    this.message = message;
  }

  @Generated
  public boolean equals(final Object o) {
    if (o == this) {
      return true;
    } else if (!(o instanceof DomainEventBase)) {
      return false;
    } else {
      DomainEventBase<?> other = (DomainEventBase)o;
      if (!other.canEqual(this)) {
        return false;
      } else {
        label71: {
          Object this$id = this.getId();
          Object other$id = other.getId();
          if (this$id == null) {
            if (other$id == null) {
              break label71;
            }
          } else if (this$id.equals(other$id)) {
            break label71;
          }

          return false;
        }

        Object this$messageApplicationMetadata = this.getMessageApplicationMetadata();
        Object other$messageApplicationMetadata = other.getMessageApplicationMetadata();
        if (this$messageApplicationMetadata == null) {
          if (other$messageApplicationMetadata != null) {
            return false;
          }
        } else if (!this$messageApplicationMetadata.equals(other$messageApplicationMetadata)) {
          return false;
        }

        label57: {
          Object this$messageMetadata = this.getMessageMetadata();
          Object other$messageMetadata = other.getMessageMetadata();
          if (this$messageMetadata == null) {
            if (other$messageMetadata == null) {
              break label57;
            }
          } else if (this$messageMetadata.equals(other$messageMetadata)) {
            break label57;
          }

          return false;
        }

        Object this$messageContextMetadata = this.getMessageContextMetadata();
        Object other$messageContextMetadata = other.getMessageContextMetadata();
        if (this$messageContextMetadata == null) {
          if (other$messageContextMetadata != null) {
            return false;
          }
        } else if (!this$messageContextMetadata.equals(other$messageContextMetadata)) {
          return false;
        }

        Object this$message = this.getMessage();
        Object other$message = other.getMessage();
        if (this$message == null) {
          if (other$message == null) {
            return true;
          }
        } else if (this$message.equals(other$message)) {
          return true;
        }

        return false;
      }
    }
  }

  @Generated
  protected boolean canEqual(final Object other) {
    return other instanceof DomainEventBase;
  }

  @Generated
  public int hashCode() {
    boolean PRIME = true;
    int result = 1;
    Object $id = this.getId();
    result = result * 59 + ($id == null ? 43 : $id.hashCode());
    Object $messageApplicationMetadata = this.getMessageApplicationMetadata();
    result = result * 59 + ($messageApplicationMetadata == null ? 43 : $messageApplicationMetadata.hashCode());
    Object $messageMetadata = this.getMessageMetadata();
    result = result * 59 + ($messageMetadata == null ? 43 : $messageMetadata.hashCode());
    Object $messageContextMetadata = this.getMessageContextMetadata();
    result = result * 59 + ($messageContextMetadata == null ? 43 : $messageContextMetadata.hashCode());
    Object $message = this.getMessage();
    result = result * 59 + ($message == null ? 43 : $message.hashCode());
    return result;
  }

  @Generated
  public String toString() {
    UUID var10000 = this.getId();
    return "DomainEventBase(id=" + var10000 + ", messageApplicationMetadata=" + this.getMessageApplicationMetadata() + ", messageMetadata=" + this.getMessageMetadata() + ", messageContextMetadata=" + this.getMessageContextMetadata() + ", message=" + this.getMessage() + ")";
  }

  @Generated
  public DomainEventBase(final UUID id, final MessageApplicationMetadata messageApplicationMetadata, final MessageMetadata messageMetadata, final MessageContextMetadata messageContextMetadata, final M message) {
    this.id = id;
    this.messageApplicationMetadata = messageApplicationMetadata;
    this.messageMetadata = messageMetadata;
    this.messageContextMetadata = messageContextMetadata;
    this.message = message;
  }

  @Generated
  public DomainEventBase() {
  }

}

