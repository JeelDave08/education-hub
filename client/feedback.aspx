<%@ Page Language="C#" MasterPageFile="~/client/client.master" AutoEventWireup="true" CodeFile="feedback.aspx.cs" Inherits="client_feedback" Title="Feedback System" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <head>
        <title>Feedback System</title>
        <link rel="stylesheet" href="styles.css">
        <style>
            body {
                font-family: Arial, sans-serif;
                background-color: #f4f4f4;
                margin: 0;
                padding: 20px;
            }
            h2 {
                color: #333;
                margin-bottom: 10px;
            }
            form {
                background-color: #fff;
                padding: 20px;
                border-radius: 5px;
                box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
                margin-bottom: 20px;
            }
            label {
                display: block;
                margin-bottom: 5px;
                font-weight: bold;
            }
            select, textarea {
                width: 100%;
                padding: 10px;
                margin-bottom: 15px;
                border: 1px solid #ccc;
                border-radius: 4px;
            }
            button {
                background-color: #007bff;
                color: white;
                padding: 10px 15px;
                border: none;
                border-radius: 4px;
                cursor: pointer;
                font-size: 16px;
            }
            button:hover {
                background-color: #0056b3;
            }
            .feedback-table {
                width: 100%;
                border-collapse: collapse;
                margin-top: 20px;
            }
            .feedback-table th, .feedback-table td {
                border: 1px solid #ddd;
                padding: 12px;
                text-align: left;
            }
            .feedback-table th {
                background-color: #007bff;
                color: white;
            }
            .feedback-table tr:nth-child(even) {
                background-color: #f2f2f2;
            }
            .star-rating {
                font-size: 20px;
                color: gold;
            }

            /* Animation for Thank You message */
            .thank-you {
                font-size: 30px;
                font-weight: bold;
                color: green;
                text-align: center;
                display: none;
                animation: bounce 1.5s infinite;
            }

            @keyframes bounce {
                0%, 100% {
                    transform: translateY(0);
                }
                50% {
                    transform: translateY(-20px);
                }
            }
        </style>
    </head>
    <body>
        <h2>Feedback System</h2>

        <!-- Feedback Form -->
        <form method="post" action="">
            <label for="feedback">Your Feedback:</label>
            <asp:TextBox ID="txtFeedback" runat="server" TextMode="MultiLine" Rows="4" required="true"></asp:TextBox>

            <label for="rating">Rate Us:</label>
            <asp:DropDownList ID="ratingDropDown" runat="server" required="true">
                <asp:ListItem Value="0">Select a rating</asp:ListItem>
                <asp:ListItem Value="5">★★★★★</asp:ListItem>
                <asp:ListItem Value="4">★★★★☆</asp:ListItem>
                <asp:ListItem Value="3">★★★☆☆</asp:ListItem>
                <asp:ListItem Value="2">★★☆☆☆</asp:ListItem>
                <asp:ListItem Value="1">★☆☆☆☆</asp:ListItem>
            </asp:DropDownList>

            <!-- Submit Button -->
            <asp:Button ID="btnSubmit" runat="server" Text="Submit Feedback" OnClick="btnSubmit_Click" CssClass="button" />
        </form>

        <!-- Thank You Message (Hidden Initially) -->
        <span id="thankYouMessage" class="thank-you">Thank you for your feedback! 😊</span>

        <!-- Display Previous Feedback -->
        <h2>Previous Feedback</h2>
        <table class="feedback-table">
            <thead>
                <tr>
                    <th>Feedback</th>
                    <th>Rating</th>
                </tr>
            </thead>
            <tbody>
                <asp:Repeater ID="rptFeedbacks" runat="server">
                    <ItemTemplate>
                        <tr>
                            <td><%# Eval("FeedbackText") %></td>
                            <td class="star-rating"><%# GetStars(Convert.ToInt32(Eval("Rating"))) %></td>
                        </tr>
                    </ItemTemplate>
                </asp:Repeater>
            </tbody>
        </table>

        <script>
            function showThankYouMessage() {
                var message = document.getElementById('thankYouMessage');
                message.style.display = 'block';  // Show the message
                setTimeout(function() {
                    message.style.display = 'none';  // Hide the message after 3 seconds
                }, 3000);
            }
        </script>
    </body>
</asp:Content>
