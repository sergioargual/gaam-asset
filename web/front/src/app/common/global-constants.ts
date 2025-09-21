import { environment } from "../../environments/environment";

/** @ignore */ 
export class GlobalConstants {
    
    public static BASE_URL: string = environment.baseUrl + '/api/v1';
    public static SHARE_URL: string = this.BASE_URL + "/share/data-management";
    public static ASSET_URL: string = this.BASE_URL + "/asset/data-management";
    public static DRIVE_URL: string = this.BASE_URL + "/drive";
    public static TASK_URL: string = this.BASE_URL + "/tasks";
    public static TASK_WEB_URL: string = this.BASE_URL + "/tasks_web";
    public static QUERY_URL : string = this.BASE_URL + "/query";
    public static TASK_WEB_EMAIL_URL : string = this.BASE_URL + "/task_web_email";
    public static UPLOAD_URL: string = this.BASE_URL +"/upload";
    public static DOWNLOAD_URL: string = this.BASE_URL +"/download";

    public static pageSize: number = 10;
    public static maxQuerySize: number = 32212254720; // 30 GB
}