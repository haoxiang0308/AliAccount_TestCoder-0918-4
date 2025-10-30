// Exemplo de módulo Angular com componentes e serviços - Nome aleatório

// Serviço de gerenciamento de usuários
import { Injectable } from '@angular/core';

@Injectable({
  providedIn: 'root'
})
export class UserService {
  private users = [
    { id: 1, name: 'João', email: 'joao@example.com' },
    { id: 2, name: 'Maria', email: 'maria@example.com' }
  ];

  getUsers() {
    return this.users;
  }

  addUser(user: { id: number, name: string, email: string }) {
    this.users.push(user);
  }
}

// Serviço de autenticação
@Injectable({
  providedIn: 'root'
})
export class AuthService {
  private isAuthenticated = false;

  login(): boolean {
    this.isAuthenticated = true;
    return this.isAuthenticated;
  }

  logout(): boolean {
    this.isAuthenticated = false;
    return this.isAuthenticated;
  }

  getAuthStatus(): boolean {
    return this.isAuthenticated;
  }
}

// Componente de lista de usuários
import { Component } from '@angular/core';
import { UserService } from './angular-random-module-8392';

@Component({
  selector: 'app-user-list',
  template: `
    <div class="user-list">
      <h3>Lista de Usuários</h3>
      <ul>
        <li *ngFor="let user of users">
          {{ user.name }} - {{ user.email }}
        </li>
      </ul>
      <button (click)="addUser()">Adicionar Usuário</button>
    </div>
  `,
  styles: [`
    .user-list {
      margin: 20px;
      padding: 15px;
      border: 1px solid #ddd;
      border-radius: 4px;
    }
    ul {
      list-style-type: none;
      padding: 0;
    }
    li {
      padding: 8px;
      border-bottom: 1px solid #eee;
    }
    button {
      padding: 10px 15px;
      background-color: #28a745;
      color: white;
      border: none;
      border-radius: 4px;
      cursor: pointer;
    }
  `]
})
export class UserListComponent {
  users: any[] = [];

  constructor(private userService: UserService) {
    this.users = this.userService.getUsers();
  }

  addUser() {
    const newUser = {
      id: this.users.length + 1,
      name: `Usuário ${this.users.length + 1}`,
      email: `usuario${this.users.length + 1}@example.com`
    };
    this.userService.addUser(newUser);
    this.users = this.userService.getUsers();
  }
}

// Componente de login
@Component({
  selector: 'app-login',
  template: `
    <div class="login-form">
      <h3>{{ isAuthenticated ? 'Bem-vindo!' : 'Login' }}</h3>
      <div *ngIf="!isAuthenticated; else loggedContent">
        <input type="text" placeholder="Usuário" #username>
        <input type="password" placeholder="Senha" #password>
        <button (click)="doLogin(username.value, password.value)">Entrar</button>
      </div>
      <ng-template #loggedContent>
        <p>Você está autenticado.</p>
        <button (click)="doLogout()">Sair</button>
      </ng-template>
    </div>
  `,
  styles: [`
    .login-form {
      margin: 20px;
      padding: 15px;
      border: 1px solid #ddd;
      border-radius: 4px;
      width: 300px;
    }
    input {
      width: 100%;
      padding: 8px;
      margin: 5px 0;
      box-sizing: border-box;
    }
    button {
      padding: 10px 15px;
      background-color: #007bff;
      color: white;
      border: none;
      border-radius: 4px;
      cursor: pointer;
      width: 100%;
    }
  `]
})
export class LoginComponent {
  isAuthenticated = false;

  constructor(private authService: AuthService) {
    this.isAuthenticated = this.authService.getAuthStatus();
  }

  doLogin(username: string, password: string) {
    if (username && password) {
      this.isAuthenticated = this.authService.login();
    }
  }

  doLogout() {
    this.authService.logout();
    this.isAuthenticated = false;
  }
}

// Componente principal
@Component({
  selector: 'app-main',
  template: `
    <div class="main-container">
      <h2>Aplicação Angular com Módulo, Componentes e Serviços</h2>
      <app-login></app-login>
      <app-user-list></app-user-list>
    </div>
  `,
  styles: [`
    .main-container {
      font-family: Arial, sans-serif;
    }
  `]
})
export class MainComponent {}

// Módulo principal
import { NgModule } from '@angular/core';
import { BrowserModule } from '@angular/platform-browser';
import { CommonModule } from '@angular/common';

@NgModule({
  declarations: [
    MainComponent,
    UserListComponent,
    LoginComponent
  ],
  imports: [
    BrowserModule,
    CommonModule
  ],
  providers: [
    UserService,
    AuthService
  ],
  bootstrap: [MainComponent]
})
export class RandomModule { }