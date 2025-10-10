import { Component, EventEmitter, Input, Output } from '@angular/core';
import Quill from 'quill';

@Component({
  selector: 'app-input-text',
  templateUrl: './input-text.component.html',
  styleUrl: './input-text.component.css'
})
export class InputTextComponent {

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
  multiLine = false;
  @Input()
  rows = 3
  @Input()
  labelMinSize = 150;
  @Input()
  richText = false;
  @Input() loading = false;
  @Input() error = false;

  @Output() valueChange = new EventEmitter<string>();

  shown_info = false;

  constructor(){
    const AlignStyle = Quill.import('attributors/style/align');
    const BackgroundStyle = Quill.import('attributors/style/background');
    const ColorStyle = Quill.import('attributors/style/color');
    const FontStyle = Quill.import('attributors/style/font');
    const SizeStyle = Quill.import('attributors/style/size');

    Quill.register(AlignStyle as any, true);
    Quill.register(BackgroundStyle as any, true);
    Quill.register(ColorStyle as any, true);
    Quill.register(FontStyle as any, true);
    Quill.register(SizeStyle as any, true);
  }

  modules = {
    toolbar: [
      ['bold', 'italic', 'underline', 'strike'],        // toggled buttons
      ['blockquote'],

      [{ 'list': 'ordered'}, { 'list': 'bullet' }],

      [{ 'header': [1, 2, 3, 4, 5, 6, false] }],

      [{ 'color': [] }, { 'background': [] }],          // dropdown with defaults from theme
      [{ 'align': [] }],

      ['clean'],                                         // remove formatting button

      ['link', 'image']                         // link and image, video
    ],
    clipboard: {
      matchVisual: false,
    }
  };

  onValueChange(event: Event) {
    const target = event.target as HTMLInputElement;
    if (target) {
      this.value = target.value;
      this.valueChange.emit(this.value);
    }
  }

  emit(){
    this.valueChange.emit(this.value);
  }
}
