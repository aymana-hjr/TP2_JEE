<%@ page import="java.util.*" %>
<%
    String nom = request.getParameter("nom");
    List<String> listeVisiteurs = (List<String>) session.getAttribute("listeVisiteurs");
    if (listeVisiteurs == null) {
        listeVisiteurs = new ArrayList<String>();
    }
    if (nom != null && !nom.trim().isEmpty()) {
        listeVisiteurs.add(nom);
    }
    session.setAttribute("listeVisiteurs", listeVisiteurs);
%>

<h2>Liste des visiteurs :</h2>
<ul>
    <%
        for (String visiteur : listeVisiteurs) {
    %>
    <li><%= visiteur %></li>
    <%
        }
    %>
</ul>