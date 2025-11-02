import { FilterTextOption } from "./FilterTextOption";

export class DocumentFilters {
    description: FilterTextOption;

    constructor(descriptionValue?: string)
    {
        this.description = new FilterTextOption(descriptionValue);
    }
    
    clearFilters(){
        
        this.description.setValue = ""
    }

    // para persistir los filtros y añadir a la session
    getJSONtoPersist(){
        return {
            "description": this.description.value.value
            } 
    }

    // para aplicar los filtros que estaban persistidos en session
    fromPersistedJSON(json : any){
        
        this.description.setValue = json.description;
    }

    getJSON(){
        return {
            "description": this.description.value.value
        } 
    }
}