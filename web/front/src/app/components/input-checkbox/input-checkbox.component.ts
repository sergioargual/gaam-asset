import { Component, EventEmitter, Input, Output } from '@angular/core';

@Component({
  selector: 'app-input-checkbox',
  templateUrl: './input-checkbox.component.html',
  styleUrls: ['./input-checkbox.component.scss']
})
export class InputCheckboxComponent {

  @Input() label : string = "";
  @Input() infoText: string = "";
  @Input() value = false;
  @Input() loading = false;
  @Input() error = false;
  @Input() labelMinSize = 110;
  shown_info = false
  @Output() valueChange  = new EventEmitter<boolean>();

  onIsCheckedChange() {
    this.value = !this.value;
    this.valueChange.emit(this.value);
  }
}
