export interface ExecutionDocumentList{
    taskExecutionId: number,
    applicantId: string,
    dateData: Date,
    dateTimeStart: Date
    dateTimeEnd: Date,
    store: string | null,
    sector: string | null,
    taskExecutionStateCod : string,
    generated: boolean,
    fileName: string,
    generationMessage: string
}