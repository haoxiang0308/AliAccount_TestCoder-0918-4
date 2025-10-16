import { Component, Input } from '@angular/core';

interface User {
  id: number;
  name: string;
  email: string;
  avatar?: string;
  bio?: string;
  joinDate?: Date;
  location?: string;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-container">
      <div class="profile-card">
        <div class="profile-header">
          <img 
            *ngIf="user.avatar" 
            [src]="user.avatar" 
            [alt]="user.name" 
            class="profile-avatar">
          <div *ngIf="!user.avatar" class="default-avatar">
            {{ user.name.charAt(0) | uppercase }}
          </div>
          <h1 class="profile-name">{{ user.name }}</h1>
        </div>
        
        <div class="profile-details">
          <div class="detail-item">
            <strong>Email:</strong> {{ user.email }}
          </div>
          <div class="detail-item" *ngIf="user.location">
            <strong>Location:</strong> {{ user.location }}
          </div>
          <div class="detail-item" *ngIf="user.joinDate">
            <strong>Member since:</strong> {{ user.joinDate | date }}
          </div>
          <div class="detail-item" *ngIf="user.bio">
            <strong>Bio:</strong> {{ user.bio }}
          </div>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .profile-container {
      display: flex;
      justify-content: center;
      padding: 20px;
    }
    
    .profile-card {
      background: white;
      border-radius: 10px;
      box-shadow: 0 4px 8px rgba(0,0,0,0.1);
      padding: 30px;
      max-width: 400px;
      width: 100%;
    }
    
    .profile-header {
      text-align: center;
      margin-bottom: 20px;
    }
    
    .profile-avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      object-fit: cover;
      margin-bottom: 15px;
    }
    
    .default-avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      background: #007bff;
      color: white;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 40px;
      font-weight: bold;
      margin: 0 auto 15px;
    }
    
    .profile-name {
      margin: 0;
      font-size: 24px;
      color: #333;
    }
    
    .profile-details {
      text-align: left;
    }
    
    .detail-item {
      margin-bottom: 12px;
      padding-bottom: 12px;
      border-bottom: 1px solid #eee;
    }
    
    .detail-item:last-child {
      border-bottom: none;
    }
  `]
})
export class UserProfileComponent {
  @Input() user: User = {
    id: 0,
    name: '',
    email: ''
  };
}