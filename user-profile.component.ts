import { Component, Input } from '@angular/core';

export interface UserProfile {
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
    <div class="user-profile">
      <div class="profile-header">
        <img 
          *ngIf="user.avatar" 
          [src]="user.avatar" 
          [alt]="user.name" 
          class="profile-avatar">
        <div class="default-avatar" *ngIf="!user.avatar">{{ getInitials(user.name) }}</div>
        <div class="profile-info">
          <h2 class="profile-name">{{ user.name }}</h2>
          <p class="profile-email">{{ user.email }}</p>
          <p class="profile-location" *ngIf="user.location">{{ user.location }}</p>
        </div>
      </div>
      
      <div class="profile-details" *ngIf="user.bio || user.joinDate">
        <p class="profile-bio" *ngIf="user.bio">{{ user.bio }}</p>
        <p class="profile-join-date" *ngIf="user.joinDate">
          Member since: {{ user.joinDate | date:'longDate' }}
        </p>
      </div>
    </div>
  `,
  styles: [`
    .user-profile {
      max-width: 400px;
      margin: 20px auto;
      padding: 20px;
      border: 1px solid #ddd;
      border-radius: 8px;
      box-shadow: 0 2px 4px rgba(0,0,0,0.1);
      font-family: Arial, sans-serif;
    }
    
    .profile-header {
      display: flex;
      align-items: center;
      margin-bottom: 15px;
    }
    
    .profile-avatar {
      width: 60px;
      height: 60px;
      border-radius: 50%;
      margin-right: 15px;
      object-fit: cover;
    }
    
    .default-avatar {
      width: 60px;
      height: 60px;
      border-radius: 50%;
      background-color: #007bff;
      color: white;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 24px;
      font-weight: bold;
      margin-right: 15px;
    }
    
    .profile-info {
      flex: 1;
    }
    
    .profile-name {
      margin: 0 0 5px 0;
      font-size: 24px;
      color: #333;
    }
    
    .profile-email {
      margin: 0 0 5px 0;
      color: #666;
      font-size: 16px;
    }
    
    .profile-location {
      margin: 0;
      color: #888;
      font-size: 14px;
    }
    
    .profile-details {
      padding-top: 15px;
      border-top: 1px solid #eee;
    }
    
    .profile-bio {
      margin: 0 0 10px 0;
      color: #555;
      line-height: 1.5;
    }
    
    .profile-join-date {
      margin: 0;
      color: #888;
      font-size: 14px;
    }
  `]
})
export class UserProfileComponent {
  @Input() user: UserProfile = {
    id: 0,
    name: '',
    email: ''
  };
  
  getInitials(name: string): string {
    if (!name) return '';
    const names = name.split(' ');
    const initials = names.map(n => n.charAt(0)).join('');
    return initials.substring(0, 2).toUpperCase();
  }
}