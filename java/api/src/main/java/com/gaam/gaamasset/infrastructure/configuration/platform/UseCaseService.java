package com.gaam.gaamasset.infrastructure.configuration.platform;

import java.lang.annotation.Documented;
import java.lang.annotation.Retention;
import java.lang.annotation.Target;
import java.lang.annotation.ElementType;
import java.lang.annotation.RetentionPolicy;



import org.springframework.core.annotation.AliasFor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Propagation;
import org.springframework.transaction.annotation.Transactional;

@Target({ElementType.TYPE})
@Retention(RetentionPolicy.RUNTIME)
@Documented
@Transactional
@Service
public @interface UseCaseService {
    @AliasFor(
        annotation = Transactional.class
    )
    Class<? extends Throwable>[] rollbackFor() default {Exception.class};

    @AliasFor(
        annotation = Transactional.class
    )
    Propagation propagation() default Propagation.REQUIRED;
    
}
