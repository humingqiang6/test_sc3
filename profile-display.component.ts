import { Component, Input } from '@angular/core';

interface UserProfile {
  id: number;
  firstName: string;
  lastName: string;
  email: string;
  username: string;
  phone: string;
  bio?: string;
  avatar?: string;
  location?: string;
  website?: string;
  joinDate?: string;
  isActive: boolean;
}

@Component({
  selector: 'app-profile-display',
  template: `
    <div class="profile-container" *ngIf="profile">
      <div class="profile-card">
        <div class="profile-header">
          <div class="avatar-section">
            <img [src]="profile.avatar || defaultAvatar" 
                 [alt]="profile.firstName + ' ' + profile.lastName" 
                 class="avatar" 
                 onError="this.src='assets/default-avatar.png'">
          </div>
          <div class="user-info">
            <h1>{{ profile.firstName }} {{ profile.lastName }}</h1>
            <p class="username">@{{ profile.username }}</p>
            <p class="email">{{ profile.email }}</p>
            <div class="status" [class.active]="profile.isActive">
              <span class="status-dot"></span>
              <span>{{ profile.isActive ? 'Active' : 'Inactive' }}</span>
            </div>
          </div>
        </div>

        <div class="profile-body">
          <div class="bio-section" *ngIf="profile.bio">
            <h3>About</h3>
            <p>{{ profile.bio }}</p>
          </div>

          <div class="contact-info">
            <h3>Contact Information</h3>
            <div class="info-item">
              <span class="label">Phone:</span>
              <span class="value">{{ profile.phone }}</span>
            </div>
            <div class="info-item" *ngIf="profile.website">
              <span class="label">Website:</span>
              <span class="value">{{ profile.website }}</span>
            </div>
            <div class="info-item" *ngIf="profile.location">
              <span class="label">Location:</span>
              <span class="value">{{ profile.location }}</span>
            </div>
            <div class="info-item" *ngIf="profile.joinDate">
              <span class="label">Member since:</span>
              <span class="value">{{ profile.joinDate }}</span>
            </div>
          </div>
        </div>
      </div>
    </div>

    <div *ngIf="!profile" class="no-profile">
      <p>No profile data available</p>
    </div>
  `,
  styles: [`
    .profile-container {
      max-width: 600px;
      margin: 20px auto;
      padding: 20px;
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }

    .profile-card {
      background: white;
      border-radius: 12px;
      box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
      overflow: hidden;
    }

    .profile-header {
      display: flex;
      padding: 30px;
      background: linear-gradient(135deg, #6a11cb 0%, #2575fc 100%);
      color: white;
    }

    .avatar-section {
      margin-right: 20px;
    }

    .avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      object-fit: cover;
      border: 3px solid white;
    }

    .user-info h1 {
      margin: 0 0 5px 0;
      font-size: 24px;
    }

    .username {
      font-size: 16px;
      opacity: 0.9;
      margin: 0 0 5px 0;
    }

    .email {
      margin: 0 0 10px 0;
      font-size: 14px;
      opacity: 0.8;
    }

    .status {
      display: flex;
      align-items: center;
      font-size: 14px;
    }

    .status-dot {
      display: inline-block;
      width: 8px;
      height: 8px;
      border-radius: 50%;
      background: #ccc;
      margin-right: 8px;
    }

    .status.active .status-dot {
      background: #4caf50;
    }

    .profile-body {
      padding: 30px;
    }

    h3 {
      margin: 0 0 15px 0;
      color: #333;
      font-size: 18px;
      border-bottom: 1px solid #eee;
      padding-bottom: 8px;
    }

    .bio-section p {
      line-height: 1.6;
      color: #555;
      margin: 0 0 20px 0;
    }

    .contact-info .info-item {
      display: flex;
      margin-bottom: 12px;
    }

    .label {
      font-weight: 600;
      color: #333;
      width: 120px;
      flex-shrink: 0;
    }

    .value {
      color: #666;
      flex-grow: 1;
    }

    .no-profile {
      text-align: center;
      padding: 40px;
      color: #777;
      font-size: 16px;
    }
  `]
})
export class ProfileDisplayComponent {
  @Input() profile: UserProfile | null = null;
  
  defaultAvatar = 'assets/default-avatar.png';
}