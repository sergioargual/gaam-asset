import { Component, EventEmitter, Input, Output } from '@angular/core';

@Component({
  selector: 'app-filter-select',
  templateUrl: './filter-select.component.html',
  styleUrls: ['./filter-select.component.scss']
})
export class FilterSelectComponent {

  @Input() label : string = "";
  @Input() options: { label: string, value: any }[] = []
  @Input() selectedValue: number = 0;
  @Input() allOption= true;
  @Output() selectedValueChange  = new EventEmitter<number>();

  onSelectChange() {
    this.selectedValueChange.emit(this.selectedValue);
  }
}
