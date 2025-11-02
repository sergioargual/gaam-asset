package com.gaam.gaamasset.infrastructure.configuration.message;


import java.time.Instant;
import lombok.Generated;
import lombok.NonNull;

public class MessageMetadataBase implements MessageMetadata {
  private static final long serialVersionUID = 2950188803844755L;
  @NonNull
  protected String messageClass;
  @NonNull
  protected String messageName;
  @NonNull
  protected String traceId;
  @NonNull
  protected String spanId;
  @NonNull
  protected String topic;
  @NonNull
  protected Instant createdDate;
  @NonNull
  protected Instant lastModifiedDate;
  @NonNull
  protected Instant startTime;
  @NonNull
  protected Instant endTime;

  @NonNull
  @Generated
  public String getMessageClass() {
    return this.messageClass;
  }

  @NonNull
  @Generated
  public String getMessageName() {
    return this.messageName;
  }

  @NonNull
  @Generated
  public String getTraceId() {
    return this.traceId;
  }

  @NonNull
  @Generated
  public String getSpanId() {
    return this.spanId;
  }

  @NonNull
  @Generated
  public String getTopic() {
    return this.topic;
  }

  @NonNull
  @Generated
  public Instant getCreatedDate() {
    return this.createdDate;
  }

  @NonNull
  @Generated
  public Instant getLastModifiedDate() {
    return this.lastModifiedDate;
  }

  @NonNull
  @Generated
  public Instant getStartTime() {
    return this.startTime;
  }

  @NonNull
  @Generated
  public Instant getEndTime() {
    return this.endTime;
  }

  @Generated
  public void setMessageClass(@NonNull final String messageClass) {
    if (messageClass == null) {
      throw new NullPointerException("messageClass is marked non-null but is null");
    } else {
      this.messageClass = messageClass;
    }
  }

  @Generated
  public void setMessageName(@NonNull final String messageName) {
    if (messageName == null) {
      throw new NullPointerException("messageName is marked non-null but is null");
    } else {
      this.messageName = messageName;
    }
  }

  @Generated
  public void setTraceId(@NonNull final String traceId) {
    if (traceId == null) {
      throw new NullPointerException("traceId is marked non-null but is null");
    } else {
      this.traceId = traceId;
    }
  }

  @Generated
  public void setSpanId(@NonNull final String spanId) {
    if (spanId == null) {
      throw new NullPointerException("spanId is marked non-null but is null");
    } else {
      this.spanId = spanId;
    }
  }

  @Generated
  public void setTopic(@NonNull final String topic) {
    if (topic == null) {
      throw new NullPointerException("topic is marked non-null but is null");
    } else {
      this.topic = topic;
    }
  }

  @Generated
  public void setCreatedDate(@NonNull final Instant createdDate) {
    if (createdDate == null) {
      throw new NullPointerException("createdDate is marked non-null but is null");
    } else {
      this.createdDate = createdDate;
    }
  }

  @Generated
  public void setLastModifiedDate(@NonNull final Instant lastModifiedDate) {
    if (lastModifiedDate == null) {
      throw new NullPointerException("lastModifiedDate is marked non-null but is null");
    } else {
      this.lastModifiedDate = lastModifiedDate;
    }
  }

  @Generated
  public void setStartTime(@NonNull final Instant startTime) {
    if (startTime == null) {
      throw new NullPointerException("startTime is marked non-null but is null");
    } else {
      this.startTime = startTime;
    }
  }

  @Generated
  public void setEndTime(@NonNull final Instant endTime) {
    if (endTime == null) {
      throw new NullPointerException("endTime is marked non-null but is null");
    } else {
      this.endTime = endTime;
    }
  }

