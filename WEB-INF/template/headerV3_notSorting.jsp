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
                <link rel="icon" type="image/png" href="<openmrs:contextPath/>/images/openmrs-favicon.png">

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
                        background: teal;
                        display: flex;
                        align-items: center;
                        justify-content: center;
                        height: 100%;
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
                        background-color: teal;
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
                        width: 70px;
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
                        padding: 70px 20px 20px 20px;
                        min-height: 100vh;
                    }

                    body:not(.sidebar-collapsed) #content {
                        margin-left: 210px;
                    }

                    body.sidebar-collapsed #content {
                        margin-left: 70px;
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
    background-color: teal;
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
    background-color: #006666; /* Slightly darker teal on hover */
}

#userLogout a {
    color: white !important;
    text-decoration: none;
}
 
                </style>


                <script>
                    function toggleSidebar() {
                        document.body.classList.toggle('sidebar-collapsed');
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

            <body style="background-color:#f4f6f9">
               <header class="header">
            <!-- Left Section (Fixed 250px) -->
            <div class="header-left">
                <img src="<%= request.getContextPath() %>/images/hisLogoMedium.jpg" alt="Logo">
            </div>
            <!-- Right Section (Takes remaining space) -->
            <div class="header-right">
                <div class="header-title">
                    <!--<button class="sidebar-toggle" onclick="toggleSidebar()">
                                &#9776; </button> -->
                    ${moduleName}
                </div>
                <div class="spacer"></div>
                <div class="user-menu">
                    <span> ${authenticatedUser.personName}</span>
                    <button class="btnLogout"> <span id="userLogout">
						<a href='${pageContext.request.contextPath}/logout'><spring:message code="header.logout" /></a>
					</span> </button>
                </div>
            </div>
        </header>
 
                    <!-- Sidebar -->
                    <div class="sidebar">
                        <ul class="sidebar-menu">
                            <li id="homeNavLink">
                                <a href="${pageContext.request.contextPath}/">
                                    <spring:message code="Navigation.home" />
                                </a>
                            </li>


                            <openmrs:extensionPoint pointId="org.openmrs.gutter.tools" type="html">
                                <openmrs:hasPrivilege privilege="${extension.requiredPrivilege}">
                                    <li>
                                        <a class="nav-link" href="${pageContext.request.contextPath}/${extension.url}">
                                            <spring:message code="${extension.label}" />
                                        </a>
                                    </li>
                                </openmrs:hasPrivilege>
                            </openmrs:extensionPoint>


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