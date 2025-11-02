package com.gaam.gaamasset.infrastructure.configuration.message;

import lombok.Generated;
import lombok.NonNull;

public class MessageApplicationMetadataBase implements MessageApplicationMetadata {
  private static final long serialVersionUID = 88765403844555L;
  @NonNull
  protected String domain;
  @NonNull
  protected String appName;
  @NonNull
  protected String appVersion;

  @NonNull
  @Generated
  public String getDomain() {
    return this.domain;
  }

  @NonNull
  @Generated
  public String getAppName() {
    return this.appName;
  }

  @NonNull
  @Generated
  public String getAppVersion() {
    return this.appVersion;
  }

  @Generated
  public void setDomain(@NonNull final String domain) {
    if (domain == null) {
      throw new NullPointerException("domain is marked non-null but is null");
    } else {
      this.domain = domain;
    }
  }

  @Generated
  public void setAppName(@NonNull final String appName) {
    if (appName == null) {
      throw new NullPointerException("appName is marked non-null but is null");
    } else {
      this.appName = appName;
    }
  }

  @Generated
  public void setAppVersion(@NonNull final String appVersion) {
    if (appVersion == null) {
      throw new NullPointerException("appVersion is marked non-null but is null");
    } else {
      this.appVersion = appVersion;
    }
  }

  @Generated
  public boolean equals(final Object o) {
    if (o == this) {
      return true;
    } else if (!(o instanceof MessageApplicationMetadataBase)) {
      return false;
    } else {
      MessageApplicationMetadataBase other = (MessageApplicationMetadataBase)o;
      if (!other.canEqual(this)) {
        return false;
      } else {
        label47: {
          Object this$domain = this.getDomain();
          Object other$domain = other.getDomain();
          if (this$domain == null) {
            if (other$domain == null) {
              break label47;
            }
          } else if (this$domain.equals(other$domain)) {
            break label47;
          }

          return false;
        }

        Object this$appName = this.getAppName();
        Object other$appName = other.getAppName();
        if (this$appName == null) {
          if (other$appName != null) {
            return false;
          }
        } else if (!this$appName.equals(other$appName)) {
          return false;
        }

        Object this$appVersion = this.getAppVersion();
        Object other$appVersion = other.getAppVersion();
        if (this$appVersion == null) {
          if (other$appVersion != null) {
            return false;
          }
        } else if (!this$appVersion.equals(other$appVersion)) {
          return false;
        }

        return true;
      }
    }
  }

  @Generated
  protected boolean canEqual(final Object other) {
    return other instanceof MessageApplicationMetadataBase;
  }

  @Generated
  public int hashCode() {
    boolean PRIME = true;
    int result = 1;
    Object $domain = this.getDomain();
    result = result * 59 + ($domain == null ? 43 : $domain.hashCode());
    Object $appName = this.getAppName();
    result = result * 59 + ($appName == null ? 43 : $appName.hashCode());
    Object $appVersion = this.getAppVersion();
    result = result * 59 + ($appVersion == null ? 43 : $appVersion.hashCode());
    return result;
  }

  @Generated
  public String toString() {
    String var10000 = this.getDomain();
    return "MessageApplicationMetadataBase(domain=" + var10000 + ", appName=" + this.getAppName() + ", appVersion=" + this.getAppVersion() + ")";
  }

  @Generated
  public MessageApplicationMetadataBase(@NonNull final String domain, @NonNull final String appName, @NonNull final String appVersion) {
    if (domain == null) {
      throw new NullPointerException("domain is marked non-null but is null");
    } else if (appName == null) {
      throw new NullPointerException("appName is marked non-null but is null");
    } else if (appVersion == null) {
      throw new NullPointerException("appVersion is marked non-null but is null");
    } else {
      this.domain = domain;
      this.appName = appName;
      this.appVersion = appVersion;
    }
  }

  @Generated
  public MessageApplicationMetadataBase() {
  }
}
