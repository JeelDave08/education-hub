<%@ Page Language="C#" MasterPageFile="~/Admin/admin.master" AutoEventWireup="true" CodeFile="material.aspx.cs" Inherits="Admin_material" Title="Material Page" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <!-- You can add any specific styles or scripts here -->
    <style type="text/css">
        /* General styling for content */
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f9;
            margin: 0;
            padding: 0;
        }

        .content {
            padding: 20px;
        }

        h2 {
            color: #333;
            text-align: left;
            margin-bottom: 20px;
        }

        /* Course buttons container - Align cards to the left with some margin */
        .courses {
            display: flex;
            flex-wrap: wrap;
            justify-content: flex-start; /* Align cards to the left */
            gap: 20px;
            margin-top: 20px; /* Space above the cards */
            margin-left: 2px; /* Space from the left edge (between sidebar and cards) */
        }

        .course-row {
            display: flex;
            gap: 20px;
            margin-bottom: 20px;
        }

        /* Card Styling */
        .course-card {
            background-color: #fff; /* White Background for all cards */
            color: #003366; /* Dark Blue text for contrast */
            border-radius: 10px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
            padding: 20px;
            width: 200px;
            text-align: center;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .course-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 4px 16px rgba(0, 0, 0, 0.2);
        }

        /* Button Styling */
        .course-btn {
            width: 100%;
            padding: 10px;
            background-color: #003366; /* Dark Blue Color for button */
            color: white;
            font-size: 16px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            margin-bottom: 10px;
        }

        .course-btn:hover {
            background-color: #001f33; /* Darker blue when hovering */
        }

        /* Content Styling */
        .course-content {
            margin-top: 30px;
            background-color: #fff;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
        }

        /* Table layout for displaying materials */
        .course-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        .course-table th, .course-table td {
            padding: 10px;
            text-align: center;
            border: 1px solid #ddd;
        }

        .course-table th {
            background-color: #003366; /* Dark Blue */
            color: white;
        }

        .course-table td {
            background-color: #f9f9f9;
        }

        .course-table tr:hover {
            background-color: #f1f1f1;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <!-- Page Content -->

    <div class="content">
        <h2>Material Section</h2>
        <p>Welcome to the Material section. Please choose a course to explore:</p>

        <!-- Course Selection Buttons -->
        <div class="courses">
            <div class="course-row">
                <!-- BBA Course Card -->
                <div class="course-card">
                    <h3>BBA</h3>
                    <asp:Button ID="btnBBA" runat="server" Text="Explore Materials" OnClick="btnBBA_Click" CssClass="course-btn" />
                    <p>Explore materials for the BBA course.</p>
                </div>

                <!-- BA Course Card -->
                <div class="course-card">
                    <h3>BA</h3>
                    <asp:Button ID="btnBA" runat="server" Text="Explore Materials" OnClick="btnBA_Click" CssClass="course-btn" />
                    <p>Explore materials for the BA course.</p>
                </div>
            </div>
            <div class="course-row">
                <!-- BCOM Course Card -->
                <div class="course-card">
                    <h3>BCOM</h3>
                    <asp:Button ID="btnBCOM" runat="server" Text="Explore Materials" OnClick="btnBCOM_Click" CssClass="course-btn" />
                    <p>Explore materials for the BCOM course.</p>
                </div>

                <!-- BCA Course Card -->
                <div class="course-card">
                    <h3>BCA</h3>
                    <asp:Button ID="btnBCA" runat="server" Text="Explore Materials" OnClick="btnBCA_Click" CssClass="course-btn" />
                    <p>Explore materials for the BCA course.</p>
                </div>
            </div>
        </div>

        <!-- Content Area to Show Course Materials -->
        <div class="course-content">
            <asp:Literal ID="litCourseContent" runat="server" Text=""></asp:Literal>
        </div>
    </div>
</asp:Content>
