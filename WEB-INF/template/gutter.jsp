
<style>
.navList1 {
		background: #50a3a2;
		width:100%;
		margin: 0px;
	}
	.navList1 li {
		display: inline-block;
		line-height: 1.5em; 
		font-size: 16px;
        font-family: sans-serif;
		text-decoration: none;
	}
	.navList1  a:link, .navList1 a:visited{
	 background: #50a3a2;
	padding: 8px 10px 9px 15px;
	color: white; 
	border-right:3px solid #CCCCCC;
	text-decoration: none;	 
  } 
  	.navList1  a:hover {
	text-decoration: none;
	background: #50a3a2;
  background: -webkit-linear-gradient(top left, #50a3a2 0%, #53e3a6 100%);
  background: linear-gradient(to bottom right, #53e3a6 0%, #46BEBC 100%);
  background: linear-gradient(to top left, #1E6F6E 50%, #1E6F6E 100%);
  border-radius:4px;
  font-weight:bold;
	padding: 8px 10px 10px 10px;
	}
</style>

<ul class="navList1">	<li id="homeNavLink">
		<a href="${pageContext.request.contextPath}/"><spring:message code="Navigation.home"/></a>
	</li> 
	<openmrs:hasPrivilege privilege="Add Patients">
	<li id="findPatientNavLink">
		<a href="${pageContext.request.contextPath}/findPatient.htm">
				<spring:message code="Navigation.findCreatePatient"/>
			<!--  <openmrs:hasPrivilege privilege="Add Patients" inverse="true">
				<spring:message code="Navigation.findPatient"/>
			</openmrs:hasPrivilege> -->
		</a>
	</li> 
	</openmrs:hasPrivilege>
	<openmrs:hasPrivilege privilege="View Concepts Menu">
		<li id="dictionaryNavLink">
			<a href="${pageContext.request.contextPath}/dictionary"><spring:message code="Navigation.dictionary"/></a>
		</li> 
	</openmrs:hasPrivilege>
	<openmrs:extensionPoint pointId="org.openmrs.gutter.tools" type="html">
		<openmrs:hasPrivilege privilege="${extension.requiredPrivilege}">
			<li>
			<a href="${pageContext.request.contextPath}/${extension.url}"><spring:message code="${extension.label}"/></a>
			</li> 
		</openmrs:hasPrivilege>
	</openmrs:extensionPoint>
	<openmrs:hasPrivilege privilege="View Administration Functions">
		<li id="administrationNavLink">
			<a href="${pageContext.request.contextPath}/admin"><spring:message code="Navigation.administration"/></a>
		</li> 
	</openmrs:hasPrivilege>
</ul>
<br>