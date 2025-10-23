import { Component, Input } from '@angular/core';

interface UserProfile {
  id: number;
  name: string;
  email: string;
  username: string;
  phone: string;
  website: string;
  address?: {
    street: string;
    suite: string;
    city: string;
    zipcode: string;
  };
  company?: {
    name: string;
    catchPhrase: string;
    bs: string;
  };
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile">
      <h2>User Profile</h2>
      <div *ngIf="user" class="profile-container">
        <div class="profile-header">
          <h3>{{ user.name }}</h3>
          <p class="username">@{{ user.username }}</p>
        </div>
        
        <div class="profile-details">
          <div class="detail-item">
            <strong>Name:</strong> {{ user.name }}
          </div>
          <div class="detail-item">
            <strong>Email:</strong> <a href="mailto:{{ user.email }}">{{ user.email }}</a>
          </div>
          <div class="detail-item">
            <strong>Username:</strong> {{ user.username }}
          </div>
          <div class="detail-item">
            <strong>Phone:</strong> <a href="tel:{{ user.phone }}">{{ user.phone }}</a>
          </div>
          <div class="detail-item">
            <strong>Website:</strong> <a href="http://{{ user.website }}" target="_blank">{{ user.website }}</a>
          </div>
          
          <div *ngIf="user.address" class="address-section">
            <h4>Address</h4>
            <div class="detail-item">
              <strong>Street:</strong> {{ user.address.street }}
            </div>
            <div class="detail-item">
              <strong>Suite:</strong> {{ user.address.suite }}
            </div>
            <div class="detail-item">
              <strong>City:</strong> {{ user.address.city }}
            </div>
            <div class="detail-item">
              <strong>Zipcode:</strong> {{ user.address.zipcode }}
            </div>
          </div>
          
          <div *ngIf="user.company" class="company-section">
            <h4>Company</h4>
            <div class="detail-item">
              <strong>Name:</strong> {{ user.company.name }}
            </div>
            <div class="detail-item">
              <strong>Catch Phrase:</strong> {{ user.company.catchPhrase }}
            </div>
            <div class="detail-item">
              <strong>BS:</strong> {{ user.company.bs }}
            </div>
          </div>
        </div>
      </div>
      
      <div *ngIf="!user" class="no-user">
        <p>No user data available</p>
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
    
    .profile-container {
      background-color: #f9f9f9;
      padding: 15px;
      border-radius: 6px;
    }
    
    .profile-header h3 {
      margin: 0 0 5px 0;
      color: #333;
    }
    
    .username {
      color: #666;
      font-style: italic;
      margin: 0 0 15px 0;
    }
    
    .profile-details {
      display: flex;
      flex-direction: column;
    }
    
    .detail-item {
      padding: 8px 0;
      border-bottom: 1px solid #eee;
    }
    
    .detail-item:last-child {
      border-bottom: none;
    }
    
    .address-section, .company-section {
      margin-top: 15px;
      padding-top: 15px;
      border-top: 1px solid #eee;
    }
    
    .address-section h4, .company-section h4 {
      margin: 0 0 10px 0;
      color: #444;
    }
    
    .no-user {
      text-align: center;
      color: #888;
      font-style: italic;
    }
  `]
})
export class UserProfileComponent {
  @Input() user: UserProfile | null = null;
}