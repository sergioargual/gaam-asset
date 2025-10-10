package com.gaam.gaamasset.application.model.command;

import com.gaam.gaamasset.application.model.message.DeleteAssetRequestMessage;
import com.gaam.gaamasset.application.model.message.GenerateShareInfoRequestMessage;
import com.gaam.gaamasset.infrastructure.configuration.command.CommandBase;

import lombok.Data;
import lombok.EqualsAndHashCode;
import lombok.NoArgsConstructor;

@Data
@EqualsAndHashCode(callSuper = false)
@NoArgsConstructor
public class DeleteAssetCommand extends CommandBase<DeleteAssetRequestMessage> {
    
    private static final long serialVersionUID = -32805634334048648L;
}
