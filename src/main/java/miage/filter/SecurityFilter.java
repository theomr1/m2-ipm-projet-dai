package miage.filter;

import miage.metier.User;
import miage.metier.Role;

import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.FilterConfig;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebFilter("/*")
public class SecurityFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;
        HttpSession session = req.getSession(false);

        String path = req.getRequestURI().substring(req.getContextPath().length());

        // Redirect root URL to the home page
        if (path.equals("/") || path.isEmpty()) {
            res.sendRedirect(req.getContextPath() + "/home");
            return;
        }
        
        /* Accept public path */
        if (isPublicPath(path)) {
            chain.doFilter(request, response);
            return;
        }

        /* Authentication check */
        if (session == null || session.getAttribute("user") == null) {
            res.sendRedirect(req.getContextPath() + "/connection");
            return;
        }

        User user = (User) session.getAttribute("user");

        /* Role check */
        if (!isAuthorized(path, user.getRole())) {
        	// Return the unauthorized page
        	req.getRequestDispatcher("/WEB-INF/jsp/unauthorized.jsp").forward(req, res);
            return;
        }
        
        // Accept
        chain.doFilter(request, response);
    }

    private boolean isPublicPath(String path) {
        return path.equals("/home") || 
        		path.equals("/connection") || 
        	   path.equals("/registration") ||
               path.startsWith("/css/") || 
               path.startsWith("/js/") || 
               path.startsWith("/img/");
    }

    private boolean isAuthorized(String path, Role userRole) {
        
        // ADMIN only routes
        if (path.startsWith("/utilisateurs")) {
            return userRole == Role.ADMIN;
        }
        
        // SCOLARITE only routes
        if (path.startsWith("/classes") || path.startsWith("/classe") || path.startsWith("/classe-eleves") ||
        		path.startsWith("/groupes") || path.startsWith("/groupe-eleves") || 
        		path.startsWith("/scolarite/listing-pdf") || path.startsWith("/scolarite/listing") ||
        		path.startsWith("/gestion-justificatifs")) {
            return userRole == Role.ADMIN || userRole == Role.SCOLARITE;
        }
        
        // ENSEIGNANT only routes
        if (path.startsWith("/enseignant/statistiques-absences")) {
        	return userRole == Role.ADMIN || userRole == Role.ENSEIGNANT; 
        }

        // SCOLARITE + ENSEIGNANT
        if (path.startsWith("/seances") || path.startsWith("/appel") ||
        		path.startsWith("/appel/etudiant-ponctuel")) {
            return userRole == Role.ADMIN || userRole == Role.SCOLARITE || userRole == Role.ENSEIGNANT;
        }

        return true; 
    }

    @Override public void init(FilterConfig filterConfig) {}
    @Override public void destroy() {}
}