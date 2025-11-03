import { Component, Input } from '@angular/core';

interface UserInfo {
  id: number;
  fullName: string;
  email: string;
  username: string;
  phone: string;
  avatarUrl?: string;
  role: string;
  department?: string;
  manager?: string;
  skills?: string[];
  lastLogin?: string;
}

@Component({
  selector: 'app-user-info-card',
  template: `
    <div class="user-info-card" *ngIf="userInfo">
      <div class="card-header">
        <div class="avatar-container">
          <img [src]="userInfo.avatarUrl || defaultAvatar" 
               [alt]="userInfo.fullName" 
               class="avatar">
        </div>
        <div class="header-info">
          <h2>{{ userInfo.fullName }}</h2>
          <p class="username">@{{ userInfo.username }}</p>
        </div>
      </div>
      
      <div class="card-body">
        <div class="info-section">
          <h3>Contact Information</h3>
          <div class="info-item">
            <label>Email:</label>
            <span>{{ userInfo.email }}</span>
          </div>
          <div class="info-item">
            <label>Phone:</label>
            <span>{{ userInfo.phone }}</span>
          </div>
        </div>
        
        <div class="info-section" *ngIf="userInfo.role || userInfo.department">
          <h3>Work Details</h3>
          <div class="info-item" *ngIf="userInfo.role">
            <label>Role:</label>
            <span>{{ userInfo.role }}</span>
          </div>
          <div class="info-item" *ngIf="userInfo.department">
            <label>Department:</label>
            <span>{{ userInfo.department }}</span>
          </div>
          <div class="info-item" *ngIf="userInfo.manager">
            <label>Manager:</label>
            <span>{{ userInfo.manager }}</span>
          </div>
        </div>
        
        <div class="info-section" *ngIf="userInfo.skills && userInfo.skills.length > 0">
          <h3>Skills</h3>
          <div class="skills-container">
            <span class="skill-tag" *ngFor="let skill of userInfo.skills">{{ skill }}</span>
          </div>
        </div>
        
        <div class="info-section" *ngIf="userInfo.lastLogin">
          <h3>Activity</h3>
          <div class="info-item">
            <label>Last Login:</label>
            <span>{{ userInfo.lastLogin }}</span>
          </div>
        </div>
      </div>
    </div>
    
    <div *ngIf="!userInfo" class="no-data">
      <p>No user information available</p>
    </div>
  `,
  styles: [`
    .user-info-card {
      max-width: 500px;
      margin: 20px auto;
      border: 1px solid #e0e0e0;
      border-radius: 8px;
      overflow: hidden;
      box-shadow: 0 2px 10px rgba(0,0,0,0.1);
      font-family: 'Roboto', Arial, sans-serif;
    }
    
    .card-header {
      background: linear-gradient(to right, #3498db, #2c3e50);
      color: white;
      padding: 25px;
      display: flex;
      align-items: center;
    }
    
    .avatar-container {
      margin-right: 20px;
    }
    
    .avatar {
      width: 70px;
      height: 70px;
      border-radius: 50%;
      object-fit: cover;
      border: 2px solid white;
    }
    
    .header-info h2 {
      margin: 0 0 5px 0;
      font-size: 22px;
    }
    
    .username {
      margin: 0;
      font-size: 16px;
      opacity: 0.9;
    }
    
    .card-body {
      padding: 25px;
      background-color: white;
    }
    
    .info-section {
      margin-bottom: 25px;
    }
    
    .info-section h3 {
      margin: 0 0 15px 0;
      padding-bottom: 8px;
      border-bottom: 1px solid #eee;
      color: #333;
      font-size: 18px;
    }
    
    .info-item {
      display: flex;
      margin-bottom: 12px;
      padding: 5px 0;
    }
    
    .info-item label {
      font-weight: 600;
      color: #555;
      width: 100px;
      flex-shrink: 0;
    }
    
    .info-item span {
      color: #666;
      flex-grow: 1;
    }
    
    .skills-container {
      display: flex;
      flex-wrap: wrap;
      gap: 8px;
    }
    
    .skill-tag {
      background-color: #e3f2fd;
      color: #1976d2;
      padding: 4px 10px;
      border-radius: 16px;
      font-size: 13px;
    }
    
    .no-data {
      text-align: center;
      padding: 40px;
      color: #777;
    }
  `]
})
export class UserInfoCardComponent {
  @Input() userInfo: UserInfo | null = null;
  
  defaultAvatar = 'assets/default-avatar.jpg';
}