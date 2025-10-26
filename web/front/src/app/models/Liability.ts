export interface Liability {
    liabilityId : number | null
	name : string
    description : string
	liabilityTypeCod: string
    executionDate: Date
    quantity: number
}