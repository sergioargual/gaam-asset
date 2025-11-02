package com.gaam.gaamasset.infrastructure.configuration.command;

import com.fasterxml.jackson.databind.annotation.JsonDeserialize;
import com.gaam.gaamasset.infrastructure.configuration.message.Message;
import com.gaam.gaamasset.infrastructure.configuration.message.MessageApplicationMetadata;
import com.gaam.gaamasset.infrastructure.configuration.message.MessageApplicationMetadataBase;
import com.gaam.gaamasset.infrastructure.configuration.message.MessageMetadata;
import com.gaam.gaamasset.infrastructure.configuration.message.MessageMetadataBase;

import java.util.UUID;
import lombok.Generated;

public class CommandBase<M extends Message<?>> implements Command<M> {
  private static final long serialVersionUID = 333999501803844755L;
  protected UUID id = UUID.randomUUID();
  @JsonDeserialize(
    as = MessageApplicationMetadataBase.class
  )
  protected MessageApplicationMetadata messageApplicationMetadata = new MessageApplicationMetadataBase();
  @JsonDeserialize(
    as = MessageMetadataBase.class
  )
  protected MessageMetadata messageMetadata = new MessageMetadataBase();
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

  @Generated
  public void setMessage(final M message) {
    this.message = message;
  }

  @Generated
  public boolean equals(final Object o) {
    if (o == this) {
      return true;
    } else if (!(o instanceof CommandBase)) {
      return false;
    } else {
      CommandBase<?> other = (CommandBase)o;
      if (!other.canEqual(this)) {
        return false;
      } else {
        label59: {
          Object this$id = this.getId();
          Object other$id = other.getId();
          if (this$id == null) {
            if (other$id == null) {
              break label59;
            }
          } else if (this$id.equals(other$id)) {
            break label59;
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

        Object this$messageMetadata = this.getMessageMetadata();
        Object other$messageMetadata = other.getMessageMetadata();
        if (this$messageMetadata == null) {
          if (other$messageMetadata != null) {
            return false;
          }
        } else if (!this$messageMetadata.equals(other$messageMetadata)) {
          return false;
        }

        Object this$message = this.getMessage();
        Object other$message = other.getMessage();
        if (this$message == null) {
          if (other$message != null) {
            return false;
          }
        } else if (!this$message.equals(other$message)) {
          return false;
        }

        return true;
      }
    }
  }

  @Generated
  protected boolean canEqual(final Object other) {
    return other instanceof CommandBase;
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
    Object $message = this.getMessage();
    result = result * 59 + ($message == null ? 43 : $message.hashCode());
    return result;
  }

  @Generated
  public String toString() {
    UUID var10000 = this.getId();
    return "CommandBase(id=" + var10000 + ", messageApplicationMetadata=" + this.getMessageApplicationMetadata() + ", messageMetadata=" + this.getMessageMetadata() + ", message=" + this.getMessage() + ")";
  }

  @Generated
  public CommandBase(final UUID id, final MessageApplicationMetadata messageApplicationMetadata, final MessageMetadata messageMetadata, final M message) {
    this.id = id;
    this.messageApplicationMetadata = messageApplicationMetadata;
    this.messageMetadata = messageMetadata;
    this.message = message;
  }

  @Generated
  public CommandBase() {
  }
}
