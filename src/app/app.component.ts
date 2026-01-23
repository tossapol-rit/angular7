import { Component } from '@angular/core';

@Component({
  selector: 'app-root',
  templateUrl: './app.component.html',
  styleUrls: ['./app.component.css']
})
export class AppComponent {
  title = 'angular7';
  description = 'test';
  angularVersion = '18';
  database = 'mysql';
  vaultEnabled = true;
}
