import { HttpParams } from "@angular/common/http";
import { FilterNumberOption } from "./FilterNumberOption";
import { FilterTextOption } from "./FilterTextOption";

export class LiabilityFilters {
    description: FilterTextOption;
    liabilityTypeCod: FilterNumberOption;

    constructor(descriptionValue?: string, liabilityTypeCod?: number)
    {
        this.description = new FilterTextOption(descriptionValue);
        this.liabilityTypeCod = new FilterNumberOption(liabilityTypeCod);
    }
    
    clearFilters(){
        
        this.description.setValue = "";
        this.liabilityTypeCod.setValue = 0;
    }

    // para persistir los filtros y añadir a la session
    getJSONtoPersist(){
        return {
            "description": this.description.value.value,
            "liabilityTypeCod" : this.liabilityTypeCod.value
            } 
    }

    // para aplicar los filtros que estaban persistidos en session
    fromPersistedJSON(json : any){
        
        this.description.setValue = json.description;
        this.liabilityTypeCod.setValue = json.liabilityTypeCod;
    }

    getJSON(){
        return {
            "description": this.description.value.value,
            "liabilityTypeCod": 
            this.liabilityTypeCod.value === 1 ? "O" : 
            this.liabilityTypeCod.value === 2 ? "OF" : 
            this.liabilityTypeCod.value === 3 ? "OFT" : 
            this.liabilityTypeCod.value === 4 ? "OPC" : 
            this.liabilityTypeCod.value === 5 ? "FE" : 
            this.liabilityTypeCod.value === 6 ? "P" : 
            this.liabilityTypeCod.value === 7 ? "PLP" : 
            this.liabilityTypeCod.value === 8 ? "REP" : 
            this.liabilityTypeCod.value === 9 ? "RGA" : 
            this.liabilityTypeCod.value === 10 ? "OLC" : 
            this.liabilityTypeCod.value === 11 ? "GA" : 
            this.liabilityTypeCod.value === 12 ? "CF" : 
            this.liabilityTypeCod.value === 13 ? "OC" : 
            this.liabilityTypeCod.value === 14 ? "GE" : 
            ""
        } 
    }
}