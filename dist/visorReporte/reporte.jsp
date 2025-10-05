
<%@page import="javax.activation.DataSource"%>
<%@page import="javax.naming.InitialContext"%>

<%@ page import="com.yoveri.conexion.Conexion" %>
<%@ page import="atm.pacc.util.Algoritmo" %>
<%@ page import="net.sf.jasperreports.engine.*" %>
<%@ page import="net.sf.jasperreports.engine.design.*" %>
<%@ page import="net.sf.jasperreports.engine.data.*"%>
<%@ page import="net.sf.jasperreports.engine.export.*"%>
<%@ page import="net.sf.jasperreports.engine.util.*"%>
<%@ page import="net.sf.jasperreports.view.*"%>
<%@ page import="net.sf.jasperreports.view.save.*"%>
<%@ page import="oracle.sql.*"%>
<%@ page import="oracle.jdbc.OracleTypes"%>
<%@ page import="java.util.*" %>
<%@ page import="java.io.*" %> 
<%@ page import="javax.servlet.ServletContext" %> 

<%
    Integer secuencial = Integer.parseInt(request.getParameter("psSecuencial"));
    String usuario = Algoritmo.decryptUsuario(request.getParameter("psUsuario"));
    String terminal = Algoritmo.decryptIP(request.getParameter("psUsuario"));
    String host = Algoritmo.decryptHost(request.getParameter("psUsuario"));    
%>

<html>
        <%
            try {                   
                ServletContext sc = pageContext.getServletContext();

               	int intError = 0;
	        String strError="";
                Conexion cnn = new Conexion("jdbc/ds_atm_pacc");   
                String sql = null;             
                String reporte = "reporte.pdf";                   
                System.setProperty("java.awt.headless", "true");                
                File reportFile = new File(sc.getRealPath("") + "/resources/reportes/rptParteAccidente.jasper");
                System.out.println("reportFile " + sc.getRealPath("") + "/resources/reportes/rptParteAccidente.jasper");
                HashMap parameters = new HashMap();
                parameters.put("psSecuencial", secuencial);
                parameters.put("psEmpresa", "01");
                parameters.put("psUsuario", usuario);
                parameters.put("psTerminal", terminal);
                parameters.put("psHost", host);
                parameters.put("SUBREPORT_DIR", sc.getRealPath("") + "/resources/reportes/");
                parameters.put("REPORT_DATA_SOURCE", new JREmptyDataSource());

                JasperReport report = (JasperReport) JRLoader.loadObject(reportFile);
                byte[] bytes = null; 
                bytes = JasperRunManager.runReportToPdf(report, parameters,cnn.getConnection());
                response.setContentType("application/pdf");   
                response.setHeader("Content-disposition","inline; filename=report.pdf");                
                ServletOutputStream ouputStream = response.getOutputStream();
                ouputStream.write(bytes, 0, bytes.length);
                ouputStream.flush();
                ouputStream.close();
                cnn.close();
                response.flushBuffer();

            } catch (JRException e) {
                System.out.println("Error:" + e.getMessage());
            } catch (Exception e) {
                e.printStackTrace();
                System.out.println("Error2:" + e.getMessage());
            }
        %>
    <body >
    </body>

</html>

