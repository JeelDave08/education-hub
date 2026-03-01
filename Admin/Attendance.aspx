<%@ Page Language="C#" MasterPageFile="~/Admin/admin.master" AutoEventWireup="true" CodeFile="Attendance.aspx.cs" Inherits="Admin_Attendance" Title="Attendance" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <style>
        /* General Page Styles */
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            margin: 0;
            padding: 20px;
        }

        /* Attendance Page Container */
        .attendance-container {
            background: white;
            padding: 20px;
            max-width: 600px;
            margin: auto;
            box-shadow: 0px 4px 8px rgba(0, 0, 0, 0.2);
            border-radius: 8px;
            text-align: center;
        }

        /* Headings */
        h2 {
            color: #333;
            margin-bottom: 20px;
        }

        h3 {
            color: #333;
            margin-top: 40px; /* Added extra margin for spacing */
            margin-bottom: 15px;
        }

        /* Form Group */
        .form-group {
            margin-bottom: 15px;
            text-align: left;
        }

        /* Labels */
        label {
            font-weight: bold;
            display: block;
            margin-bottom: 5px;
            color: #555;
        }

        /* Input Fields */
        .input-field, .dropdown {
            width: 100%;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 4px;
            font-size: 14px;
        }

        /* Button */
        .btn-submit {
            width: 100%;
            padding: 10px;
            background: #007bff;
            color: white;
            border: none;
            cursor: pointer;
            border-radius: 4px;
            font-size: 16px;
            transition: 0.3s;
        }

        .btn-submit:hover {
            background: #0056b3;
        }

        /* GridView Styling */
        .grid-table {
            width: 100%;
            margin-top: 30px; /* Increased margin for spacing */
            border-collapse: collapse;
            background: white;
            box-shadow: 0px 4px 8px rgba(0, 0, 0, 0.2);
            border-radius: 8px;
            padding: 10px;
        }

        .grid-table th, .grid-table td {
            padding: 12px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }

        .grid-table th {
            background-color: #007bff;
            color: white;
        }

        .grid-table tr:hover {
            background-color: #f1f1f1;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="attendance-container">
        <h2>Student Attendance</h2>

        <div class="form-group">
            <label for="ddlStudents">Select Student:</label>
            <asp:DropDownList ID="ddlStudents" runat="server" CssClass="dropdown"></asp:DropDownList>
        </div>

        <div class="form-group">
            <label for="txtDate">Attendance Date:</label>
            <asp:TextBox ID="txtDate" runat="server" CssClass="input-field" required></asp:TextBox>
        </div>

        <div class="form-group">
            <label for="ddlStatus">Attendance Status:</label>
            <asp:DropDownList ID="ddlStatus" runat="server" CssClass="dropdown">
                <asp:ListItem Text="Present" Value="Present"></asp:ListItem>
                <asp:ListItem Text="Absent" Value="Absent"></asp:ListItem>
                <asp:ListItem Text="Late" Value="Late"></asp:ListItem>
                <asp:ListItem Text="Excused" Value="Excused"></asp:ListItem>
            </asp:DropDownList>
        </div>

        <asp:Button ID="btnSubmit" runat="server" Text="Submit Attendance" CssClass="btn-submit" OnClick="btnSubmit_Click" />
        <asp:Label ID="lblMessage" runat="server" ForeColor="Green"></asp:Label>

        <h3>Attendance Records</h3>
        <asp:GridView ID="gvAttendance" runat="server" AutoGenerateColumns="True" CssClass="grid-table" />
    </div>

    <script>
        // Fix for old .NET versions that do not support TextMode="Date"
        document.getElementById('<%= txtDate.ClientID %>').setAttribute('type', 'date');
    </script>
</asp:Content>
