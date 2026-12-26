<%@ page import="java.util.*, org.openmrs.module.Extension" %>
    <%@ page import="org.openmrs.module.Extension" %>
        <%@ page import="java.util.*, org.apache.commons.beanutils.PropertyUtils" %>
            <%@ page import="org.openmrs.api.context.Context" %>


                <%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
                    <!DOCTYPE html
                        PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

                    <%@ page import="org.openmrs.web.WebConstants" %>
                        <% pageContext.setAttribute("msg", session.getAttribute(WebConstants.OPENMRS_MSG_ATTR));
                            pageContext.setAttribute("msgArgs", session.getAttribute(WebConstants.OPENMRS_MSG_ARGS));
                            pageContext.setAttribute("err", session.getAttribute(WebConstants.OPENMRS_ERROR_ATTR));
                            pageContext.setAttribute("errArgs", session.getAttribute(WebConstants.OPENMRS_ERROR_ARGS));
                            session.removeAttribute(WebConstants.OPENMRS_MSG_ATTR);
                            session.removeAttribute(WebConstants.OPENMRS_MSG_ARGS);
                            session.removeAttribute(WebConstants.OPENMRS_ERROR_ATTR);
                            session.removeAttribute(WebConstants.OPENMRS_ERROR_ARGS); %>

                            <html xmlns="http://www.w3.org/1999/xhtml">

                            <head>
                                <openmrs:htmlInclude file="/openmrs.js" />
                                <openmrs:htmlInclude file="/scripts/openmrsmessages.js" appendLocale="true" />
                                <openmrs:htmlInclude file="/openmrs.css" />
                                <link href="<openmrs:contextPath/><spring:theme code='stylesheet' />" type="text/css"
                                    rel="stylesheet" />
                                <openmrs:htmlInclude file="/style.css" />
                                <openmrs:htmlInclude file="/dwr/engine.js" />
                                <openmrs:htmlInclude file="/dwr/interface/DWRAlertService.js" />
                                <c:if test="${empty DO_NOT_INCLUDE_JQUERY}">
                                    <openmrs:htmlInclude file="/scripts/jquery/jquery.min.js" />
                                    <openmrs:htmlInclude file="/scripts/jquery-ui/js/jquery-ui.custom.min.js" />
                                    <openmrs:htmlInclude file="/scripts/jquery-ui/js/jquery-ui-datepicker-i18n.js" />
                                    <link
                                        href="<openmrs:contextPath/>/scripts/jquery-ui/css/<spring:theme code='jqueryui.theme.name' />/jquery-ui.custom.css"
                                        type="text/css" rel="stylesheet" />
                                </c:if>
                                <link rel="icon" type="image/png"
                                    href="<openmrs:contextPath/>/images/openmrs-favicon.png">

                                <c:choose>
                                    <c:when test="${!empty pageTitle}">
                                        <title>${pageTitle}</title>
                                    </c:when>
                                    <c:otherwise>
                                        <title>
                                            <spring:message code="openmrs.title" />
                                        </title>
                                    </c:otherwise>
                                </c:choose>


                                <script type="text/javascript">
                                    <c:if test="${empty DO_NOT_INCLUDE_JQUERY}">
                                        var $j = jQuery.noConflict();
                                    </c:if>
                                    /* variable used in js to know the context path */
                                    var openmrsContextPath = '${pageContext.request.contextPath}';
                                    var dwrLoadingMessage = '<spring:message code="general.loading" />';
                                    var jsDateFormat = '<openmrs:datePattern localize="false"/>';
                                    var jsLocale = '<%= org.openmrs.api.context.Context.getLocale() %>';

                                    /* prevents users getting false dwr errors msgs when leaving pages */
                                    var pageIsExiting = false;
                                    if (jQuery)
                                        jQuery(window).bind('beforeunload', function () { pageIsExiting = true; });

                                    var handler = function (msg, ex) {
                                        if (!pageIsExiting) {
                                            var div = document.getElementById("openmrs_dwr_error");
                                            div.style.display = ""; // show the error div
                                            var msgDiv = document.getElementById("openmrs_dwr_error_msg");
                                            msgDiv.innerHTML = '<spring:message code="error.dwr"/>' + " <b>" + msg + "</b>";
                                        }

                                    };
                                    dwr.engine.setErrorHandler(handler);
                                    dwr.engine.setWarningHandler(handler);
                                </script>


                                <openmrs:extensionPoint pointId="org.openmrs.headerFullIncludeExt" type="html"
                                    requiredClass="org.openmrs.module.web.extension.HeaderIncludeExt">
                                    <c:forEach var="file" items="${extension.headerFiles}">
                                        <openmrs:htmlInclude file="${file}" />
                                    </c:forEach>
                                </openmrs:extensionPoint>
                                <style>
                                    /* Reset and base styles */
                                    * {
                                        margin: 0;
                                        padding: 0;
                                        box-sizing: border-box;
                                    }

                                    body {
                                        font-family: Arial, sans-serif;
                                        color: black;
                                        background-color: #f4f6f9;
                                    }

                                    /* Header */
                                    .header {
                                        display: flex;
                                        width: 100%;
                                        height: 60px;
                                        position: fixed;
                                        top: 0;
                                        left: 0;
                                        background: white;
                                        box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
                                        z-index: 1000;
                                    }

                                    .header-left {
                                        width: 210px;
                                        background: #020248;
                                        display: flex;
                                        align-items: center;
                                        justify-content: space-around;
                                        height: 100%;
                                        border-right: 1px solid black;
                                    }

                                    .header-left img {
                                        max-height: 60px;
                                        width: auto;
                                    }

                                    .header-right {
                                        width: calc(100% - 210px);
                                        display: flex;
                                        align-items: center;
                                        padding: 0 20px;
                                        border-bottom: 1px solid #eee;
                                    }

                                    .header-title {
                                        font-size: 1.3rem;
                                        font-weight: bold;
                                        color: #333;
                                    }

                                    .spacer {
                                        flex-grow: 1;
                                    }

                                    .user-menu {
                                        display: flex;
                                        align-items: center;
                                        gap: 10px;
                                        color: #333;
                                    }

                                    .user-img {
                                        width: 35px;
                                        height: 35px;
                                        border-radius: 50%;
                                    }

                                    /* Sidebar */
                                    .sidebar {
                                        width: 210px;
                                        background-color: #020248;
                                        padding-top: 60px;
                                        position: fixed;
                                        top: 0;
                                        left: 0;
                                        height: 100vh;
                                        overflow-y: auto;
                                        box-shadow: 2px 0 5px rgba(0, 0, 0, 0.1);
                                        transition: width 0.3s ease;
                                    }

                                    .sidebar-menu {
                                        list-style: none;
                                        padding: 0;
                                        margin: 0;
                                    }

                                    .sidebar-menu li {
                                        margin-bottom: 2px;
                                    }

                                    .sidebar-menu a {
                                        display: block;
                                        padding: 10px 15px;
                                        color: white;
                                        text-decoration: none;
                                        font-weight: 500;
                                        text-transform: uppercase;
                                        font-size: 14px;
                                        letter-spacing: 0.5px;
                                        border-bottom: 1px solid #bbb;
                                        transition: all 0.3s ease;
                                    }

                                    .sidebar-menu a:hover {
                                        background-color: rgba(255, 255, 255, 0.5);
                                        color: black;
                                        text-decoration: none;
                                    }

                                    .sidebar-menu a.active {
                                        background-color: rgba(255, 255, 255, 0.5);
                                        color: black !important;
                                    }

                                    /* Sidebar collapsed */
                                    body.sidebar-collapsed .sidebar {
                                        width: 0px;
                                        overflow: hidden;
                                    }

                                    body.sidebar-collapsed .sidebar .nav-link-text {
                                        display: none;
                                    }

                                    /* Scrollbar styles */
                                    .sidebar::-webkit-scrollbar {
                                        width: 6px;
                                    }

                                    .sidebar::-webkit-scrollbar-track {
                                        background: #f1f1f1;
                                    }

                                    .sidebar::-webkit-scrollbar-thumb {
                                        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                                        border-radius: 10px;
                                    }

                                    .sidebar::-webkit-scrollbar-thumb:hover {
                                        background: linear-gradient(135deg, #5a67d8 0%, #6b46c1 100%);
                                    }

                                    /* Content Area */
                                    #content {
                                        transition: margin-left 0.3s ease-in-out;
                                        background-color: #f4f6f9;
                                        padding: 20px !important;
                                        position: relative !important;
                                    }

                                    body:not(.sidebar-collapsed) #content {
                                        margin-left: 210px;
                                    }

                                    /* Footer */
                                    #footer {
                                        position: fixed;
                                        bottom: 10px;
                                        transition: all 0.3s ease;
                                    }

                                    body:not(.sidebar-collapsed) #footer {
                                        margin-left: 210px;
                                        width: calc(100% - 210px);
                                    }

                                    body.sidebar-collapsed #footer {
                                        margin-left: 70px;
                                        width: calc(100% - 70px);
                                    }

                                    /* Responsive */
                                    @media (max-width: 768px) {
                                        .header-left {
                                            width: 70px;
                                        }

                                        .header-right {
                                            width: calc(100% - 70px);
                                        }

                                        .sidebar {
                                            width: 100%;
                                            height: auto;
                                            position: relative;
                                            padding-top: 0;
                                        }

                                        body:not(.sidebar-collapsed) #content,
                                        body.sidebar-collapsed #content {
                                            margin-left: 0;
                                            padding: 70px 10px 10px 10px;
                                        }

                                        #footer {
                                            margin-left: 0 !important;
                                            width: 100% !important;
                                        }
                                    }

                                    .btnLogout {
                                        background-color: #020248;
                                        color: white !important;
                                        border: none;
                                        padding: 8px 15px;
                                        border-radius: 4px;
                                        cursor: pointer;
                                        font-size: 14px;
                                        margin-left: 15px;
                                        transition: background-color 0.3s ease;
                                    }

                                    .btnLogout:hover {
                                        background-color: #006666;
                                        /* Slightly darker teal on hover */
                                    }

                                    #userLogout a {
                                        color: white !important;
                                        text-decoration: none;
                                    }
                                    .sidebar-toggle {
                                        background-color: #ffffff;
                                        border: none;
                                        font-size: 30px;
                                        padding: 6px 10px;
                                        cursor: pointer;
                                        border-radius: 6px;
                                        box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
                                        transition: all 0.3s ease;
                                        color: #333;
                                    }

                                    .sidebar-toggle:hover {
                                        background-color: #f0f0f0;
                                        transform: scale(1.05);
                                    }

                                    .sidebar-toggle:focus {
                                        outline: none;
                                    }

                                </style>

                                <script>
                                    function toggleSidebar() {
                                        document.body.classList.toggle('sidebar-collapsed');

                                        const toggleBtn = document.getElementById('toggleIcon');
                                        const isCollapsed = document.body.classList.contains('sidebar-collapsed');

                                        // Update icon
                                        toggleBtn.innerHTML = isCollapsed ? '&#8594;' : '&#8592;';
                                    }


                                    document.addEventListener("DOMContentLoaded", function () {
                                        const currentPath = window.location.pathname;
                                        const sidebarLinks = document.querySelectorAll('.sidebar-menu a');

                                        sidebarLinks.forEach(link => {
                                            const linkPath = link.getAttribute('href');
                                            if (currentPath === linkPath || currentPath.startsWith(linkPath + "/")) {
                                                link.classList.add('active');
                                            }
                                        });
                                    });
                                </script>


                                <% class ModuleInfo { Integer id; String label; String url; String requiredPrivilege;
                                    public ModuleInfo(Integer id, String label, String url, String requiredPrivilege) {
                                    this.id=id; this.label=label; this.url=url;
                                    this.requiredPrivilege=requiredPrivilege; } public Integer getId() { return id; }
                                    public void setId(Integer id) { this.id=id; } public String getLabel() { return
                                    label; } public void setLabel(String label) { this.label=label; } public String
                                    getUrl() { return url; } public void setUrl(String url) { this.url=url; } public
                                    String getRequiredPrivilege() { return requiredPrivilege; } public void
                                    setRequiredPrivilege(String requiredPrivilege) {
                                    this.requiredPrivilege=requiredPrivilege; } @Override public String toString() {
                                    return "ModuleInfo{" + "id=" + id + ", label=" + label + ", url=" + url
                                    + ", requiredPrivilege=" + requiredPrivilege + '}' ; } } %>

                                    <% List<ModuleInfo> moduleList = new ArrayList<ModuleInfo>(); %>
                                            <openmrs:extensionPoint pointId="org.openmrs.gutter.tools" type="html">
                                                <% Object extObj=pageContext.getAttribute("extension"); String label=""
                                                    ; String url="" ; String requiredPrivilege="" ; if (extObj !=null) {
                                                    try { label=(String) PropertyUtils.getProperty(extObj, "label" );
                                                    url=(String) PropertyUtils.getProperty(extObj, "url" );
                                                    requiredPrivilege=(String)
                                                    PropertyUtils.getProperty(extObj, "requiredPrivilege" ); } catch
                                                    (Exception e) { e.printStackTrace(); } } 
													
                                                    int id = 99;
                                                    if ("Appointment".equals(label)) {
                                                        id = 2;
                                                    }
                                                else if ("Dashboard".equals(label)) {
                                                        id = 0;
                                                    }
                                                	else if ("Registration".equals(label)) {
                                                        id = 3;
                                                		url="findPatient.htm";
                                                    }
                                                	 else if ("Patient-Tracker".equals(label)) {
                                                        id = 4;
                                                    }else if ("Health-Card".equals(label)) {
                                                        id = 5;
                                                    }
                                                	else if ("OPD-Bill".equals(label)) {
                                                        id = 7;
                                                    }
                                                	else if ("IPD-Bill".equals(label)) {
                                                        id = 8;
                                                    }
                                                	
                                                	else if ("Emergency".equals(label)) {
                                                        id = 9;
                                                    }
                                                	
                                                	else if ("Physiotherapy".equals(label)) {
                                                        id = 10;
                                                    }
                                                	else if ("Dialysis".equals(label)) {
                                                        id = 11;
                                                    }

                                                	else if ("Prescription".equals(label)) {
                                                        id = 13;
                                                    }
                                                		else if ("IPD".equals(label)) {
                                                        id = 14;
                                                    }
                                                	else if ("Emergency Treatment".equals(label)) {
                                                        id = 15;
                                                			label="Emer. Treatment";
                                                    }
                                                	else if ("Phy. Treatment".equals(label)) {
                                                        id = 16;
                                                		label="Phy. Treatment";
                                                    }
                                                	else if ("Dia. Treatment".equals(label)) {
                                                        id = 17;
                                                    }
                                                		else if ("OT".equals(label)) {
                                                        id = 18;
                                                    }
                                                	else if ("Certificate".equals(label)) {
                                                        id = 19;
                                                    }
                                                	else if ("Laboratory".equals(label)) {
                                                        id = 21;
                                                    }
                                                	else if ("Lab-Tracker".equals(label)) {
                                                        id = 22;
                                                    }else if ("Radiology".equals(label)) {
                                                        id = 23;
                                                    }
                                                	else if ("Blood-Bank".equals(label)) {
                                                        id = 24;
                                                    }
                                                	else if ("Pharmacy".equals(label)) {
                                                        id = 26;
                                                    }
                                                	else if ("Cafeteria".equals(label)) {
                                                        id = 27;
                                                    }else if ("Inventory".equals(label)) {
                                                        id = 28;
                                                    }else if ("Optics".equals(label)) {
                                                        id = 29;
                                                    }
                                                	else if ("Reagent".equals(label)) {
                                                        id = 30;
                                                    }
                                                	else if ("Accounts".equals(label)) {
                                                        id = 32;
                                                    }	else if ("report.title".equals(label)) {
                                                        id = 33;
                                                		label="Report";
                                                }else if ("Market".equals(label)) {
                                                        id = 35;
                                                    }
                                                	else if ("SMS".equals(label)) {
                                                        id = 36;
                                                    }
                                                	else if ("Referral".equals(label)) {
                                                        id = 37;
                                                    }else if ("HRM".equals(label)) {
                                                        id = 39;
                                                    }
                                                	else if ("Dictionary".equals(label)) {
                                                        id = 40;
                                                    }else if ("Administration".equals(label)) {
                                                        id = 41;
                                                    } moduleList.add(new
                                                    ModuleInfo(id, label, url, requiredPrivilege));
                                                    request.setAttribute("moduleList", moduleList); String
                                                    givenName=Context.getAuthenticatedUser().getPersonName().getGivenName();
                                                    String
                                                    middleName=Context.getAuthenticatedUser().getPersonName().getMiddleName();
                                                    String
                                                    familyName=Context.getAuthenticatedUser().getPersonName().getFamilyName();
                                                    StringBuilder loginNameBuilder=new StringBuilder(); if (givenName
                                                    !=null) { loginNameBuilder.append(givenName); } if (middleName
                                                    !=null && !middleName.trim().isEmpty()) { loginNameBuilder.append(" ").append(middleName);
}
if (familyName != null && !familyName.trim().isEmpty()) {
    loginNameBuilder.append(" ").append(familyName);
}

