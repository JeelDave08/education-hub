<%@ Page Language="C#" MasterPageFile="~/Admin/admin.master" AutoEventWireup="true" CodeFile="AddFaculty.aspx.cs" Inherits="Admin_AddFaculty" Title="Add Faculty" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        /* Same CSS as before */
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <h2 class="form-title">Add Faculty Information</h2>

    <div class="form-container">
        <asp:Label ID="lblMessage" runat="server" ForeColor="Red" Visible="false"></asp:Label>

        <!-- Faculty Form -->
        <div class="form-field">
            <label class="form-label" for="txtName">Name:</label>
            <asp:TextBox ID="txtName" runat="server" CssClass="form-field"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtName" ForeColor="Red" ErrorMessage="Name is required." />
        </div>

        <div class="form-field">
            <label class="form-label" for="txtDepartment">Department:</label>
            <asp:TextBox ID="txtDepartment" runat="server" CssClass="form-field"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvDepartment" runat="server" ControlToValidate="txtDepartment" ForeColor="Red" ErrorMessage="Department is required." />
        </div>

        <div class="form-field">
            <label class="form-label" for="txtQualification">Qualification:</label>
            <asp:TextBox ID="txtQualification" runat="server" CssClass="form-field"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvQualification" runat="server" ControlToValidate="txtQualification" ForeColor="Red" ErrorMessage="Qualification is required." />
        </div>

        <div class="form-field">
            <label class="form-label" for="txtExperience">Experience (years):</label>
            <asp:TextBox ID="txtExperience" runat="server" CssClass="form-field"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvExperience" runat="server" ControlToValidate="txtExperience" ForeColor="Red" ErrorMessage="Experience is required." />
        </div>

        <!-- Profile Image Upload Field -->
        <div class="form-field">
            <label class="form-label" for="fileProfileImage">Profile Image:</label>
            <asp:FileUpload ID="fileProfileImage" runat="server" CssClass="form-field" />
        </div>

        <!-- Submit Button -->
        <div class="form-field">
            <asp:Button ID="btnAddFaculty" runat="server" Text="Add Faculty" CssClass="form-submit" OnClick="btnAddFaculty_Click" />
        </div>
    </div>
</asp:Content>
