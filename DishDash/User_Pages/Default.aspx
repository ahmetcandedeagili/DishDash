<%@ Page Title="" Language="C#" MasterPageFile="~/User.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="DishDash.Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>

        .content {
            flex: 1; 
            background-color: #ffffff;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.04);
            min-height: 400px;
        }

        .meal-table {
            width: 100%;
            background-color: #ffffff;
            border-radius: 15px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.04);
            margin-bottom: 25px;
            border-collapse: collapse;
            transition: all 0.3s ease;
            overflow: hidden;
        }

            .meal-table:hover {
                transform: translateY(-3px);
                box-shadow: 0 8px 25px rgba(255, 71, 87, 0.1);
            }

            .meal-table td {
                padding: 12px 20px;
                color: #57606f;
                line-height: 1.6;
                font-size: 14px;
            }

            .meal-table a {
                text-decoration: none;
                transition: color 0.3s ease;
            }

            .meal-table span[id*="Label3"] {
                background-color: transparent !important;
                color: #ff4757 !important;
                font-size: 22px !important;
                font-weight: 600 !important;
                border-bottom: 2px dashed #ff4757;
                padding-bottom: 5px;
                display: inline-block;
                width: 100%;
            }

            .meal-table a:hover span[id*="Label3"] {
                color: #ff6b6b !important;
            }

            .meal-table strong {
                color: #2f3542;
                font-weight: 600;
                margin-right: 5px;
            }

        .meal-footer {
            text-align: left;
            background-color: #fdfbf7;
            border-top: 1px solid #f1f2f6;
            border-bottom-left-radius: 15px;
            border-bottom-right-radius: 15px;
            padding: 15px 20px !important;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        td[style*="groove"] {
            display: none !important;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <asp:DataList ID="DataList2" runat="server" Style="margin-right: 0px" Width="100% ">
        <ItemTemplate>
            <table class="meal-table">
                <tr>
                    <td>
                        <a href='<%# "MealDetail.aspx?MealID=" + Eval("MealID") %>'>
                            <asp:Label ID="Label3" runat="server" Style="font-weight: 700; font-size: x-large" Text='<%# Eval("MealName") %>' BackColor="#CCCCCC"></asp:Label>
                        </a>
                    </td>
                </tr>
                <tr>
                    <td class="meal-ingredients">&nbsp;<strong>INGREDIENTS :</strong>
                        <asp:Label ID="Label4" runat="server" Text='<%# Eval("MealIngredients") %>'></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td class="meal-instructions"><strong>INSTRUCTIONS : </strong>
                        <asp:Label ID="Label5" runat="server" Text='<%# Eval("MealInstructions") %>'></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td class="meal-footer">&nbsp;<strong>DATE : </strong>
                        <asp:Label ID="Label6" runat="server" Text='<%# Eval("MealDate", "{0:dd.MM.yyyy}") %>'></asp:Label>
                        -<strong><em>SCORE :</em></strong>
                        <strong><em>
                            <asp:Label ID="Label7" runat="server" Text='<%# Eval("MealScore") %>'></asp:Label>
                        </em></strong>
                    </td>
                </tr>
                <tr>
                    <td style="border-bottom-style: groove; border-bottom-width: thick; border-bottom-color: #333333">&nbsp;</td>
                </tr>
            </table>
        </ItemTemplate>
    </asp:DataList>

</asp:Content>
