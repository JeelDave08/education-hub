<%@ Page Language="C#" MasterPageFile="~/Admin/admin.master" AutoEventWireup="true" CodeFile="editfaculty.aspx.cs" Inherits="Admin_editfaculty" Title="Edit Faculty" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <h2>Edit Faculty Information</h2>

    <asp:Label ID="lblMessage" runat="server" ForeColor="Red" Visible="false"></asp:Label>

    <div class="form-container">
        <div class="form-field">
            <label class="form-label" for="txtName">Name:</label>
            <asp:TextBox ID="txtName" runat="server" CssClass="form-field"></asp:TextBox>
        </div>

        <div class="form-field">
            <label class="form-label" for="txtDepartment">Department:</label>
            <asp:TextBox ID="txtDepartment" runat="server" CssClass="form-field"></asp:TextBox>
        </div>

        <div class="form-field">
            <label class="form-label" for="txtQualification">Qualification:</label>
            <asp:TextBox ID="txtQualification" runat="server" CssClass="form-field"></asp:TextBox>
        </div>

        <div class="form-field">
            <label class="form-label" for="txtExperience">Experience:</label>
            <asp:TextBox ID="txtExperience" runat="server" CssClass="form-field"></asp:TextBox>
        </div>

        <div class="form-field">
            <label class="form-label" for="fileProfileImage">Profile Image:</label>
            <asp:FileUpload ID="fileProfileImage" runat="server" CssClass="form-field" />
        </div>

        <div class="form-actions">
            <asp:Button ID="btnSave" runat="server" Text="Save Changes" OnClick="btnSave_Click" />
            <asp:Button ID="btnCancel" runat="server" Text="Cancel" OnClientClick="window.location='faculty.aspx'; return false;" />
        </div>
    </div>
</asp:Content>
