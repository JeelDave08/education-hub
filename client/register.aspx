<%@ Page Language="C#" MasterPageFile="~/client/client.master" AutoEventWireup="true" CodeFile="register.aspx.cs" Inherits="client_register" Title="Register Page" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <!-- Outer container with background image covering entire page -->
    <div style="background-image: url('/college/images/reg.jpg'); background-size: cover; background-position: center; width: 100%; height: 100vh; display: flex; justify-content: center; align-items: center;">
        
        <!-- Main container with form -->
        <div style="width: 500px; background-color: transparent; padding: 20px; margin-top: 5px; border-radius: 10px; box-shadow: 0px 4px 10px rgba(0,0,0,0.2);">
            
            <!-- Header with proper margin at the top -->
            <div style="text-align: center; font-size: 24px; margin-bottom: 20px; margin-top: 5px;">
                <h2>Register</h2>
            </div>

            <!-- Name Field -->
            <div style="margin-bottom: 15px;">
                <label for="txtName" style="font-size: 16px;">Name:</label>
                <span class="icon">👤</span>
                <asp:TextBox ID="txtName" runat="server" Required="True" style="width: 100%; padding: 10px; border-radius: 5px; background-color: white;" />
            </div>

            <!-- Username Field -->
            <div style="margin-bottom: 15px;">
                <label for="txtUsername" style="font-size: 16px;">Username:</label>
                <span class="icon">💻</span>
                <asp:TextBox ID="txtUsername" runat="server" Required="True" style="width: 100%; padding: 10px; border-radius: 5px; background-color: white;" />
            </div>

            <!-- Password Field -->
            <div style="margin-bottom: 15px;">
                <label for="txtPassword" style="font-size: 16px;">Password:</label>
                <span class="icon">🔒</span>
                <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" Required="True" style="width: 100%; padding: 10px; border-radius: 5px; background-color: white;" />
            </div>

            <!-- Gender Radio Buttons -->
            <div style="margin-bottom: 15px;">
                <label for="rblGender" style="font-size: 16px;">Gender:</label>
                <span class="icon">👦👧</span>
                <asp:RadioButtonList ID="rblGender" runat="server">
                    <asp:ListItem Text="Male" Value="Male" />
                    <asp:ListItem Text="Female" Value="Female" />
                </asp:RadioButtonList>
            </div>

            <!-- Course Dropdown -->
            <div style="margin-bottom: 15px;">
                <label for="ddlCourse" style="font-size: 16px;">Course:</label>
                <span class="icon">📚</span>
                <asp:DropDownList ID="ddlCourse" runat="server" style="width: 100%; padding: 10px; border-radius: 5px;">
                    <asp:ListItem Text="Select Course" Value="" />
                    <asp:ListItem Text="BCA" Value="BCA" />
                    <asp:ListItem Text="BBA" Value="BBA" />
                    
                     <asp:ListItem Text="BCOM" Value="BCOM" />
                </asp:DropDownList>
            </div>

            <!-- Submit Button -->
            <div style="text-align: center;">
                <asp:Button ID="btnSubmit" runat="server" Text="Submit" OnClick="btnSubmit_Click" style="padding: 10px 20px; border-radius: 5px; background-color: #4CAF50; color: white; border: none;" />
            </div>
        </div>
    </div>
</asp:Content> 