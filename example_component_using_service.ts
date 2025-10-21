import { Component, OnInit } from '@angular/core';
import { Observable } from 'rxjs';
import { RandomHttpService } from './random_http_service_123';

interface User {
  id: number;
  name: string;
  email: string;
  phone: string;
}

@Component({
  selector: 'app-example',
  template: `
    <h2>Пример использования HTTP-сервиса</h2>
    <div *ngIf="users$ | async as users; else loading">
      <div *ngFor="let user of users">
        <h3>{{ user.name }}</h3>
        <p>Email: {{ user.email }}</p>
        <p>Phone: {{ user.phone }}</p>
      </div>
    </div>
    <ng-template #loading>
      <p>Загрузка данных...</p>
    </ng-template>
  `
})
export class ExampleComponent implements OnInit {
  users$!: Observable<User[]>;

  constructor(private httpService: RandomHttpService) {}

  ngOnInit(): void {
    // Пример получения данных
    this.users$ = this.httpService.getData<User[]>('users');
    
    // Пример отправки данных
    const newUser = { name: 'John Doe', email: 'john@example.com', phone: '123-456-7890' };
    // this.httpService.postData('users', newUser).subscribe(response => {
    //   console.log('Новый пользователь создан:', response);
    // });
  }
}