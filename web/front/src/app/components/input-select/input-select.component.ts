import { Component, EventEmitter, Input, Output } from '@angular/core';

@Component({
  selector: 'app-input-select',
  templateUrl: './input-select.component.html',
  styleUrls: ['./input-select.component.css']
})
export class InputSelectComponent {

  @Input() label : string = "";
  @Input() options: { label: string, value: any }[] = []
  @Input() selectedValue: number = -1;
  @Input() infoText: string = "";
  @Input() checkVisible = false;
  @Input() loading = false;
  @Input() labelMinSize = 150;
  @Input() error = false;
  @Output() selectedValueChange  = new EventEmitter<number>();
  shown_info = false

  isChecked: boolean = false;

  ngOnInit() {
    this.isChecked = this.selectedValue != -1;
  }

  ngOnChanges() {
    this.isChecked = this.selectedValue != -1;
  }

  onSelectChange() {
    this.isChecked = this.selectedValue != -1;
    this.selectedValueChange.emit(this.selectedValue);
  }

  toggleSelectState(): void {
    if (this.isChecked) {
     
    } else {
      // Checkbox is unchecked, disable the select and reset its value
      this.selectedValue = -1;
      this.onSelectChange()
    }
  }
}
