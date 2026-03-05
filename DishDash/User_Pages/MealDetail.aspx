<%@ Page Title="Meal Details - DishDash" Language="C#" MasterPageFile="~/User.Master" AutoEventWireup="true" CodeBehind="MealDetail.aspx.cs" Inherits="DishDash.MealDetail" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>

        .detail-main-title {
            font-size: 28px;
            font-weight: 800;
            color: #ff4757;
            text-align: center;
            border-bottom: 3px solid #f1f2f6;
            padding-bottom: 15px;
            margin-bottom: 30px;
            text-transform: uppercase;
            letter-spacing: 2px;
        }

        .comment-item {
            background-color: #ffffff;
            border-radius: 16px;
            padding: 25px;
            margin-bottom: 25px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.05);
            position: relative;
            transition: transform 0.3s ease;
        }

        .comment-item:hover {
            transform: translateY(-5px);
        }

        .comment-author {
            font-size: 18px;
            font-weight: 700;
            color: #2f3542;
            margin-bottom: 15px;
            display: flex;
            align-items: center;
        }

        .comment-author::before {
            content: '';
            display: inline-block;
            width: 12px;
            height: 12px;
            background: linear-gradient(135deg, #ff6b6b, #ff4757);
            border-radius: 50%;
            margin-right: 10px;
        }

        .comment-text {
            background-color: #fdfbf7;
            padding: 15px 20px;
            border-radius: 12px;
            color: #57606f;
            font-size: 15px;
            line-height: 1.7;
            font-style: italic;
            position: relative;
        }

        .comment-date {
            font-size: 13px;
            color: #a4b0be;
            text-align: right;
            display: block;
            margin-top: 12px;
            font-weight: 500;
        }

        .comment-form-box {
            background: #ffffff;
            border-radius: 24px;
            padding: 40px;
            margin-top: 60px;
            box-shadow: 0 20px 40px rgba(255, 71, 87, 0.1);
            text-align: center;
            position: relative;
            overflow: hidden;
        }

        .comment-form-box::after {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 6px;
            background: linear-gradient(90deg, #ff6b6b, #ff4757);
        }

        .comment-form-title {
            font-size: 24px;
            font-weight: 800;
            color: #2f3542;
            margin-bottom: 35px;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .form-control {
            width: 100%;
            padding: 18px 25px;
            margin-bottom: 20px;
            background-color: #f8f9fa;
            border: 2px solid transparent;
            border-radius: 12px;
            font-family: 'Poppins', sans-serif;
            font-size: 15px;
            color: #2f3542;
            transition: all 0.3s ease;
            box-sizing: border-box;
        }

        .form-control:focus {
            background-color: #ffffff;
            border-color: #ff4757;
            box-shadow: 0 10px 20px rgba(255, 71, 87, 0.1);
            outline: none;
        }

        .form-control::placeholder {
            color: #a4b0be;
            font-weight: 500;
        }

        .btn-submit {
            background: linear-gradient(135deg, #ff6b6b, #ff4757);
            color: white;
            border: none;
            padding: 18px 50px;
            border-radius: 30px;
            font-weight: 700;
            font-size: 16px;
            letter-spacing: 1px;
            cursor: pointer;
            transition: all 0.3s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            box-shadow: 0 10px 20px rgba(255, 71, 87, 0.3);
            font-family: 'Poppins', sans-serif;
            margin-top: 10px;
            width: auto;
            min-width: 250px;
        }

        .btn-submit:hover {
            transform: translateY(-5px) scale(1.02);
            box-shadow: 0 15px 25px rgba(255, 71, 87, 0.4); 
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="detail-main-title">
        <asp:Label ID="Label3" runat="server" Text=""></asp:Label>
    </div>

    <asp:DataList ID="DataList2" runat="server" Width="100%">
        <ItemTemplate>
            <div class="comment-item">
                <div class="comment-author"><%# Eval("CommentFullName") %></div>
                <div class="comment-text"><%# Eval("CommentText") %></div>
                <div class="comment-date"><i class="fas fa-clock"></i> <%# Eval("CommentDate", "{0:dd.MM.yyyy}") %></div>
            </div>
        </ItemTemplate>
    </asp:DataList>

    <div class="comment-form-box">
        <div class="comment-form-title">LEAVE A COMMENT</div>

        <asp:TextBox ID="TextBox1" runat="server" CssClass="form-control" placeholder="Full Name"></asp:TextBox>
        <asp:TextBox ID="TextBox2" runat="server" CssClass="form-control" placeholder="Email Address"></asp:TextBox>
        <asp:TextBox ID="TextBox3" runat="server" TextMode="MultiLine" Height="100px" CssClass="form-control" placeholder="Your Comment..."></asp:TextBox>

        <asp:Button ID="Button1" runat="server" Text="SUBMIT COMMENT" CssClass="btn-submit" OnClick="Button1_Click" />
    </div>

</asp:Content>