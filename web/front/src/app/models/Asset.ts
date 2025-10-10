export interface Asset{
    assetId : number | null
    name : string
    description : string
    sector : string
    isin : string
    ticker : string
    urlWeb : string
    total_equity : number
    marketExchange : string
    asset_type_cod: string
}