package com.gaam.gaamasset.infrastructure.configuration.message;

import org.springframework.beans.factory.BeanFactory;
import org.springframework.beans.factory.BeanFactoryAware;

public class MessagingContext implements BeanFactoryAware {
    private static final MessagingContext instance = new MessagingContext();
    private BeanFactory beanFactory = null;

    private MessagingContext() {
    }

    public void setBeanFactory(BeanFactory beanFactory) {
        this.beanFactory = beanFactory;
    }
    public static MessagingContext getInstance() {
        return instance;
    }
    public BeanFactory getBeanFactory() {
        return this.beanFactory;
    }
    
}
