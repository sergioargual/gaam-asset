import { Component, Input } from "@angular/core";
import { CommonModule } from "@angular/common";

@Component({
  selector: 'app-image-panel',
  templateUrl: './image-panel.component.html',
  styleUrls: ['./image-panel.component.css'],
  standalone: true,
  imports: [CommonModule],
})
export class ImagePanelComponent {
  @Input() imageUrl: string =
    "https://api.builder.io/api/v1/image/assets/TEMP/784ff30940a138bdaf2ef3444d0e6ea1074b7565?width=1024";
  @Input() altText: string = "";
}
