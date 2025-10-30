import { Component, Input } from '@angular/core';

export interface UserProfile {
  id: number;
  firstName: string;
  lastName: string;
  email: string;
  phone: string;
  jobTitle?: string;
  department?: string;
  location?: string;
  avatar?: string;
  bio?: string;
}

@Component({
  selector: 'app-user-profile-display',
  template: `
    <div class="user-profile-card">
      <div class="profile-header">
        <img 
          [src]="user.avatar || 'https://via.placeholder.com/120x120'" 
          [alt]="user.firstName + ' ' + user.lastName"
          class="profile-avatar">
        <div class="user-basic-info">
          <h2 class="user-name">{{ user.firstName }} {{ user.lastName }}</h2>
          <p class="user-job-title" *ngIf="user.jobTitle">{{ user.jobTitle }}</p>
          <p class="user-department" *ngIf="user.department">{{ user.department }}</p>
        </div>
      </div>
      
      <div class="profile-body">
        <div class="info-section">
          <h3>Contact Information</h3>
          <div class="info-item">
            <span class="label">Email:</span>
            <span class="value">{{ user.email }}</span>
          </div>
          <div class="info-item" *ngIf="user.phone">
            <span class="label">Phone:</span>
            <span class="value">{{ user.phone }}</span>
          </div>
          <div class="info-item" *ngIf="user.location">
            <span class="label">Location:</span>
            <span class="value">{{ user.location }}</span>
          </div>
        </div>
        
        <div class="info-section" *ngIf="user.bio">
          <h3>About</h3>
          <p class="bio">{{ user.bio }}</p>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .user-profile-card {
      max-width: 500px;
      margin: 20px auto;
      border: 1px solid #e0e0e0;
      border-radius: 10px;
      overflow: hidden;
      box-shadow: 0 4px 8px rgba(0,0,0,0.1);
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }
    
    .profile-header {
      background: linear-gradient(135deg, #6a11cb 0%, #2575fc 100%);
      color: white;
      padding: 30px 20px;
      text-align: center;
    }
    
    .profile-avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      border: 3px solid white;
      object-fit: cover;
    }
    
    .user-basic-info {
      margin-top: 15px;
    }
    
    .user-name {
      margin: 10px 0 5px 0;
      font-size: 1.5em;
    }
    
    .user-job-title {
      margin: 5px 0;
      font-weight: normal;
      opacity: 0.9;
    }
    
    .user-department {
      margin: 0;
      font-style: italic;
      opacity: 0.8;
    }
    
    .profile-body {
      padding: 20px;
      background-color: white;
    }
    
    .info-section {
      margin-bottom: 20px;
    }
    
    .info-section h3 {
      border-bottom: 1px solid #eee;
      padding-bottom: 5px;
      margin-top: 0;
      color: #333;
    }
    
    .info-item {
      display: flex;
      margin: 10px 0;
    }
    
    .label {
      font-weight: bold;
      width: 100px;
      color: #555;
    }
    
    .value {
      flex: 1;
      color: #333;
    }
    
    .bio {
      line-height: 1.6;
      color: #444;
    }
  `]
})
export class UserProfileDisplayComponent {
  @Input() user!: UserProfile;
  
  constructor() {
    // Initialize with default values if needed
    this.user = this.user || {
      id: 0,
      firstName: 'Unknown',
      lastName: '',
      email: 'No email provided',
      phone: ''
    };
  }
}