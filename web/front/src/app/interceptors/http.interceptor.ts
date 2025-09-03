import { Injectable } from '@angular/core';
import { HttpInterceptor, HttpRequest, HttpHandler, HttpHeaders } from '@angular/common/http';
import { catchError, throwError } from 'rxjs';
//import { ErrorDialogComponent } from '../components/error-dialog/error-dialog.component';
//import { MatDialog } from '@angular/material/dialog';
import { Location } from '@angular/common';
import { Router } from '@angular/router';

@Injectable()
export class CustomHttpInterceptor /*implements HttpInterceptor*/ {
  /*
  constructor(private dialog: MatDialog, private router: Router){}
  
  intercept(req: HttpRequest<any>, next: HttpHandler) {

    let headers = new HttpHeaders();
    //headers = headers.set('Content-Type', 'application/json; charset=utf-8');
    headers = headers.set("Access-Control-Allow-Origin", "*");
    headers = headers.set('Authorization', `${sessionStorage.getItem('token_type')} ${sessionStorage.getItem('access_token')}`);
    const clonedRequest = req.clone({ headers });

    let errorMessageBob = "";

    return next.handle(clonedRequest).pipe(
      catchError(err => {
        console.log(err);

      if (err.error instanceof Blob) {
        errorMessageBob = "No se ha podido encontrar el archivo."
      }

        let errorText = (typeof err.error === 'string' && err.error) ? err.error : "Ha ocurrido un error mientras se procesaba la petición";
        errorText = errorMessageBob != "" ? errorMessageBob : errorText;
        console.log(errorText);


        const dialogRef = this.dialog.open(ErrorDialogComponent, {
          data: { errorMessage: errorText }
        });

        dialogRef.afterClosed().subscribe(() => {

          if(err.status == 404){
            const currentUrl = this.router.url;

            const segments = currentUrl.split('/');
            segments.pop();
            segments.pop();
            const newUrl = segments.join('/');
        
            this.router.navigateByUrl(newUrl);
          }
        });

        return throwError(() => err); 
      })
    );
  }
    */
}