<%@ Page Language="C#" MasterPageFile="~/Admin/admin.master" AutoEventWireup="true" CodeFile="AddStudent.aspx.cs" Inherits="Admin_AddStudent" Title="Add Student" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        /* Custom Styles */
        .form-group {
            margin-bottom: 15px;
        }
        
        .form-group label {
            font-weight: bold;
        }
        
        .form-group input, .form-group textarea {
            width: 100%;
            padding: 8px;
            margin-top: 5px;
        }
        
        .submit-btn {
            padding: 10px 20px;
            background-color: #800080; /* Purple */
            color: white;
            border: none;
            -webkit-border-radius: 5px; /* For older WebKit browsers */
            border-radius: 5px; /* For modern browsers */
            font-size: 16px;
            cursor: pointer;
        }

        .submit-btn:hover {
            background-color: #6a006a; /* Darker purple */
        }

        .error-message {
            color: red;
            font-weight: bold;
            padding: 10px;
            background-color: #f8d7da;
            border: 1px solid #f5c6cb;
            margin-bottom: 20px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <h2>Add Student</h2>

    <!-- Error/Success Message -->
    <asp:Label ID="lblMessage" runat="server" CssClass="error-message" Visible="false"></asp:Label>

    <!-- Form fields for adding a student -->
    <div class="form-group">
        <label for="txtName">Student Name</label>
        <asp:TextBox ID="txtName" runat="server" />
    </div>

    <div class="form-group">
        <label for="txtEmail">Email</label>
        <asp:TextBox ID="txtEmail" runat="server" />
    </div>

    <div class="form-group">
        <label for="txtMobileNo">Mobile Number</label>
        <asp:TextBox ID="txtMobileNo" runat="server" />
    </div>

    <div class="form-group">
        <label for="txtAddress">Address</label>
        <asp:TextBox ID="txtAddress" runat="server" TextMode="MultiLine" />
    </div>

    <div class="form-group">
        <label for="ddlField">Field</label>
        <asp:DropDownList ID="ddlField" runat="server">
            <asp:ListItem Text="BCA" Value="BCA" />
            <asp:ListItem Text="BCom" Value="BCom" />
            <asp:ListItem Text="BA" Value="BA" />
            <asp:ListItem Text="BBA" Value="BBA" />
        </asp:DropDownList>
    </div>

    <div class="form-group">
        <label for="txtEnrollmentNo">Enrollment Number</label>
        <asp:TextBox ID="txtEnrollmentNo" runat="server" />
    </div>

    <div class="form-group">
        <asp:Button ID="btnAddStudent" runat="server" Text="Add Student" OnClick="btnAddStudent_Click" CssClass="submit-btn" />
    </div>
</asp:Content>
