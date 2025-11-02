import { Component, Input } from '@angular/core';

export interface UserProfile {
  id: number;
  firstName: string;
  lastName: string;
  email: string;
  phone?: string;
  avatar?: string;
  bio?: string;
  joinDate: Date;
}

@Component({
  selector: 'app-profile-display',
  template: `
    <div class="profile-container">
      <div class="profile-card">
        <div class="profile-picture">
          <img 
            *ngIf="user?.avatar" 
            [src]="user.avatar" 
            [alt]="'Profile picture of ' + user.firstName + ' ' + user.lastName"
            class="avatar-img"
          >
          <div class="initials-placeholder" *ngIf="!user?.avatar">
            {{ user?.firstName.charAt(0) }}{{ user?.lastName.charAt(0) }}
          </div>
        </div>
        
        <div class="profile-info">
          <h1 class="full-name">{{ user?.firstName }} {{ user?.lastName }}</h1>
          <div class="contact-info">
            <p class="email"><strong>Email:</strong> {{ user?.email }}</p>
            <p class="phone" *ngIf="user?.phone"><strong>Phone:</strong> {{ user?.phone }}</p>
          </div>
          
          <div class="additional-info" *ngIf="user?.bio || user?.joinDate">
            <p class="bio" *ngIf="user?.bio"><strong>About:</strong> {{ user?.bio }}</p>
            <p class="join-date" *ngIf="user?.joinDate"><strong>Member since:</strong> {{ user?.joinDate | date:'longDate' }}</p>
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
      border-radius: 12px;
      box-shadow: 0 4px 12px rgba(0,0,0,0.1);
      padding: 30px;
      max-width: 500px;
      width: 100%;
      display: flex;
      flex-direction: column;
      align-items: center;
      text-align: center;
    }
    
    .profile-picture {
      margin-bottom: 20px;
    }
    
    .avatar-img {
      width: 120px;
      height: 120px;
      border-radius: 50%;
      object-fit: cover;
      border: 3px solid #e0e0e0;
    }
    
    .initials-placeholder {
      width: 120px;
      height: 120px;
      border-radius: 50%;
      background: linear-gradient(135deg, #6a11cb 0%, #2575fc 100%);
      display: flex;
      align-items: center;
      justify-content: center;
      color: white;
      font-size: 40px;
      font-weight: bold;
      border: 3px solid #e0e0e0;
    }
    
    .full-name {
      margin: 0 0 10px 0;
      color: #333;
      font-size: 28px;
    }
    
    .contact-info {
      width: 100%;
      text-align: left;
      margin: 15px 0;
      padding: 15px 0;
      border-top: 1px solid #eee;
      border-bottom: 1px solid #eee;
    }
    
    .contact-info p {
      margin: 8px 0;
      color: #555;
    }
    
    .additional-info {
      width: 100%;
      text-align: left;
      margin-top: 15px;
    }
    
    .additional-info p {
      margin: 10px 0;
      color: #666;
      line-height: 1.5;
    }
  `]
})
export class ProfileDisplayComponent {
  @Input() user!: UserProfile;
}