String loginName = loginNameBuilder.toString();

	
	
	request.setAttribute("loginName", givenName); %>
                                            </openmrs:extensionPoint>

                            <body style="background-color:#f4f6f9">
                                <header class="header">
                                    <!-- Left Section (Fixed 250px) -->
                                    <div class="header-left" style="background:white; ">
                                        <img style="padding:3px"
                                            src="<%= request.getContextPath() %>/images/hisLogoMedium.png" alt="Logo">
                                        <button class="sidebar-toggle" onclick="toggleSidebar()" id="toggleIcon">
                                                &#8592;
                                            </button>
                                    </div>
                                    <!-- Right Section (Takes remaining space) -->
                                    <div class="header-right">
                                        <div class="header-title">
                                            <span
                                                style="font-size:16px !important; font-family: Tahoma, sans-serif !important;">Welcome
                                                : ${loginName}</span>
                                        </div>
                                        <div class="spacer"></div>
                                        <div class="user-menu">
                                            <button class="btnLogout"> <span id="userLogout">
                                                    <a href='${pageContext.request.contextPath}/logout'>
                                                        <spring:message code="header.logout" />
                                                    </a>
                                                </span> </button>
                                        </div>
                                    </div>
                                </header>
                                <!-- Sidebar -->
                                <div class="sidebar">
                                    <ul class="sidebar-menu">
                                        <% List<ModuleInfo> _moduleList = (List<ModuleInfo>)
                                                request.getAttribute("moduleList");

                                                Collections.sort(_moduleList, new Comparator<ModuleInfo>() {
                                                    public int compare(ModuleInfo m1, ModuleInfo m2) {
                                                    return m1.getId().compareTo(m2.getId());
                                                    }
                                                    });
                                                    request.setAttribute("_moduleList", _moduleList);
                                                    for (ModuleInfo moduleInfo : _moduleList) {
                                                    %>

                                                    <openmrs:hasPrivilege
                                                        privilege="<%= moduleInfo.requiredPrivilege %>">
                                                        <% if(moduleInfo.url=="#" ) { %>
                                                            <li>
                                                                <span
                                                                    style="background-color: #cbe5f5 !important; padding: 5px 5px !important; color:black !important; display:block !important; 
							border-bottom:2px solid green !important; border-right:1px solid black !important; height: 30px !important; font-size:14px !important;">
                                                                    <%= moduleInfo.label %>
                                                                </span>
                                                            </li>
                                                            <% } %>
                                                                <% if(moduleInfo.url!="#" ) { %>
                                                                    <li>
                                                                        <a style="border-bottom:1px solid #eee !important"
                                                                            class="nav-link"
                                                                            href="${pageContext.request.contextPath}/<%= moduleInfo.url %>">
                                                                            <%= moduleInfo.label %>
                                                                        </a>
                                                                    </li>
                                                                    <% } %>

                                                    </openmrs:hasPrivilege>
                                                    <% } %>

                                                        <openmrs:hasPrivilege privilege="View Concepts Menu">
                                                            <li id="dictionaryNavLink">
                                                                <a href="${pageContext.request.contextPath}/dictionary">
                                                                    <spring:message code="Navigation.dictionary" />
                                                                </a>
                                                            </li>
                                                        </openmrs:hasPrivilege>
                                                        <openmrs:hasPrivilege privilege="View Administration Functions">
                                                            <li id="administrationNavLink">
                                                                <a href="${pageContext.request.contextPath}/admin">
                                                                    <spring:message code="Navigation.administration" />
                                                                </a>
                                                            </li>
                                                        </openmrs:hasPrivilege>

                                    </ul>

                                </div>

                                <div id="content" class="content-full">