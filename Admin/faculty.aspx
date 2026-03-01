<%@ Page Language="C#" MasterPageFile="~/Admin/admin.master" AutoEventWireup="true" CodeFile="faculty.aspx.cs" Inherits="Admin_faculty" Title="Faculty Management" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        /* Table Styles */
        .style1 {
            width: 100%;
            border-collapse: collapse;
        }

        .style2, .style3, .style4, .style5, .style6, .style7, .style8 {
            padding: 8px;
            border: 1px solid #ddd;
            text-align: center;
        }

        .style2 {
            width: 200px;
        }

        .style3 {
            width: 200px;
        }

        .style4 {
            width: 200px;
        }

        .style5 {
            width: 150px;
        }

        .style6 {
            width: 150px;
        }

        .style7 {
            width: 150px;
        }

        .style8 {
            width: 180px;
        }

        /* Table Header Styling */
        .table-header {
            font-weight: bold;
            background-color: #6f42c1;  /* Purple background */
            color: white;
        }

        /* Action Icons Styling */
        .action-links a {
            margin: 0 5px;
            text-decoration: none;
            font-size: 18px;
        }

        .action-links a.edit {
            color: #007bff;
        }

        .action-links a.delete {
            color: #dc3545;
        }

        /* Button Styling */
        .add-button {
            background-color: #ffb6c1;  /* Baby pink color */
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }

        .add-button:hover {
            background-color: #ff9bb0; /* Lighter pink on hover */
        }

        /* Icon for column headers */
        .header-icons {
            margin-left: 5px;
            font-size: 16px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <h2>Faculty Information</h2>

    <!-- Add Faculty Button -->
    <asp:Button ID="btnAddFaculty" runat="server" Text="Add New Faculty" CssClass="add-button" OnClick="btnAddFaculty_Click" />

    <!-- Message Display -->
    <asp:Label ID="lblMessage" runat="server" ForeColor="Red" Visible="false" />

    <table class="style1">
        <tr class="table-header">
            <td class="style2">Profile Image <span class="header-icons">📸</span></td>
            <td class="style3">Name <span class="header-icons">🧑‍🏫</span></td>
            <td class="style4">Department <span class="header-icons">🏢</span></td>
            <td class="style5">Qualification <span class="header-icons">🎓</span></td>
            <td class="style6">Experience <span class="header-icons">🕒</span></td>
            <td class="style8">Actions <span class="header-icons">⚙️</span></td>
        </tr>

        <!-- Repeater for Faculty Data -->
        <asp:Repeater ID="rptFaculty" runat="server" OnItemCommand="rptFaculty_ItemCommand">
            <ItemTemplate>
                <tr>
                    <!-- Profile Image Column -->
                    <td class="style2">
                        <!-- If there's a profile image, display it, otherwise show a placeholder -->
                        <asp:Image ID="imgProfile" runat="server" 
                            ImageUrl='<%# Eval("ProfileImage", "~/Images/" + Eval("ProfileImage")) %>' 
                            AlternateText="Profile Image" Width="50" Height="50" />
                    </td>
                    <td class="style3"><%# Eval("Name") %></td>
                    <td class="style4"><%# Eval("Department") %></td>
                    <td class="style5"><%# Eval("Qualification") %></td>
                    <td class="style6"><%# Eval("Experience") %></td>
                    <td class="style8">
                        <!-- Action Links: Edit and Delete -->
                        <div class="action-links">
                            <!-- Edit Action -->
                            <a href="EditFaculty.aspx?FacultyID=<%# Eval("FacultyID") %>" class="edit">✏️ Edit</a> | 
                            
                            <!-- Delete Action -->
                            <asp:LinkButton CommandName="Delete" CommandArgument='<%# Eval("FacultyID") %>' class="delete">🗑️ Delete</asp:LinkButton>
                        </div>
                    </td>
                </tr>
            </ItemTemplate>
        </asp:Repeater>
    </table>
</asp:Content>
