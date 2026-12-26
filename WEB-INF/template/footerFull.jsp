		<br/>
		</div>
	</div>

	<div id="footer">
		<div id="footerInner">
		
			<span id="localeOptions">
				<%  //removes last instance of lang= from querystring and encodes the url to avoid xml problems
					String qs = org.apache.commons.lang.StringEscapeUtils.escapeXml(request.getQueryString());
					if (qs == null)
						qs = "";
					int i = qs.lastIndexOf("&amp;lang=");
					if (i == -1)
						i = qs.length();
					 
					pageContext.setAttribute("openmrsVersion", org.openmrs.util.OpenmrsConstants.OPENMRS_VERSION);
					pageContext.setAttribute("locale", org.openmrs.api.context.Context.getLocale());
				%>
		 
			</span>	
			
		<span id="codeVersion">&copy; ANGT, All Rights Reserved &nbsp;<spring:message code="footer.version"/>: ${openmrsVersion}</span>
	    <span id="codeVersion" style="font-weight:bold; font-size:16px;color:red;">&copy; Hotline :01977605434/01309605434</span>
		
		</div>
	</div>

</body>
</html>