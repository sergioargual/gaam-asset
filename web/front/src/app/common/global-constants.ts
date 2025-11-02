import { environment } from "../../environments/environment";

/** @ignore */ 
export class GlobalConstants {
    
    public static BASE_URL: string = environment.baseUrl + '/api/v1';
    public static SHARE_URL: string = this.BASE_URL + "/share/data-management";
    public static ASSET_URL: string = this.BASE_URL + "/asset/data-management";
    public static LIABILITY_URL: string = this.BASE_URL + "/liability/data-management";
    public static DOCUMENT_URL: string = this.BASE_URL + "/document/data-management";

    public static pageSize: number = 10;
    public static maxQuerySize: number = 32212254720; // 30 GB
}