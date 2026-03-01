<%@ Page Language="C#" MasterPageFile="~/Admin/admin.master" AutoEventWireup="true" CodeFile="BBA.aspx.cs" Inherits="Admin_BBA" Title="Manage BBA Courses" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style>
        /* General Styling */
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            margin: 0;
            padding: 0;
        }

        h2 {
            font-size: 24px;
            color: #6a1b9a;
            border-bottom: 2px solid #6a1b9a;
            padding-bottom: 10px;
            display: flex;
            align-items: center;
        }

        h2::before {
            content: "\1F4DA ";
            font-size: 30px;
            margin-right: 10px;
        }

        input[type="text"], select {
            width: 100%;
            padding: 8px;
            margin: 8px 0;
            border: 1px solid #ccc;
            border-radius: 4px;
        }

        input:focus, select:focus {
            border-color: #6a1b9a;
            outline: none;
        }

        .btn {
            background-color: #6a1b9a;
            color: white;
            border: none;
            padding: 10px 20px;
            font-size: 16px;
            cursor: pointer;
            border-radius: 4px;
            margin-top: 10px;
        }

        .btn:hover {
            background-color: #9c4dcc;
        }

        .table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
            background-color: #fff;
        }

        .table th, .table td {
            padding: 12px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }

        .table th {
            background-color: #6a1b9a;
            color: white;
            text-align: center;
        }

        .table tr:nth-child(even) {
            background-color: #f9f9f9;
        }

        .table tr:hover {
            background-color: #f1f1f1;
        }

        .error-message {
            color: red;
            font-weight: bold;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <h2>Manage BBA Courses</h2>
    
    <asp:Label ID="lblErrorMessage" runat="server" ForeColor="Red" Visible="False" CssClass="error-message"></asp:Label>
    <br />

    <asp:TextBox ID="txtCourseName" runat="server" placeholder="Course Name"></asp:TextBox>
    <asp:RequiredFieldValidator ID="rfvCourseName" runat="server" ControlToValidate="txtCourseName"
        ErrorMessage="Course Name is required" ForeColor="Red" Display="Dynamic" CssClass="error-message" />
    <br />

    <asp:DropDownList ID="ddlSemester" runat="server">
        <asp:ListItem Text="Select Semester" Value="" />
        <asp:ListItem Text="Semester 1" Value="1" />
        <asp:ListItem Text="Semester 2" Value="2" />
        <asp:ListItem Text="Semester 3" Value="3" />
        <asp:ListItem Text="Semester 4" Value="4" />
        <asp:ListItem Text="Semester 5" Value="5" />
        <asp:ListItem Text="Semester 6" Value="6" />
    </asp:DropDownList>
    <asp:RequiredFieldValidator ID="rfvSemester" runat="server" ControlToValidate="ddlSemester"
        InitialValue="" ErrorMessage="Please select a semester" ForeColor="Red" Display="Dynamic" CssClass="error-message" />
    <br />

    <asp:TextBox ID="txtSubjectName" runat="server" placeholder="Subject Name"></asp:TextBox>
    <asp:RequiredFieldValidator ID="rfvSubjectName" runat="server" ControlToValidate="txtSubjectName"
        ErrorMessage="Subject Name is required" ForeColor="Red" Display="Dynamic" CssClass="error-message" />
    <br />

    <asp:Button ID="btnAddCourse" runat="server" Text="Add Course" OnClick="btnAddCourse_Click" CssClass="btn" />
    <br /><br />

    <asp:GridView ID="GridViewCourses" runat="server" AutoGenerateColumns="False" DataKeyNames="CourseID"
        OnRowEditing="GridViewCourses_RowEditing" OnRowUpdating="GridViewCourses_RowUpdating"
        OnRowDeleting="GridViewCourses_RowDeleting" CssClass="table">
        <Columns>
            <asp:BoundField DataField="CourseID" HeaderText="Course ID" ReadOnly="True" />
            <asp:BoundField DataField="CourseName" HeaderText="Course Name" />
            <asp:BoundField DataField="Semester" HeaderText="Semester" />
            <asp:BoundField DataField="SubjectName" HeaderText="Subject Name" />
            <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" />
        </Columns>
    </asp:GridView>
</asp:Content>