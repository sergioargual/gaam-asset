export interface Document {
    documentId : number | null
    fileName : string
    description : string
    bucketId: number
    mimeType: string
    sizeByte: number
    uploadDate: Date
}