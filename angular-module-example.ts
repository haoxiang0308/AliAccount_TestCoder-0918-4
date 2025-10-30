// Exemplo de módulo Angular com componentes e serviços

// Serviço exemplo
import { Injectable } from '@angular/core';

@Injectable({
  providedIn: 'root'
})
export class DataService {
  getData(): string {
    return 'Dados do serviço';
  }

  setData(data: string): void {
    console.log('Dados definidos:', data);
  }
}

// Componente exemplo
import { Component } from '@angular/core';

@Component({
  selector: 'app-example',
  template: `
    <div>
      <h2>{{ title }}</h2>
      <p>{{ dataFromService }}</p>
      <button (click)="updateData()">Atualizar Dados</button>
    </div>
  `,
  styles: [`
    div {
      padding: 20px;
      border: 1px solid #ccc;
      margin: 10px;
    }
    button {
      padding: 10px 15px;
      background-color: #007bff;
      color: white;
      border: none;
      cursor: pointer;
    }
  `]
})
export class ExampleComponent {
  title = 'Componente Exemplo Angular';
  dataFromService = '';

  constructor(private dataService: DataService) {
    this.dataFromService = this.dataService.getData();
  }

  updateData() {
    this.dataService.setData('Novos dados');
    this.dataFromService = 'Dados atualizados!';
  }
}

// Módulo exemplo
import { NgModule } from '@angular/core';
import { BrowserModule } from '@angular/platform-browser';

import { AppComponent } from './app.component'; // componente raiz
import { ExampleComponent } from './example.component';

@NgModule({
  declarations: [
    AppComponent,
    ExampleComponent
  ],
  imports: [
    BrowserModule
  ],
  providers: [
    DataService
  ],
  bootstrap: [AppComponent]
})
export class AppModule { }