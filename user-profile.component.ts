import { Component, Input } from '@angular/core';

interface User {
  id: number;
  name: string;
  email: string;
  username: string;
  phone: string;
  website: string;
  bio?: string;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile">
      <div class="profile-header">
        <h2>{{ user.name }}'s Profile</h2>
      </div>
      <div class="profile-details">
        <div class="detail-item">
          <label>Name:</label>
          <span>{{ user.name }}</span>
        </div>
        <div class="detail-item">
          <label>Username:</label>
          <span>{{ user.username }}</span>
        </div>
        <div class="detail-item">
          <label>Email:</label>
          <span>{{ user.email }}</span>
        </div>
        <div class="detail-item">
          <label>Phone:</label>
          <span>{{ user.phone }}</span>
        </div>
        <div class="detail-item">
          <label>Website:</label>
          <span>{{ user.website }}</span>
        </div>
        <div class="detail-item" *ngIf="user.bio">
          <label>Bio:</label>
          <span>{{ user.bio }}</span>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .user-profile {
      max-width: 600px;
      margin: 20px auto;
      padding: 20px;
      border: 1px solid #ddd;
      border-radius: 8px;
      font-family: Arial, sans-serif;
    }
    
    .profile-header h2 {
      color: #333;
      margin-bottom: 20px;
    }
    
    .profile-details {
      display: flex;
      flex-direction: column;
    }
    
    .detail-item {
      display: flex;
      margin-bottom: 10px;
      padding-bottom: 10px;
      border-bottom: 1px solid #eee;
    }
    
    .detail-item label {
      font-weight: bold;
      width: 100px;
      color: #555;
    }
    
    .detail-item span {
      flex: 1;
      color: #333;
    }
  `]
})
export class UserProfileComponent {
  @Input() user!: User;
}