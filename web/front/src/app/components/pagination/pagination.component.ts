import { Component, EventEmitter, Input, OnChanges, Output, SimpleChanges } from '@angular/core';
/**
 * Componente de la paginación del menú Tareas
 */
@Component({
  selector: 'app-pagination',
  templateUrl: './pagination.component.html',
  styleUrls: ['./pagination.component.css']
})
export class PaginationComponent implements OnChanges {

  /** 
   * Variable en la que se almacena el número de la última página visitada.
   * 
   * Permite navegar entre los distintos menús y acciones y que, al volver al listado de tareas, esté en la misma página que se dejó.
   */  
  @Input() currentPage: number = 1;
  
  /** @ignore */
  @Input() totalPages: number = 0;
  /** @ignore */
  @Input() totalRows: number = 0;

  @Output()
  currentPageChange = new EventEmitter<number>();

  /** @ignore */ 
  pages: any[] = [];

  /** 
   * Variable que define el número de registros que se muestran por página. Por defecto, 10 registros por página.
   */
  @Input()
  pageSize: number = 10;

  /** @ignore */ 
  resultMessage: any;
  /** @ignore */ 
  resultCode: any;

  /** @ignore */ 
  init_row: number = 1;
  /** @ignore */ 
  end_row: number = 0;

  /** @ignore */
  constructor() {}

  /** @ignore */


  /**
   * Esta función se ejecuta cuando el usuario se dirige a un número de página concreto.
   * Realiza una llamada al back para actualizar el listado de tareas.
   * @param {number} page Lleva la información del número de página seleccionado.
   */
  onGoTo(page: number): void {
    this.currentPage = page;
    this.changeCurrentPage()
  }

  /**
   * Esta función se ejecuta cuando el usuario quiere ir a la página anterior.
   * Realiza una llamada al back para actualizar el listado de tareas.
   */
  onPrevious(): void {
    this.currentPage -= 1;
    this.changeCurrentPage()
  }

  /**
   * Esta función se ejecuta cuando el usuario quiere ir a la página siguiente.
   * Realiza una llamada al back para actualizar el listado de tareas.
   */
  onNext(): void {
    this.currentPage += 1;
    this.changeCurrentPage()
  }

  /** @ignore */
  paginationDesc(page: number): void {
    this.init_row = this.pageSize * page - (this.pageSize - 1);

    if (this.totalPages == this.currentPage) {
      this.end_row = this.totalRows;
    } else {
      this.end_row = this.pageSize * page;
    }
  }

  /** @ignore */
  showPages(currentPage: number, totalPages: number): any[] {
    if (totalPages <= 4 || (totalPages == 5 && currentPage ==3)) {
      return [...Array(totalPages).keys()].map(x => ++x);
    } else if (currentPage == 3 && totalPages > 5) {
      return [1, 2, 3, 4, "...", totalPages];
    } else if (currentPage == totalPages) {
      return [1, "...", totalPages - 2, totalPages - 1, totalPages];
    } else if (currentPage > 3) {
      if (totalPages - currentPage == 2) {
        return [1, "...", currentPage - 1, currentPage, currentPage + 1, totalPages];
      } else if (totalPages - currentPage == 1) {
        return [1, "...", currentPage - 1, currentPage, totalPages];
      } else if (totalPages - currentPage > 2) {
        return [1, "...", currentPage - 1, currentPage, currentPage + 1, "...", totalPages];
      }
    }

    return [1, 2, 3, "...", totalPages];
  }

  /** @ignore */
  ngOnChanges(changes: SimpleChanges): void {
    if(changes['currentPage'] || changes['totalPages']) {
      this.pages = this.showPages(this.currentPage, this.totalPages);
    }

    this.paginationDesc(this.currentPage);
  }

  changeCurrentPage(){
      this.currentPageChange.emit(this.currentPage)
  }

  get init(): number {
    return (this.currentPage - 1) * this.pageSize + 1;
  }

  get end(): number {
      return Math.min(this.currentPage * this.pageSize, this.totalRows);
  }

  get total(): number {
      return this.totalRows;
  }

  get paginationTextParams(): any {
    return {
        init: this.init_row,
        end: this.end_row, 
        total: this.totalRows
    };
  }

  formatPageNumber(page: any): string {
    if (typeof page === 'number') {
        return page.toString(); // O usa el pipe programáticamente si lo necesitas
    }
    return page;
  }
}