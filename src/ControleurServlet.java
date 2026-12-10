import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import mod.sco.Scolarite;
import form.beans.NoteForm;

public class ControleurServlet extends HttpServlet {
    public void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        NoteForm nf = new NoteForm();
        Scolarite sco = new Scolarite();
        nf.setNumIns(request.getParameter("numIns"));
        nf.setLesNotes(sco.getNotes(nf.getNumIns()));
        HttpSession session = request.getSession();
        session.setAttribute("nf", nf);
        response.sendRedirect("Notes.jsp");
    }

    public void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }
}