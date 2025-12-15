<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*" %>
<%
    List<Map<String, String>> questions = (List<Map<String, String>>) request.getAttribute("questions");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Take the Quiz</title>
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(to right, #74ebd5, #ACB6E5);
            padding: 40px;
        }
        .quiz-container {
            background: white;
            border-radius: 15px;
            padding: 30px 50px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.2);
            max-width: 800px;
            margin: auto;
        }
        h1 {
            text-align: center;
            color: #333;
            margin-bottom: 30px;
        }
        .question {
            margin-bottom: 25px;
            padding: 20px;
            background: #f9f9f9;
            border-radius: 10px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.05);
        }
        .options {
            margin-left: 20px;
            line-height: 1.8;
        }
        button {
            background-color: #007BFF;
            color: white;
            border: none;
            padding: 12px 24px;
            border-radius: 10px;
            cursor: pointer;
            font-size: 16px;
            display: block;
            margin: 30px auto 10px;
        }
        button:hover {
            background-color: #0056b3;
        }
    </style>
</head>
<body>
<div class="quiz-container">
    <h1>Online Quiz</h1>
    <form action="Result" method="post">
        <%
            if (questions != null && !questions.isEmpty()) {
                int i = 1;
                for (Map<String, String> q : questions) {
        %>
        <div class="question">
            <strong><%= i %>. <%= q.get("question") %></strong>
            <div class="options">
                <input type="radio" name="ans<%= i %>" value="A" required> <%= q.get("option1") %><br>
                <input type="radio" name="ans<%= i %>" value="B"> <%= q.get("option2") %><br>
                <input type="radio" name="ans<%= i %>" value="C"> <%= q.get("option3") %><br>
                <input type="radio" name="ans<%= i %>" value="D"> <%= q.get("option4") %><br>
                <input type="hidden" name="correct<%= i %>" value="<%= q.get("correctoption") %>">
            </div>
        </div>
        <% i++; } %>
        <input type="hidden" name="total" value="<%= questions.size() %>">
        <button type="submit">Submit Quiz</button>
        <%
            } else {
        %>
        <p style="text-align:center;color:red;">No questions available. Please add questions first!</p>
        <% } %>
    </form>
</div>
</body>
</html>
