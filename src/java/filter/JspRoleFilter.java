package filter;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;
import model.UserDTO;

public class JspRoleFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;

        String uri = req.getRequestURI();
        HttpSession session = req.getSession(false);
        UserDTO user = (session != null) ? (UserDTO) session.getAttribute("user") : null;

        // Chua login -> ve login
        if (user == null) {
            res.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        String role = user.getRole();

        // Admin pages: chi ADMIN
        if (uri.endsWith("/admin.jsp")
                || uri.endsWith("/manage_users.jsp")
                || uri.endsWith("/manage_hotels.jsp")) {

            if (!"ADMIN".equalsIgnoreCase(role)) {
                res.sendRedirect(req.getContextPath() + "/e403.jsp");
                return;
            }
        }

        // Manager pages: MANAGER hoac ADMIN
        if (uri.endsWith("/manager.jsp")
                || uri.endsWith("/manage_bookings.jsp")) {

            if (!"MANAGER".equalsIgnoreCase(role)
                    && !"ADMIN".equalsIgnoreCase(role)) {
                res.sendRedirect(req.getContextPath() + "/e403.jsp");
                return;
            }
        }

        // Staff pages: STAFF hoac ADMIN
        if (uri.endsWith("/staff.jsp")
                || uri.endsWith("/view_bookings_staff.jsp")) {

            if (!"STAFF".equalsIgnoreCase(role)
                    && !"ADMIN".equalsIgnoreCase(role)) {
                res.sendRedirect(req.getContextPath() + "/e403.jsp");
                return;
            }
        }

        // Customer pages: CUSTOMER hoac ADMIN
        if (uri.endsWith("/my_bookings.jsp")) {
            if (!"CUSTOMER".equalsIgnoreCase(role)
                    && !"ADMIN".equalsIgnoreCase(role)) {
                res.sendRedirect(req.getContextPath() + "/e403.jsp");
                return;
            }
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