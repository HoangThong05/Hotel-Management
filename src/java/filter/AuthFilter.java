package filter;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;
import model.UserDAO;
import model.UserDTO;

public class AuthFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;

        HttpSession session = req.getSession(false);
        UserDTO sessionUser = (session != null) ? (UserDTO) session.getAttribute("user") : null;

        if (sessionUser == null) {
            res.sendRedirect(req.getContextPath() + "/login.jsp?error=loginRequired");
            return;
        }

        try {
            UserDAO dao = new UserDAO();
            UserDTO freshUser = dao.getUserByEmail(sessionUser.getEmail());

            if (freshUser == null || !freshUser.isStatus()) {
                session.invalidate();
                res.sendRedirect(req.getContextPath() + "/login.jsp?error=locked");
                return;
            }

            session.setAttribute("user", freshUser);

        } catch (Exception e) {
            e.printStackTrace();
            if (session != null) {
                session.invalidate();
            }
            res.sendRedirect(req.getContextPath() + "/login.jsp?error=session");
            return;
        }

        chain.doFilter(request, response);
    }

    @Override
    public void init(FilterConfig filterConfig) {
    }

    @Override
    public void destroy() {
    }
}