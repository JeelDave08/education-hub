<%@ Page Language="C#" MasterPageFile="~/client/client.master" AutoEventWireup="true" CodeFile="login.aspx.cs" Inherits="client.client_login" Title="Login Page" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <!-- Outer container with background image covering the entire screen -->
    <div style="background-image: url('/college/images/cl.jpg'); background-size: cover; background-position: center; width: 100%; height: 100vh; display: flex; justify-content: center; align-items: center;">
        
        <!-- Login Form Container -->
        <div style="width: 400px; height: auto; background-color: transparent; padding: 20px; border-radius: 10px; box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.2);">
            
            <!-- Header for Login with reduced margin-top -->
            <div style="text-align: center; font-size: 24px; margin-bottom: 20px; margin-top: 5px;">
                <h2>Login</h2>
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

            <!-- CAPTCHA Field -->
            <div style="margin-bottom: 15px;">
                <label for="txtCaptcha" style="font-size: 16px;">Please solve: </label>
                <asp:Label ID="lblCaptchaQuestion" runat="server" style="font-size: 16px; font-weight: bold;"></asp:Label>
                <br />
                <asp:TextBox ID="txtCaptcha" runat="server" Required="True" style="width: 100%; padding: 10px; border-radius: 5px; background-color: white;" />
                <asp:HiddenField ID="hfCaptchaAnswer" runat="server" />
            </div>

            <!-- Submit Button -->
            <div style="text-align: center;">
                <asp:Button ID="btnLogin" runat="server" Text="Login" OnClick="btnLogin_Click" style="padding: 10px 20px; border-radius: 5px; background-color: #4CAF50; color: white; border: none;" />
            </div>
        </div>
    </div>
</asp:Content>
