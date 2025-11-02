package com.gaam.gaamasset.infrastructure.configuration.message;

import java.io.Serializable;

public interface MessageApplicationMetadata extends Serializable {
  String getDomain();

  String getAppName();

  String getAppVersion();

  void setDomain(String domain);

  void setAppName(String appName);

  void setAppVersion(String appVersion);
}
