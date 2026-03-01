<%@ Page Language="C#" MasterPageFile="~/client/client.master" AutoEventWireup="true" CodeFile="dashboard.aspx.cs" Inherits="client_dashboard" Title="Dashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <!-- Dashboard Cards Section -->
    <div class="card-container">
        <!-- Faculty Card -->
        <div class="card">
            <a href="faculty.aspx">
                <div class="card-content">
                    <h3>
                        <span class="card-icon"><i class="fas fa-chalkboard-teacher"></i></span> Faculty
                    </h3>
                    <p>Manage faculty details and assignments.</p>
                </div>
            </a>
        </div>

        <!-- Facility Card -->
        <div class="card">
            <a href="facility.aspx">
                <div class="card-content">
                    <h3>
                        <span class="card-icon">🏢</span> Facility
                    </h3>
                    <p>Manage facility details and assignments.</p>
                </div>
            </a>
        </div>
        
        <!-- Feedback Card -->
        <div class="card">
            <a href="feedback.aspx">
                <div class="card-content">
                    <h3>
                        <span class="card-icon">💬</span> Feedback
                    </h3>
                    <p>View and manage feedback from students and faculty.</p>
                </div>
            </a>
        </div>
        
        <!-- Search Card -->
        <div class="card">
            <a href="search.aspx">
                <div class="card-content">
                    <h3>
                        <span class="card-icon">🔍</span> Search
                    </h3>
                    <p>Search through all the available records.</p>
                </div>
            </a>
        </div>
        
        <!-- Canteen Card -->
        <div class="card">
            <a href="canteen.aspx">
                <div class="card-content">
                    <h3>
                        <span class="card-icon">🍔</span> Canteen
                    </h3>
                    <p>Manage canteen details and food orders.</p>
                </div>
            </a>
        </div>

        <!-- Syllabus Card -->
        <div class="card">
            <a href="syllabus.aspx">
                <div class="card-content">
                    <h3>
                        <span class="card-icon">📖</span> Syllabus
                    </h3>
                    <p>Manage syllabus and course details for students.</p>
                </div>
            </a>
        </div>
    </div>

    <!-- Add Custom CSS for Cards -->
    <style>
        /* Container for cards */
        .card-container {
            display: flex;
            justify-content: space-around;
            gap: 20px;
            margin-top: 20px;
        }

        /* Card Style */
        .card {
            width: 22%;
            border-radius: 8px;
            overflow: hidden;
            background-color: #f8c8d2; /* Baby Pink color */
            box-shadow: 0px 4px 8px rgba(0, 0, 0, 0.1);
            cursor: pointer;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .card:hover {
            transform: scale(1.05);
            box-shadow: 0px 6px 12px rgba(0, 0, 0, 0.2);
        }

        /* Card Content */
        .card-content {
            padding: 20px;
            text-align: center;
        }

        .card-content h3 {
            font-size: 24px;
            margin-bottom: 10px;
            color: #333;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }

        .card-content p {
            font-size: 16px;
            color: #555;
        }

        /* Link inside card */
        .card a {
            text-decoration: none;
            color: inherit;
        }

        /* Icon in Card Header */
        .card-icon {
            font-size: 32px;
            transition: transform 0.3s ease;
        }

        /* Hover Effect for Icon */
        .card:hover .card-icon {
            transform: rotate(360deg); /* Animation effect on hover */
        }
    </style>
</asp:Content>
