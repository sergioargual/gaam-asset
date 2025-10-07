import { HttpParams } from "@angular/common/http";
import { FilterNumberOption } from "./FilterNumberOption";
import { FilterTextOption } from "./FilterTextOption";

export class Filters {
    description: FilterTextOption;
    generation: FilterNumberOption;
    mailRecipient : FilterTextOption;
    format: FilterNumberOption;
    mail: FilterNumberOption;
    bucket: FilterNumberOption;
    drive: FilterNumberOption;
    state: FilterNumberOption;

    constructor(descriptionValue?: string, generationValue?: number, mailRecipient?: string, format?:number, mail?: number, bucket?:number, drive?:number, state?:number)
    {
        this.description = new FilterTextOption(descriptionValue);
        this.generation = new FilterNumberOption(generationValue);
        this.mailRecipient = new FilterTextOption(mailRecipient);
        this.format = new FilterNumberOption(format);
        this.mail = new FilterNumberOption(mail);
        this.bucket = new FilterNumberOption(bucket);
        this.drive = new FilterNumberOption(drive);
        this.state = new FilterNumberOption(state);
    }
    
    clearFilters(){
        this.description.setValue = "";
        this.generation.setValue = 0;
        this.mailRecipient.setValue = "";
        this.format.setValue = 0;
        this.mail.setValue = 0;
        this.bucket.setValue = 0;
        this.drive.setValue = 0;
        this.state.setValue = 0;
    }

    // para persistir los filtros y añadir a la session
    getJSONtoPersist(){
        return {
            "description": this.description.value.value,
            "generation" : this.generation.value,
            "mailRecipient": this.mailRecipient.value.value,
            "format": this.format.value,
            "mail": this.mail.value,
            "bucket": this.bucket.value,
            "drive": this.drive.value,
            "state": this.state.value
            } 
    }

    // para aplicar los filtros que estaban persistidos en session
    fromPersistedJSON(json : any){
        this.description.setValue = json.description;
        this.generation.setValue = json.generation;
        this.mailRecipient.setValue = json.mailRecipient;
        this.format.setValue = json.format;
        this.mail.setValue = json.mail;
        this.bucket.setValue = json.bucket;
        this.drive.setValue = json.drive;
        this.state.setValue = json.state;
    }

    // toString(): string{
    //     return "DESCRIPTION: " + this.description.toString() + " GENERATION: " + this.generation.toString();
    // }

    getJSON(){
        return {
            "description": this.description.value.value,
            "generation" : this.generation.value,
            "mailRecipient": this.mailRecipient.value.value,
            "format": this.format.value === 1 ? "xlsx" : this.format.value === 2 ? "pdf" : this.format.value === 3 ? "csv" : "",
            "mail": this.mail.value,
            "bucket": this.bucket.value,
            "drive": this.drive.value,
            "state": this.state.value ===1 ? "A" : this.state.value === 2 ? "R" : this.state.value === 3 ? "P" : ""
            } 
    }
}
