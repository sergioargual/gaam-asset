import { HttpParams } from "@angular/common/http";
import { FilterNumberOption } from "./FilterNumberOption";
import { FilterTextOption } from "./FilterTextOption";

export class Filters {
    description: FilterTextOption;
    assetType: FilterNumberOption;
    sector: FilterNumberOption;
    market: FilterNumberOption;

    constructor(descriptionValue?: string, assetType?: number, sector?: number, market?:number)
    {
        this.description = new FilterTextOption(descriptionValue);
        this.assetType = new FilterNumberOption(assetType);
        this.sector = new FilterNumberOption(sector);
        this.market = new FilterNumberOption(market);
    }
    
    clearFilters(){
        
        this.description.setValue = "";
        this.assetType.setValue = 0;
        this.sector.setValue = 0;
        this.market.setValue = 0;
    }

    // para persistir los filtros y añadir a la session
    getJSONtoPersist(){
        return {
            "description": this.description.value.value,
            "assetTypeCod" : this.assetType.value,
            "sector": this.sector.value,
            "market": this.market.value
            } 
    }

    // para aplicar los filtros que estaban persistidos en session
    fromPersistedJSON(json : any){
        
        this.description.setValue = json.description;
        this.assetType.setValue = json.assetType;
        this.sector.setValue = json.sector;
        this.market.setValue = json.market;
    }

    getJSON(){
        return {
            "description": this.description.value.value,
            "assetTypeCod": this.assetType.value === 1 ? "F" : this.assetType.value === 2 ? "V" : "",
            "sector": this.sector.value,
            "market": this.market.value
            } 
    }
}
