import { Component, EventEmitter, Input, Output } from '@angular/core';
import { TranslateService } from '@ngx-translate/core';
import cronstrue from 'cronstrue/i18n';

@Component({
  selector: 'app-input-cron-format',
  templateUrl: './input-cron-format.component.html',
  styleUrls: ['./input-cron-format.component.scss']
})
export class InputCronFormatComponent {

  @Input()
  id: string = ""
  
  @Input()
  label: string = ""
  @Input()
  infoText: string = ""
  private _value: string = "";

  @Input()
  set value(val: string) {
    this._value = val;
    if (val && val.trim() !== '') {
      this.describeCron();
    }
  }
  get value(): string {
    return this._value;
  }

  @Input()
  isDisabled = false;
  @Input()
  labelMinSize = 150;
  @Input() loading = false;
  @Input() error = false;
  
  @Output() valueChange = new EventEmitter<string>();
  @Output() errorChange = new EventEmitter<boolean>()
  shown_info = false;

  cronDescription = '';

  constructor(public translateService : TranslateService){}


  onValueChange(event: Event) {
    const target = event.target as HTMLInputElement;
    if (target) {
      this.value = target.value;
      this.describeCron();
      this.valueChange.emit(this.value);
    }
  }

  describeCron(): void {
    try {
      if(this.value != ""){
        this.cronDescription = cronstrue.toString(this.value, { locale: "es" });
        this.error = false;
        this.errorChange.emit(this.error);
      }else{
        this.cronDescription = "";
        this.error = true;
        this.errorChange.emit(this.error);
      }

    } catch (e) {
      // Manejar errores relacionados con una expresión cron inválida
      this.cronDescription = this.translateService.instant('messages.badCRONexpression');
      this.error = true;
      this.errorChange.emit(this.error);
    } 
  }
}
