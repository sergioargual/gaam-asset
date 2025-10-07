package com.gaam.gaamasset.infrastructure.configuration.message;

import java.io.Serializable;

public interface Message<I> extends Serializable{
    I getId();

    void setId(I id);

}
