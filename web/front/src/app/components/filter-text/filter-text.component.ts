import { Component, EventEmitter, Input, Output } from '@angular/core';
import { FormControl, FormGroup, Validators } from '@angular/forms';

@Component({
  selector: 'app-filter-text',
  templateUrl: './filter-text.component.html',
  styleUrls: ['./filter-text.component.scss']
})
export class FilterTextComponent {
  @Input()
  controlName!: string
  @Input()
  label!: string
  @Input()
  parentForm!: FormGroup

  filteredValue = ""

//  email = new FormControl('', [Validators.email]);
@Input()
textFilter = new FormControl('')

@Output() filter = new EventEmitter<string>();

  
  onFilter(inputText: string) {
    this.filteredValue = inputText;
    this.filter.emit(inputText);
  }

  isEqualSearch(text:string){
    if(this.filteredValue !== text){
      this.onFilter(text)
    }
  }
}
