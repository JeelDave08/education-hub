<%@ Page Language="C#" MasterPageFile="~/Admin/admin.master" AutoEventWireup="true" CodeFile="student.aspx.cs" Inherits="Admin_student" Title="Student Management" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        /* General Table Styling */
        .table {
            width: 100%;
            margin-bottom: 1rem;
            color: #212529;
            background-color: #fff;
            border-collapse: collapse;
        }

        .table-striped tbody tr:nth-of-type(odd) {
            background-color: #f9f9f9;
        }

        .table th {
            background-color: #6f42c1;
            color: white;
            text-align: center;
        }

        .table td, .table th {
            border: 1px solid #dee2e6;
            padding: 8px;
        }

        .table td {
            text-align: center;
        }

        .table th, .table td {
            vertical-align: middle;
        }

        /* Header and Form Title Styling */
        h2, h3 {
            color: #6f42c1;
            text-align: center;
        }

        /* Form Input and Button Styling */
        .form-control {
            width: 100%;
            padding: 0.5rem;
            margin: 0.5rem 0;
            border: 1px solid #ddd;
            border-radius: 4px;
        }

        .btn {
            padding: 0.5rem 1rem;
            font-size: 1rem;
            border-radius: 4px;
            cursor: pointer;
            margin-top: 10px;
        }

        .btn-primary {
            background-color: #6f42c1;
            color: white;
            border: none;
        }

        .btn-primary:hover {
            background-color: #5a2a99;
        }

        .btn-danger {
            background-color: #dc3545;
            color: white;
            border: none;
        }

        .btn-danger:hover {
            background-color: #c82333;
        }

        /* LinkButton style for Edit and Delete */
        .table .lnkEdit, .table .lnkDelete {
            font-size: 18px;
            color: #007bff;
            text-decoration: none;
            margin-right: 10px;
        }

        .table .lnkEdit:hover {
            color: #0056b3;
        }

        .table .lnkDelete {
            color: #dc3545;
        }

        .table .lnkDelete:hover {
            color: #c82333;
        }

        /* Add New Student Section Styling */
        .add-new-item-section {
            background-color: #f3f3f3;
            padding: 20px;
            margin-top: 20px;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }

        /* Message Label Styling */
        .message {
            font-weight: bold;
            font-size: 16px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <h2>Student Information</h2>

    <asp:GridView ID="GridViewStudents" runat="server" AutoGenerateColumns="False"
                  DataKeyNames="StudentID" CssClass="table table-striped"
                  OnRowEditing="GridViewStudents_RowEditing"
                  OnRowUpdating="GridViewStudents_RowUpdating"
                  OnRowCancelingEdit="GridViewStudents_RowCancelingEdit"
                  OnRowDeleting="GridViewStudents_RowDeleting">
        <Columns>
            <asp:TemplateField HeaderText="Name">
                <ItemTemplate>
                    <asp:Label ID="lblName" runat="server" Text='<%# Bind("Name") %>' />
                </ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="txtName" runat="server" Text='<%# Bind("Name") %>' />
                </EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Email">
                <ItemTemplate>
                    <asp:Label ID="lblEmail" runat="server" Text='<%# Bind("Email") %>' />
                </ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="txtEmail" runat="server" Text='<%# Bind("Email") %>' />
                </EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Mobile No">
                <ItemTemplate>
                    <asp:Label ID="lblMobileNo" runat="server" Text='<%# Bind("MobileNo") %>' />
                </ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="txtMobileNo" runat="server" Text='<%# Bind("MobileNo") %>' />
                </EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Address">
                <ItemTemplate>
                    <asp:Label ID="lblAddress" runat="server" Text='<%# Bind("Address") %>' />
                </ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="txtAddress" runat="server" Text='<%# Bind("Address") %>' />
                </EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Field">
                <ItemTemplate>
                    <asp:Label ID="lblField" runat="server" Text='<%# Bind("Field") %>' />
                </ItemTemplate>
                <EditItemTemplate>
                    <asp:DropDownList ID="ddlField" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlField_SelectedIndexChanged">
                        <asp:ListItem Text="Select Field" Value="" />
                        <asp:ListItem Text="BCA" Value="BCA" />
                        <asp:ListItem Text="BCOM" Value="BCOM" />
                        <asp:ListItem Text="BBA" Value="BBA" />
                    </asp:DropDownList>
                </EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Student ID">
                <ItemTemplate>
                    <asp:Label ID="lblStudentID" runat="server" Text='<%# Bind("StudentID") %>' />
                </ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="txtStudentID" runat="server" Text='<%# Bind("StudentID") %>' ReadOnly="true" />
                </EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField>
                <ItemTemplate>
                    <asp:LinkButton ID="lnkEdit" runat="server" CommandName="Edit" 
                                    Text="✏️" ToolTip="Edit" 
                                    OnClientClick="return confirm('Are you sure you want to edit?');" 
                                    Style="font-size:18px; color:#007bff; text-decoration:none;" />
                    <asp:LinkButton ID="lnkDelete" runat="server" CommandName="Delete" 
                                    Text="🗑️" ToolTip="Delete" 
                                    OnClientClick="return confirm('Are you sure you want to delete?');" 
                                    Style="font-size:18px; color:#dc3545; text-decoration:none;" />
                </ItemTemplate>
                <EditItemTemplate>
                    <asp:LinkButton ID="lnkUpdate" runat="server" CommandName="Update" 
                                    Text="✅ Update" ToolTip="Update" 
                                    Style="font-size:18px; color:#28a745; text-decoration:none;" />
                    <asp:LinkButton ID="lnkCancel" runat="server" CommandName="Cancel" 
                                    Text="❌ Cancel" ToolTip="Cancel" 
                                    Style="font-size:18px; color:#dc3545; text-decoration:none;" />
                </EditItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>

    <br />

    <div class="add-new-item-section">
        <h3>Add New Student</h3>
        <asp:Label ID="lblMessage" runat="server" CssClass="message" Visible="false"></asp:Label><br />

        <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="Name" />
        <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="Email" />
        <asp:TextBox ID="txtMobileNo" runat="server" CssClass="form-control" placeholder="Mobile No" />
        <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" placeholder="Address" />
        <asp:DropDownList ID="ddlField" runat="server" CssClass="form-control" OnSelectedIndexChanged="ddlField_SelectedIndexChanged" AutoPostBack="true">
            <asp:ListItem Text="Select Field" Value="" />
            <asp:ListItem Text="BCA" Value="BCA" />
            <asp:ListItem Text="BCOM" Value="BCOM" />
            <asp:ListItem Text="BBA" Value="BBA" />
        </asp:DropDownList>

        <asp:TextBox ID="txtStudentID" runat="server" CssClass="form-control" placeholder="Student ID" ReadOnly="true" /><br />

        <asp:Button ID="btnSave" runat="server" Text="Save Student" OnClick="btnSave_Click" CssClass="btn btn-primary" /><br />
        <asp:Button ID="btnCancel" runat="server" Text="Cancel" OnClick="btnCancel_Click" CssClass="btn btn-danger" Visible="false" />
    </div>
</asp:Content>
