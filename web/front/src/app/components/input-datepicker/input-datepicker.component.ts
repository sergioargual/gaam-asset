import { Component, EventEmitter, Input, Output } from '@angular/core';

@Component({
  selector: 'app-input-datepicker',
  templateUrl: './input-datepicker.component.html',
  styleUrls: ['./input-datepicker.component.scss']
})
export class InputDatepickerComponent {
  @Input()
  id: string = ""
  @Input()
  label: string = ""
  @Input()
  infoText: string = ""
  @Input()
  value: string = ""
  @Input()
  isDisabled = false;
  @Input()
  labelMinSize = 150;
  @Input() loading = false;
  @Input() error = false;
  
  @Output() valueChange = new EventEmitter<string>();
  
  shown_info = false;

  onValueChange(event: Event) {
    const target = event.target as HTMLInputElement;
    if (target) {
      this.value = target.value;
      this.valueChange.emit(this.value);
    }
  }
}