  @Generated
  public boolean equals(final Object o) {
    if (o == this) {
      return true;
    } else if (!(o instanceof MessageMetadataBase)) {
      return false;
    } else {
      MessageMetadataBase other = (MessageMetadataBase)o;
      if (!other.canEqual(this)) {
        return false;
      } else {
        label119: {
          Object this$messageClass = this.getMessageClass();
          Object other$messageClass = other.getMessageClass();
          if (this$messageClass == null) {
            if (other$messageClass == null) {
              break label119;
            }
          } else if (this$messageClass.equals(other$messageClass)) {
            break label119;
          }

          return false;
        }

        Object this$messageName = this.getMessageName();
        Object other$messageName = other.getMessageName();
        if (this$messageName == null) {
          if (other$messageName != null) {
            return false;
          }
        } else if (!this$messageName.equals(other$messageName)) {
          return false;
        }

        label105: {
          Object this$traceId = this.getTraceId();
          Object other$traceId = other.getTraceId();
          if (this$traceId == null) {
            if (other$traceId == null) {
              break label105;
            }
          } else if (this$traceId.equals(other$traceId)) {
            break label105;
          }

          return false;
        }

        Object this$spanId = this.getSpanId();
        Object other$spanId = other.getSpanId();
        if (this$spanId == null) {
          if (other$spanId != null) {
            return false;
          }
        } else if (!this$spanId.equals(other$spanId)) {
          return false;
        }

        label91: {
          Object this$topic = this.getTopic();
          Object other$topic = other.getTopic();
          if (this$topic == null) {
            if (other$topic == null) {
              break label91;
            }
          } else if (this$topic.equals(other$topic)) {
            break label91;
          }

          return false;
        }

        Object this$createdDate = this.getCreatedDate();
        Object other$createdDate = other.getCreatedDate();
        if (this$createdDate == null) {
          if (other$createdDate != null) {
            return false;
          }
        } else if (!this$createdDate.equals(other$createdDate)) {
          return false;
        }

        label77: {
          Object this$lastModifiedDate = this.getLastModifiedDate();
          Object other$lastModifiedDate = other.getLastModifiedDate();
          if (this$lastModifiedDate == null) {
            if (other$lastModifiedDate == null) {
              break label77;
            }
          } else if (this$lastModifiedDate.equals(other$lastModifiedDate)) {
            break label77;
          }

          return false;
        }

        label70: {
          Object this$startTime = this.getStartTime();
          Object other$startTime = other.getStartTime();
          if (this$startTime == null) {
            if (other$startTime == null) {
              break label70;
            }
          } else if (this$startTime.equals(other$startTime)) {
            break label70;
          }

          return false;
        }

        Object this$endTime = this.getEndTime();
        Object other$endTime = other.getEndTime();
        if (this$endTime == null) {
          if (other$endTime != null) {
            return false;
          }
        } else if (!this$endTime.equals(other$endTime)) {
          return false;
        }

        return true;
      }
    }
  }

  @Generated
  protected boolean canEqual(final Object other) {
    return other instanceof MessageMetadataBase;
  }

  @Generated
  public int hashCode() {
    boolean PRIME = true;
    int result = 1;
    Object $messageClass = this.getMessageClass();
    result = result * 59 + ($messageClass == null ? 43 : $messageClass.hashCode());
    Object $messageName = this.getMessageName();
    result = result * 59 + ($messageName == null ? 43 : $messageName.hashCode());
    Object $traceId = this.getTraceId();
    result = result * 59 + ($traceId == null ? 43 : $traceId.hashCode());
    Object $spanId = this.getSpanId();
    result = result * 59 + ($spanId == null ? 43 : $spanId.hashCode());
    Object $topic = this.getTopic();
    result = result * 59 + ($topic == null ? 43 : $topic.hashCode());
    Object $createdDate = this.getCreatedDate();
    result = result * 59 + ($createdDate == null ? 43 : $createdDate.hashCode());
    Object $lastModifiedDate = this.getLastModifiedDate();
    result = result * 59 + ($lastModifiedDate == null ? 43 : $lastModifiedDate.hashCode());
    Object $startTime = this.getStartTime();
    result = result * 59 + ($startTime == null ? 43 : $startTime.hashCode());
    Object $endTime = this.getEndTime();
    result = result * 59 + ($endTime == null ? 43 : $endTime.hashCode());
    return result;
  }

  @Generated
  public String toString() {
    String var10000 = this.getMessageClass();
    return "MessageMetadataBase(messageClass=" + var10000 + ", messageName=" + this.getMessageName() + ", traceId=" + this.getTraceId() + ", spanId=" + this.getSpanId() + ", topic=" + this.getTopic() + ", createdDate=" + this.getCreatedDate() + ", lastModifiedDate=" + this.getLastModifiedDate() + ", startTime=" + this.getStartTime() + ", endTime=" + this.getEndTime() + ")";
  }

  @Generated
  public MessageMetadataBase(@NonNull final String messageClass, @NonNull final String messageName, @NonNull final String traceId, @NonNull final String spanId, @NonNull final String topic, @NonNull final Instant createdDate, @NonNull final Instant lastModifiedDate, @NonNull final Instant startTime, @NonNull final Instant endTime) {
    if (messageClass == null) {
      throw new NullPointerException("messageClass is marked non-null but is null");
    } else if (messageName == null) {
      throw new NullPointerException("messageName is marked non-null but is null");
    } else if (traceId == null) {
      throw new NullPointerException("traceId is marked non-null but is null");
    } else if (spanId == null) {
      throw new NullPointerException("spanId is marked non-null but is null");
    } else if (topic == null) {
      throw new NullPointerException("topic is marked non-null but is null");
    } else if (createdDate == null) {
      throw new NullPointerException("createdDate is marked non-null but is null");
    } else if (lastModifiedDate == null) {
      throw new NullPointerException("lastModifiedDate is marked non-null but is null");
    } else if (startTime == null) {
      throw new NullPointerException("startTime is marked non-null but is null");
    } else if (endTime == null) {
      throw new NullPointerException("endTime is marked non-null but is null");
    } else {
      this.messageClass = messageClass;
      this.messageName = messageName;
      this.traceId = traceId;
      this.spanId = spanId;
      this.topic = topic;
      this.createdDate = createdDate;
      this.lastModifiedDate = lastModifiedDate;
      this.startTime = startTime;
      this.endTime = endTime;
    }
  }

  @Generated
  public MessageMetadataBase() {
  }
}
