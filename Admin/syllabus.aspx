<%@ Page Language="C#" MasterPageFile="~/Admin/admin.master" AutoEventWireup="true" CodeFile="syllabus.aspx.cs" Inherits="Admin_syllabus" Title="Syllabus Upload" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <h2 class="page-header">Upload Syllabus for Courses</h2>

    <style>
        .page-header {
            font-size: 24px;
            margin-bottom: 20px;
            text-align: center;
            color: #4CAF50;
        }
        .form-container {
            background-color: #F4C2C2;
            padding: 20px;
            margin: 20px auto;
            max-width: 600px;
            border: 1px solid #ddd;
        }
        .form-group {
            margin-bottom: 15px;
        }
        .form-label {
            font-size: 16px;
            font-weight: bold;
        }
        .form-select {
            padding: 10px;
            font-size: 16px;
            width: 100%;
            max-width: 250px;
            border: 1px solid #ddd;
        }
        .form-file {
            padding: 8px;
            font-size: 16px;
            border: 1px solid #ddd;
        }
        .btn {
            padding: 10px 20px;
            font-size: 16px;
            background-color: #800080;
            color: white;
            border: none;
            cursor: pointer;
        }
        .btn:hover {
            background-color: #6A006A;
        }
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
        .status-link {
            color: #1E90FF;
            text-decoration: underline;
            font-size: 16px;
            text-align: center;
        }
    </style>

    <div class="form-container">
        <div class="form-group">
            <label for="courseDropdown" class="form-label">Select Course:</label>
            <asp:DropDownList ID="courseDropdown" runat="server" CssClass="form-select" 
                AutoPostBack="true" OnSelectedIndexChanged="courseDropdown_SelectedIndexChanged">
                <asp:ListItem Text="Select Course" Value="" />
                <asp:ListItem Text="BBA" Value="BBA" />
                <asp:ListItem Text="BCom" Value="BCom" />
                <asp:ListItem Text="BCA" Value="BCA" />
            </asp:DropDownList>
        </div>

        <div class="form-group">
            <label for="fileUpload" class="form-label">Select File:</label>
            <asp:FileUpload ID="fileUpload" runat="server" CssClass="form-file" />
        </div>

        <div class="form-group">
            <asp:Button ID="uploadButton" runat="server" Text="Upload File" OnClick="UploadButton_Click" CssClass="btn" />
        </div>

        <div class="form-group">
            <asp:Label ID="statusLabel" runat="server" Text="" ForeColor="Red" CssClass="status-label Red"></asp:Label>
        </div>

        <div class="form-group">
            <asp:Label ID="uploadedFileLabel" runat="server" Text="" ForeColor="Green" Visible="False" CssClass="status-label Green"></asp:Label>
        </div>

        <div class="form-group">
            <asp:HyperLink ID="fileLink" runat="server" Text="" Visible="False" CssClass="status-link" Target="_blank"></asp:HyperLink>
        </div>
    </div>
</asp:Content>
