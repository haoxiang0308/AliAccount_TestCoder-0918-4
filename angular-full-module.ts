// Arquivo completo de exemplo de módulo Angular com componentes e serviços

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

// Outro componente para demonstração
@Component({
  selector: 'app-header',
  template: `
    <header>
      <h1>{{ headerTitle }}</h1>
      <nav>
        <ul>
          <li><a href="#">Home</a></li>
          <li><a href="#">Sobre</a></li>
          <li><a href="#">Contato</a></li>
        </ul>
      </nav>
    </header>
  `,
  styles: [`
    header {
      background-color: #333;
      color: white;
      padding: 1rem;
    }
    nav ul {
      list-style-type: none;
      margin: 0;
      padding: 0;
    }
    nav ul li {
      display: inline;
      margin-right: 20px;
    }
    nav ul li a {
      color: white;
      text-decoration: none;
    }
  `]
})
export class HeaderComponent {
  headerTitle = 'Cabeçalho do App Angular';
}

// Componente raiz (App Component)
@Component({
  selector: 'app-root',
  template: `
    <app-header></app-header>
    <main>
      <app-example></app-example>
    </main>
  `,
  styles: [`
    main {
      padding: 20px;
    }
  `]
})
export class AppComponent {
  title = 'Aplicação Angular';
}

// Módulo principal
import { NgModule } from '@angular/core';
import { BrowserModule } from '@angular/platform-browser';

@NgModule({
  declarations: [
    AppComponent,
    ExampleComponent,
    HeaderComponent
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