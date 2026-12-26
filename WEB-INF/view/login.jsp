<%@ include file="/WEB-INF/template/include.jsp" %>

<spring:message var="pageTitle" code="login.title" scope="page"/>
<%@ include file="/WEB-INF/template/headerMinimal.jsp" %>

<br>
<img style="padding-left:47%" src="${pageContext.request.contextPath}/images/hisLogoMedium.png"></img>

<openmrs:portlet url="login"/>
		
<%@ include file="/WEB-INF/template/footer.jsp" %>