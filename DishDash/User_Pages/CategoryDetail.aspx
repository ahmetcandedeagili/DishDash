<%@ Page Title="" Language="C#" MasterPageFile="~/User.Master" AutoEventWireup="true" CodeBehind="CategoryDetail.aspx.cs" Inherits="DishDash.CategoryDetail" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">

        .my-custom-table {
            width: 100%;
            background-color: #ffffff;
            border-radius: 16px;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.05);
            margin-bottom: 25px;
            border-collapse: separate; 
            border-spacing: 0; 
            border-top: 4px solid #ff4757;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .my-custom-table:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 35px rgba(255, 71, 87, 0.15);
        }

        .my-custom-table td {
            padding: 12px 25px;
            color: #57606f;
            font-size: 15px;
            line-height: 1.6;
        }

        .my-custom-table a {
            font-size: 24px;
            font-weight: 700;
            color: #ff4757;
            text-decoration: none;
            border-bottom: 2px dashed #ff4757;
            padding-bottom: 5px;
            display: inline-block;
        }

        .my-custom-table a:hover {
            color: #ff6b6b;
        }

        .my-custom-table strong {
            color: #2f3542;
            font-weight: 700;
        }

        .table-footer-cell {
            background-color: #fdfbf7;
            border-top: 1px solid #f1f2f6;
            border-bottom-left-radius: 16px;
            border-bottom-right-radius: 16px;
        }

        .score-right {
            float: right;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
    <asp:DataList ID="DataList2" runat="server" Width="100%">
        <ItemTemplate>
            
            <table class="my-custom-table">
                <tr>
                    <td>
                        <a href='<%# "MealDetail.aspx?MealID=" + Eval("MealID") %>'>
                            <asp:Label ID="Label3" runat="server" Text='<%# Eval("MealName") %>'></asp:Label>
                        </a>
                    </td>
                </tr>
                <tr>
                    <td>
                        <strong>INGREDIENTS:</strong> <br />
                        <asp:Label ID="Label4" runat="server" Text='<%# Eval("MealIngredients") %>'></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td>
                        <strong>INSTRUCTIONS:</strong> <br />
                        <asp:Label ID="Label5" runat="server" Text='<%# Eval("MealInstructions") %>'></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td class="table-footer-cell">
                        <span><strong>DATE:</strong> <%# Eval("MealDate", "{0:dd.MM.yyyy}") %></span>
                        
                        <span class="score-right"><strong>SCORE:</strong> <%# Eval("MealScore") %> / 10</span>
                    </td>
                </tr>
            </table>

        </ItemTemplate>
    </asp:DataList>

</asp:Content>