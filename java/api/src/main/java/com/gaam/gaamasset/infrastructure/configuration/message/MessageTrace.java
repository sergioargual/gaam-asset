package com.gaam.gaamasset.infrastructure.configuration.message;

import java.io.Serializable;

import javax.validation.constraints.NotNull;

public class MessageTrace implements Serializable {
    private static final long serialVersionUID = 1L;
    @NotNull
    private String traceId;
    @NotNull
    private String spanId;
    private String parentSpanId;

    public MessageTrace() {
    }

    public MessageTrace(String traceId, String spanId, String parentSpanId) {
        this.traceId = traceId;
        this.spanId = spanId;
        this.parentSpanId = parentSpanId;
    }

    public String getTraceId() {
        return this.traceId;
    }

    public void setTraceId(String traceId) {
        this.traceId = traceId;
    }

    public String getSpanId() {
        return this.spanId;
    }

    public void setSpanId(String spanId) {
        this.spanId = spanId;
    }

    public String getParentSpanId() {
        return this.parentSpanId;
    }

    public void setParentSpanId(String parentSpanId) {
        this.parentSpanId = parentSpanId;
    }

}
