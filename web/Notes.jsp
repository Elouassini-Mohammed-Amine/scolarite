<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="form.beans.*" %>
<%@ page import="java.util.*" %>
<%@ page import="mod.sco.*" %>
<%
    NoteForm nf;
    if (session.getAttribute("nf") == null) {
        nf = new NoteForm();
    } else {
        nf = (NoteForm) session.getAttribute("nf");
    }
    Iterator<Note> it = nf.getLesNotes().iterator();
    float somme = 0;
    int compteur = 0;
%>
<html>
<head>
    <title>Lomboz JSP</title>
</head>
<body bgcolor="#FFFFFF">
    <form method="post" action="controleur">
        Num Inscription: <input type="text" name="numIns" value="<%= nf.getNumIns() %>">
        <input type="submit" value="OK" name="action">
    </form>
    <table border="1" width="80%">
        <tr>
            <td>Matière</td>
            <td>Note</td>
        </tr>
        <%
            while (it.hasNext()) {
                Note n = it.next();
                somme = somme + n.getNote();
                ++compteur;
        %>
        <tr>
            <td><%= n.getMatiere() %></td>
            <td><%= n.getNote() %></td>
        </tr>
        <% } %>
        <tr>
            <td>Moyenne</td>
            <td><%= (compteur > 0) ? (somme / compteur) : 0 %></td>
        </tr>
    </table>
</body>
</html>