export class FilterNumberOption {
    active: boolean = false;
    value: number = 0;

    constructor(value?: number) {
        if(value !== undefined){
            this.active = true;
            this.value = value;
        }
    }

    // Metodo getter
    get getValue() {
      return this.value;
    }

    // Metodo setter
    set setValue(v : number) {
      this.value = v;
    }

    toString(){
      if(this.active){
        return this.value;
      }else{
        return "x_NO_ACTIVE_x";
      }
    }
}
