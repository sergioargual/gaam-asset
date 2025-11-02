package com.gaam.gaamasset.application.constant;

import lombok.AllArgsConstructor;
import lombok.Getter;

@AllArgsConstructor
@Getter
public enum AssetTypeEnum {

    FIX("F","FIX"),

    VARIABLE("V", "VARIABLE");

    private final String assetTypeCod;

    private final String assetTypeDesc;
  
}
