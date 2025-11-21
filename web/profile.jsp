<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Your Profile</title>
    <style>
        body { font-family:Arial; padding:40px; 
               background-image: url("https://e7.pngegg.com/pngimages/15/702/png-clipart-miku-chibi-hatsune-miku-vocaloid-chibi-art-hatsune-miku-fictional-characters-chibi-thumbnail.png");
               background-repeat: repeat; background-size: 75px 75px }
        .card { max-width:700px; margin:auto; background:white; padding:25px;
                border-radius:10px; box-shadow:0 0 15px rgba(0,0,0,0.15); }
        h2 { margin-top:0; }
        .label { font-weight:bold; margin-top:12px; }
        .value { margin-bottom:8px; }
        .tag { background:#e3f2fd; padding:5px 10px; margin-right:5px; border-radius:8px; 
               display:inline-block; }
    </style>
</head>
<body>

<div class="card">
    <h2><%= request.getAttribute("name") %>'s Profile</h2>

    <div class="label">Student ID:</div>
    <div class="value"><%= request.getAttribute("studentId") %></div>

    <div class="label">Program:</div>
    <div class="value"><%= request.getAttribute("program") %></div>

    <div class="label">Email:</div>
    <div class="value"><%= request.getAttribute("email") %></div>

    <div class="label">Hobbies:</div>
    <div class="value">
        <%
            String h = (String) request.getAttribute("hobbies");
            if (h != null && !h.trim().isEmpty()) {
                for (String one : h.split(",")) {
        %>
                    <span class="tag"><%= one %></span>
        <%
                }
            } else {
        %>
                <i>No hobbies listed.</i>
        <%
            }
        %>
    </div>

    <div class="label">About Me:</div>
    <div class="value"><%= request.getAttribute("intro") %></div>
</div>

</body>
</html>