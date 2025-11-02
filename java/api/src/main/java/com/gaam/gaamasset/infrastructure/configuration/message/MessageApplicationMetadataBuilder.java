package com.gaam.gaamasset.infrastructure.configuration.message;

public interface MessageApplicationMetadataBuilder {
  MessageApplicationMetadataBuilder withDomain(String domain);

  MessageApplicationMetadataBuilder withApplicationName(String applicationName);

  MessageApplicationMetadataBuilder withApplicationVersion(String applicationVersion);

  MessageApplicationMetadata build();
}