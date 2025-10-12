import { GlobalConstants } from "../common/global-constants";

export class Pagination{
    currentPage: number = 1;
    totalPages: number = 0;
    totalRows: number = 0;
    pageSize: number = GlobalConstants.pageSize;
}

