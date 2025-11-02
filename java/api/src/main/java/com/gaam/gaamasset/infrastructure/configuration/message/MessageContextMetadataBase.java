package com.gaam.gaamasset.infrastructure.configuration.message;


import java.util.HashMap;
import java.util.Map;
import lombok.Generated;

public class MessageContextMetadataBase implements MessageContextMetadata {
  private static final long serialVersionUID = 66543803844887L;
  protected MessageStatus messageStatus;
  protected Map<String, String> context;

  @Generated
  public MessageStatus getMessageStatus() {
    return this.messageStatus;
  }

  @Generated
  public Map<String, String> getContext() {
    return this.context;
  }

  @Generated
  public void setMessageStatus(final MessageStatus messageStatus) {
    this.messageStatus = messageStatus;
  }

  @Generated
  public void setContext(final Map<String, String> context) {
    this.context = context;
  }

  @Generated
  public boolean equals(final Object o) {
    if (o == this) {
      return true;
    } else if (!(o instanceof MessageContextMetadataBase)) {
      return false;
    } else {
      MessageContextMetadataBase other = (MessageContextMetadataBase)o;
      if (!other.canEqual(this)) {
        return false;
      } else {
        Object this$messageStatus = this.getMessageStatus();
        Object other$messageStatus = other.getMessageStatus();
        if (this$messageStatus == null) {
          if (other$messageStatus != null) {
            return false;
          }
        } else if (!this$messageStatus.equals(other$messageStatus)) {
          return false;
        }

        Object this$context = this.getContext();
        Object other$context = other.getContext();
        if (this$context == null) {
          if (other$context != null) {
            return false;
          }
        } else if (!this$context.equals(other$context)) {
          return false;
        }

        return true;
      }
    }
  }

  @Generated
  protected boolean canEqual(final Object other) {
    return other instanceof MessageContextMetadataBase;
  }

  @Generated
  public int hashCode() {
    boolean PRIME = true;
    int result = 1;
    Object $messageStatus = this.getMessageStatus();
    result = result * 59 + ($messageStatus == null ? 43 : $messageStatus.hashCode());
    Object $context = this.getContext();
    result = result * 59 + ($context == null ? 43 : $context.hashCode());
    return result;
  }

  @Generated
  public String toString() {
    MessageStatus var10000 = this.getMessageStatus();
    return "MessageContextMetadataBase(messageStatus=" + var10000 + ", context=" + this.getContext() + ")";
  }

  @Generated
  public MessageContextMetadataBase(final MessageStatus messageStatus, final Map<String, String> context) {
    this.messageStatus = MessageStatus.PENDING;
    this.context = new HashMap();
    this.messageStatus = messageStatus;
    this.context = context;
  }

  @Generated
  public MessageContextMetadataBase() {
    this.messageStatus = MessageStatus.PENDING;
    this.context = new HashMap();
  }
}
