package com.gaam.gaamasset.application.model.command;

import com.gaam.gaamasset.application.model.message.CreateAssetRequestMessage;
import com.gaam.gaamasset.infrastructure.configuration.command.CommandBase;

import lombok.Data;
import lombok.EqualsAndHashCode;
import lombok.NoArgsConstructor;

@Data
@EqualsAndHashCode(callSuper = false)
@NoArgsConstructor
public class CreateAssetCommand extends CommandBase<CreateAssetRequestMessage> {
    
    private static final long serialVersionUID = -32805634334048648L;
}
