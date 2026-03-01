<%@ Page Language="C#" MasterPageFile="~/Admin/admin.master" AutoEventWireup="true" CodeFile="BCA.aspx.cs" Inherits="Admin_BCA" Title="BCA Course Management" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style>
        /* Custom styling */
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            margin: 0;
            padding: 0;
        }

        h2 {
            font-size: 24px;
            color: #6a1b9a; /* Purple Color */
            border-bottom: 2px solid #6a1b9a;
            padding-bottom: 10px;
            display: flex;
            align-items: center;
        }

        h2::before {
            content: "📚 "; /* Book emoji */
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

        input[type="text"]:focus, select:focus {
            border-color: #6a1b9a;
            outline: none;
        }

        .btn {
            background-color: #6a1b9a; /* Purple Color */
            color: white;
            border: none;
            padding: 10px 20px;
            font-size: 16px;
            cursor: pointer;
            border-radius: 4px;
            text-align: center;
        }

        .btn:hover {
            background-color: #9c4dcc; /* Lighter Purple */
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
    <h2>BCA Course Management</h2>

    <!-- Add Course Form -->
    <asp:Panel ID="AddCoursePanel" runat="server" DefaultButton="btnAddCourse" CssClass="form-panel">
        <h3>Add New Course</h3>

        <div class="form-group">
            <label for="CourseName">Course Name:</label>
            <asp:TextBox ID="txtCourseName" runat="server" CssClass="form-control" placeholder="Enter Course Name" />
        </div>

        <!-- Semester Dropdown -->
        <div class="form-group">
            <label for="Semester">Semester:</label>
            <asp:DropDownList ID="ddlSemester" runat="server" CssClass="form-control">
                <asp:ListItem Text="Select Semester" Value="" />
                <asp:ListItem Text="Sem1" Value="1" />
                <asp:ListItem Text="Sem2" Value="2" />
                <asp:ListItem Text="Sem3" Value="3" />
                <asp:ListItem Text="Sem4" Value="4" />
                <asp:ListItem Text="Sem5" Value="5" />
                <asp:ListItem Text="Sem6" Value="6" />
            </asp:DropDownList>
        </div>

        <div class="form-group">
            <label for="SubjectName">Subject Name:</label>
            <asp:TextBox ID="txtSubjectName" runat="server" CssClass="form-control" placeholder="Enter Subject Name" />
        </div>

        <div class="form-group">
            <asp:Button ID="btnAddCourse" runat="server" Text="Add Course" CssClass="btn" OnClick="btnAddCourse_Click" />
        </div>

        <!-- Error Message -->
        <asp:Label ID="errorMessage" runat="server" CssClass="error-message" Visible="false" />
    </asp:Panel>

    <!-- GridView to Display Existing Courses -->
    <asp:GridView ID="GridViewBCA" runat="server" AutoGenerateColumns="False"
    OnRowEditing="GridViewBCA_RowEditing"
    OnRowCancelingEdit="GridViewBCA_RowCancelingEdit"
    OnRowUpdating="GridViewBCA_RowUpdating"
    OnRowDeleting="GridViewBCA_RowDeleting"
    DataKeyNames="CourseID" CssClass="table table-bordered">
    <Columns>
        <asp:BoundField DataField="CourseID" HeaderText="Course ID" SortExpression="CourseID" />
        
        <asp:TemplateField HeaderText="Course Name">
            <ItemTemplate>
                <asp:Label ID="lblCourseName" runat="server" Text='<%# Bind("CourseName") %>' />
            </ItemTemplate>
            <EditItemTemplate>
                <asp:TextBox ID="txtCourseName" runat="server" Text='<%# Bind("CourseName") %>' />
            </EditItemTemplate>
        </asp:TemplateField>

        <asp:TemplateField HeaderText="Semester">
            <ItemTemplate>
                <asp:Label ID="lblSemester" runat="server" Text='<%# Bind("Semester") %>' />
            </ItemTemplate>
            <EditItemTemplate>
                <asp:DropDownList ID="ddlSemester" runat="server">
                    <asp:ListItem Text="Select Semester" Value="" />
                    <asp:ListItem Text="Sem1" Value="1" />
                    <asp:ListItem Text="Sem2" Value="2" />
                    <asp:ListItem Text="Sem3" Value="3" />
                    <asp:ListItem Text="Sem4" Value="4" />
                    <asp:ListItem Text="Sem5" Value="5" />
                    <asp:ListItem Text="Sem6" Value="6" />
                </asp:DropDownList>
            </EditItemTemplate>
        </asp:TemplateField>

        <asp:TemplateField HeaderText="Subject Name">
            <ItemTemplate>
                <asp:Label ID="lblSubjectName" runat="server" Text='<%# Bind("SubjectName") %>' />
            </ItemTemplate>
            <EditItemTemplate>
                <asp:TextBox ID="txtSubjectName" runat="server" Text='<%# Bind("SubjectName") %>' />
            </EditItemTemplate>
        </asp:TemplateField>

        <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" />
    </Columns>
</asp:GridView>
</asp:Content>
