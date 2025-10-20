import { Component, Input } from '@angular/core';

export interface UserProfile {
  id: number;
  firstName: string;
  lastName: string;
  email: string;
  phone?: string;
  avatar?: string;
  bio?: string;
  joinDate: string;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile">
      <div class="profile-header">
        <img 
          *ngIf="user.avatar" 
          [src]="user.avatar" 
          [alt]="'Profile image of ' + user.firstName" 
          class="profile-avatar"
        >
        <div *ngIf="!user.avatar" class="default-avatar">
          {{ user.firstName.charAt(0) }}{{ user.lastName.charAt(0) }}
        </div>
        <div class="user-info">
          <h1>{{ user.firstName }} {{ user.lastName }}</h1>
          <p class="email">{{ user.email }}</p>
          <p *ngIf="user.phone" class="phone">{{ user.phone }}</p>
        </div>
      </div>
      
      <div class="profile-details">
        <div class="bio-section" *ngIf="user.bio">
          <h3>About</h3>
          <p>{{ user.bio }}</p>
        </div>
        
        <div class="info-section">
          <h3>Account Information</h3>
          <ul>
            <li><strong>Member since:</strong> {{ user.joinDate | date }}</li>
            <li><strong>ID:</strong> {{ user.id }}</li>
          </ul>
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
    
    .profile-header {
      display: flex;
      align-items: center;
      margin-bottom: 20px;
    }
    
    .profile-avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      object-fit: cover;
      margin-right: 20px;
    }
    
    .default-avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      background-color: #007bff;
      color: white;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 24px;
      font-weight: bold;
      margin-right: 20px;
    }
    
    .user-info h1 {
      margin: 0 0 5px 0;
      font-size: 24px;
    }
    
    .email, .phone {
      margin: 3px 0;
      color: #666;
    }
    
    .profile-details h3 {
      margin-top: 15px;
      margin-bottom: 10px;
      color: #333;
    }
    
    .info-section ul {
      list-style: none;
      padding: 0;
    }
    
    .info-section li {
      padding: 5px 0;
      border-bottom: 1px solid #eee;
    }
  `]
})
export class UserProfileComponent {
  @Input() user!: UserProfile;
}