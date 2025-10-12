import { HttpParams } from "@angular/common/http";
import { FilterNumberOption } from "./FilterNumberOption";
import { FilterTextOption } from "./FilterTextOption";

export class Filters {
    description: FilterTextOption;

    constructor(descriptionValue?: string)
    {
        this.description = new FilterTextOption(descriptionValue);
    }
    
    clearFilters(){
        this.description.setValue = "";
    }

    // para persistir los filtros y añadir a la session
    getJSONtoPersist(){
        return {
            "description": this.description.value.value,
            } 
    }

    // para aplicar los filtros que estaban persistidos en session
    fromPersistedJSON(json : any){
        this.description.setValue = json.description;
    }

    // toString(): string{
    //     return "DESCRIPTION: " + this.description.toString() + " GENERATION: " + this.generation.toString();
    // }

    getJSON(){
        return {
            "description": this.description.value.value,
        } 
    }
}
