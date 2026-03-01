<%@ Page Language="C#" MasterPageFile="~/client/client.master" AutoEventWireup="true" CodeFile="material.aspx.cs" Inherits="client_material" Title="Material Upload" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <h2 class="page-header">Upload Material for Courses</h2>

    <!-- CSS for this page -->
    <style>
        /* Basic page styling */
        .page-header {
            font-size: 24px;
            margin-bottom: 20px;
            text-align: center;
            color: #4CAF50;
        }

        /* Form container background color */
        .form-container {
            background-color: #F4C2C2; /* Set the background color to baby pink */
            padding: 20px;
            /* Removed border-radius and box-shadow for CSS2 */
            margin: 20px auto;
            max-width: 600px;
            border: 1px solid #ddd; /* Added border to simulate a border effect */
        }

        /* Form Group */
        .form-group {
            margin-bottom: 15px;
        }

        /* Label styling */
        .form-label {
            font-size: 16px;
            font-weight: bold;
        }

        /* Dropdown styling */
        .form-select {
            padding: 10px;
            font-size: 16px;
            width: 100%;
            max-width: 250px;
            border: 1px solid #ddd;
        }

        /* File upload styling */
        .form-file {
            padding: 8px;
            font-size: 16px;
            border: 1px solid #ddd;
        }

        /* Button styling (purple) */
        .btn {
            padding: 10px 20px;
            font-size: 16px;
            background-color: #800080; /* Purple color */
            color: white;
            border: none;
            /* Removed border-radius for CSS2 */
            cursor: pointer;
        }

        .btn:hover {
            background-color: #6A006A; /* Darker purple on hover */
        }

        /* Status label (for success/failure) */
        .status-label {
            font-size: 16px;
            text-align: center;
            margin-top: 10px;
        }

        .status-label.Red {
            color: red;
        }

        .status-label.Green {
            color: green;
        }

        /* Link for the uploaded file */
        .status-link {
            color: #1E90FF;
            text-decoration: underline;
            font-size: 16px;
            text-align: center;
        }
    </style>

    <!-- Form Container with aqua background -->
    <div class="form-container">

        <!-- Dropdown to select course (BBA, BCom, BCA) -->
        <div class="form-group">
            <label for="courseDropdown" class="form-label">Select Course:</label>
            <asp:DropDownList ID="courseDropdown" runat="server" CssClass="form-select">
                <asp:ListItem Text="Select Course" Value="" />
                <asp:ListItem Text="BBA" Value="BBA" />
                <asp:ListItem Text="BCom" Value="BCom" />
                <asp:ListItem Text="BCA" Value="BCA" />
            </asp:DropDownList>
        </div>

        <!-- File Upload Control -->
        <div class="form-group">
            <label for="fileUpload" class="form-label">Select File:</label>
            <asp:FileUpload ID="fileUpload" runat="server" CssClass="form-file" />
        </div>

        <!-- Button to trigger file upload -->
        <div class="form-group">
            <asp:Button ID="uploadButton" runat="server" Text="Upload File" OnClick="UploadButton_Click" CssClass="btn" />
        </div>

        <!-- Label to display success/failure message -->
        <div class="form-group">
            <asp:Label ID="statusLabel" runat="server" Text="" ForeColor="Red" CssClass="status-label Red"></asp:Label>
        </div>

        <!-- Label to display the uploaded file's name -->
        <div class="form-group">
            <asp:Label ID="uploadedFileLabel" runat="server" Text="" ForeColor="Green" Visible="False" CssClass="status-label Green"></asp:Label>
        </div>

        <!-- HyperLink to display the uploaded file -->
        <div class="form-group">
            <asp:HyperLink ID="fileLink" runat="server" Text="" Visible="False" CssClass="status-link" Target="_blank"></asp:HyperLink>
        </div>

    </div> <!-- End form-container -->

</asp:Content>
