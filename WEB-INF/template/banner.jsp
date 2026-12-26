<div id="banner">
<!-- <a href="<spring:theme code="url.organization" />">
  <div id="logosmall"><img src="<%= request.getContextPath() %><spring:theme code="image.logo.text.small" />" alt="OpenMRS Logo" border="0"/></div>
</a> --> 
<table id="bannerbar">
  <tr>
    <td class="td1">
    </td>
	<br>
	<td id="barcell">
        <div class="new">
         
        <openmrs:hasPrivilege privilege="View Navigation Menu">
				<%@ include file="/WEB-INF/template/gutter.jsp" %>
		</openmrs:hasPrivilege>
        </div>
    </td>
  </tr>
</table>
</div>

<style>
 
.tabs-style-bar {

	background-image: -webkit-linear-gradient(top, #3498db, #2980b9);
	background-image: -moz-linear-gradient(top, #3498db, #2980b9);
	background-image: -ms-linear-gradient(top, #3498db, #2980b9);
	background-image: -o-linear-gradient(top, #3498db, #2980b9);
	background-image: linear-gradient(to bottom, #3498db, #2980b9);
	
	height:45px;
	width:100%;
	margin-left: 0px;
    font-family: Verdana,Arial,Helvetica,sans-serif;
	} 
	
new{	
	background: #50a3a2;
  background: -webkit-linear-gradient(top left, #50a3a2 0%, #53e3a6 100%);
  background: linear-gradient(to bottom right, #50a3a2 0%, #53e3a6 100%);
	}
	
	
</style>