import { FormControl } from "@angular/forms";

export class FilterTextOption {
  active: boolean = false;
  value: FormControl = new FormControl("");

  constructor(value?: string) {
      if(value !== undefined){
          this.active = true;
          this.value =  new FormControl(value);
      }
  }

  // Metodo getter
  get getValue() {
    return this.value;
  }

  // Metodo setter
  set setValue(v : string) {
    this.value =  new FormControl(v);
  }

  // toString(){
  //   if(this.active){
  //     return this.value.value;
  //   }else{
  //     return "x_NO_ACTIVE_x";
  //   }
  // }
}