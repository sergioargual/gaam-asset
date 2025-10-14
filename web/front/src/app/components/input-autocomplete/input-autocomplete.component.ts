import { Component, ElementRef, EventEmitter, Input, Output, ViewChild } from '@angular/core';
import { FormControl } from '@angular/forms';
import { MatAutocompleteSelectedEvent } from '@angular/material/autocomplete';
import { Observable, startWith, map, of } from 'rxjs';
import { COMMA, ENTER } from '@angular/cdk/keycodes';
import { MatChipInputEvent } from '@angular/material/chips';

@Component({
  selector: 'app-input-autocomplete',
  templateUrl: './input-autocomplete.component.html',
  styleUrls: ['./input-autocomplete.component.scss']
})
export class InputAutocompleteComponent {

  @Input() label : string = "";
  @Input() infoText: string = "";
  @Input() loading = false;
  @Input() error = false;

  separatorKeysCodes: number[] = [ENTER, COMMA];
  @Input() value: string[] = [];
  currentInput: string = '';
  @Input() options: string[] = [];
  filteredOptions: Observable<string[]>;
  shown_info: boolean = false;
  optionSelected: boolean = false;

  @ViewChild('inputElement')
  inputElement!: ElementRef<HTMLInputElement>;

  @Output() valueChange = new EventEmitter<string[]>();

  constructor() {
    this.filteredOptions = this.filterOptions();
  }

  filterOptions(): Observable<string[]> {
    return of(this.options).pipe(
      map(opts => opts.filter(opt => !this.value.includes(opt) && opt.toLowerCase().includes(this.currentInput.toLowerCase())))
    );
  }

  blur(event: FocusEvent): void {
    setTimeout(() => {
      // Comprueba si el valor del input es no vacío y si no se ha seleccionado una opción
      if (this.inputElement.nativeElement.value && !this.optionSelected) {
        const value = this.inputElement.nativeElement.value;
        this.handleChipAddition(value);
        this.inputElement.nativeElement.value = '';
      }
      
      this.optionSelected = false;
    }, 150); 
  }

  add(event: MatChipInputEvent): void {
    const input = event.input;
    const value = event.value;
  
    this.handleChipAddition(value);
  
    if (input) {
      input.value = '';
    }

    this.optionSelected = false;
  }
  
  handleChipAddition(value: string): void {
    if ((value || '').trim()) {
      this.value.push(value.trim());
      this.valueChange.emit(this.value);
      this.filteredOptions = this.filterOptions();
      this.currentInput = '';
    }
  }

  remove(item: string): void {
    const index = this.value.indexOf(item);

    if (index >= 0) {
      this.value.splice(index, 1);
      this.valueChange.emit(this.value);
      this.filteredOptions = this.filterOptions();
    }
  }

  selectOption(event: MatAutocompleteSelectedEvent): void {
    this.value.push(event.option.viewValue);
    this.inputElement.nativeElement.value = '';
    this.currentInput = '';
    this.filteredOptions = this.filterOptions();

    this.optionSelected = true;
  }

  onInput(event: Event): void {
    this.currentInput = (event.target as HTMLInputElement).value;
    this.filteredOptions = this.filterOptions();

    this.optionSelected = false;
  }
}

  