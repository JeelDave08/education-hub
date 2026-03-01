<%@ Page Language="C#" MasterPageFile="~/Admin/admin.master" AutoEventWireup="true" CodeFile="BCOM.aspx.cs" Inherits="Admin_BCOM" Title="Manage BCOM Courses" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style>
        /* General Body Styling */
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            margin: 0;
            padding: 0;
        }

        /* Heading Styling with Symbols */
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

        /* Form Fields Styling */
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

        /* Button Styling */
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

        /* GridView/Table Styling */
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

        /* Error Message Styling */
        .error-message {
            color: red;
            font-weight: bold;
        }

        /* GridView Button Styling */
        .btn-edit, .btn-delete {
            background-color: #6a1b9a;
            color: white;
            padding: 6px 12px;
            border-radius: 4px;
            cursor: pointer;
        }

        .btn-edit:hover, .btn-delete:hover {
            background-color: #9c4dcc;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <h2>Manage BCOM Courses</h2>

    <!-- Error message label to display errors -->
    <asp:Label ID="lblErrorMessage" runat="server" ForeColor="Red" Visible="False" CssClass="error-message"></asp:Label>

    <br />

    <!-- Course Name TextBox -->
    <asp:TextBox ID="txtCourseName" runat="server" placeholder="Course Name"></asp:TextBox>
    <br />

    <!-- Semester DropDownList -->
    <asp:DropDownList ID="ddlSemester" runat="server">
        <asp:ListItem Text="Select Semester" Value="" />
        <asp:ListItem Text="Semester 1" Value="1" />
        <asp:ListItem Text="Semester 2" Value="2" />
        <asp:ListItem Text="Semester 3" Value="3" />
        <asp:ListItem Text="Semester 4" Value="4" />
        <asp:ListItem Text="Semester 5" Value="5" />
        <asp:ListItem Text="Semester 6" Value="6" />
    </asp:DropDownList>
    <br />

    <!-- Subject Name TextBox -->
    <asp:TextBox ID="txtSubjectName" runat="server" placeholder="Subject Name"></asp:TextBox>
    <br />

    <!-- Add Course Button -->
    <asp:Button ID="btnAddCourse" runat="server" Text="Add Course" OnClick="btnAddCourse_Click" CssClass="btn" />

    <br /><br />

    <!-- GridView to display courses -->
    <asp:GridView ID="GridViewCourses" runat="server" AutoGenerateColumns="False" DataKeyNames="CourseID"
                  OnRowEditing="GridViewCourses_RowEditing" OnRowUpdating="GridViewCourses_RowUpdating"
                  OnRowDeleting="GridViewCourses_RowDeleting" CssClass="table">
        <Columns>
            <asp:BoundField DataField="CourseID" HeaderText="CourseID" SortExpression="CourseID" />
            <asp:TemplateField HeaderText="Course Name">
                <ItemTemplate>
                    <asp:Label ID="lblCourseName" runat="server" Text='<%# Eval("CourseName") %>'></asp:Label>
                </ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="txtCourseNameEdit" runat="server" Text='<%# Eval("CourseName") %>'></asp:TextBox>
                </EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Semester">
                <ItemTemplate>
                    <asp:Label ID="lblSemester" runat="server" Text='<%# Eval("Semester") %>'></asp:Label>
                </ItemTemplate>
                <EditItemTemplate>
                    <asp:DropDownList ID="ddlSemesterEdit" runat="server">
                        <asp:ListItem Text="Semester 1" Value="1" />
                        <asp:ListItem Text="Semester 2" Value="2" />
                        <asp:ListItem Text="Semester 3" Value="3" />
                        <asp:ListItem Text="Semester 4" Value="4" />
                        <asp:ListItem Text="Semester 5" Value="5" />
                        <asp:ListItem Text="Semester 6" Value="6" />
                    </asp:DropDownList>
                </EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Subject Name">
                <ItemTemplate>
                    <asp:Label ID="lblSubjectName" runat="server" Text='<%# Eval("SubjectName") %>'></asp:Label>
                </ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="txtSubjectNameEdit" runat="server" Text='<%# Eval("SubjectName") %>'></asp:TextBox>
                </EditItemTemplate>
            </asp:TemplateField>
            <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" />
        </Columns>
    </asp:GridView>
</asp:Content>
