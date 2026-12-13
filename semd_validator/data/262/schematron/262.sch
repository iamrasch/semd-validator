<schema xmlns="http://purl.oclc.org/dsdl/schematron" queryBinding="xslt2">
	<ns prefix="xsi" uri="http://www.w3.org/2001/XMLSchema-instance"/>
	<ns prefix="identity" uri="urn:hl7-ru:identity"/>
	<ns prefix="address" uri="urn:hl7-ru:address"/>
	<ns prefix="medService" uri="urn:hl7-ru:medService"/>
	<ns prefix="fias" uri="urn:hl7-ru:fias"/>
	<pattern>
		<rule context="ClinicalDocument">
			<assert test="count(@nullFlavor)=0">Элемент ClinicalDocument не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(realmCode)=1">У1-1: Элемент ClinicalDocument ОБЯЗАН содержать один [1..1] элемент realmCode</assert>
			<assert test="count(typeId)=1">У1-2: Элемент ClinicalDocument ОБЯЗАН содержать один [1..1] элемент typeId</assert>
			<assert test="count(templateId)=1">У1-3: Элемент ClinicalDocument ОБЯЗАН содержать один [1..1] элемент templateId</assert>
			<assert test="count(id[substring(@root, string-length(@root) - 2)='.51'])=1">У1-4: Элемент ClinicalDocument ОБЯЗАН содержать один [1..1] элемент id (Элемент id обязан содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.51)</assert>
			<assert test="count(code)=1">У1-5: Элемент ClinicalDocument ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(title)=1">У1-6: Элемент ClinicalDocument ОБЯЗАН содержать один [1..1] элемент title</assert>
			<assert test="count(effectiveTime)=1">У1-7: Элемент ClinicalDocument ДОЛЖЕН содержать один [1..1] элемент effectiveTime</assert>
			<assert test="count(confidentialityCode)=1">У1-8: Элемент ClinicalDocument ОБЯЗАН содержать один [1..1] элемент confidentialityCode</assert>
			<assert test="count(languageCode)=1">У1-9: Элемент ClinicalDocument ОБЯЗАН содержать один [1..1] элемент languageCode</assert>
			<assert test="count(setId)=1">У1-10: Элемент ClinicalDocument ОБЯЗАН содержать один [1..1] элемент setId (Элемент setId обязан содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.50)</assert>
			<assert test="count(versionNumber)=1">У1-11: Элемент ClinicalDocument ОБЯЗАН содержать один [1..1] элемент versionNumber</assert>
			<assert test="count(recordTarget)=1">У1-12: Элемент ClinicalDocument ОБЯЗАН содержать один [1..1] элемент recordTarget</assert>
			<assert test="count(author)=1">У1-13: Элемент ClinicalDocument ОБЯЗАН содержать один [1..1] элемент author</assert>
			<assert test="count(custodian)=1">У1-14: Элемент ClinicalDocument ОБЯЗАН содержать один [1..1] элемент custodian</assert>
			<assert test="count(informationRecipient[intendedRecipient/receivedOrganization/id/@root='1.2.643.5.1.13'])=1">У1-15: Элемент ClinicalDocument ОБЯЗАН содержать один [1..1] элемент informationRecipient</assert>
			<assert test="count(informationRecipient[not(intendedRecipient/receivedOrganization/id/@root='1.2.643.5.1.13')])>=0">У1-16: Элемент ClinicalDocument МОЖЕТ содержать произвольное количество [0..*] элементов informationRecipient</assert>
			<assert test="count(legalAuthenticator)=1">У1-17: Элемент ClinicalDocument ОБЯЗАН содержать один [1..1] элемент legalAuthenticator</assert>
			<assert test="count(participant[@typeCode='IND'])>=0 and count(participant[@typeCode='IND'])&lt;=1">У1-18: Элемент ClinicalDocument МОЖЕТ содержать не более одного [0..1] элемента participant</assert>
			<assert test="count(participant[@typeCode='REF'])>=0 and count(participant[@typeCode='REF'])&lt;=1">У1-19: Элемент ClinicalDocument МОЖЕТ содержать не более одного [0..1] элемента participant</assert>
			<assert test="count(inFulfillmentOf)>=0 and count(inFulfillmentOf)&lt;=1">У1-20: Элемент ClinicalDocument МОЖЕТ содержать не более одного [0..1] элемента inFulfillmentOf</assert>
			<assert test="count(documentationOf)=1">У1-21: Элемент ClinicalDocument ОБЯЗАН содержать один [1..1] элемент documentationOf</assert>
			<assert test="count(componentOf)=1">У1-22: Элемент ClinicalDocument ОБЯЗАН содержать один [1..1] элемент componentOf</assert>
			<assert test="count(component)=1">У1-23: Элемент ClinicalDocument ОБЯЗАН содержать один [1..1] элемент component</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/realmCode">
			<assert test="count(@nullFlavor)=0">У1-1: Элемент realmCode не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='RU'">У1-1: Элемент realmCode обязан содержать один атрибут @code со значением "RU"</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/typeId">
			<assert test="count(@nullFlavor)=0">У1-2: Элемент typeId не должен иметь атрибут @nullFlavor</assert>
			<assert test="@root='2.16.840.1.113883.1.3'">У1-2: Элемент typeId обязан содержать один атрибут @root со значением "2.16.840.1.113883.1.3"</assert>
			<assert test="@extension='POCD_MT000040'">У1-2: Элемент typeId обязан содержать один атрибут @extension со значением "POCD_MT000040"</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/templateId">
			<assert test="count(@nullFlavor)=0">У1-3: Элемент templateId не должен иметь атрибут @nullFlavor</assert>
			<assert test="@root='1.2.643.5.1.13.13.15.123.1'">У1-3: Элемент templateId обязан содержать один атрибут @root со значением "1.2.643.5.1.13.13.15.123.1"</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/id[substring(@root, string-length(@root) - 2)='.51']">
			<assert test="count(@nullFlavor)=0">У1-4: Элемент id не должен иметь атрибут @nullFlavor</assert>
			<assert test="@root!=''">У1-4: Элемент id обязан содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.51</assert>
			<assert test="matches(@root,'^[0-2](\.([1-9][0-9]*|0))+\.51$')">У1-4: Элемент id обязан содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.51</assert>
			<assert test="@extension!=''">У1-4: Элемент id обязан содержать один атрибут @extension с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/code">
			<assert test="count(@nullFlavor)=0">У1-5: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code!=''">У1-5: Элемент code обязан содержать один атрибут @code с не пустым значением; допустимые значения: "262", "510"</assert>
			<assert test="@codeSystem!=''">У1-5: Элемент code обязан содержать один атрибут @codeSystem с не пустым значением; допустимые значения: "1.2.643.5.1.13.13.11.1520", "1.2.643.5.1.13.13.11.1522"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.11.1520', '1.2.643.5.1.13.13.11.1522']">У1-5: Элемент code обязан содержать один атрибут @codeSystem с не пустым значением; допустимые значения: "1.2.643.5.1.13.13.11.1520", "1.2.643.5.1.13.13.11.1522"</assert>
			<assert test="@codeSystemVersion!=''">У1-5: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@codeSystemName!=''">У1-5: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У1-5: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="count(translation)=1">У1-5.1: Элемент code ОБЯЗАН содержать один [1..1] элемент translation</assert>
		</rule>
	</pattern>
	<!-- Альтернатива У1-5 -->
	<pattern>
		<rule context="ClinicalDocument/code[@codeSystem=['1.2.643.5.1.13.13.11.1520','1.2.643.5.1.13.13.99.2.41']]">
			<assert test="@code='262'">У1-5: Элемент code обязан содержать один атрибут @code со значением "262"</assert>
		</rule>
	</pattern>
	<!-- Альтернатива У1-5 -->
	<pattern>
		<rule context="ClinicalDocument/code[@codeSystem=['1.2.643.5.1.13.13.11.1522','1.2.643.5.1.13.2.1.1.646','1.2.643.5.1.13.13.11.1115','1.2.643.5.1.13.13.99.2.195']]">
			<assert test="@code='510'">У1-5: Элемент code обязан содержать один атрибут @code со значением "510"</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/code/translation">
			<assert test="count(@nullFlavor)=0">У1-5.1: Элемент translation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='123'">У1-5.1: Элемент translation обязан содержать один атрибут @code со значением "123"</assert>
			<assert test="@codeSystem='1.2.643.5.1.13.13.99.2.1079'">У1-5.1: Элемент translation обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.1079"</assert>
			<assert test="@codeSystemName!=''">У1-5.1: Элемент translation обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У1-5.1: Элемент translation обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У1-5.1: Элемент translation обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/title">
			<assert test="count(@nullFlavor)=0">У1-6: Элемент title не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У1-6: Элемент title должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/effectiveTime[not(@nullFlavor)]">
			<assert test="@value!=''">У1-7: Элемент effectiveTime должен содержать один атрибут @value с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/effectiveTime[@nullFlavor]">
			<assert test="count(@value)=0">Атрибут @nullFlavor не должен быть представлен совместно с атрибутом @value</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/confidentialityCode">
			<assert test="count(@nullFlavor)=0">У1-8: Элемент confidentialityCode не должен иметь атрибут @nullFlavor</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.285','1.2.643.5.1.13.2.1.1.1504.9','2.16.840.1.113883.2.35.10.9','1.2.643.5.1.13.13.11.1116']">У1-8: Элемент confidentialityCode обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.285"</assert>
			<assert test="@codeSystemName!=''">У1-8: Элемент confidentialityCode обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@code!=''">У1-8: Элемент confidentialityCode обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У1-8: Элемент confidentialityCode обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У1-8: Элемент confidentialityCode обязан содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/languageCode">
			<assert test="count(@nullFlavor)=0">У1-9: Элемент languageCode не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='ru-RU'">У1-9: Элемент languageCode обязан содержать один атрибут @code со значением "ru-RU"</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/setId">
			<assert test="count(@nullFlavor)=0">У1-10: Элемент setId не должен иметь атрибут @nullFlavor</assert>
			<assert test="@root!=''">У1-10: Элемент setId обязан содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.50</assert>
			<assert test="matches(@root,'^[0-2](\.([1-9][0-9]*|0))+\.50$')">У1-10: Элемент setId обязан содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.50</assert>
			<assert test="@extension!=''">У1-10: Элемент setId обязан содержать один атрибут @extension с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/versionNumber">
			<assert test="count(@nullFlavor)=0">У1-11: Элемент versionNumber не должен иметь атрибут @nullFlavor</assert>
			<assert test="@value!=''">У1-11: Элемент versionNumber обязан содержать один атрибут @value с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/recordTarget">
			<assert test="count(@nullFlavor)=0">У1-12: Элемент recordTarget не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(patientRole)=1">У1-12.1: Элемент recordTarget ОБЯЗАН содержать один [1..1] элемент patientRole</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/recordTarget/patientRole">
			<assert test="count(@nullFlavor)=0">У1-12.1: Элемент patientRole не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(id[substring(@root, string-length(@root) - 2)='.10'])=1">У1-12.1.1: Элемент patientRole ОБЯЗАН содержать один [1..1] элемент id (Элемент id обязан содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.10)</assert>
			<assert test="count(id[2])=1">У1-12.1.2: Элемент patientRole ДОЛЖЕН содержать один [1..1] элемент id (СНИЛС пациента)</assert>
			<assert test="count(identity:IdentityDoc)=1">У1-12.1.3: Элемент patientRole ДОЛЖЕН содержать один [1..1] элемент identity:IdentityDoc</assert>
			<assert test="count(identity:InsurancePolicy)=1">У1-12.1.4: Элемент patientRole ДОЛЖЕН содержать один [1..1] элемент identity:InsurancePolicy</assert>
			<assert test="count(addr)>=1 and count(addr)&lt;=2">У1-12.1.5: Элемент patientRole ДОЛЖЕН содержать от одного до двух [1..2] элементов addr</assert>
			<assert test="count(telecom)>=0">У1-12.1.6: Элемент patientRole МОЖЕТ содержать произвольное количество [0..*] элементов telecom</assert>
			<assert test="count(patient)=1">У1-12.1.7: Элемент patientRole ОБЯЗАН содержать один [1..1] элемент patient</assert>
			<assert test="count(providerOrganization)=1">У1-12.1.8: Элемент patientRole ОБЯЗАН содержать один [1..1] элемент providerOrganization</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/recordTarget/patientRole/id[substring(@root, string-length(@root) - 2)='.10']">
			<assert test="count(@nullFlavor)=0">У1-12.1.1: Элемент id не должен иметь атрибут @nullFlavor</assert>
			<assert test="@root!=''">У1-12.1.1: Элемент id обязан содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.10</assert>
			<assert test="matches(@root,'^[0-2](\.([1-9][0-9]*|0))+\.10$')">У1-12.1.1: Элемент id обязан содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.10</assert>
			<assert test="@extension!=''">У1-12.1.1: Элемент id обязан содержать один атрибут @extension с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/recordTarget/patientRole/id[2][not(@nullFlavor)]">
			<assert test="@root='1.2.643.100.3'">У1-12.1.2: Элемент id должен содержать один атрибут @root со значением "1.2.643.100.3"</assert>
			<assert test="@extension!=''">У1-12.1.2: Элемент id должен содержать один атрибут @extension с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/recordTarget/patientRole/id[2][@nullFlavor]">
			<assert test="count(@extension)=0">Атрибут @nullFlavor не должен быть представлен совместно с атрибутом @extension</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/recordTarget/patientRole/identity:IdentityDoc[not(@nullFlavor)]">
			<assert test="count(identity:IdentityCardType)=1">У1-12.1.3.1: Элемент identity:IdentityDoc ОБЯЗАН содержать один [1..1] элемент identity:IdentityCardType</assert>
			<assert test="count(identity:Series)=1">У1-12.1.3.2: Элемент identity:IdentityDoc ДОЛЖЕН содержать один [1..1] элемент identity:Series</assert>
			<assert test="count(identity:Number)=1">У1-12.1.3.3: Элемент identity:IdentityDoc ОБЯЗАН содержать один [1..1] элемент identity:Number</assert>
			<assert test="count(identity:IssueOrgName)=1">У1-12.1.3.4: Элемент identity:IdentityDoc ДОЛЖЕН содержать один [1..1] элемент identity:IssueOrgName</assert>
			<assert test="count(identity:IssueOrgCode)=1">У1-12.1.3.5: Элемент identity:IdentityDoc ДОЛЖЕН содержать один [1..1] элемент identity:IssueOrgCode</assert>
			<assert test="count(identity:IssueDate)=1">У1-12.1.3.6: Элемент identity:IdentityDoc ОБЯЗАН содержать один [1..1] элемент identity:IssueDate</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/recordTarget/patientRole/identity:IdentityDoc/identity:IdentityCardType">
			<assert test="count(@nullFlavor)=0">У1-12.1.3.1: Элемент identity:IdentityCardType не должен иметь атрибут @nullFlavor</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.48','1.2.643.5.1.13.13.11.1011','1.2.643.5.1.13.2.1.1.736']">У1-12.1.3.1: Элемент identity:IdentityCardType обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.48"</assert>
			<assert test="@codeSystemName!=''">У1-12.1.3.1: Элемент identity:IdentityCardType обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@code!=''">У1-12.1.3.1: Элемент identity:IdentityCardType обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У1-12.1.3.1: Элемент identity:IdentityCardType обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У1-12.1.3.1: Элемент identity:IdentityCardType обязан содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/recordTarget/patientRole/identity:IdentityDoc/identity:Series[not(@nullFlavor)]">
			<assert test=".!=''">У1-12.1.3.2: Элемент identity:Series должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/recordTarget/patientRole/identity:IdentityDoc/identity:Number">
			<assert test="count(@nullFlavor)=0">У1-12.1.3.3: Элемент identity:Number не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У1-12.1.3.3: Элемент identity:Number должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/recordTarget/patientRole/identity:IdentityDoc/identity:IssueOrgName[not(@nullFlavor)]">
			<assert test=".!=''">У1-12.1.3.4: Элемент identity:IssueOrgName должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/recordTarget/patientRole/identity:IdentityDoc/identity:IssueOrgCode[not(@nullFlavor)]">
			<assert test=".!=''">У1-12.1.3.5: Элемент identity:IssueOrgCode должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/recordTarget/patientRole/identity:IdentityDoc/identity:IssueDate">
			<assert test="count(@nullFlavor)=0">У1-12.1.3.6: Элемент identity:IssueDate не должен иметь атрибут @nullFlavor</assert>
			<assert test="@value!=''">У1-12.1.3.6: Элемент identity:IssueDate обязан содержать один атрибут @value с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/recordTarget/patientRole/identity:InsurancePolicy[not(@nullFlavor)]">
			<assert test="count(identity:InsurancePolicyType)=1">У1-12.1.4.1: Элемент identity:InsurancePolicy ОБЯЗАН содержать один [1..1] элемент identity:InsurancePolicyType</assert>
			<assert test="count(identity:Series)>=0 and count(identity:Series)&lt;=1">У1-12.1.4.2: Элемент identity:InsurancePolicy МОЖЕТ содержать не более одного [0..1] элемента identity:Series</assert>
			<assert test="count(identity:Number)=1">У1-12.1.4.3: Элемент identity:InsurancePolicy ОБЯЗАН содержать один [1..1] элемент identity:Number</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/recordTarget/patientRole/identity:InsurancePolicy/identity:InsurancePolicyType">
			<assert test="count(@nullFlavor)=0">У1-12.1.4.1: Элемент identity:InsurancePolicyType не должен иметь атрибут @nullFlavor</assert>
			<assert test="@codeSystem='1.2.643.5.1.13.13.11.1035'">У1-12.1.4.1: Элемент identity:InsurancePolicyType обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.11.1035"</assert>
			<assert test="@codeSystemName!=''">У1-12.1.4.1: Элемент identity:InsurancePolicyType обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@code!=''">У1-12.1.4.1: Элемент identity:InsurancePolicyType обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У1-12.1.4.1: Элемент identity:InsurancePolicyType обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У1-12.1.4.1: Элемент identity:InsurancePolicyType обязан содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/recordTarget/patientRole/identity:InsurancePolicy/identity:Series">
			<assert test="count(@nullFlavor)=0">У1-12.1.4.2: Элемент identity:Series не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У1-12.1.4.2: Элемент identity:Series должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/recordTarget/patientRole/identity:InsurancePolicy/identity:Number">
			<assert test="count(@nullFlavor)=0">У1-12.1.4.3: Элемент identity:Number не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У1-12.1.4.3: Элемент identity:Number должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/recordTarget/patientRole/addr[not(@nullFlavor)]">
			<assert test="count(@use!='')=[0,1]">У1-12.1.5: Элемент addr должен содержать один атрибут @use с не пустым значением</assert>
			<assert test="if (@use) then @use!='' else(not(@use))">У1-12.1.5: Элемент addr должен содержать один атрибут @use с не пустым значением</assert>
			<assert test="count(address:Type)=1">У1-12.1.5.1: Элемент addr ОБЯЗАН содержать один [1..1] элемент address:Type</assert>
			<assert test="count(streetAddressLine)=1">У1-12.1.5.2: Элемент addr ОБЯЗАН содержать один [1..1] элемент streetAddressLine</assert>
			<assert test="count(address:stateCode)=1">У1-12.1.5.3: Элемент addr ОБЯЗАН содержать один [1..1] элемент address:stateCode</assert>
			<assert test="count(postalCode)=1">У1-12.1.5.4: Элемент addr ДОЛЖЕН содержать один [1..1] элемент postalCode</assert>
			<assert test="count(fias:Address)=1">У1-12.1.5.5: Элемент addr ДОЛЖЕН содержать один [1..1] элемент fias:Address</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/recordTarget/patientRole/addr/address:Type">
			<assert test="count(@nullFlavor)=0">У1-12.1.5.1: Элемент address:Type не должен иметь атрибут @nullFlavor</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.11.1504','1.2.643.5.1.13.13.11.1415','1.2.643.5.1.13.13.99.2.241']">У1-12.1.5.1: Элемент address:Type обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.11.1504"</assert>
			<assert test="@codeSystemName!=''">У1-12.1.5.1: Элемент address:Type обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@code!=''">У1-12.1.5.1: Элемент address:Type обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У1-12.1.5.1: Элемент address:Type обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У1-12.1.5.1: Элемент address:Type обязан содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/recordTarget/patientRole/addr/streetAddressLine">
			<assert test="count(@nullFlavor)=0">У1-12.1.5.2: Элемент streetAddressLine не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У1-12.1.5.2: Элемент streetAddressLine должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/recordTarget/patientRole/addr/address:stateCode">
			<assert test="count(@nullFlavor)=0">У1-12.1.5.3: Элемент address:stateCode не должен иметь атрибут @nullFlavor</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.206','1.2.643.5.1.13.13.11.1093']">У1-12.1.5.3: Элемент address:stateCode обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.206"</assert>
			<assert test="@codeSystemName!=''">У1-12.1.5.3: Элемент address:stateCode обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@code!=''">У1-12.1.5.3: Элемент address:stateCode обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У1-12.1.5.3: Элемент address:stateCode обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У1-12.1.5.3: Элемент address:stateCode обязан содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/recordTarget/patientRole/addr/postalCode[not(@nullFlavor)]">
			<assert test=".!=''">У1-12.1.5.4: Элемент postalCode должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/recordTarget/patientRole/addr/fias:Address[not(@nullFlavor)]">
			<assert test="count(fias:AOGUID)=1">У1-12.1.5.5.1: Элемент fias:Address ОБЯЗАН содержать один [1..1] элемент fias:AOGUID</assert>
			<assert test="count(fias:HOUSEGUID)=1">У1-12.1.5.5.2: Элемент fias:Address ДОЛЖЕН содержать один [1..1] элемент fias:HOUSEGUID</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/recordTarget/patientRole/addr/fias:Address/fias:AOGUID">
			<assert test="count(@nullFlavor)=0">У1-12.1.5.5.1: Элемент fias:AOGUID не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У1-12.1.5.5.1: Элемент fias:AOGUID должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/recordTarget/patientRole/addr/fias:Address/fias:HOUSEGUID[not(@nullFlavor)]">
			<assert test=".!=''">У1-12.1.5.5.2: Элемент fias:HOUSEGUID должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/recordTarget/patientRole/telecom">
			<assert test="count(@nullFlavor)=0">У1-12.1.6: Элемент telecom не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(@use!='')=[0,1]">У1-12.1.6: Элемент telecom должен содержать один атрибут @use с не пустым значением</assert>
			<assert test="if (@use) then @use!='' else(not(@use))">У1-12.1.6: Элемент telecom должен содержать один атрибут @use с не пустым значением</assert>
			<assert test="@value!=''">У1-12.1.6: Элемент telecom обязан содержать один атрибут @value с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/recordTarget/patientRole/patient">
			<assert test="count(@nullFlavor)=0">У1-12.1.7: Элемент patient не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(name)=1">У1-12.1.7.1: Элемент patient ОБЯЗАН содержать один [1..1] элемент name</assert>
			<assert test="count(administrativeGenderCode)=1">У1-12.1.7.2: Элемент patient ОБЯЗАН содержать один [1..1] элемент administrativeGenderCode</assert>
			<assert test="count(birthTime)=1">У1-12.1.7.3: Элемент patient ОБЯЗАН содержать один [1..1] элемент birthTime</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/recordTarget/patientRole/patient/name">
			<assert test="count(@nullFlavor)=0">У1-12.1.7.1: Элемент name не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(family)=1">У1-12.1.7.1.1: Элемент name ОБЯЗАН содержать один [1..1] элемент family</assert>
			<assert test="count(given)=1">У1-12.1.7.1.2: Элемент name ОБЯЗАН содержать один [1..1] элемент given</assert>
			<assert test="count(identity:Patronymic)>=0 and count(identity:Patronymic)&lt;=1">У1-12.1.7.1.3: Элемент name МОЖЕТ содержать не более одного [0..1] элемента identity:Patronymic</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/recordTarget/patientRole/patient/name/family">
			<assert test="count(@nullFlavor)=0">У1-12.1.7.1.1: Элемент family не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У1-12.1.7.1.1: Элемент family должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/recordTarget/patientRole/patient/name/given">
			<assert test="count(@nullFlavor)=0">У1-12.1.7.1.2: Элемент given не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У1-12.1.7.1.2: Элемент given должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/recordTarget/patientRole/patient/name/identity:Patronymic">
			<assert test="count(@nullFlavor)=0">У1-12.1.7.1.3: Элемент identity:Patronymic не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У1-12.1.7.1.3: Элемент identity:Patronymic должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/recordTarget/patientRole/patient/administrativeGenderCode">
			<assert test="count(@nullFlavor)=0">У1-12.1.7.2: Элемент administrativeGenderCode не должен иметь атрибут @nullFlavor</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.11.1040','1.2.643.5.1.13.2.1.1.156']">У1-12.1.7.2: Элемент administrativeGenderCode обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.11.1040"</assert>
			<assert test="@codeSystemName!=''">У1-12.1.7.2: Элемент administrativeGenderCode обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@code!=''">У1-12.1.7.2: Элемент administrativeGenderCode обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У1-12.1.7.2: Элемент administrativeGenderCode обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У1-12.1.7.2: Элемент administrativeGenderCode обязан содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/recordTarget/patientRole/patient/birthTime">
			<assert test="count(@nullFlavor)=0">У1-12.1.7.3: Элемент birthTime не должен иметь атрибут @nullFlavor</assert>
			<assert test="@value!=''">У1-12.1.7.3: Элемент birthTime обязан содержать один атрибут @value с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/recordTarget/patientRole/providerOrganization">
			<assert test="count(@nullFlavor)=0">У1-12.1.8: Элемент providerOrganization не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(id[not(@root='1.2.643.100.3')][not(@root='1.2.643.5.1.13.2.1.1.1504.101')][not(@root='1.2.643.5.1.13.13.17.1.1')])=1">У1-12.1.8.1: Элемент providerOrganization ОБЯЗАН содержать один [1..1] элемент id</assert>
			<assert test="count(id[@root='1.2.643.5.1.13.2.1.1.1504.101'])>=0 and count(id[@root='1.2.643.5.1.13.2.1.1.1504.101'])&lt;=1">У1-12.1.8.2: Элемент providerOrganization МОЖЕТ содержать не более одного [0..1] элемента id</assert>
			<assert test="count(identity:Props)=1">У1-12.1.8.3: Элемент providerOrganization ДОЛЖЕН содержать один [1..1] элемент identity:Props</assert>
			<assert test="count(identity:Dept)>=0 and count(identity:Dept)&lt;=1">У1-12.1.8.4: Элемент providerOrganization МОЖЕТ содержать не более одного [0..1] элемента identity:Dept</assert>
			<assert test="count(name)=1">У1-12.1.8.5: Элемент providerOrganization ОБЯЗАН содержать один [1..1] элемент name</assert>
			<assert test="count(telecom)>=0">У1-12.1.8.6: Элемент providerOrganization МОЖЕТ содержать произвольное количество [0..*] элементов telecom</assert>
			<assert test="count(addr)>=0 and count(addr)&lt;=1">У1-12.1.8.7: Элемент providerOrganization МОЖЕТ содержать не более одного [0..1] элемента addr</assert>
		</rule>
	</pattern>
	<!-- Альтернатива У1-12.1.8.4 -->
	<pattern>
		<rule context="ClinicalDocument/recordTarget/patientRole/providerOrganization[id[@extension][not(@root='1.2.643.100.3')][not(@root='1.2.643.5.1.13.2.1.1.1504.101')][not(@root='1.2.643.5.1.13.13.17.1.1')]]">
			<assert test="count(identity:Dept)=1">У1-12.1.8.4: Элемент identity:Dept обязан быть представлен</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/recordTarget/patientRole/providerOrganization/id[not(@root='1.2.643.100.3')][not(@root='1.2.643.5.1.13.2.1.1.1504.101')][not(@root='1.2.643.5.1.13.13.17.1.1')]">
			<assert test="count(@nullFlavor)=0">У1-12.1.8.1: Элемент id не должен иметь атрибут @nullFlavor</assert>
			<assert test="@root!=''">У1-12.1.8.1: Элемент id обязан содержать один атрибут @root с не пустым значением</assert>
			<assert test="count(@extension!='')=[0,1]">У1-12.1.8.1: Элемент id должен содержать один атрибут @extension с не пустым значением</assert>
			<assert test="if (@extension) then @extension!='' else(not(@extension))">У1-12.1.8.1: Элемент id должен содержать один атрибут @extension с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/recordTarget/patientRole/providerOrganization/id[@root='1.2.643.5.1.13.2.1.1.1504.101']">
			<assert test="count(@nullFlavor)=0">У1-12.1.8.2: Элемент id не должен иметь атрибут @nullFlavor</assert>
			<assert test="@root='1.2.643.5.1.13.2.1.1.1504.101'">У1-12.1.8.2: Элемент id обязан содержать один атрибут @root со значением "1.2.643.5.1.13.2.1.1.1504.101"</assert>
			<assert test="@extension!=''">У1-12.1.8.2: Элемент id обязан содержать один атрибут @extension с не пустым значением</assert>
			<assert test="@assigningAuthorityName!=''">У1-12.1.8.2: Элемент id обязан содержать один атрибут @assigningAuthorityName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/recordTarget/patientRole/providerOrganization/identity:Props[not(@nullFlavor)]">
			<assert test="count(identity:Ogrn)>=0 and count(identity:Ogrn)&lt;=1">У1-12.1.8.3.1: Элемент identity:Props МОЖЕТ содержать не более одного [0..1] элемента identity:Ogrn</assert>
			<assert test="count(identity:Ogrnip)>=0 and count(identity:Ogrnip)&lt;=1">У1-12.1.8.3.2: Элемент identity:Props МОЖЕТ содержать не более одного [0..1] элемента identity:Ogrnip</assert>
			<assert test="count(identity:Okpo)>=0 and count(identity:Okpo)&lt;=1">У1-12.1.8.3.3: Элемент identity:Props МОЖЕТ содержать не более одного [0..1] элемента identity:Okpo</assert>
			<assert test="count(identity:Okato)>=0 and count(identity:Okato)&lt;=1">У1-12.1.8.3.4: Элемент identity:Props МОЖЕТ содержать не более одного [0..1] элемента identity:Okato</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/recordTarget/patientRole/providerOrganization/identity:Props/identity:Ogrn">
			<assert test="count(@nullFlavor)=0">У1-12.1.8.3.1: Элемент identity:Ogrn не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У1-12.1.8.3.1: Элемент identity:Ogrn должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/recordTarget/patientRole/providerOrganization/identity:Props/identity:Ogrnip">
			<assert test="count(@nullFlavor)=0">У1-12.1.8.3.2: Элемент identity:Ogrnip не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У1-12.1.8.3.2: Элемент identity:Ogrnip должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/recordTarget/patientRole/providerOrganization/identity:Props/identity:Okpo">
			<assert test="count(@nullFlavor)=0">У1-12.1.8.3.3: Элемент identity:Okpo не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У1-12.1.8.3.3: Элемент identity:Okpo должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/recordTarget/patientRole/providerOrganization/identity:Props/identity:Okato">
			<assert test="count(@nullFlavor)=0">У1-12.1.8.3.4: Элемент identity:Okato не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У1-12.1.8.3.4: Элемент identity:Okato должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/recordTarget/patientRole/providerOrganization/identity:Dept">
			<assert test="count(@nullFlavor)=0">У1-12.1.8.4: Элемент identity:Dept не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У1-12.1.8.4: Элемент identity:Dept должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/recordTarget/patientRole/providerOrganization/name">
			<assert test="count(@nullFlavor)=0">У1-12.1.8.5: Элемент name не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У1-12.1.8.5: Элемент name должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/recordTarget/patientRole/providerOrganization/telecom">
			<assert test="count(@nullFlavor)=0">У1-12.1.8.6: Элемент telecom не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(@use!='')=[0,1]">У1-12.1.8.6: Элемент telecom должен содержать один атрибут @use с не пустым значением</assert>
			<assert test="if (@use) then @use!='' else(not(@use))">У1-12.1.8.6: Элемент telecom должен содержать один атрибут @use с не пустым значением</assert>
			<assert test="@value!=''">У1-12.1.8.6: Элемент telecom обязан содержать один атрибут @value с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/recordTarget/patientRole/providerOrganization/addr">
			<assert test="count(@nullFlavor)=0">У1-12.1.8.7: Элемент addr не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(@use!='')=[0,1]">У1-12.1.8.7: Элемент addr должен содержать один атрибут @use с не пустым значением</assert>
			<assert test="if (@use) then @use!='' else(not(@use))">У1-12.1.8.7: Элемент addr должен содержать один атрибут @use с не пустым значением</assert>
			<assert test="count(streetAddressLine)=1">У1-12.1.8.7.1: Элемент addr ОБЯЗАН содержать один [1..1] элемент streetAddressLine</assert>
			<assert test="count(address:stateCode)=1">У1-12.1.8.7.2: Элемент addr ОБЯЗАН содержать один [1..1] элемент address:stateCode</assert>
			<assert test="count(postalCode)=1">У1-12.1.8.7.3: Элемент addr ДОЛЖЕН содержать один [1..1] элемент postalCode</assert>
			<assert test="count(fias:Address)=1">У1-12.1.8.7.4: Элемент addr ДОЛЖЕН содержать один [1..1] элемент fias:Address</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/recordTarget/patientRole/providerOrganization/addr/streetAddressLine">
			<assert test="count(@nullFlavor)=0">У1-12.1.8.7.1: Элемент streetAddressLine не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У1-12.1.8.7.1: Элемент streetAddressLine должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/recordTarget/patientRole/providerOrganization/addr/address:stateCode">
			<assert test="count(@nullFlavor)=0">У1-12.1.8.7.2: Элемент address:stateCode не должен иметь атрибут @nullFlavor</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.206','1.2.643.5.1.13.13.11.1093']">У1-12.1.8.7.2: Элемент address:stateCode обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.206"</assert>
			<assert test="@codeSystemName!=''">У1-12.1.8.7.2: Элемент address:stateCode обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@code!=''">У1-12.1.8.7.2: Элемент address:stateCode обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У1-12.1.8.7.2: Элемент address:stateCode обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У1-12.1.8.7.2: Элемент address:stateCode обязан содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/recordTarget/patientRole/providerOrganization/addr/postalCode[not(@nullFlavor)]">
			<assert test=".!=''">У1-12.1.8.7.3: Элемент postalCode должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/recordTarget/patientRole/providerOrganization/addr/fias:Address[not(@nullFlavor)]">
			<assert test="count(fias:AOGUID)=1">У1-12.1.8.7.4.1: Элемент fias:Address ОБЯЗАН содержать один [1..1] элемент fias:AOGUID</assert>
			<assert test="count(fias:HOUSEGUID)=1">У1-12.1.8.7.4.2: Элемент fias:Address ДОЛЖЕН содержать один [1..1] элемент fias:HOUSEGUID</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/recordTarget/patientRole/providerOrganization/addr/fias:Address/fias:AOGUID">
			<assert test="count(@nullFlavor)=0">У1-12.1.8.7.4.1: Элемент fias:AOGUID не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У1-12.1.8.7.4.1: Элемент fias:AOGUID должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/recordTarget/patientRole/providerOrganization/addr/fias:Address/fias:HOUSEGUID[not(@nullFlavor)]">
			<assert test=".!=''">У1-12.1.8.7.4.2: Элемент fias:HOUSEGUID должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/author">
			<assert test="count(@nullFlavor)=0">У1-13: Элемент author не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(time)=1">У1-13.1: Элемент author ДОЛЖЕН содержать один [1..1] элемент time</assert>
			<assert test="count(assignedAuthor)=1">У1-13.2: Элемент author ОБЯЗАН содержать один [1..1] элемент assignedAuthor</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/author/time">
			<assert test="@nullFlavor='NI'">У1-13.1: Элемент time обязан содержать один атрибут @nullFlavor со значением "NI"</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/author/assignedAuthor">
			<assert test="count(@nullFlavor)=0">У1-13.2: Элемент assignedAuthor не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(id[substring(@root, string-length(@root) - 2)='.70'])=1">У1-13.2.1: Элемент assignedAuthor ОБЯЗАН содержать один [1..1] элемент id (Элемент id обязан содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.70)</assert>
			<assert test="count(id[@root='1.2.643.100.3'])=1">У1-13.2.2: Элемент assignedAuthor ОБЯЗАН содержать один [1..1] элемент id</assert>
			<assert test="count(code)=1">У1-13.2.3: Элемент assignedAuthor ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(addr)>=0 and count(addr)&lt;=1">У1-13.2.4: Элемент assignedAuthor МОЖЕТ содержать не более одного [0..1] элемента addr</assert>
			<assert test="count(telecom)>=0">У1-13.2.5: Элемент assignedAuthor МОЖЕТ содержать произвольное количество [0..*] элементов telecom</assert>
			<assert test="count(assignedPerson)=1">У1-13.2.6: Элемент assignedAuthor ОБЯЗАН содержать один [1..1] элемент assignedPerson</assert>
			<assert test="count(representedOrganization)>=0 and count(representedOrganization)&lt;=1">У1-13.2.7: Элемент assignedAuthor МОЖЕТ содержать не более одного [0..1] элемента representedOrganization</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/author/assignedAuthor/id[substring(@root, string-length(@root) - 2)='.70']">
			<assert test="count(@nullFlavor)=0">У1-13.2.1: Элемент id не должен иметь атрибут @nullFlavor</assert>
			<assert test="@root!=''">У1-13.2.1: Элемент id обязан содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.70</assert>
			<assert test="matches(@root,'^[0-2](\.([1-9][0-9]*|0))+\.70$')">У1-13.2.1: Элемент id обязан содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.70</assert>
			<assert test="@extension!=''">У1-13.2.1: Элемент id обязан содержать один атрибут @extension с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/author/assignedAuthor/id[@root='1.2.643.100.3']">
			<assert test="count(@nullFlavor)=0">У1-13.2.2: Элемент id не должен иметь атрибут @nullFlavor</assert>
			<assert test="@root='1.2.643.100.3'">У1-13.2.2: Элемент id обязан содержать один атрибут @root со значением "1.2.643.100.3"</assert>
			<assert test="@extension!=''">У1-13.2.2: Элемент id обязан содержать один атрибут @extension с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/author/assignedAuthor/code">
			<assert test="count(@nullFlavor)=0">У1-13.2.3: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.11.1002','1.2.643.5.1.13.2.1.1.733']">У1-13.2.3: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.11.1002"</assert>
			<assert test="@codeSystemName!=''">У1-13.2.3: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@code!=''">У1-13.2.3: Элемент code обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У1-13.2.3: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У1-13.2.3: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/author/assignedAuthor/addr">
			<assert test="count(@nullFlavor)=0">У1-13.2.4: Элемент addr не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(@use!='')=[0,1]">У1-13.2.4: Элемент addr должен содержать один атрибут @use с не пустым значением</assert>
			<assert test="if (@use) then @use!='' else(not(@use))">У1-13.2.4: Элемент addr должен содержать один атрибут @use с не пустым значением</assert>
			<assert test="count(streetAddressLine)=1">У1-13.2.4.1: Элемент addr ОБЯЗАН содержать один [1..1] элемент streetAddressLine</assert>
			<assert test="count(address:stateCode)=1">У1-13.2.4.2: Элемент addr ОБЯЗАН содержать один [1..1] элемент address:stateCode</assert>
			<assert test="count(postalCode)=1">У1-13.2.4.3: Элемент addr ДОЛЖЕН содержать один [1..1] элемент postalCode</assert>
			<assert test="count(fias:Address)=1">У1-13.2.4.4: Элемент addr ДОЛЖЕН содержать один [1..1] элемент fias:Address</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/author/assignedAuthor/addr/streetAddressLine">
			<assert test="count(@nullFlavor)=0">У1-13.2.4.1: Элемент streetAddressLine не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У1-13.2.4.1: Элемент streetAddressLine должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/author/assignedAuthor/addr/address:stateCode">
			<assert test="count(@nullFlavor)=0">У1-13.2.4.2: Элемент address:stateCode не должен иметь атрибут @nullFlavor</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.206','1.2.643.5.1.13.13.11.1093']">У1-13.2.4.2: Элемент address:stateCode обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.206"</assert>
			<assert test="@codeSystemName!=''">У1-13.2.4.2: Элемент address:stateCode обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@code!=''">У1-13.2.4.2: Элемент address:stateCode обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У1-13.2.4.2: Элемент address:stateCode обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У1-13.2.4.2: Элемент address:stateCode обязан содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/author/assignedAuthor/addr/postalCode[not(@nullFlavor)]">
			<assert test=".!=''">У1-13.2.4.3: Элемент postalCode должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/author/assignedAuthor/addr/fias:Address[not(@nullFlavor)]">
			<assert test="count(fias:AOGUID)=1">У1-13.2.4.4.1: Элемент fias:Address ОБЯЗАН содержать один [1..1] элемент fias:AOGUID</assert>
			<assert test="count(fias:HOUSEGUID)=1">У1-13.2.4.4.2: Элемент fias:Address ДОЛЖЕН содержать один [1..1] элемент fias:HOUSEGUID</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/author/assignedAuthor/addr/fias:Address/fias:AOGUID">
			<assert test="count(@nullFlavor)=0">У1-13.2.4.4.1: Элемент fias:AOGUID не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У1-13.2.4.4.1: Элемент fias:AOGUID должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/author/assignedAuthor/addr/fias:Address/fias:HOUSEGUID[not(@nullFlavor)]">
			<assert test=".!=''">У1-13.2.4.4.2: Элемент fias:HOUSEGUID должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/author/assignedAuthor/telecom">
			<assert test="count(@nullFlavor)=0">У1-13.2.5: Элемент telecom не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(@use!='')=[0,1]">У1-13.2.5: Элемент telecom должен содержать один атрибут @use с не пустым значением</assert>
			<assert test="if (@use) then @use!='' else(not(@use))">У1-13.2.5: Элемент telecom должен содержать один атрибут @use с не пустым значением</assert>
			<assert test="@value!=''">У1-13.2.5: Элемент telecom обязан содержать один атрибут @value с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/author/assignedAuthor/assignedPerson">
			<assert test="count(@nullFlavor)=0">У1-13.2.6: Элемент assignedPerson не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(name)=1">У1-13.2.6.1: Элемент assignedPerson ОБЯЗАН содержать один [1..1] элемент name</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/author/assignedAuthor/assignedPerson/name">
			<assert test="count(@nullFlavor)=0">У1-13.2.6.1: Элемент name не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(family)=1">У1-13.2.6.1.1: Элемент name ОБЯЗАН содержать один [1..1] элемент family</assert>
			<assert test="count(given)=1">У1-13.2.6.1.2: Элемент name ОБЯЗАН содержать один [1..1] элемент given</assert>
			<assert test="count(identity:Patronymic)>=0 and count(identity:Patronymic)&lt;=1">У1-13.2.6.1.3: Элемент name МОЖЕТ содержать не более одного [0..1] элемента identity:Patronymic</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/author/assignedAuthor/assignedPerson/name/family">
			<assert test="count(@nullFlavor)=0">У1-13.2.6.1.1: Элемент family не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У1-13.2.6.1.1: Элемент family должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/author/assignedAuthor/assignedPerson/name/given">
			<assert test="count(@nullFlavor)=0">У1-13.2.6.1.2: Элемент given не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У1-13.2.6.1.2: Элемент given должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/author/assignedAuthor/assignedPerson/name/identity:Patronymic">
			<assert test="count(@nullFlavor)=0">У1-13.2.6.1.3: Элемент identity:Patronymic не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У1-13.2.6.1.3: Элемент identity:Patronymic должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/author/assignedAuthor/representedOrganization">
			<assert test="count(@nullFlavor)=0">У1-13.2.7: Элемент representedOrganization не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='ORG'">У1-13.2.7: Элемент representedOrganization обязан содержать один атрибут @classCode со значением "ORG"</assert>
			<assert test="count(id[not(@root='1.2.643.100.3')][not(@root='1.2.643.5.1.13.2.1.1.1504.101')][not(@root='1.2.643.5.1.13.13.17.1.1')])=1">У1-13.2.7.1: Элемент representedOrganization ОБЯЗАН содержать один [1..1] элемент id</assert>
			<assert test="count(name)=1">У1-13.2.7.2: Элемент representedOrganization ОБЯЗАН содержать один [1..1] элемент name</assert>
			<assert test="count(telecom)>=0">У1-13.2.7.3: Элемент representedOrganization МОЖЕТ содержать произвольное количество [0..*] элементов telecom</assert>
			<assert test="count(addr)>=0 and count(addr)&lt;=1">У1-13.2.7.4: Элемент representedOrganization МОЖЕТ содержать не более одного [0..1] элемента addr</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/author/assignedAuthor/representedOrganization/id[not(@root='1.2.643.100.3')][not(@root='1.2.643.5.1.13.2.1.1.1504.101')][not(@root='1.2.643.5.1.13.13.17.1.1')]">
			<assert test="count(@nullFlavor)=0">У1-13.2.7.1: Элемент id не должен иметь атрибут @nullFlavor</assert>
			<assert test="@root!=''">У1-13.2.7.1: Элемент id обязан содержать один атрибут @root с не пустым значением</assert>
			<assert test="count(@extension!='')=[0,1]">У1-13.2.7.1: Элемент id должен содержать один атрибут @extension с не пустым значением</assert>
			<assert test="if (@extension) then @extension!='' else(not(@extension))">У1-13.2.7.1: Элемент id должен содержать один атрибут @extension с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/author/assignedAuthor/representedOrganization/name">
			<assert test="count(@nullFlavor)=0">У1-13.2.7.2: Элемент name не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У1-13.2.7.2: Элемент name должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/author/assignedAuthor/representedOrganization/telecom">
			<assert test="count(@nullFlavor)=0">У1-13.2.7.3: Элемент telecom не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(@use!='')=[0,1]">У1-13.2.7.3: Элемент telecom должен содержать один атрибут @use с не пустым значением</assert>
			<assert test="if (@use) then @use!='' else(not(@use))">У1-13.2.7.3: Элемент telecom должен содержать один атрибут @use с не пустым значением</assert>
			<assert test="@value!=''">У1-13.2.7.3: Элемент telecom обязан содержать один атрибут @value с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/author/assignedAuthor/representedOrganization/addr">
			<assert test="count(@nullFlavor)=0">У1-13.2.7.4: Элемент addr не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(@use!='')=[0,1]">У1-13.2.7.4: Элемент addr должен содержать один атрибут @use с не пустым значением</assert>
			<assert test="if (@use) then @use!='' else(not(@use))">У1-13.2.7.4: Элемент addr должен содержать один атрибут @use с не пустым значением</assert>
			<assert test="count(streetAddressLine)=1">У1-13.2.7.4.1: Элемент addr ОБЯЗАН содержать один [1..1] элемент streetAddressLine</assert>
			<assert test="count(address:stateCode)=1">У1-13.2.7.4.2: Элемент addr ОБЯЗАН содержать один [1..1] элемент address:stateCode</assert>
			<assert test="count(postalCode)=1">У1-13.2.7.4.3: Элемент addr ДОЛЖЕН содержать один [1..1] элемент postalCode</assert>
			<assert test="count(fias:Address)=1">У1-13.2.7.4.4: Элемент addr ДОЛЖЕН содержать один [1..1] элемент fias:Address</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/author/assignedAuthor/representedOrganization/addr/streetAddressLine">
			<assert test="count(@nullFlavor)=0">У1-13.2.7.4.1: Элемент streetAddressLine не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У1-13.2.7.4.1: Элемент streetAddressLine должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/author/assignedAuthor/representedOrganization/addr/address:stateCode">
			<assert test="count(@nullFlavor)=0">У1-13.2.7.4.2: Элемент address:stateCode не должен иметь атрибут @nullFlavor</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.206','1.2.643.5.1.13.13.11.1093']">У1-13.2.7.4.2: Элемент address:stateCode обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.206"</assert>
			<assert test="@codeSystemName!=''">У1-13.2.7.4.2: Элемент address:stateCode обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@code!=''">У1-13.2.7.4.2: Элемент address:stateCode обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У1-13.2.7.4.2: Элемент address:stateCode обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У1-13.2.7.4.2: Элемент address:stateCode обязан содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/author/assignedAuthor/representedOrganization/addr/postalCode[not(@nullFlavor)]">
			<assert test=".!=''">У1-13.2.7.4.3: Элемент postalCode должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/author/assignedAuthor/representedOrganization/addr/fias:Address[not(@nullFlavor)]">
			<assert test="count(fias:AOGUID)=1">У1-13.2.7.4.4.1: Элемент fias:Address ОБЯЗАН содержать один [1..1] элемент fias:AOGUID</assert>
			<assert test="count(fias:HOUSEGUID)=1">У1-13.2.7.4.4.2: Элемент fias:Address ДОЛЖЕН содержать один [1..1] элемент fias:HOUSEGUID</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/author/assignedAuthor/representedOrganization/addr/fias:Address/fias:AOGUID">
			<assert test="count(@nullFlavor)=0">У1-13.2.7.4.4.1: Элемент fias:AOGUID не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У1-13.2.7.4.4.1: Элемент fias:AOGUID должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/author/assignedAuthor/representedOrganization/addr/fias:Address/fias:HOUSEGUID[not(@nullFlavor)]">
			<assert test=".!=''">У1-13.2.7.4.4.2: Элемент fias:HOUSEGUID должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/custodian">
			<assert test="count(@nullFlavor)=0">У1-14: Элемент custodian не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(assignedCustodian)=1">У1-14.1: Элемент custodian ОБЯЗАН содержать один [1..1] элемент assignedCustodian</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/custodian/assignedCustodian">
			<assert test="count(@nullFlavor)=0">У1-14.1: Элемент assignedCustodian не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(representedCustodianOrganization)=1">У1-14.1.1: Элемент assignedCustodian ОБЯЗАН содержать один [1..1] элемент representedCustodianOrganization</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/custodian/assignedCustodian/representedCustodianOrganization">
			<assert test="count(@nullFlavor)=0">У1-14.1.1: Элемент representedCustodianOrganization не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='ORG'">У1-14.1.1: Элемент representedCustodianOrganization обязан содержать один атрибут @classCode со значением "ORG"</assert>
			<assert test="count(id[not(@root='1.2.643.100.3')][not(@root='1.2.643.5.1.13.2.1.1.1504.101')][not(@root='1.2.643.5.1.13.13.17.1.1')])=1">У1-14.1.1.1: Элемент representedCustodianOrganization ОБЯЗАН содержать один [1..1] элемент id</assert>
			<assert test="count(name)=1">У1-14.1.1.2: Элемент representedCustodianOrganization ОБЯЗАН содержать один [1..1] элемент name</assert>
			<assert test="count(telecom)>=0 and count(telecom)&lt;=1">У1-14.1.1.3: Элемент representedCustodianOrganization МОЖЕТ содержать не более одного [0..1] элемента telecom</assert>
			<assert test="count(addr)=1">У1-14.1.1.4: Элемент representedCustodianOrganization ОБЯЗАН содержать один [1..1] элемент addr</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/custodian/assignedCustodian/representedCustodianOrganization/id[not(@root='1.2.643.100.3')][not(@root='1.2.643.5.1.13.2.1.1.1504.101')][not(@root='1.2.643.5.1.13.13.17.1.1')]">
			<assert test="count(@nullFlavor)=0">У1-14.1.1.1: Элемент id не должен иметь атрибут @nullFlavor</assert>
			<assert test="@root!=''">У1-14.1.1.1: Элемент id обязан содержать один атрибут @root с не пустым значением</assert>
			<assert test="count(@extension!='')=[0,1]">У1-14.1.1.1: Элемент id должен содержать один атрибут @extension с не пустым значением</assert>
			<assert test="if (@extension) then @extension!='' else(not(@extension))">У1-14.1.1.1: Элемент id должен содержать один атрибут @extension с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/custodian/assignedCustodian/representedCustodianOrganization/name">
			<assert test="count(@nullFlavor)=0">У1-14.1.1.2: Элемент name не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У1-14.1.1.2: Элемент name должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/custodian/assignedCustodian/representedCustodianOrganization/telecom">
			<assert test="count(@nullFlavor)=0">У1-14.1.1.3: Элемент telecom не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(@use!='')=[0,1]">У1-14.1.1.3: Элемент telecom должен содержать один атрибут @use с не пустым значением</assert>
			<assert test="if (@use) then @use!='' else(not(@use))">У1-14.1.1.3: Элемент telecom должен содержать один атрибут @use с не пустым значением</assert>
			<assert test="@value!=''">У1-14.1.1.3: Элемент telecom обязан содержать один атрибут @value с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/custodian/assignedCustodian/representedCustodianOrganization/addr">
			<assert test="count(@nullFlavor)=0">У1-14.1.1.4: Элемент addr не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(@use!='')=[0,1]">У1-14.1.1.4: Элемент addr должен содержать один атрибут @use с не пустым значением</assert>
			<assert test="if (@use) then @use!='' else(not(@use))">У1-14.1.1.4: Элемент addr должен содержать один атрибут @use с не пустым значением</assert>
			<assert test="count(streetAddressLine)=1">У1-14.1.1.4.1: Элемент addr ОБЯЗАН содержать один [1..1] элемент streetAddressLine</assert>
			<assert test="count(address:stateCode)=1">У1-14.1.1.4.2: Элемент addr ОБЯЗАН содержать один [1..1] элемент address:stateCode</assert>
			<assert test="count(postalCode)=1">У1-14.1.1.4.3: Элемент addr ДОЛЖЕН содержать один [1..1] элемент postalCode</assert>
			<assert test="count(fias:Address)=1">У1-14.1.1.4.4: Элемент addr ДОЛЖЕН содержать один [1..1] элемент fias:Address</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/custodian/assignedCustodian/representedCustodianOrganization/addr/streetAddressLine">
			<assert test="count(@nullFlavor)=0">У1-14.1.1.4.1: Элемент streetAddressLine не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У1-14.1.1.4.1: Элемент streetAddressLine должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/custodian/assignedCustodian/representedCustodianOrganization/addr/address:stateCode">
			<assert test="count(@nullFlavor)=0">У1-14.1.1.4.2: Элемент address:stateCode не должен иметь атрибут @nullFlavor</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.206','1.2.643.5.1.13.13.11.1093']">У1-14.1.1.4.2: Элемент address:stateCode обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.206"</assert>
			<assert test="@codeSystemName!=''">У1-14.1.1.4.2: Элемент address:stateCode обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@code!=''">У1-14.1.1.4.2: Элемент address:stateCode обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У1-14.1.1.4.2: Элемент address:stateCode обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У1-14.1.1.4.2: Элемент address:stateCode обязан содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/custodian/assignedCustodian/representedCustodianOrganization/addr/postalCode[not(@nullFlavor)]">
			<assert test=".!=''">У1-14.1.1.4.3: Элемент postalCode должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/custodian/assignedCustodian/representedCustodianOrganization/addr/fias:Address[not(@nullFlavor)]">
			<assert test="count(fias:AOGUID)=1">У1-14.1.1.4.4.1: Элемент fias:Address ОБЯЗАН содержать один [1..1] элемент fias:AOGUID</assert>
			<assert test="count(fias:HOUSEGUID)=1">У1-14.1.1.4.4.2: Элемент fias:Address ДОЛЖЕН содержать один [1..1] элемент fias:HOUSEGUID</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/custodian/assignedCustodian/representedCustodianOrganization/addr/fias:Address/fias:AOGUID">
			<assert test="count(@nullFlavor)=0">У1-14.1.1.4.4.1: Элемент fias:AOGUID не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У1-14.1.1.4.4.1: Элемент fias:AOGUID должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/custodian/assignedCustodian/representedCustodianOrganization/addr/fias:Address/fias:HOUSEGUID[not(@nullFlavor)]">
			<assert test=".!=''">У1-14.1.1.4.4.2: Элемент fias:HOUSEGUID должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/informationRecipient[intendedRecipient/receivedOrganization/id/@root='1.2.643.5.1.13']">
			<assert test="count(@nullFlavor)=0">У1-15: Элемент informationRecipient не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(intendedRecipient)=1">У1-15.1: Элемент informationRecipient ОБЯЗАН содержать один [1..1] элемент intendedRecipient</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/informationRecipient[intendedRecipient/receivedOrganization/id/@root='1.2.643.5.1.13']/intendedRecipient">
			<assert test="count(@nullFlavor)=0">У1-15.1: Элемент intendedRecipient не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(receivedOrganization)=1">У1-15.1.1: Элемент intendedRecipient ОБЯЗАН содержать один [1..1] элемент receivedOrganization</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/informationRecipient[intendedRecipient/receivedOrganization/id/@root='1.2.643.5.1.13']/intendedRecipient/receivedOrganization">
			<assert test="count(@nullFlavor)=0">У1-15.1.1: Элемент receivedOrganization не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(id[@root='1.2.643.5.1.13'])=1">У1-15.1.1.1: Элемент receivedOrganization ОБЯЗАН содержать один [1..1] элемент id</assert>
			<assert test="count(name)=1">У1-15.1.1.2: Элемент receivedOrganization ОБЯЗАН содержать один [1..1] элемент name</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/informationRecipient[intendedRecipient/receivedOrganization/id/@root='1.2.643.5.1.13']/intendedRecipient/receivedOrganization/id[@root='1.2.643.5.1.13']">
			<assert test="count(@nullFlavor)=0">У1-15.1.1.1: Элемент id не должен иметь атрибут @nullFlavor</assert>
			<assert test="@root='1.2.643.5.1.13'">У1-15.1.1.1: Элемент id обязан содержать один атрибут @root со значением "1.2.643.5.1.13"</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/informationRecipient[intendedRecipient/receivedOrganization/id/@root='1.2.643.5.1.13']/intendedRecipient/receivedOrganization/name">
			<assert test="count(@nullFlavor)=0">У1-15.1.1.2: Элемент name не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У1-15.1.1.2: Элемент name должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/informationRecipient[not(intendedRecipient/receivedOrganization/id/@root='1.2.643.5.1.13')]">
			<assert test="count(@nullFlavor)=0">У1-16: Элемент informationRecipient не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(intendedRecipient)=1">У1-16.1: Элемент informationRecipient ОБЯЗАН содержать один [1..1] элемент intendedRecipient</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/informationRecipient[not(intendedRecipient/receivedOrganization/id/@root='1.2.643.5.1.13')]/intendedRecipient">
			<assert test="count(@nullFlavor)=0">У1-16.1: Элемент intendedRecipient не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(receivedOrganization)=1">У1-16.1.1: Элемент intendedRecipient ОБЯЗАН содержать один [1..1] элемент receivedOrganization</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/informationRecipient[not(intendedRecipient/receivedOrganization/id/@root='1.2.643.5.1.13')]/intendedRecipient/receivedOrganization">
			<assert test="count(@nullFlavor)=0">У1-16.1.1: Элемент receivedOrganization не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(id[1])=1">У1-16.1.1.1: Элемент receivedOrganization ДОЛЖЕН содержать один [1..1] элемент id (Уникальный идентификатор получающей организации и (при наличии) уникальный идентификатор структурного подразделения)</assert>
			<assert test="count(name)=1">У1-16.1.1.2: Элемент receivedOrganization ОБЯЗАН содержать один [1..1] элемент name</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/informationRecipient[not(intendedRecipient/receivedOrganization/id/@root='1.2.643.5.1.13')]/intendedRecipient/receivedOrganization/id[1][not(@nullFlavor)]">
			<assert test="@root!=''">У1-16.1.1.1: Элемент id должен содержать один атрибут @root с не пустым значением</assert>
			<assert test="count(@extension!='')=[0,1]">У1-16.1.1.1: Элемент id должен содержать один атрибут @extension с не пустым значением</assert>
			<assert test="if (@extension) then @extension!='' else(not(@extension))">У1-16.1.1.1: Элемент id должен содержать один атрибут @extension с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/informationRecipient[not(intendedRecipient/receivedOrganization/id/@root='1.2.643.5.1.13')]/intendedRecipient/receivedOrganization/id[1][@nullFlavor]">
			<assert test="count(@root)=0">Атрибут @nullFlavor не должен быть представлен совместно с атрибутом @root</assert>
			<assert test="count(@extension)=0">Атрибут @nullFlavor не должен быть представлен совместно с атрибутом @extension</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/informationRecipient[not(intendedRecipient/receivedOrganization/id/@root='1.2.643.5.1.13')]/intendedRecipient/receivedOrganization/name">
			<assert test="count(@nullFlavor)=0">У1-16.1.1.2: Элемент name не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У1-16.1.1.2: Элемент name должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/legalAuthenticator">
			<assert test="count(@nullFlavor)=0">У1-17: Элемент legalAuthenticator не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(time)=1">У1-17.1: Элемент legalAuthenticator ДОЛЖЕН содержать один [1..1] элемент time</assert>
			<assert test="count(signatureCode)=1">У1-17.2: Элемент legalAuthenticator ДОЛЖЕН содержать один [1..1] элемент signatureCode</assert>
			<assert test="count(assignedEntity)=1">У1-17.3: Элемент legalAuthenticator ОБЯЗАН содержать один [1..1] элемент assignedEntity</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/legalAuthenticator/time">
			<assert test="@nullFlavor='NI'">У1-17.1: Элемент time обязан содержать один атрибут @nullFlavor со значением "NI"</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/legalAuthenticator/signatureCode">
			<assert test="@nullFlavor='NI'">У1-17.2: Элемент signatureCode обязан содержать один атрибут @nullFlavor со значением "NI"</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/legalAuthenticator/assignedEntity">
			<assert test="count(@nullFlavor)=0">У1-17.3: Элемент assignedEntity не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(id[substring(@root, string-length(@root) - 2)='.70'])=1">У1-17.3.1: Элемент assignedEntity ОБЯЗАН содержать один [1..1] элемент id (Элемент id обязан содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.70)</assert>
			<assert test="count(id[@root='1.2.643.100.3'])=1">У1-17.3.2: Элемент assignedEntity ОБЯЗАН содержать один [1..1] элемент id</assert>
			<assert test="count(code)=1">У1-17.3.3: Элемент assignedEntity ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(addr)>=0 and count(addr)&lt;=1">У1-17.3.4: Элемент assignedEntity МОЖЕТ содержать не более одного [0..1] элемента addr</assert>
			<assert test="count(telecom)>=0">У1-17.3.5: Элемент assignedEntity МОЖЕТ содержать произвольное количество [0..*] элементов telecom</assert>
			<assert test="count(assignedPerson)=1">У1-17.3.6: Элемент assignedEntity ОБЯЗАН содержать один [1..1] элемент assignedPerson</assert>
			<assert test="count(representedOrganization)>=0 and count(representedOrganization)&lt;=1">У1-17.3.7: Элемент assignedEntity МОЖЕТ содержать не более одного [0..1] элемента representedOrganization</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/legalAuthenticator/assignedEntity/id[substring(@root, string-length(@root) - 2)='.70']">
			<assert test="count(@nullFlavor)=0">У1-17.3.1: Элемент id не должен иметь атрибут @nullFlavor</assert>
			<assert test="@root!=''">У1-17.3.1: Элемент id обязан содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.70</assert>
			<assert test="matches(@root,'^[0-2](\.([1-9][0-9]*|0))+\.70$')">У1-17.3.1: Элемент id обязан содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.70</assert>
			<assert test="@extension!=''">У1-17.3.1: Элемент id обязан содержать один атрибут @extension с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/legalAuthenticator/assignedEntity/id[@root='1.2.643.100.3']">
			<assert test="count(@nullFlavor)=0">У1-17.3.2: Элемент id не должен иметь атрибут @nullFlavor</assert>
			<assert test="@root='1.2.643.100.3'">У1-17.3.2: Элемент id обязан содержать один атрибут @root со значением "1.2.643.100.3"</assert>
			<assert test="@extension!=''">У1-17.3.2: Элемент id обязан содержать один атрибут @extension с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/legalAuthenticator/assignedEntity/code">
			<assert test="count(@nullFlavor)=0">У1-17.3.3: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.11.1002','1.2.643.5.1.13.2.1.1.733']">У1-17.3.3: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.11.1002"</assert>
			<assert test="@codeSystemName!=''">У1-17.3.3: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@code!=''">У1-17.3.3: Элемент code обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У1-17.3.3: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У1-17.3.3: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/legalAuthenticator/assignedEntity/addr">
			<assert test="count(@nullFlavor)=0">У1-17.3.4: Элемент addr не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(@use!='')=[0,1]">У1-17.3.4: Элемент addr должен содержать один атрибут @use с не пустым значением</assert>
			<assert test="if (@use) then @use!='' else(not(@use))">У1-17.3.4: Элемент addr должен содержать один атрибут @use с не пустым значением</assert>
			<assert test="count(streetAddressLine)=1">У1-17.3.4.1: Элемент addr ОБЯЗАН содержать один [1..1] элемент streetAddressLine</assert>
			<assert test="count(address:stateCode)=1">У1-17.3.4.2: Элемент addr ОБЯЗАН содержать один [1..1] элемент address:stateCode</assert>
			<assert test="count(postalCode)=1">У1-17.3.4.3: Элемент addr ДОЛЖЕН содержать один [1..1] элемент postalCode</assert>
			<assert test="count(fias:Address)=1">У1-17.3.4.4: Элемент addr ДОЛЖЕН содержать один [1..1] элемент fias:Address</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/legalAuthenticator/assignedEntity/addr/streetAddressLine">
			<assert test="count(@nullFlavor)=0">У1-17.3.4.1: Элемент streetAddressLine не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У1-17.3.4.1: Элемент streetAddressLine должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/legalAuthenticator/assignedEntity/addr/address:stateCode">
			<assert test="count(@nullFlavor)=0">У1-17.3.4.2: Элемент address:stateCode не должен иметь атрибут @nullFlavor</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.206','1.2.643.5.1.13.13.11.1093']">У1-17.3.4.2: Элемент address:stateCode обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.206"</assert>
			<assert test="@codeSystemName!=''">У1-17.3.4.2: Элемент address:stateCode обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@code!=''">У1-17.3.4.2: Элемент address:stateCode обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У1-17.3.4.2: Элемент address:stateCode обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У1-17.3.4.2: Элемент address:stateCode обязан содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/legalAuthenticator/assignedEntity/addr/postalCode[not(@nullFlavor)]">
			<assert test=".!=''">У1-17.3.4.3: Элемент postalCode должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/legalAuthenticator/assignedEntity/addr/fias:Address[not(@nullFlavor)]">
			<assert test="count(fias:AOGUID)=1">У1-17.3.4.4.1: Элемент fias:Address ОБЯЗАН содержать один [1..1] элемент fias:AOGUID</assert>
			<assert test="count(fias:HOUSEGUID)=1">У1-17.3.4.4.2: Элемент fias:Address ДОЛЖЕН содержать один [1..1] элемент fias:HOUSEGUID</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/legalAuthenticator/assignedEntity/addr/fias:Address/fias:AOGUID">
			<assert test="count(@nullFlavor)=0">У1-17.3.4.4.1: Элемент fias:AOGUID не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У1-17.3.4.4.1: Элемент fias:AOGUID должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/legalAuthenticator/assignedEntity/addr/fias:Address/fias:HOUSEGUID[not(@nullFlavor)]">
			<assert test=".!=''">У1-17.3.4.4.2: Элемент fias:HOUSEGUID должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/legalAuthenticator/assignedEntity/telecom">
			<assert test="count(@nullFlavor)=0">У1-17.3.5: Элемент telecom не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(@use!='')=[0,1]">У1-17.3.5: Элемент telecom должен содержать один атрибут @use с не пустым значением</assert>
			<assert test="if (@use) then @use!='' else(not(@use))">У1-17.3.5: Элемент telecom должен содержать один атрибут @use с не пустым значением</assert>
			<assert test="@value!=''">У1-17.3.5: Элемент telecom обязан содержать один атрибут @value с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/legalAuthenticator/assignedEntity/assignedPerson">
			<assert test="count(@nullFlavor)=0">У1-17.3.6: Элемент assignedPerson не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(name)=1">У1-17.3.6.1: Элемент assignedPerson ОБЯЗАН содержать один [1..1] элемент name</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/legalAuthenticator/assignedEntity/assignedPerson/name">
			<assert test="count(@nullFlavor)=0">У1-17.3.6.1: Элемент name не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(family)=1">У1-17.3.6.1.1: Элемент name ОБЯЗАН содержать один [1..1] элемент family</assert>
			<assert test="count(given)=1">У1-17.3.6.1.2: Элемент name ОБЯЗАН содержать один [1..1] элемент given</assert>
			<assert test="count(identity:Patronymic)>=0 and count(identity:Patronymic)&lt;=1">У1-17.3.6.1.3: Элемент name МОЖЕТ содержать не более одного [0..1] элемента identity:Patronymic</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/legalAuthenticator/assignedEntity/assignedPerson/name/family">
			<assert test="count(@nullFlavor)=0">У1-17.3.6.1.1: Элемент family не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У1-17.3.6.1.1: Элемент family должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/legalAuthenticator/assignedEntity/assignedPerson/name/given">
			<assert test="count(@nullFlavor)=0">У1-17.3.6.1.2: Элемент given не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У1-17.3.6.1.2: Элемент given должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/legalAuthenticator/assignedEntity/assignedPerson/name/identity:Patronymic">
			<assert test="count(@nullFlavor)=0">У1-17.3.6.1.3: Элемент identity:Patronymic не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У1-17.3.6.1.3: Элемент identity:Patronymic должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/legalAuthenticator/assignedEntity/representedOrganization">
			<assert test="count(@nullFlavor)=0">У1-17.3.7: Элемент representedOrganization не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='ORG'">У1-17.3.7: Элемент representedOrganization обязан содержать один атрибут @classCode со значением "ORG"</assert>
			<assert test="count(id[not(@root='1.2.643.100.3')][not(@root='1.2.643.5.1.13.2.1.1.1504.101')][not(@root='1.2.643.5.1.13.13.17.1.1')])=1">У1-17.3.7.1: Элемент representedOrganization ОБЯЗАН содержать один [1..1] элемент id</assert>
			<assert test="count(name)=1">У1-17.3.7.2: Элемент representedOrganization ОБЯЗАН содержать один [1..1] элемент name</assert>
			<assert test="count(telecom)>=0">У1-17.3.7.3: Элемент representedOrganization МОЖЕТ содержать произвольное количество [0..*] элементов telecom</assert>
			<assert test="count(addr)>=0 and count(addr)&lt;=1">У1-17.3.7.4: Элемент representedOrganization МОЖЕТ содержать не более одного [0..1] элемента addr</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/legalAuthenticator/assignedEntity/representedOrganization/id[not(@root='1.2.643.100.3')][not(@root='1.2.643.5.1.13.2.1.1.1504.101')][not(@root='1.2.643.5.1.13.13.17.1.1')]">
			<assert test="count(@nullFlavor)=0">У1-17.3.7.1: Элемент id не должен иметь атрибут @nullFlavor</assert>
			<assert test="@root!=''">У1-17.3.7.1: Элемент id обязан содержать один атрибут @root с не пустым значением</assert>
			<assert test="count(@extension!='')=[0,1]">У1-17.3.7.1: Элемент id должен содержать один атрибут @extension с не пустым значением</assert>
			<assert test="if (@extension) then @extension!='' else(not(@extension))">У1-17.3.7.1: Элемент id должен содержать один атрибут @extension с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/legalAuthenticator/assignedEntity/representedOrganization/name">
			<assert test="count(@nullFlavor)=0">У1-17.3.7.2: Элемент name не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У1-17.3.7.2: Элемент name должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/legalAuthenticator/assignedEntity/representedOrganization/telecom">
			<assert test="count(@nullFlavor)=0">У1-17.3.7.3: Элемент telecom не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(@use!='')=[0,1]">У1-17.3.7.3: Элемент telecom должен содержать один атрибут @use с не пустым значением</assert>
			<assert test="if (@use) then @use!='' else(not(@use))">У1-17.3.7.3: Элемент telecom должен содержать один атрибут @use с не пустым значением</assert>
			<assert test="@value!=''">У1-17.3.7.3: Элемент telecom обязан содержать один атрибут @value с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/legalAuthenticator/assignedEntity/representedOrganization/addr">
			<assert test="count(@nullFlavor)=0">У1-17.3.7.4: Элемент addr не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(@use!='')=[0,1]">У1-17.3.7.4: Элемент addr должен содержать один атрибут @use с не пустым значением</assert>
			<assert test="if (@use) then @use!='' else(not(@use))">У1-17.3.7.4: Элемент addr должен содержать один атрибут @use с не пустым значением</assert>
			<assert test="count(streetAddressLine)=1">У1-17.3.7.4.1: Элемент addr ОБЯЗАН содержать один [1..1] элемент streetAddressLine</assert>
			<assert test="count(address:stateCode)=1">У1-17.3.7.4.2: Элемент addr ОБЯЗАН содержать один [1..1] элемент address:stateCode</assert>
			<assert test="count(postalCode)=1">У1-17.3.7.4.3: Элемент addr ДОЛЖЕН содержать один [1..1] элемент postalCode</assert>
			<assert test="count(fias:Address)=1">У1-17.3.7.4.4: Элемент addr ДОЛЖЕН содержать один [1..1] элемент fias:Address</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/legalAuthenticator/assignedEntity/representedOrganization/addr/streetAddressLine">
			<assert test="count(@nullFlavor)=0">У1-17.3.7.4.1: Элемент streetAddressLine не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У1-17.3.7.4.1: Элемент streetAddressLine должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/legalAuthenticator/assignedEntity/representedOrganization/addr/address:stateCode">
			<assert test="count(@nullFlavor)=0">У1-17.3.7.4.2: Элемент address:stateCode не должен иметь атрибут @nullFlavor</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.206','1.2.643.5.1.13.13.11.1093']">У1-17.3.7.4.2: Элемент address:stateCode обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.206"</assert>
			<assert test="@codeSystemName!=''">У1-17.3.7.4.2: Элемент address:stateCode обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@code!=''">У1-17.3.7.4.2: Элемент address:stateCode обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У1-17.3.7.4.2: Элемент address:stateCode обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У1-17.3.7.4.2: Элемент address:stateCode обязан содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/legalAuthenticator/assignedEntity/representedOrganization/addr/postalCode[not(@nullFlavor)]">
			<assert test=".!=''">У1-17.3.7.4.3: Элемент postalCode должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/legalAuthenticator/assignedEntity/representedOrganization/addr/fias:Address[not(@nullFlavor)]">
			<assert test="count(fias:AOGUID)=1">У1-17.3.7.4.4.1: Элемент fias:Address ОБЯЗАН содержать один [1..1] элемент fias:AOGUID</assert>
			<assert test="count(fias:HOUSEGUID)=1">У1-17.3.7.4.4.2: Элемент fias:Address ДОЛЖЕН содержать один [1..1] элемент fias:HOUSEGUID</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/legalAuthenticator/assignedEntity/representedOrganization/addr/fias:Address/fias:AOGUID">
			<assert test="count(@nullFlavor)=0">У1-17.3.7.4.4.1: Элемент fias:AOGUID не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У1-17.3.7.4.4.1: Элемент fias:AOGUID должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/legalAuthenticator/assignedEntity/representedOrganization/addr/fias:Address/fias:HOUSEGUID[not(@nullFlavor)]">
			<assert test=".!=''">У1-17.3.7.4.4.2: Элемент fias:HOUSEGUID должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='IND']">
			<assert test="count(@nullFlavor)=0">У1-18: Элемент participant не должен иметь атрибут @nullFlavor</assert>
			<assert test="@typeCode='IND'">У1-18: Элемент participant обязан содержать один атрибут @typeCode со значением "IND"</assert>
			<assert test="count(associatedEntity)=1">У1-18.1: Элемент participant ОБЯЗАН содержать один [1..1] элемент associatedEntity</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='IND']/associatedEntity">
			<assert test="count(@nullFlavor)=0">У1-18.1: Элемент associatedEntity не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='GUAR'">У1-18.1: Элемент associatedEntity обязан содержать один атрибут @classCode со значением "GUAR"</assert>
			<assert test="count(code)=1">У1-18.1.1: Элемент associatedEntity ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(identity:DocInfo)=1">У1-18.1.2: Элемент associatedEntity ДОЛЖЕН содержать один [1..1] элемент identity:DocInfo</assert>
			<assert test="count(scopingOrganization)>=0 and count(scopingOrganization)&lt;=1">У1-18.1.3: Элемент associatedEntity МОЖЕТ содержать не более одного [0..1] элемента scopingOrganization</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='IND']/associatedEntity/code">
			<assert test="count(@nullFlavor)=0">У1-18.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@codeSystem='1.2.643.5.1.13.13.11.1039'">У1-18.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.11.1039"</assert>
			<assert test="@codeSystemName!=''">У1-18.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@code!=''">У1-18.1.1: Элемент code обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У1-18.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У1-18.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='IND']/associatedEntity/identity:DocInfo[not(@nullFlavor)]">
			<assert test="count(identity:IdentityDocType)=1">У1-18.1.2.1: Элемент identity:DocInfo ОБЯЗАН содержать один [1..1] элемент identity:IdentityDocType</assert>
			<assert test="count(identity:InsurancePolicyType)=1">У1-18.1.2.2: Элемент identity:DocInfo ДОЛЖЕН содержать один [1..1] элемент identity:InsurancePolicyType</assert>
			<assert test="count(identity:Series)=1">У1-18.1.2.3: Элемент identity:DocInfo ДОЛЖЕН содержать один [1..1] элемент identity:Series</assert>
			<assert test="count(identity:Number)=1">У1-18.1.2.4: Элемент identity:DocInfo ДОЛЖЕН содержать один [1..1] элемент identity:Number</assert>
			<assert test="count(identity:INN)=1">У1-18.1.2.5: Элемент identity:DocInfo ДОЛЖЕН содержать один [1..1] элемент identity:INN</assert>
			<assert test="count(identity:effectiveTime)=1">У1-18.1.2.6: Элемент identity:DocInfo ДОЛЖЕН содержать один [1..1] элемент identity:effectiveTime</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='IND']/associatedEntity/identity:DocInfo/identity:IdentityDocType">
			<assert test="count(@nullFlavor)=0">У1-18.1.2.1: Элемент identity:IdentityDocType не должен иметь атрибут @nullFlavor</assert>
			<assert test="@codeSystem='1.2.643.5.1.13.13.99.2.724'">У1-18.1.2.1: Элемент identity:IdentityDocType обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.724"</assert>
			<assert test="@codeSystemName!=''">У1-18.1.2.1: Элемент identity:IdentityDocType обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@code!=''">У1-18.1.2.1: Элемент identity:IdentityDocType обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У1-18.1.2.1: Элемент identity:IdentityDocType обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У1-18.1.2.1: Элемент identity:IdentityDocType обязан содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='IND']/associatedEntity/identity:DocInfo/identity:InsurancePolicyType[not(@nullFlavor)]">
			<assert test="@codeSystem='1.2.643.5.1.13.13.11.1035'">У1-18.1.2.2: Элемент identity:InsurancePolicyType должен содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.11.1035"</assert>
			<assert test="@codeSystemName!=''">У1-18.1.2.2: Элемент identity:InsurancePolicyType должен содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@code!=''">У1-18.1.2.2: Элемент identity:InsurancePolicyType должен содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У1-18.1.2.2: Элемент identity:InsurancePolicyType должен содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У1-18.1.2.2: Элемент identity:InsurancePolicyType должен содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='IND']/associatedEntity/identity:DocInfo/identity:InsurancePolicyType[@nullFlavor]">
			<assert test="count(@code)=0">Атрибут @nullFlavor не должен быть представлен совместно с атрибутом @code</assert>
			<assert test="count(@displayName)=0">Атрибут @nullFlavor не должен быть представлен совместно с атрибутом @displayName</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='IND']/associatedEntity/identity:DocInfo/identity:Series[not(@nullFlavor)]">
			<assert test=".!=''">У1-18.1.2.3: Элемент identity:Series должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='IND']/associatedEntity/identity:DocInfo/identity:Number[not(@nullFlavor)]">
			<assert test=".!=''">У1-18.1.2.4: Элемент identity:Number должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='IND']/associatedEntity/identity:DocInfo/identity:INN[not(@nullFlavor)]">
			<assert test=".!=''">У1-18.1.2.5: Элемент identity:INN должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='IND']/associatedEntity/identity:DocInfo/identity:effectiveTime[not(@nullFlavor)]">
			<assert test="count(identity:low)=1">У1-18.1.2.6.1: Элемент identity:effectiveTime ОБЯЗАН содержать один [1..1] элемент identity:low</assert>
			<assert test="count(identity:high)=1">У1-18.1.2.6.2: Элемент identity:effectiveTime ДОЛЖЕН содержать один [1..1] элемент identity:high</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='IND']/associatedEntity/identity:DocInfo/identity:effectiveTime/identity:low">
			<assert test="count(@nullFlavor)=0">У1-18.1.2.6.1: Элемент identity:low не должен иметь атрибут @nullFlavor</assert>
			<assert test="@value!=''">У1-18.1.2.6.1: Элемент identity:low обязан содержать один атрибут @value с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='IND']/associatedEntity/identity:DocInfo/identity:effectiveTime/identity:high[not(@nullFlavor)]">
			<assert test="@value!=''">У1-18.1.2.6.2: Элемент identity:high должен содержать один атрибут @value с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='IND']/associatedEntity/identity:DocInfo/identity:effectiveTime/identity:high[@nullFlavor]">
			<assert test="count(@value)=0">Атрибут @nullFlavor не должен быть представлен совместно с атрибутом @value</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='IND']/associatedEntity/scopingOrganization">
			<assert test="count(@nullFlavor)=0">У1-18.1.3: Элемент scopingOrganization не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(id[1])=1">У1-18.1.3.1: Элемент scopingOrganization ДОЛЖЕН содержать один [1..1] элемент id (Уникальный идентификатор страховой компании)</assert>
			<assert test="count(identity:SMO)>=0 and count(identity:SMO)&lt;=1">У1-18.1.3.2: Элемент scopingOrganization МОЖЕТ содержать один [0..1] элемент name</assert>
			<assert test="count(name)=1">У1-18.1.3.3: Элемент scopingOrganization ОБЯЗАН содержать один [1..1] элемент name</assert>
			<assert test="count(telecom)>=1">У1-18.1.3.4: Элемент scopingOrganization ДОЛЖЕН содержать не менее одного [1..*] элемента telecom</assert>
			<assert test="count(addr)=1">У1-18.1.3.5: Элемент scopingOrganization ДОЛЖЕН содержать один [1..1] элемент addr</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='IND']/associatedEntity/scopingOrganization/id[1][not(@nullFlavor)]">
			<assert test="@root='1.2.643.5.1.13.13.99.2.183'">У1-18.1.3.1: Элемент id должен содержать один атрибут @root со значением "1.2.643.5.1.13.13.99.2.183"</assert>
			<assert test="@extension!=''">У1-18.1.3.1: Элемент id должен содержать один атрибут @extension с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='IND']/associatedEntity/scopingOrganization/id[1][@nullFlavor]">
			<assert test="count(@extension)=0">Атрибут @nullFlavor не должен быть представлен совместно с атрибутом @extension</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='IND']/associatedEntity/scopingOrganization/identity:SMO">
			<assert test="count(@nullFlavor)=0">У1-18.1.3.2: Элемент identity:SMO не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code!=''">У1-18.1.3.2: Элемент identity:SMO обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystem='1.2.643.5.1.13.13.99.3.44'">У1-18.1.3.2: Элемент identity:SMO обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.3.44"</assert>
			<assert test="@codeSystemVersion!=''">У1-18.1.3.2: Элемент identity:SMO обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@codeSystemName!=''">У1-18.1.3.2: Элемент identity:SMO обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У1-18.1.3.2: Элемент identity:SMO обязан содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode = 'IND']/associatedEntity[code/@code = '1']/scopingOrganization[id[@nullFlavor]]">
			<assert test="count(identity:SMO)=1">У1-18.1.3.2: Элемент ClinicalDocument/participant/associatedEntity/scopingOrganization/identity:SMO обязан быть представлен.</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='IND']/associatedEntity/scopingOrganization[id[1][not(@nullFlavor)]]">
			<assert test="count(identity:SMO)=0">У1-18.1.3.2: Одновременное заполнение элементов identity:SMO и id недопустимо</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='IND']/associatedEntity/scopingOrganization/name">
			<assert test="count(@nullFlavor)=0">У1-18.1.3.3: Элемент name не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У1-18.1.3.3: Элемент name должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='IND']/associatedEntity/scopingOrganization/telecom[not(@nullFlavor)]">
			<assert test="count(@use!='')=[0,1]">У1-18.1.3.4: Элемент telecom должен содержать один атрибут @use с не пустым значением</assert>
			<assert test="if (@use) then @use!='' else(not(@use))">У1-18.1.3.4: Элемент telecom должен содержать один атрибут @use с не пустым значением</assert>
			<assert test="@value!=''">У1-18.1.3.4: Элемент telecom должен содержать один атрибут @value с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='IND']/associatedEntity/scopingOrganization/telecom[@nullFlavor]">
			<assert test="count(@value)=0">Атрибут @nullFlavor не должен быть представлен совместно с атрибутом @value</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='IND']/associatedEntity/scopingOrganization/addr[not(@nullFlavor)]">
			<assert test="count(@use!='')=[0,1]">У1-18.1.3.5: Элемент addr должен содержать один атрибут @use с не пустым значением</assert>
			<assert test="if (@use) then @use!='' else(not(@use))">У1-18.1.3.5: Элемент addr должен содержать один атрибут @use с не пустым значением</assert>
			<assert test="count(streetAddressLine)=1">У1-18.1.3.5.1: Элемент addr ОБЯЗАН содержать один [1..1] элемент streetAddressLine</assert>
			<assert test="count(address:stateCode)=1">У1-18.1.3.5.2: Элемент addr ОБЯЗАН содержать один [1..1] элемент address:stateCode</assert>
			<assert test="count(postalCode)=1">У1-18.1.3.5.3: Элемент addr ДОЛЖЕН содержать один [1..1] элемент postalCode</assert>
			<assert test="count(fias:Address)=1">У1-18.1.3.5.4: Элемент addr ДОЛЖЕН содержать один [1..1] элемент fias:Address</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='IND']/associatedEntity/scopingOrganization/addr/streetAddressLine">
			<assert test="count(@nullFlavor)=0">У1-18.1.3.5.1: Элемент streetAddressLine не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У1-18.1.3.5.1: Элемент streetAddressLine должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='IND']/associatedEntity/scopingOrganization/addr/address:stateCode">
			<assert test="count(@nullFlavor)=0">У1-18.1.3.5.2: Элемент address:stateCode не должен иметь атрибут @nullFlavor</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.206','1.2.643.5.1.13.13.11.1093']">У1-18.1.3.5.2: Элемент address:stateCode обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.206"</assert>
			<assert test="@codeSystemName!=''">У1-18.1.3.5.2: Элемент address:stateCode обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@code!=''">У1-18.1.3.5.2: Элемент address:stateCode обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У1-18.1.3.5.2: Элемент address:stateCode обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У1-18.1.3.5.2: Элемент address:stateCode обязан содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='IND']/associatedEntity/scopingOrganization/addr/postalCode[not(@nullFlavor)]">
			<assert test=".!=''">У1-18.1.3.5.3: Элемент postalCode должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='IND']/associatedEntity/scopingOrganization/addr/fias:Address[not(@nullFlavor)]">
			<assert test="count(fias:AOGUID)=1">У1-18.1.3.5.4.1: Элемент fias:Address ОБЯЗАН содержать один [1..1] элемент fias:AOGUID</assert>
			<assert test="count(fias:HOUSEGUID)=1">У1-18.1.3.5.4.2: Элемент fias:Address ДОЛЖЕН содержать один [1..1] элемент fias:HOUSEGUID</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='IND']/associatedEntity/scopingOrganization/addr/fias:Address/fias:AOGUID">
			<assert test="count(@nullFlavor)=0">У1-18.1.3.5.4.1: Элемент fias:AOGUID не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У1-18.1.3.5.4.1: Элемент fias:AOGUID должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='IND']/associatedEntity/scopingOrganization/addr/fias:Address/fias:HOUSEGUID[not(@nullFlavor)]">
			<assert test=".!=''">У1-18.1.3.5.4.2: Элемент fias:HOUSEGUID должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='REF']">
			<assert test="count(@nullFlavor)=0">У1-19: Элемент participant не должен иметь атрибут @nullFlavor</assert>
			<assert test="@typeCode='REF'">У1-19: Элемент participant обязан содержать один атрибут @typeCode со значением "REF"</assert>
			<assert test="count(associatedEntity)=1">У1-19.1: Элемент participant ОБЯЗАН содержать один [1..1] элемент associatedEntity</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='REF']/associatedEntity">
			<assert test="count(@nullFlavor)=0">У1-19.1: Элемент associatedEntity не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='PROV'">У1-19.1: Элемент associatedEntity обязан содержать один атрибут @classCode со значением "PROV"</assert>
			<assert test="count(id[1])=1">У1-19.1.1: Элемент associatedEntity ДОЛЖЕН содержать один [1..1] элемент id (Уникальный идентификатор направившего лица в МИС)</assert>
			<assert test="count(id[2])=1">У1-19.1.2: Элемент associatedEntity ДОЛЖЕН содержать один [1..1] элемент id (СНИЛС направившего лица)</assert>
			<assert test="count(code)=1">У1-19.1.3: Элемент associatedEntity ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(addr)>=0 and count(addr)&lt;=1">У1-19.1.4: Элемент associatedEntity МОЖЕТ содержать не более одного [0..1] элемента addr</assert>
			<assert test="count(telecom)>=0">У1-19.1.5: Элемент associatedEntity МОЖЕТ содержать произвольное количество [0..*] элементов telecom</assert>
			<assert test="count(associatedPerson)=1">У1-19.1.6: Элемент associatedEntity ОБЯЗАН содержать один [1..1] элемент associatedPerson</assert>
			<assert test="count(scopingOrganization)>=0 and count(scopingOrganization)&lt;=1">У1-19.1.7: Элемент associatedEntity МОЖЕТ содержать не более одного [0..1] элемента scopingOrganization</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='REF']/associatedEntity/id[1][not(@nullFlavor)]">
			<assert test="@root!=''">У1-19.1.1: Элемент id должен содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.70</assert>
			<assert test="matches(@root,'^[0-2](\.([1-9][0-9]*|0))+\.70$')">У1-19.1.1: Элемент id должен содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.70</assert>
			<assert test="@extension!=''">У1-19.1.1: Элемент id должен содержать один атрибут @extension с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='REF']/associatedEntity/id[1][@nullFlavor]">
			<assert test="count(@root)=0">Атрибут @nullFlavor не должен быть представлен совместно с атрибутом @root</assert>
			<assert test="count(@extension)=0">Атрибут @nullFlavor не должен быть представлен совместно с атрибутом @extension</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='REF']/associatedEntity/id[2][not(@nullFlavor)]">
			<assert test="@root='1.2.643.100.3'">У1-19.1.2: Элемент id должен содержать один атрибут @root со значением "1.2.643.100.3"</assert>
			<assert test="@extension!=''">У1-19.1.2: Элемент id должен содержать один атрибут @extension с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='REF']/associatedEntity/id[2][@nullFlavor]">
			<assert test="count(@extension)=0">Атрибут @nullFlavor не должен быть представлен совместно с атрибутом @extension</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='REF']/associatedEntity/code">
			<assert test="count(@nullFlavor)=0">У1-19.1.3: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.11.1002','1.2.643.5.1.13.2.1.1.733']">У1-19.1.3: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.11.1002"</assert>
			<assert test="@codeSystemName!=''">У1-19.1.3: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@code!=''">У1-19.1.3: Элемент code обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У1-19.1.3: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У1-19.1.3: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='REF']/associatedEntity/addr">
			<assert test="count(@nullFlavor)=0">У1-19.1.4: Элемент addr не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(@use!='')=[0,1]">У1-19.1.4: Элемент addr должен содержать один атрибут @use с не пустым значением</assert>
			<assert test="if (@use) then @use!='' else(not(@use))">У1-19.1.4: Элемент addr должен содержать один атрибут @use с не пустым значением</assert>
			<assert test="count(streetAddressLine)=1">У1-19.1.4.1: Элемент addr ОБЯЗАН содержать один [1..1] элемент streetAddressLine</assert>
			<assert test="count(address:stateCode)=1">У1-19.1.4.2: Элемент addr ОБЯЗАН содержать один [1..1] элемент address:stateCode</assert>
			<assert test="count(postalCode)=1">У1-19.1.4.3: Элемент addr ДОЛЖЕН содержать один [1..1] элемент postalCode</assert>
			<assert test="count(fias:Address)=1">У1-19.1.4.4: Элемент addr ДОЛЖЕН содержать один [1..1] элемент fias:Address</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='REF']/associatedEntity/addr/streetAddressLine">
			<assert test="count(@nullFlavor)=0">У1-19.1.4.1: Элемент streetAddressLine не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У1-19.1.4.1: Элемент streetAddressLine должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='REF']/associatedEntity/addr/address:stateCode">
			<assert test="count(@nullFlavor)=0">У1-19.1.4.2: Элемент address:stateCode не должен иметь атрибут @nullFlavor</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.206','1.2.643.5.1.13.13.11.1093']">У1-19.1.4.2: Элемент address:stateCode обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.206"</assert>
			<assert test="@codeSystemName!=''">У1-19.1.4.2: Элемент address:stateCode обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@code!=''">У1-19.1.4.2: Элемент address:stateCode обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У1-19.1.4.2: Элемент address:stateCode обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У1-19.1.4.2: Элемент address:stateCode обязан содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='REF']/associatedEntity/addr/postalCode[not(@nullFlavor)]">
			<assert test=".!=''">У1-19.1.4.3: Элемент postalCode должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='REF']/associatedEntity/addr/fias:Address[not(@nullFlavor)]">
			<assert test="count(fias:AOGUID)=1">У1-19.1.4.4.1: Элемент fias:Address ОБЯЗАН содержать один [1..1] элемент fias:AOGUID</assert>
			<assert test="count(fias:HOUSEGUID)=1">У1-19.1.4.4.2: Элемент fias:Address ДОЛЖЕН содержать один [1..1] элемент fias:HOUSEGUID</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='REF']/associatedEntity/addr/fias:Address/fias:AOGUID">
			<assert test="count(@nullFlavor)=0">У1-19.1.4.4.1: Элемент fias:AOGUID не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У1-19.1.4.4.1: Элемент fias:AOGUID должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='REF']/associatedEntity/addr/fias:Address/fias:HOUSEGUID[not(@nullFlavor)]">
			<assert test=".!=''">У1-19.1.4.4.2: Элемент fias:HOUSEGUID должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='REF']/associatedEntity/telecom">
			<assert test="count(@nullFlavor)=0">У1-19.1.5: Элемент telecom не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(@use!='')=[0,1]">У1-19.1.5: Элемент telecom должен содержать один атрибут @use с не пустым значением</assert>
			<assert test="if (@use) then @use!='' else(not(@use))">У1-19.1.5: Элемент telecom должен содержать один атрибут @use с не пустым значением</assert>
			<assert test="@value!=''">У1-19.1.5: Элемент telecom обязан содержать один атрибут @value с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='REF']/associatedEntity/associatedPerson">
			<assert test="count(@nullFlavor)=0">У1-19.1.6: Элемент associatedPerson не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(name)=1">У1-19.1.6.1: Элемент associatedPerson ОБЯЗАН содержать один [1..1] элемент name</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='REF']/associatedEntity/associatedPerson/name">
			<assert test="count(@nullFlavor)=0">У1-19.1.6.1: Элемент name не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(family)=1">У1-19.1.6.1.1: Элемент name ОБЯЗАН содержать один [1..1] элемент family</assert>
			<assert test="count(given)=1">У1-19.1.6.1.2: Элемент name ОБЯЗАН содержать один [1..1] элемент given</assert>
			<assert test="count(identity:Patronymic)>=0 and count(identity:Patronymic)&lt;=1">У1-19.1.6.1.3: Элемент name МОЖЕТ содержать не более одного [0..1] элемента identity:Patronymic</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='REF']/associatedEntity/associatedPerson/name/family">
			<assert test="count(@nullFlavor)=0">У1-19.1.6.1.1: Элемент family не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У1-19.1.6.1.1: Элемент family должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='REF']/associatedEntity/associatedPerson/name/given">
			<assert test="count(@nullFlavor)=0">У1-19.1.6.1.2: Элемент given не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У1-19.1.6.1.2: Элемент given должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='REF']/associatedEntity/associatedPerson/name/identity:Patronymic">
			<assert test="count(@nullFlavor)=0">У1-19.1.6.1.3: Элемент identity:Patronymic не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У1-19.1.6.1.3: Элемент identity:Patronymic должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='REF']/associatedEntity/scopingOrganization">
			<assert test="count(@nullFlavor)=0">У1-19.1.7: Элемент scopingOrganization не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(id[not(@root='1.2.643.100.3')][not(@root='1.2.643.5.1.13.2.1.1.1504.101')][not(@root='1.2.643.5.1.13.13.17.1.1')])=1">У1-19.1.7.1: Элемент scopingOrganization ОБЯЗАН содержать один [1..1] элемент id</assert>
			<assert test="count(identity:Dept)>=0 and count(identity:Dept)&lt;=1">У1-19.1.7.2: Элемент scopingOrganization МОЖЕТ содержать не более одного [0..1] элемента identity:Dept</assert>
			<assert test="count(name)=1">У1-19.1.7.3: Элемент scopingOrganization ОБЯЗАН содержать один [1..1] элемент name</assert>
			<assert test="count(telecom)>=0">У1-19.1.7.4: Элемент scopingOrganization МОЖЕТ содержать произвольное количество [0..*] элементов telecom</assert>
			<assert test="count(addr)>=0 and count(addr)&lt;=1">У1-19.1.7.5: Элемент scopingOrganization МОЖЕТ содержать не более одного [0..1] элемента addr</assert>
		</rule>
	</pattern>
	<!-- Альтернатива У1-19.1.7.2 -->
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='REF']/associatedEntity/scopingOrganization[id[@extension]]">
			<assert test="count(identity:Dept)=1">У1-19.1.7.2: Элемент identity:Dept обязан быть представлен</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='REF']/associatedEntity/scopingOrganization/id[not(@root='1.2.643.100.3')][not(@root='1.2.643.5.1.13.2.1.1.1504.101')][not(@root='1.2.643.5.1.13.13.17.1.1')]">
			<assert test="count(@nullFlavor)=0">У1-19.1.7.1: Элемент id не должен иметь атрибут @nullFlavor</assert>
			<assert test="@root!=''">У1-19.1.7.1: Элемент id обязан содержать один атрибут @root с не пустым значением</assert>
			<assert test="count(@extension!='')=[0,1]">У1-19.1.7.1: Элемент id должен содержать один атрибут @extension с не пустым значением</assert>
			<assert test="if (@extension) then @extension!='' else(not(@extension))">У1-19.1.7.1: Элемент id должен содержать один атрибут @extension с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='REF']/associatedEntity/scopingOrganization/identity:Dept">
			<assert test="count(@nullFlavor)=0">У1-19.1.7.2: Элемент identity:Dept не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У1-19.1.7.2: Элемент identity:Dept должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='REF']/associatedEntity/scopingOrganization/name">
			<assert test="count(@nullFlavor)=0">У1-19.1.7.3: Элемент name не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У1-19.1.7.3: Элемент name должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='REF']/associatedEntity/scopingOrganization/telecom">
			<assert test="count(@nullFlavor)=0">У1-19.1.7.4: Элемент telecom не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(@use!='')=[0,1]">У1-19.1.7.4: Элемент telecom должен содержать один атрибут @use с не пустым значением</assert>
			<assert test="if (@use) then @use!='' else(not(@use))">У1-19.1.7.4: Элемент telecom должен содержать один атрибут @use с не пустым значением</assert>
			<assert test="@value!=''">У1-19.1.7.4: Элемент telecom обязан содержать один атрибут @value с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='REF']/associatedEntity/scopingOrganization/addr">
			<assert test="count(@nullFlavor)=0">У1-19.1.7.5: Элемент addr не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(@use!='')=[0,1]">У1-19.1.7.5: Элемент addr должен содержать один атрибут @use с не пустым значением</assert>
			<assert test="if (@use) then @use!='' else(not(@use))">У1-19.1.7.5: Элемент addr должен содержать один атрибут @use с не пустым значением</assert>
			<assert test="count(streetAddressLine)=1">У1-19.1.7.5.1: Элемент addr ОБЯЗАН содержать один [1..1] элемент streetAddressLine</assert>
			<assert test="count(address:stateCode)=1">У1-19.1.7.5.2: Элемент addr ОБЯЗАН содержать один [1..1] элемент address:stateCode</assert>
			<assert test="count(postalCode)=1">У1-19.1.7.5.3: Элемент addr ДОЛЖЕН содержать один [1..1] элемент postalCode</assert>
			<assert test="count(fias:Address)=1">У1-19.1.7.5.4: Элемент addr ДОЛЖЕН содержать один [1..1] элемент fias:Address</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='REF']/associatedEntity/scopingOrganization/addr/streetAddressLine">
			<assert test="count(@nullFlavor)=0">У1-19.1.7.5.1: Элемент streetAddressLine не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У1-19.1.7.5.1: Элемент streetAddressLine должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='REF']/associatedEntity/scopingOrganization/addr/address:stateCode">
			<assert test="count(@nullFlavor)=0">У1-19.1.7.5.2: Элемент address:stateCode не должен иметь атрибут @nullFlavor</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.206','1.2.643.5.1.13.13.11.1093']">У1-19.1.7.5.2: Элемент address:stateCode обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.206"</assert>
			<assert test="@codeSystemName!=''">У1-19.1.7.5.2: Элемент address:stateCode обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@code!=''">У1-19.1.7.5.2: Элемент address:stateCode обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У1-19.1.7.5.2: Элемент address:stateCode обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У1-19.1.7.5.2: Элемент address:stateCode обязан содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='REF']/associatedEntity/scopingOrganization/addr/postalCode[not(@nullFlavor)]">
			<assert test=".!=''">У1-19.1.7.5.3: Элемент postalCode должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='REF']/associatedEntity/scopingOrganization/addr/fias:Address[not(@nullFlavor)]">
			<assert test="count(fias:AOGUID)=1">У1-19.1.7.5.4.1: Элемент fias:Address ОБЯЗАН содержать один [1..1] элемент fias:AOGUID</assert>
			<assert test="count(fias:HOUSEGUID)=1">У1-19.1.7.5.4.2: Элемент fias:Address ДОЛЖЕН содержать один [1..1] элемент fias:HOUSEGUID</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='REF']/associatedEntity/scopingOrganization/addr/fias:Address/fias:AOGUID">
			<assert test="count(@nullFlavor)=0">У1-19.1.7.5.4.1: Элемент fias:AOGUID не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У1-19.1.7.5.4.1: Элемент fias:AOGUID должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode='REF']/associatedEntity/scopingOrganization/addr/fias:Address/fias:HOUSEGUID[not(@nullFlavor)]">
			<assert test=".!=''">У1-19.1.7.5.4.2: Элемент fias:HOUSEGUID должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/inFulfillmentOf">
			<assert test="count(@nullFlavor)=0">У1-20: Элемент inFulfillmentOf не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(order)=1">У1-20.1: Элемент inFulfillmentOf ОБЯЗАН содержать один [1..1] элемент order</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/inFulfillmentOf/order">
			<assert test="count(@nullFlavor)=0">У1-20.1: Элемент order не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(id[1])=1">У1-20.1.1: Элемент order ДОЛЖЕН содержать один [1..1] элемент id (Уникальный идентификатор направления в МИС)</assert>
			<assert test="count(id[2])=1">У1-20.1.2: Элемент order ДОЛЖЕН содержать один [1..1] элемент id (Уникальный идентификатор направления в РЭМД)</assert>
			<assert test="count(code)=1">У1-20.1.3: Элемент order ОБЯЗАН содержать один [1..1] элемент code</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/inFulfillmentOf/order/id[1][not(@nullFlavor)]">
			<assert test="@root!=''">У1-20.1.1: Элемент id должен содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.51</assert>
			<assert test="matches(@root,'^[0-2](\.([1-9][0-9]*|0))+\.51$')">У1-20.1.1: Элемент id должен содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.51</assert>
			<assert test="@extension!=''">У1-20.1.1: Элемент id должен содержать один атрибут @extension с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/inFulfillmentOf/order/id[1][@nullFlavor]">
			<assert test="count(@root)=0">Атрибут @nullFlavor не должен быть представлен совместно с атрибутом @root</assert>
			<assert test="count(@extension)=0">Атрибут @nullFlavor не должен быть представлен совместно с атрибутом @extension</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/inFulfillmentOf/order/id[2][not(@nullFlavor)]">
			<assert test="@root='1.2.643.5.1.13.13.17.1.1'">У1-20.1.2: Элемент id должен содержать один атрибут @root со значением "1.2.643.5.1.13.13.17.1.1"</assert>
			<assert test="@extension!=''">У1-20.1.2: Элемент id должен содержать один атрибут @extension с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/inFulfillmentOf/order/id[2][@nullFlavor]">
			<assert test="count(@extension)=0">Атрибут @nullFlavor не должен быть представлен совместно с атрибутом @extension</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/inFulfillmentOf/order/code">
			<assert test="count(@nullFlavor)=0">У1-20.1.3: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code!=''">У1-20.1.3: Элемент code обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystem!=''">У1-20.1.3: Элемент code обязан содержать один атрибут @codeSystem с не пустым значением; допустимые значения: "1.2.643.5.1.13.13.99.2.1079", "1.2.643.5.1.13.13.11.1522"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.1079', '1.2.643.5.1.13.13.11.1522','1.2.643.5.1.13.2.1.1.646','1.2.643.5.1.13.13.11.1115','1.2.643.5.1.13.13.99.2.195']">У1-20.1.3: Элемент code обязан содержать один атрибут @codeSystem с не пустым значением; допустимые значения: "1.2.643.5.1.13.13.99.2.1079", "1.2.643.5.1.13.13.11.1522"</assert>
			<assert test="@codeSystemVersion!=''">У1-20.1.3: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@codeSystemName!=''">У1-20.1.3: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У1-20.1.3: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/documentationOf">
			<assert test="count(@nullFlavor)=0">У1-21: Элемент documentationOf не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(serviceEvent)=1">У1-21.1: Элемент documentationOf ОБЯЗАН содержать один [1..1] элемент serviceEvent</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/documentationOf/serviceEvent">
			<assert test="count(@nullFlavor)=0">У1-21.1: Элемент serviceEvent не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(code)=1">У1-21.1.1: Элемент serviceEvent ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(effectiveTime)=1">У1-21.1.2: Элемент serviceEvent ОБЯЗАН содержать один [1..1] элемент effectiveTime</assert>
			<assert test="count(medService:serviceForm)>=0 and count(medService:serviceForm)&lt;=1">У1-21.1.3: Элемент serviceEvent МОЖЕТ содержать не более одного [0..1] элемента medService:serviceForm</assert>
			<assert test="count(medService:serviceType)>=0 and count(medService:serviceType)&lt;=1">У1-21.1.4: Элемент serviceEvent МОЖЕТ содержать не более одного [0..1] элемента medService:serviceType</assert>
			<assert test="count(medService:serviceCond)>=0 and count(medService:serviceCond)&lt;=1">У1-21.1.5: Элемент serviceEvent МОЖЕТ содержать не более одного [0..1] элемента medService:serviceCond</assert>
			<assert test="count(performer)>=0">У1-21.1.6: Элемент serviceEvent МОЖЕТ содержать произвольное количество [0..*] элементов performer</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/documentationOf/serviceEvent/code">
			<assert test="count(@nullFlavor)=0">У1-21.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='76'">У1-21.1.1: Элемент code обязан содержать один атрибут @code со значением "76"</assert>
			<assert test="@codeSystem='1.2.643.5.1.13.13.99.2.726'">У1-21.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.726"</assert>
			<assert test="@codeSystemName!=''">У1-21.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У1-21.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У1-21.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/documentationOf/serviceEvent/effectiveTime">
			<assert test="count(@nullFlavor)=0">У1-21.1.2: Элемент effectiveTime не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(low)=1">У1-21.1.2.1: Элемент effectiveTime ОБЯЗАН содержать один [1..1] элемент low</assert>
			<assert test="count(high)>=0 and count(high)&lt;=1">У1-21.1.2.2: Элемент effectiveTime МОЖЕТ содержать не более одного [0..1] элемента high</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/documentationOf/serviceEvent/effectiveTime/low">
			<assert test="count(@nullFlavor)=0">У1-21.1.2.1: Элемент low не должен иметь атрибут @nullFlavor</assert>
			<assert test="@value!=''">У1-21.1.2.1: Элемент low обязан содержать один атрибут @value с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/documentationOf/serviceEvent/effectiveTime/high">
			<assert test="count(@nullFlavor)=0">У1-21.1.2.2: Элемент high не должен иметь атрибут @nullFlavor</assert>
			<assert test="@value!=''">У1-21.1.2.2: Элемент high обязан содержать один атрибут @value с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/documentationOf/serviceEvent/medService:serviceForm">
			<assert test="count(@nullFlavor)=0">У1-21.1.3: Элемент medService:serviceForm не должен иметь атрибут @nullFlavor</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.11.1551','1.2.643.5.1.13.2.1.1.568','1.2.643.5.1.13.13.99.2.377']">У1-21.1.3: Элемент medService:serviceForm обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.11.1551"</assert>
			<assert test="@codeSystemName!=''">У1-21.1.3: Элемент medService:serviceForm обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@code!=''">У1-21.1.3: Элемент medService:serviceForm обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У1-21.1.3: Элемент medService:serviceForm обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У1-21.1.3: Элемент medService:serviceForm обязан содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/documentationOf/serviceEvent/medService:serviceType">
			<assert test="count(@nullFlavor)=0">У1-21.1.4: Элемент medService:serviceType не должен иметь атрибут @nullFlavor</assert>
			<assert test="@codeSystem='1.2.643.5.1.13.13.11.1034'">У1-21.1.4: Элемент medService:serviceType обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.11.1034"</assert>
			<assert test="@codeSystemName!=''">У1-21.1.4: Элемент medService:serviceType обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@code!=''">У1-21.1.4: Элемент medService:serviceType обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У1-21.1.4: Элемент medService:serviceType обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У1-21.1.4: Элемент medService:serviceType обязан содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/documentationOf/serviceEvent/medService:serviceCond">
			<assert test="count(@nullFlavor)=0">У1-21.1.5: Элемент medService:serviceCond не должен иметь атрибут @nullFlavor</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.322','1.2.643.5.1.13.2.1.1.103']">У1-21.1.5: Элемент medService:serviceCond обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.322"</assert>
			<assert test="@codeSystemName!=''">У1-21.1.5: Элемент medService:serviceCond обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@code!=''">У1-21.1.5: Элемент medService:serviceCond обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У1-21.1.5: Элемент medService:serviceCond обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У1-21.1.5: Элемент medService:serviceCond обязан содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/documentationOf/serviceEvent/performer">
			<assert test="count(@nullFlavor)=0">У1-21.1.6: Элемент performer не должен иметь атрибут @nullFlavor</assert>
			<assert test="@typeCode=['PPRF','SPRF']">У1-21.1.6: Элемент performer обязан содержать один атрибут @typeCode с не пустым значением; допустимые значения: "PPRF","SPRF"</assert>
			<assert test="count(functionCode)>=0 and count(functionCode)&lt;=1">У1-21.1.6.1: Элемент performer МОЖЕТ содержать не более одного [0..1] элемента functionCode</assert>
			<assert test="count(assignedEntity)=1">У1-21.1.6.2: Элемент performer ОБЯЗАН содержать один [1..1] элемент assignedEntity</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/documentationOf/serviceEvent/performer/functionCode">
			<assert test="count(@nullFlavor)=0">У1-21.1.6.1: Элемент functionCode не должен иметь атрибут @nullFlavor</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.368','1.2.643.5.1.13.2.1.1.734']">У1-21.1.6.1: Элемент functionCode обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.368"</assert>
			<assert test="@codeSystemName!=''">У1-21.1.6.1: Элемент functionCode обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@code!=''">У1-21.1.6.1: Элемент functionCode обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У1-21.1.6.1: Элемент functionCode обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У1-21.1.6.1: Элемент functionCode обязан содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/documentationOf/serviceEvent/performer/assignedEntity">
			<assert test="count(@nullFlavor)=0">У1-21.1.6.2: Элемент assignedEntity не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(id[1])=1">У1-21.1.6.2.1: Элемент assignedEntity ДОЛЖЕН содержать один [1..1] элемент id (Уникальный идентификатор участника документируемого события в МИС)</assert>
			<assert test="count(code)=1">У1-21.1.6.2.2: Элемент assignedEntity ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(telecom)>=0">У1-21.1.6.2.3: Элемент assignedEntity МОЖЕТ содержать произвольное количество [0..*] элементов telecom</assert>
			<assert test="count(assignedPerson)=1">У1-21.1.6.2.4: Элемент assignedEntity ОБЯЗАН содержать один [1..1] элемент assignedPerson</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/documentationOf/serviceEvent/performer/assignedEntity/id[1][not(@nullFlavor)]">
			<assert test="@root!=''">У1-21.1.6.2.1: Элемент id должен содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.70</assert>
			<assert test="matches(@root,'^[0-2](\.([1-9][0-9]*|0))+\.70$')">У1-21.1.6.2.1: Элемент id должен содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.70</assert>
			<assert test="@extension!=''">У1-21.1.6.2.1: Элемент id должен содержать один атрибут @extension с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/documentationOf/serviceEvent/performer/assignedEntity/id[1][@nullFlavor]">
			<assert test="count(@root)=0">Атрибут @nullFlavor не должен быть представлен совместно с атрибутом @root</assert>
			<assert test="count(@extension)=0">Атрибут @nullFlavor не должен быть представлен совместно с атрибутом @extension</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/documentationOf/serviceEvent/performer/assignedEntity/code">
			<assert test="count(@nullFlavor)=0">У1-21.1.6.2.2: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.11.1002','1.2.643.5.1.13.2.1.1.733']">У1-21.1.6.2.2: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.11.1002"</assert>
			<assert test="@codeSystemName!=''">У1-21.1.6.2.2: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@code!=''">У1-21.1.6.2.2: Элемент code обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У1-21.1.6.2.2: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У1-21.1.6.2.2: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/documentationOf/serviceEvent/performer/assignedEntity/telecom">
			<assert test="count(@nullFlavor)=0">У1-21.1.6.2.3: Элемент telecom не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(@use!='')=[0,1]">У1-21.1.6.2.3: Элемент telecom должен содержать один атрибут @use с не пустым значением</assert>
			<assert test="if (@use) then @use!='' else(not(@use))">У1-21.1.6.2.3: Элемент telecom должен содержать один атрибут @use с не пустым значением</assert>
			<assert test="@value!=''">У1-21.1.6.2.3: Элемент telecom обязан содержать один атрибут @value с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/documentationOf/serviceEvent/performer/assignedEntity/assignedPerson">
			<assert test="count(@nullFlavor)=0">У1-21.1.6.2.4: Элемент assignedPerson не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(name)=1">У1-21.1.6.2.4.1: Элемент assignedPerson ОБЯЗАН содержать один [1..1] элемент name</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/documentationOf/serviceEvent/performer/assignedEntity/assignedPerson/name">
			<assert test="count(@nullFlavor)=0">У1-21.1.6.2.4.1: Элемент name не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(family)=1">У1-21.1.6.2.4.1.1: Элемент name ОБЯЗАН содержать один [1..1] элемент family</assert>
			<assert test="count(given)=1">У1-21.1.6.2.4.1.2: Элемент name ОБЯЗАН содержать один [1..1] элемент given</assert>
			<assert test="count(identity:Patronymic)>=0 and count(identity:Patronymic)&lt;=1">У1-21.1.6.2.4.1.3: Элемент name МОЖЕТ содержать не более одного [0..1] элемента identity:Patronymic</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/documentationOf/serviceEvent/performer/assignedEntity/assignedPerson/name/family">
			<assert test="count(@nullFlavor)=0">У1-21.1.6.2.4.1.1: Элемент family не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У1-21.1.6.2.4.1.1: Элемент family должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/documentationOf/serviceEvent/performer/assignedEntity/assignedPerson/name/given">
			<assert test="count(@nullFlavor)=0">У1-21.1.6.2.4.1.2: Элемент given не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У1-21.1.6.2.4.1.2: Элемент given должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/documentationOf/serviceEvent/performer/assignedEntity/assignedPerson/name/identity:Patronymic">
			<assert test="count(@nullFlavor)=0">У1-21.1.6.2.4.1.3: Элемент identity:Patronymic не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У1-21.1.6.2.4.1.3: Элемент identity:Patronymic должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/componentOf">
			<assert test="count(@nullFlavor)=0">У1-22: Элемент componentOf не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(encompassingEncounter)=1">У1-22.1: Элемент componentOf ОБЯЗАН содержать один [1..1] элемент encompassingEncounter</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/componentOf/encompassingEncounter">
			<assert test="count(@nullFlavor)=0">У1-22.1: Элемент encompassingEncounter не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(id[substring(@root, string-length(@root) - 2)='.15'])=1">У1-22.1.1: Элемент encompassingEncounter ОБЯЗАН содержать один [1..1] элемент id (Элемент id обязан содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.15)</assert>
			<assert test="count(id[substring(@root, string-length(@root) - 2)=['.16','.17']])=1">У1-22.1.2: Элемент encompassingEncounter ОБЯЗАН содержать один [1..1] элемент id (Элемент id обязан содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.16; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.17)</assert>
			<assert test="count(code)=1">У1-22.1.3: Элемент encompassingEncounter ДОЛЖЕН содержать один [1..1] элемент code</assert>
			<assert test="count(medService:DocType)>=0 and count(medService:DocType)&lt;=1">У1-22.1.4: Элемент encompassingEncounter МОЖЕТ содержать не более одного [0..1] элемента medService:DocType</assert>
			<assert test="count(effectiveTime)>=0 and count(effectiveTime)&lt;=1">У1-22.1.5: Элемент encompassingEncounter МОЖЕТ содержать не более одного [0..1] элемента effectiveTime</assert>
		</rule>
	</pattern>
		<!-- Альтернатива У1-22.1.4 -->
		<pattern>
			<rule context="ClinicalDocument/componentOf/encompassingEncounter[code[@code='3']]">
				<assert test="count(medService:DocType)=1">У1-22.1.4: Элемент medService:DocType обязан быть представлен</assert>
			</rule>
		</pattern>
		<!-- Альтернатива У1-22.1.4 -->
		<pattern>
			<rule context="ClinicalDocument/componentOf/encompassingEncounter[code[@code!='3']]">
				<assert test="count(medService:DocType)=0">У1-22.1.4: Элемент medService:DocType не должен быть представлен</assert>
			</rule>
		</pattern>
	<pattern>
		<rule context="ClinicalDocument/componentOf/encompassingEncounter/id[substring(@root, string-length(@root) - 2)='.15']">
			<assert test="count(@nullFlavor)=0">У1-22.1.1: Элемент id не должен иметь атрибут @nullFlavor</assert>
			<assert test="@root!=''">У1-22.1.1: Элемент id обязан содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.15</assert>
			<assert test="matches(@root,'^[0-2](\.([1-9][0-9]*|0))+\.15$')">У1-22.1.1: Элемент id обязан содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.15</assert>
			<assert test="@extension!=''">У1-22.1.1: Элемент id обязан содержать один атрибут @extension с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/componentOf/encompassingEncounter/id[substring(@root, string-length(@root) - 2)=['.16','.17']]">
			<assert test="count(@nullFlavor)=0">У1-22.1.2: Элемент id не должен иметь атрибут @nullFlavor</assert>
			<assert test="@root!=''">У1-22.1.2: Элемент id обязан содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.16; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.17</assert>
			<assert test="matches(@root,'^[0-2](\.([1-9][0-9]*|0))+\.(16|17)$')">У1-22.1.2: Элемент id обязан содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.16; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.17</assert>
			<assert test="@extension!=''">У1-22.1.2: Элемент id обязан содержать один атрибут @extension с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/componentOf/encompassingEncounter/code[not(@nullFlavor)]">
			<assert test="@codeSystem='1.2.643.5.1.13.13.99.2.723'">У1-22.1.3: Элемент code должен содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.723"</assert>
			<assert test="@codeSystemName!=''">У1-22.1.3: Элемент code должен содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@code!=''">У1-22.1.3: Элемент code должен содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У1-22.1.3: Элемент code должен содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У1-22.1.3: Элемент code должен содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/componentOf/encompassingEncounter/code[@nullFlavor]">
			<assert test="count(@code)=0">Атрибут @nullFlavor не должен быть представлен совместно с атрибутом @code</assert>
			<assert test="count(@displayName)=0">Атрибут @nullFlavor не должен быть представлен совместно с атрибутом @displayName</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/componentOf/encompassingEncounter/medService:DocType">
			<assert test="count(@nullFlavor)=0">У1-22.1.4: Элемент medService:DocType не должен иметь атрибут @nullFlavor</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.11.1522','1.2.643.5.1.13.2.1.1.646','1.2.643.5.1.13.13.11.1115','1.2.643.5.1.13.13.99.2.195']">У1-22.1.4: Элемент medService:DocType обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.11.1522"</assert>
			<assert test="@codeSystemName!=''">У1-22.1.4: Элемент medService:DocType обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@code!=''">У1-22.1.4: Элемент medService:DocType обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У1-22.1.4: Элемент medService:DocType обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У1-22.1.4: Элемент medService:DocType обязан содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/componentOf/encompassingEncounter/effectiveTime">
			<assert test="count(@nullFlavor)=0">У1-22.1.5: Элемент effectiveTime не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(low)=1">У1-22.1.5.1: Элемент effectiveTime ОБЯЗАН содержать один [1..1] элемент low</assert>
			<assert test="count(high)>=0 and count(high)&lt;=1">У1-22.1.5.2: Элемент effectiveTime МОЖЕТ содержать не более одного [0..1] элемента high</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/componentOf/encompassingEncounter/effectiveTime/low">
			<assert test="count(@nullFlavor)=0">У1-22.1.5.1: Элемент low не должен иметь атрибут @nullFlavor</assert>
			<assert test="@value!=''">У1-22.1.5.1: Элемент low обязан содержать один атрибут @value с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/componentOf/encompassingEncounter/effectiveTime/high">
			<assert test="count(@nullFlavor)=0">У1-22.1.5.2: Элемент high не должен иметь атрибут @nullFlavor</assert>
			<assert test="@value!=''">У1-22.1.5.2: Элемент high обязан содержать один атрибут @value с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component">
			<assert test="count(@nullFlavor)=0">У1-23: Элемент component не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(structuredBody)=1">У1-23.1: Элемент component ОБЯЗАН содержать один [1..1] элемент structuredBody</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody">
			<assert test="count(@nullFlavor)=0">У1-23.1: Элемент structuredBody не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(component[section/code/@code='MEDDEVICE'])>=0 and count(component[section/code/@code='MEDDEVICE'])&lt;=1">У2-1: Элемент structuredBody МОЖЕТ содержать не более одного [0..1] элемента component</assert>
			<assert test="count(component[section/code/@code='PROGRAMINFO'])=1">У2-2: Элемент structuredBody ОБЯЗАН содержать один [1..1] элемент component</assert>
			<assert test="count(component[section/code/@code='RESDIST'])=1">У2-3: Элемент structuredBody ОБЯЗАН содержать один [1..1] элемент component</assert>
			<assert test="count(component[section/code/@code='ANAM'])>=0 and count(component[section/code/@code='ANAM'])&lt;=1">У2-4: Элемент structuredBody МОЖЕТ содержать не более одного [0..1] элемента component</assert>
			<assert test="count(component[section/code/@code='LANAM'])>=0 and count(component[section/code/@code='LANAM'])&lt;=1">У2-5: Элемент structuredBody МОЖЕТ содержать не более одного [0..1] элемента component</assert>
			<assert test="count(component[section/code/@code='DGN'])>=0 and count(component[section/code/@code='DGN'])&lt;=1">У2-6: Элемент structuredBody МОЖЕТ содержать не более одного [0..1] элемента component</assert>
			<assert test="count(component[section/code/@code='DRUG'])>=0 and count(component[section/code/@code='DRUG'])&lt;=1">У2-7: Элемент structuredBody МОЖЕТ содержать не более одного [0..1] элемента component</assert>
			<assert test="count(component[section/code/@code='VITALPARAM'])=1">У2-8: Элемент structuredBody ОБЯЗАН содержать один [1..1] элемент component</assert>
			<assert test="count(component[section/code/@code='RESINFO'])=1">У2-9: Элемент structuredBody ОБЯЗАН содержать один [1..1] элемент component</assert>
			<assert test="count(component[section/code/@code='REGIME'])>=0 and count(component[section/code/@code='REGIME'])&lt;=1">У2-10: Элемент structuredBody МОЖЕТ содержать не более одного [0..1] элемента component</assert>
			<assert test="count(component[section/code/@code='SERVICES'])>=0 and count(component[section/code/@code='SERVICES'])&lt;=1">У2-11: Элемент structuredBody МОЖЕТ содержать не более одного [0..1] элемента component</assert>
			<assert test="count(component[section/code/@code='LINKDOCS'])>=0 and count(component[section/code/@code='LINKDOCS'])&lt;=1">У2-12: Элемент structuredBody МОЖЕТ содержать не более одного [0..1] элемента component</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='MEDDEVICE']">
			<assert test="count(@nullFlavor)=0">У2-1: Элемент component не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(section)=1">У2-1.1: Элемент component ОБЯЗАН содержать один [1..1] элемент section</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='MEDDEVICE']/section">
			<assert test="count(@nullFlavor)=0">У2-1.1: Элемент section не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(code)=1">У2-1.1.1: Элемент section ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(entry[observation/code/@code='9085'])>=0">У3-1: Элемент section МОЖЕТ содержать произвольное количество [0..*] элементов entry</assert>
			<assert test="count(entry[observation/code/@code='9086'])>=0">У3-2: Элемент section МОЖЕТ содержать произвольное количество [0..*] элементов entry</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='MEDDEVICE']/section/code">
			<assert test="count(@nullFlavor)=0">У2-1.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='MEDDEVICE'">У2-1.1.1: Элемент code обязан содержать один атрибут @code со значением "MEDDEVICE"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.197','1.2.643.5.1.13.2.1.1.1504.23','1.2.643.5.1.13.13.11.1379']">У2-1.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.197"</assert>
			<assert test="@codeSystemName!=''">У2-1.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У2-1.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У2-1.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='MEDDEVICE']/section/entry[observation/code/@code='9085']">
			<assert test="count(@nullFlavor)=0">У3-1: Элемент entry не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(observation)=1">У3-1.1: Элемент entry ОБЯЗАН содержать один [1..1] элемент observation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='MEDDEVICE']/section/entry[observation/code/@code='9085']/observation">
			<assert test="count(@nullFlavor)=0">У3-1.1: Элемент observation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='OBS'">У3-1.1: Элемент observation обязан содержать один атрибут @classCode со значением "OBS"</assert>
			<assert test="@moodCode='EVN'">У3-1.1: Элемент observation обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(id[1])=1">У3-1.1.1: Элемент observation ДОЛЖЕН содержать один [1..1] элемент id (Уникальный идентификатор параметра внутри документа)</assert>
			<assert test="count(code)=1">У3-1.1.2: Элемент observation ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(effectiveTime)>=0 and count(effectiveTime)&lt;=1">У3-1.1.3: Элемент observation МОЖЕТ содержать не более одного [0..1] элемента effectiveTime</assert>
			<assert test="count(value)=1">У3-1.1.4: Элемент observation ОБЯЗАН содержать один [1..1] элемент value</assert>
			<assert test="count(entryRelationship[observation/code/@code='12646'])>=0">У3-1.1.5: Элемент observation МОЖЕТ содержать произвольное количество [0..*] элементов entryRelationship</assert>
			<assert test="count(entryRelationship[observation/code/@code='12154'])>=0 and count(entryRelationship[observation/code/@code='12154'])&lt;=1">У3-1.1.6: Элемент observation МОЖЕТ содержать не более одного [0..1] элемента entryRelationship</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='MEDDEVICE']/section/entry[observation/code/@code='9085']/observation/id[1][not(@nullFlavor)]">
			<assert test="@root!=''">У3-1.1.1: Элемент id должен содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.52</assert>
			<assert test="matches(@root,'^[0-2](\.([1-9][0-9]*|0))+\.52$')">У3-1.1.1: Элемент id должен содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.52</assert>
			<assert test="@extension!=''">У3-1.1.1: Элемент id должен содержать один атрибут @extension с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='MEDDEVICE']/section/entry[observation/code/@code='9085']/observation/id[1][@nullFlavor]">
			<assert test="count(@root)=0">Атрибут @nullFlavor не должен быть представлен совместно с атрибутом @root</assert>
			<assert test="count(@extension)=0">Атрибут @nullFlavor не должен быть представлен совместно с атрибутом @extension</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='MEDDEVICE']/section/entry[observation/code/@code='9085']/observation/code">
			<assert test="count(@nullFlavor)=0">У3-1.1.2: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='9085'">У3-1.1.2: Элемент code обязан содержать один атрибут @code со значением "9085"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.166','1.2.643.5.1.13.2.1.1.1504.41','1.2.643.5.1.13.13.11.1380']">У3-1.1.2: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.166"</assert>
			<assert test="@codeSystemName!=''">У3-1.1.2: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У3-1.1.2: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-1.1.2: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='MEDDEVICE']/section/entry[observation/code/@code='9085']/observation/effectiveTime">
			<assert test="count(@nullFlavor)=0">У3-1.1.3: Элемент effectiveTime не должен иметь атрибут @nullFlavor</assert>
			<assert test="@value!=''">У3-1.1.3: Элемент effectiveTime обязан содержать один атрибут @value с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='MEDDEVICE']/section/entry[observation/code/@code='9085']/observation/value">
			<assert test="count(@nullFlavor)=0">У3-1.1.4: Элемент value не должен иметь атрибут @nullFlavor</assert>
			<assert test="@xsi:type='CD'">У3-1.1.4: Элемент value обязан содержать один атрибут @xsi:type со значением "CD"</assert>
			<assert test="@codeSystem='1.2.643.5.1.13.13.99.2.538'">У3-1.1.4: Элемент value обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.538"</assert>
			<assert test="@codeSystemName!=''">У3-1.1.4: Элемент value обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@code!=''">У3-1.1.4: Элемент value обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-1.1.4: Элемент value обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У3-1.1.4: Элемент value обязан содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='MEDDEVICE']/section/entry[observation/code/@code='9085']/observation/entryRelationship[observation/code/@code='12646']">
			<assert test="count(@nullFlavor)=0">У3-1.1.5: Элемент entryRelationship не должен иметь атрибут @nullFlavor</assert>
			<assert test="@typeCode='COMP'">У3-1.1.5: Элемент entryRelationship обязан содержать один атрибут @typeCode со значением "COMP"</assert>
			<assert test="count(observation)=1">У3-1.1.5.1: Элемент entryRelationship ОБЯЗАН содержать один [1..1] элемент observation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='MEDDEVICE']/section/entry[observation/code/@code='9085']/observation/entryRelationship[observation/code/@code='12646']/observation">
			<assert test="count(@nullFlavor)=0">У3-1.1.5.1: Элемент observation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='OBS'">У3-1.1.5.1: Элемент observation обязан содержать один атрибут @classCode со значением "OBS"</assert>
			<assert test="@moodCode='EVN'">У3-1.1.5.1: Элемент observation обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(code)=1">У3-1.1.5.1.1: Элемент observation ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(effectiveTime)=1">У3-1.1.5.1.2: Элемент observation ОБЯЗАН содержать один [1..1] элемент effectiveTime</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='MEDDEVICE']/section/entry[observation/code/@code='9085']/observation/entryRelationship[observation/code/@code='12646']/observation/code">
			<assert test="count(@nullFlavor)=0">У3-1.1.5.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='12646'">У3-1.1.5.1.1: Элемент code обязан содержать один атрибут @code со значением "12646"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.166','1.2.643.5.1.13.2.1.1.1504.41','1.2.643.5.1.13.13.11.1380']">У3-1.1.5.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.166"</assert>
			<assert test="@codeSystemName!=''">У3-1.1.5.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У3-1.1.5.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-1.1.5.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='MEDDEVICE']/section/entry[observation/code/@code='9085']/observation/entryRelationship[observation/code/@code='12646']/observation/effectiveTime">
			<assert test="count(@nullFlavor)=0">У3-1.1.5.1.2: Элемент effectiveTime не должен иметь атрибут @nullFlavor</assert>
			<assert test="@value!=''">У3-1.1.5.1.2: Элемент effectiveTime обязан содержать один атрибут @value с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='MEDDEVICE']/section/entry[observation/code/@code='9085']/observation/entryRelationship[observation/code/@code='12154']">
			<assert test="count(@nullFlavor)=0">У3-1.1.6: Элемент entryRelationship не должен иметь атрибут @nullFlavor</assert>
			<assert test="@typeCode='COMP'">У3-1.1.6: Элемент entryRelationship обязан содержать один атрибут @typeCode со значением "COMP"</assert>
			<assert test="count(observation)=1">У3-1.1.6.1: Элемент entryRelationship ОБЯЗАН содержать один [1..1] элемент observation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='MEDDEVICE']/section/entry[observation/code/@code='9085']/observation/entryRelationship[observation/code/@code='12154']/observation">
			<assert test="count(@nullFlavor)=0">У3-1.1.6.1: Элемент observation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='OBS'">У3-1.1.6.1: Элемент observation обязан содержать один атрибут @classCode со значением "OBS"</assert>
			<assert test="@moodCode='EVN'">У3-1.1.6.1: Элемент observation обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(code)=1">У3-1.1.6.1.1: Элемент observation ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(value)=1">У3-1.1.6.1.2: Элемент observation ОБЯЗАН содержать один [1..1] элемент value</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='MEDDEVICE']/section/entry[observation/code/@code='9085']/observation/entryRelationship[observation/code/@code='12154']/observation/code">
			<assert test="count(@nullFlavor)=0">У3-1.1.6.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='12154'">У3-1.1.6.1.1: Элемент code обязан содержать один атрибут @code со значением "12154"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.166','1.2.643.5.1.13.2.1.1.1504.41','1.2.643.5.1.13.13.11.1380']">У3-1.1.6.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.166"</assert>
			<assert test="@codeSystemName!=''">У3-1.1.6.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У3-1.1.6.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-1.1.6.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='MEDDEVICE']/section/entry[observation/code/@code='9085']/observation/entryRelationship[observation/code/@code='12154']/observation/value">
			<assert test="count(@nullFlavor)=0">У3-1.1.6.1.2: Элемент value не должен иметь атрибут @nullFlavor</assert>
			<assert test="@xsi:type='ST'">У3-1.1.6.1.2: Элемент value обязан содержать один атрибут @xsi:type со значением "ST"</assert>
			<assert test=".!=''">У3-1.1.6.1.2: Элемент value должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='MEDDEVICE']/section/entry[observation/code/@code='9086']">
			<assert test="count(@nullFlavor)=0">У3-2: Элемент entry не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(observation)=1">У3-2.1: Элемент entry ОБЯЗАН содержать один [1..1] элемент observation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='MEDDEVICE']/section/entry[observation/code/@code='9086']/observation">
			<assert test="count(@nullFlavor)=0">У3-2.1: Элемент observation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='OBS'">У3-2.1: Элемент observation обязан содержать один атрибут @classCode со значением "OBS"</assert>
			<assert test="@moodCode='EVN'">У3-2.1: Элемент observation обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(code)=1">У3-2.1.1: Элемент observation ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(value)=1">У3-2.1.2: Элемент observation ОБЯЗАН содержать один [1..1] элемент value</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='MEDDEVICE']/section/entry[observation/code/@code='9086']/observation/code">
			<assert test="count(@nullFlavor)=0">У3-2.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='9086'">У3-2.1.1: Элемент code обязан содержать один атрибут @code со значением "9086"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.166','1.2.643.5.1.13.2.1.1.1504.41','1.2.643.5.1.13.13.11.1380']">У3-2.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.166"</assert>
			<assert test="@codeSystemName!=''">У3-2.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У3-2.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-2.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='MEDDEVICE']/section/entry[observation/code/@code='9086']/observation/value">
			<assert test="count(@nullFlavor)=0">У3-2.1.2: Элемент value не должен иметь атрибут @nullFlavor</assert>
			<assert test="@xsi:type='CD'">У3-2.1.2: Элемент value обязан содержать один атрибут @xsi:type со значением "CD"</assert>
			<assert test="@codeSystem='1.2.643.5.1.13.13.99.2.538'">У3-2.1.2: Элемент value обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.538"</assert>
			<assert test="@codeSystemName!=''">У3-2.1.2: Элемент value обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@code!=''">У3-2.1.2: Элемент value обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-2.1.2: Элемент value обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У3-2.1.2: Элемент value обязан содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='PROGRAMINFO']">
			<assert test="count(@nullFlavor)=0">У2-2: Элемент component не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(section)=1">У2-2.1: Элемент component ОБЯЗАН содержать один [1..1] элемент section</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='PROGRAMINFO']/section">
			<assert test="count(@nullFlavor)=0">У2-2.1: Элемент section не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(code)=1">У2-2.1.1: Элемент section ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(entry[observation/code/@code='11003'])>=0 and count(entry[observation/code/@code='11003'])&lt;=1">У3-3: Элемент section МОЖЕТ содержать не более одного [0..1] элемента entry</assert>
			<assert test="count(entry[observation/code/@code='8163'])=1">У3-4: Элемент section ОБЯЗАН содержать один [1..1] элемент entry</assert>
			<assert test="count(entry[observation/code/@code='9087'])>=1">У3-5: Элемент section ОБЯЗАН содержать не менее одного [1..*] элемента entry</assert>
			<assert test="count(entry[observation/code/@code='12647'])>=0 and count(entry[observation/code/@code='12647'])&lt;=1">У3-6: Элемент section МОЖЕТ содержать не более одного [0..1] элемента entry</assert>
			<assert test="count(entry[observation/code/@code='12648'])>=0 and count(entry[observation/code/@code='12648'])&lt;=1">У3-7: Элемент section МОЖЕТ содержать не более одного [0..1] элемента entry</assert>
			<assert test="count(entry[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1146'])>=1">У3-8: Элемент section ОБЯЗАН содержать не менее одного [1..*] элемента entry</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='PROGRAMINFO']/section/code">
			<assert test="count(@nullFlavor)=0">У2-2.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='PROGRAMINFO'">У2-2.1.1: Элемент code обязан содержать один атрибут @code со значением "PROGRAMINFO"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.197','1.2.643.5.1.13.2.1.1.1504.23','1.2.643.5.1.13.13.11.1379']">У2-2.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.197"</assert>
			<assert test="@codeSystemName!=''">У2-2.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У2-2.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У2-2.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='PROGRAMINFO']/section/entry[observation/code/@code='11003']">
			<assert test="count(@nullFlavor)=0">У3-3: Элемент entry не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(observation)=1">У3-3.1: Элемент entry ОБЯЗАН содержать один [1..1] элемент observation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='PROGRAMINFO']/section/entry[observation/code/@code='11003']/observation">
			<assert test="count(@nullFlavor)=0">У3-3.1: Элемент observation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='OBS'">У3-3.1: Элемент observation обязан содержать один атрибут @classCode со значением "OBS"</assert>
			<assert test="@moodCode='EVN'">У3-3.1: Элемент observation обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(code)=1">У3-3.1.1: Элемент observation ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(value)=1">У3-3.1.2: Элемент observation ОБЯЗАН содержать один [1..1] элемент value</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='PROGRAMINFO']/section/entry[observation/code/@code='11003']/observation/code">
			<assert test="count(@nullFlavor)=0">У3-3.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='11003'">У3-3.1.1: Элемент code обязан содержать один атрибут @code со значением "11003"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.166','1.2.643.5.1.13.2.1.1.1504.41','1.2.643.5.1.13.13.11.1380']">У3-3.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.166"</assert>
			<assert test="@codeSystemName!=''">У3-3.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У3-3.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-3.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='PROGRAMINFO']/section/entry[observation/code/@code='11003']/observation/value">
			<assert test="count(@nullFlavor)=0">У3-3.1.2: Элемент value не должен иметь атрибут @nullFlavor</assert>
			<assert test="@xsi:type='ST'">У3-3.1.2: Элемент value обязан содержать один атрибут @xsi:type со значением "ST"</assert>
			<assert test=".!=''">У3-3.1.2: Элемент value должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='PROGRAMINFO']/section/entry[observation/code/@code='8163']">
			<assert test="count(@nullFlavor)=0">У3-4: Элемент entry не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(observation)=1">У3-4.1: Элемент entry ОБЯЗАН содержать один [1..1] элемент observation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='PROGRAMINFO']/section/entry[observation/code/@code='8163']/observation">
			<assert test="count(@nullFlavor)=0">У3-4.1: Элемент observation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='OBS'">У3-4.1: Элемент observation обязан содержать один атрибут @classCode со значением "OBS"</assert>
			<assert test="@moodCode='EVN'">У3-4.1: Элемент observation обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(code)=1">У3-4.1.1: Элемент observation ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(value)=1">У3-4.1.2: Элемент observation ОБЯЗАН содержать один [1..1] элемент value</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='PROGRAMINFO']/section/entry[observation/code/@code='8163']/observation/code">
			<assert test="count(@nullFlavor)=0">У3-4.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='8163'">У3-4.1.1: Элемент code обязан содержать один атрибут @code со значением "8163"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.166','1.2.643.5.1.13.2.1.1.1504.41','1.2.643.5.1.13.13.11.1380']">У3-4.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.166"</assert>
			<assert test="@codeSystemName!=''">У3-4.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У3-4.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-4.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='PROGRAMINFO']/section/entry[observation/code/@code='8163']/observation/value">
			<assert test="count(@nullFlavor)=0">У3-4.1.2: Элемент value не должен иметь атрибут @nullFlavor</assert>
			<assert test="@xsi:type='ST'">У3-4.1.2: Элемент value обязан содержать один атрибут @xsi:type со значением "ST"</assert>
			<assert test=".!=''">У3-4.1.2: Элемент value должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='PROGRAMINFO']/section/entry[observation/code/@code='9087']">
			<assert test="count(@nullFlavor)=0">У3-5: Элемент entry не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(observation)=1">У3-5.1: Элемент entry ОБЯЗАН содержать один [1..1] элемент observation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='PROGRAMINFO']/section/entry[observation/code/@code='9087']/observation">
			<assert test="count(@nullFlavor)=0">У3-5.1: Элемент observation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='OBS'">У3-5.1: Элемент observation обязан содержать один атрибут @classCode со значением "OBS"</assert>
			<assert test="@moodCode='EVN'">У3-5.1: Элемент observation обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(id[substring(@root, string-length(@root) - 2)='.52'])=1">У3-5.1.1: Элемент observation ОБЯЗАН содержать один [1..1] элемент id (Элемент id обязан содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.52)</assert>
			<assert test="count(code)=1">У3-5.1.2: Элемент observation ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(effectiveTime)=1">У3-5.1.3: Элемент observation ОБЯЗАН содержать один [1..1] элемент effectiveTime</assert>
			<assert test="count(value)=1">У3-5.1.4: Элемент observation ОБЯЗАН содержать один [1..1] элемент value</assert>
			<assert test="count(entryRelationship[observation/code/@code='9088'])=1">У3-5.1.5: Элемент observation ОБЯЗАН содержать один [1..1] элемент entryRelationship</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='PROGRAMINFO']/section/entry[observation/code/@code='9087']/observation/id[substring(@root, string-length(@root) - 2)='.52']">
			<assert test="count(@nullFlavor)=0">У3-5.1.1: Элемент id не должен иметь атрибут @nullFlavor</assert>
			<assert test="@root!=''">У3-5.1.1: Элемент id обязан содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.52</assert>
			<assert test="matches(@root,'^[0-2](\.([1-9][0-9]*|0))+\.52$')">У3-5.1.1: Элемент id обязан содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.52</assert>
			<assert test="@extension!=''">У3-5.1.1: Элемент id обязан содержать один атрибут @extension с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='PROGRAMINFO']/section/entry[observation/code/@code='9087']/observation/code">
			<assert test="count(@nullFlavor)=0">У3-5.1.2: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='9087'">У3-5.1.2: Элемент code обязан содержать один атрибут @code со значением "9087"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.166','1.2.643.5.1.13.2.1.1.1504.41','1.2.643.5.1.13.13.11.1380']">У3-5.1.2: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.166"</assert>
			<assert test="@codeSystemName!=''">У3-5.1.2: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У3-5.1.2: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-5.1.2: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='PROGRAMINFO']/section/entry[observation/code/@code='9087']/observation/effectiveTime">
			<assert test="count(@nullFlavor)=0">У3-5.1.3: Элемент effectiveTime не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(low)=1">У3-5.1.3.1: Элемент effectiveTime ОБЯЗАН содержать один [1..1] элемент low</assert>
			<assert test="count(high)=1">У3-5.1.3.2: Элемент effectiveTime ДОЛЖЕН содержать один [1..1] элемент high</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='PROGRAMINFO']/section/entry[observation/code/@code='9087']/observation/effectiveTime/low">
			<assert test="count(@nullFlavor)=0">У3-5.1.3.1: Элемент low не должен иметь атрибут @nullFlavor</assert>
			<assert test="@value!=''">У3-5.1.3.1: Элемент low обязан содержать один атрибут @value с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='PROGRAMINFO']/section/entry[observation/code/@code='9087']/observation/effectiveTime/high[not(@nullFlavor)]">
			<assert test="@value!=''">У3-5.1.3.2: Элемент high должен содержать один атрибут @value с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='PROGRAMINFO']/section/entry[observation/code/@code='9087']/observation/effectiveTime/high[@nullFlavor]">
			<assert test="count(@value)=0">Атрибут @nullFlavor не должен быть представлен совместно с атрибутом @value</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='PROGRAMINFO']/section/entry[observation/code/@code='9087']/observation/value">
			<assert test="count(@nullFlavor)=0">У3-5.1.4: Элемент value не должен иметь атрибут @nullFlavor</assert>
			<assert test="@xsi:type='CD'">У3-5.1.4: Элемент value обязан содержать один атрибут @xsi:type со значением "CD"</assert>
			<assert test="@codeSystem='1.2.643.5.1.13.13.99.2.1145'">У3-5.1.4: Элемент value обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.1145"</assert>
			<assert test="@codeSystemName!=''">У3-5.1.4: Элемент value обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@code!=''">У3-5.1.4: Элемент value обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-5.1.4: Элемент value обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У3-5.1.4: Элемент value обязан содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='PROGRAMINFO']/section/entry[observation/code/@code='9087']/observation/entryRelationship[observation/code/@code='9088']">
			<assert test="count(@nullFlavor)=0">У3-5.1.5: Элемент entryRelationship не должен иметь атрибут @nullFlavor</assert>
			<assert test="@typeCode='COMP'">У3-5.1.5: Элемент entryRelationship обязан содержать один атрибут @typeCode со значением "COMP"</assert>
			<assert test="count(observation)=1">У3-5.1.5.1: Элемент entryRelationship ОБЯЗАН содержать один [1..1] элемент observation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='PROGRAMINFO']/section/entry[observation/code/@code='9087']/observation/entryRelationship[observation/code/@code='9088']/observation">
			<assert test="count(@nullFlavor)=0">У3-5.1.5.1: Элемент observation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='OBS'">У3-5.1.5.1: Элемент observation обязан содержать один атрибут @classCode со значением "OBS"</assert>
			<assert test="@moodCode='EVN'">У3-5.1.5.1: Элемент observation обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(code)=1">У3-5.1.5.1.1: Элемент observation ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(value)=1">У3-5.1.5.1.2: Элемент observation ОБЯЗАН содержать один [1..1] элемент value</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='PROGRAMINFO']/section/entry[observation/code/@code='9087']/observation/entryRelationship[observation/code/@code='9088']/observation/code">
			<assert test="count(@nullFlavor)=0">У3-5.1.5.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='9088'">У3-5.1.5.1.1: Элемент code обязан содержать один атрибут @code со значением "9088"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.166','1.2.643.5.1.13.2.1.1.1504.41','1.2.643.5.1.13.13.11.1380']">У3-5.1.5.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.166"</assert>
			<assert test="@codeSystemName!=''">У3-5.1.5.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У3-5.1.5.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-5.1.5.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='PROGRAMINFO']/section/entry[observation/code/@code='9087']/observation/entryRelationship[observation/code/@code='9088']/observation/value">
			<assert test="count(@nullFlavor)=0">У3-5.1.5.1.2: Элемент value не должен иметь атрибут @nullFlavor</assert>
			<assert test="@xsi:type='PQ'">У3-5.1.5.1.2: Элемент value обязан содержать один атрибут @xsi:type со значением "PQ"</assert>
			<assert test="@value!=''">У3-5.1.5.1.2: Элемент value обязан содержать один атрибут @value с не пустым значением</assert>
			<assert test="@unit=['d','wk','mo','a']">У3-5.1.5.1.2: Элемент value обязан содержать один атрибут @unit с не пустым значением; допустимые значения: "d","wk","mo","a"</assert>
			<assert test="count(translation[@codeSystem='1.2.643.5.1.13.13.11.1358'])=1">У3-5.1.5.1.2.1: Элемент value ОБЯЗАН содержать один [1..1] элемент translation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='PROGRAMINFO']/section/entry[observation/code/@code='9087']/observation/entryRelationship[observation/code/@code='9088']/observation/value/translation[@codeSystem='1.2.643.5.1.13.13.11.1358']">
			<assert test="count(@nullFlavor)=0">У3-5.1.5.1.2.1: Элемент translation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.11.1358','1.2.643.5.1.13.13.11.1031']">У3-5.1.5.1.2.1: Элемент translation обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.11.1358"</assert>
			<assert test="@codeSystemName!=''">У3-5.1.5.1.2.1: Элемент translation обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@value!=''">У3-5.1.5.1.2.1: Элемент translation обязан содержать один атрибут @value с не пустым значением</assert>
			<assert test="@code!=''">У3-5.1.5.1.2.1: Элемент translation обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-5.1.5.1.2.1: Элемент translation обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У3-5.1.5.1.2.1: Элемент translation обязан содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<!-- Альтернатива У3-5.1.5.1.2.1 -->
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='PROGRAMINFO']/section/entry[observation/code/@code='9087']/observation/entryRelationship[observation/code/@code='9088']/observation/value[@unit='d']/translation[@codeSystem='1.2.643.5.1.13.13.11.1358']">
			<assert test="@code='24'">У3-5.1.5.1.2.1: Элемент translation обязан содержать один атрибут @code со значением "24"</assert>
		</rule>
	</pattern>
	<!-- Альтернатива У3-5.1.5.1.2.1 -->
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='PROGRAMINFO']/section/entry[observation/code/@code='9087']/observation/entryRelationship[observation/code/@code='9088']/observation/value[@unit='wk']/translation[@codeSystem='1.2.643.5.1.13.13.11.1358']">
			<assert test="@code='520'">У3-5.1.5.1.2.1: Элемент translation обязан содержать один атрибут @code со значением "520"</assert>
		</rule>
	</pattern>
	<!-- Альтернатива У3-5.1.5.1.2.1 -->
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='PROGRAMINFO']/section/entry[observation/code/@code='9087']/observation/entryRelationship[observation/code/@code='9088']/observation/value[@unit='mo']/translation[@codeSystem='1.2.643.5.1.13.13.11.1358']">
			<assert test="@code='521'">У3-5.1.5.1.2.1: Элемент translation обязан содержать один атрибут @code со значением "521"</assert>
		</rule>
	</pattern>
	<!-- Альтернатива У3-5.1.5.1.2.1 -->
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='PROGRAMINFO']/section/entry[observation/code/@code='9087']/observation/entryRelationship[observation/code/@code='9088']/observation/value[@unit='a']/translation[@codeSystem='1.2.643.5.1.13.13.11.1358']">
			<assert test="@code='522'">У3-5.1.5.1.2.1: Элемент translation обязан содержать один атрибут @code со значением "522"</assert>
		</rule>
	</pattern>	
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='PROGRAMINFO']/section/entry[observation/code/@code='12647']">
			<assert test="count(@nullFlavor)=0">У3-6: Элемент entry не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(observation)=1">У3-6.1: Элемент entry ОБЯЗАН содержать один [1..1] элемент observation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='PROGRAMINFO']/section/entry[observation/code/@code='12647']/observation">
			<assert test="count(@nullFlavor)=0">У3-6.1: Элемент observation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='OBS'">У3-6.1: Элемент observation обязан содержать один атрибут @classCode со значением "OBS"</assert>
			<assert test="@moodCode='EVN'">У3-6.1: Элемент observation обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(code)=1">У3-6.1.1: Элемент observation ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(effectiveTime)=1">У3-6.1.2: Элемент observation ОБЯЗАН содержать один [1..1] элемент effectiveTime</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='PROGRAMINFO']/section/entry[observation/code/@code='12647']/observation/code">
			<assert test="count(@nullFlavor)=0">У3-6.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='12647'">У3-6.1.1: Элемент code обязан содержать один атрибут @code со значением "12647"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.166','1.2.643.5.1.13.2.1.1.1504.41','1.2.643.5.1.13.13.11.1380']">У3-6.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.166"</assert>
			<assert test="@codeSystemName!=''">У3-6.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У3-6.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-6.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='PROGRAMINFO']/section/entry[observation/code/@code='12647']/observation/effectiveTime">
			<assert test="count(@nullFlavor)=0">У3-6.1.2: Элемент effectiveTime не должен иметь атрибут @nullFlavor</assert>
			<assert test="@value!=''">У3-6.1.2: Элемент effectiveTime обязан содержать один атрибут @value с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='PROGRAMINFO']/section/entry[observation/code/@code='12648']">
			<assert test="count(@nullFlavor)=0">У3-7: Элемент entry не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(observation)=1">У3-7.1: Элемент entry ОБЯЗАН содержать один [1..1] элемент observation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='PROGRAMINFO']/section/entry[observation/code/@code='12648']/observation">
			<assert test="count(@nullFlavor)=0">У3-7.1: Элемент observation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='OBS'">У3-7.1: Элемент observation обязан содержать один атрибут @classCode со значением "OBS"</assert>
			<assert test="@moodCode='EVN'">У3-7.1: Элемент observation обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(code)=1">У3-7.1.1: Элемент observation ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(value)=1">У3-7.1.2: Элемент observation ОБЯЗАН содержать один [1..1] элемент value</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='PROGRAMINFO']/section/entry[observation/code/@code='12648']/observation/code">
			<assert test="count(@nullFlavor)=0">У3-7.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='12648'">У3-7.1.1: Элемент code обязан содержать один атрибут @code со значением "12648"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.166','1.2.643.5.1.13.2.1.1.1504.41','1.2.643.5.1.13.13.11.1380']">У3-7.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.166"</assert>
			<assert test="@codeSystemName!=''">У3-7.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У3-7.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-7.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='PROGRAMINFO']/section/entry[observation/code/@code='12648']/observation/value">
			<assert test="count(@nullFlavor)=0">У3-7.1.2: Элемент value не должен иметь атрибут @nullFlavor</assert>
			<assert test="@xsi:type='ST'">У3-7.1.2: Элемент value обязан содержать один атрибут @xsi:type со значением "ST"</assert>
			<assert test=".!=''">У3-7.1.2: Элемент value должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='PROGRAMINFO']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1146']">
			<assert test="count(@nullFlavor)=0">У3-8: Элемент entry не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(observation)=1">У3-8.1: Элемент entry ОБЯЗАН содержать один [1..1] элемент observation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='PROGRAMINFO']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1146']/observation">
			<assert test="count(@nullFlavor)=0">У3-8.1: Элемент observation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='OBS'">У3-8.1: Элемент observation обязан содержать один атрибут @classCode со значением "OBS"</assert>
			<assert test="@moodCode='EVN'">У3-8.1: Элемент observation обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(code)=1">У3-8.1.1: Элемент observation ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(text)>=0 and count(text)&lt;=1">У3-8.1.2: Элемент observation МОЖЕТ содержать не более одного [0..1] элемента text</assert>
			<assert test="count(value)=1">У3-8.1.3: Элемент observation ОБЯЗАН содержать один [1..1] элемент value</assert>
			<assert test="count(entryRelationship[observation/code/@code='9093'])>=0 and count(entryRelationship[observation/code/@code='9093'])&lt;=1">У3-8.1.4: Элемент observation МОЖЕТ содержать не более одного [0..1] элемента entryRelationship</assert>
			<assert test="count(entryRelationship[observation/code/@code='9094'])>=0 and count(entryRelationship[observation/code/@code='9094'])&lt;=1">У3-8.1.5: Элемент observation МОЖЕТ содержать не более одного [0..1] элемента entryRelationship</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='PROGRAMINFO']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1146']/observation/code">
			<assert test="count(@nullFlavor)=0">У3-8.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@codeSystem='1.2.643.5.1.13.13.99.2.1146'">У3-8.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.1146"</assert>
			<assert test="@codeSystemName!=''">У3-8.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@code!=''">У3-8.1.1: Элемент code обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-8.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У3-8.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='PROGRAMINFO']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1146']/observation/text">
			<assert test="count(@nullFlavor)=0">У3-8.1.2: Элемент text не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У3-8.1.2: Элемент text должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='PROGRAMINFO']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1146']/observation/value">
			<assert test="count(@nullFlavor)=0">У3-8.1.3: Элемент value не должен иметь атрибут @nullFlavor</assert>
			<assert test="@xsi:type='IVL_PQ'">У3-8.1.3: Элемент value обязан содержать один атрибут @xsi:type со значением "IVL_PQ"</assert>
			<assert test="count(low)>=0 and count(low)&lt;=1">У3-8.1.3.1: Элемент value МОЖЕТ содержать не более одного [0..1] элемента low</assert>
			<assert test="count(high)>=0 and count(high)&lt;=1">У3-8.1.3.2: Элемент value МОЖЕТ содержать не более одного [0..1] элемента high</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='PROGRAMINFO']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1146']/observation/value/low">
			<assert test="count(@nullFlavor)=0">У3-8.1.3.1: Элемент low не должен иметь атрибут @nullFlavor</assert>
			<assert test="@value!=''">У3-8.1.3.1: Элемент low обязан содержать один атрибут @value с не пустым значением</assert>
			<assert test="@unit!=''">У3-8.1.3.1: Элемент low обязан содержать один атрибут @unit с не пустым значением</assert>
			<!-- Альтернатива У3-8.1.3.1 -->
			<assert test="@inclusive=['true','false']">У3-8.1.3.1: Элемент low обязан содержать один атрибут @inclusive с не пустым значением; допустимые значения: "true","false"</assert>
			<assert test="count(translation[@codeSystem='1.2.643.5.1.13.13.11.1358'])=1">У3-8.1.3.1.1: Элемент low ОБЯЗАН содержать один [1..1] элемент translation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='PROGRAMINFO']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1146']/observation/value/low/translation[@codeSystem='1.2.643.5.1.13.13.11.1358']">
			<assert test="count(@nullFlavor)=0">У3-8.1.3.1.1: Элемент translation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.11.1358','1.2.643.5.1.13.13.11.1031']">У3-8.1.3.1.1: Элемент translation обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.11.1358"</assert>
			<assert test="@codeSystemName!=''">У3-8.1.3.1.1: Элемент translation обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@value!=''">У3-8.1.3.1.1: Элемент translation обязан содержать один атрибут @value с не пустым значением</assert>
			<assert test="@code!=''">У3-8.1.3.1.1: Элемент translation обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@displayName!=''">У3-8.1.3.1.1: Элемент translation обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-8.1.3.1.1: Элемент translation обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='PROGRAMINFO']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1146']/observation/value/high">
			<assert test="count(@nullFlavor)=0">У3-8.1.3.2: Элемент high не должен иметь атрибут @nullFlavor</assert>
			<assert test="@value!=''">У3-8.1.3.2: Элемент high обязан содержать один атрибут @value с не пустым значением</assert>
			<assert test="@unit!=''">У3-8.1.3.2: Элемент high обязан содержать один атрибут @unit с не пустым значением</assert>
			<!-- Альтернатива У3-8.1.3.2 -->
			<assert test="@inclusive=['true','false']">У3-8.1.3.2: Элемент high обязан содержать один атрибут @inclusive с не пустым значением; допустимые значения: "true","false"</assert>
			<assert test="count(translation[@codeSystem='1.2.643.5.1.13.13.11.1358'])=1">У3-8.1.3.2.1: Элемент high ОБЯЗАН содержать один [1..1] элемент translation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='PROGRAMINFO']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1146']/observation/value/high/translation[@codeSystem='1.2.643.5.1.13.13.11.1358']">
			<assert test="count(@nullFlavor)=0">У3-8.1.3.2.1: Элемент translation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.11.1358','1.2.643.5.1.13.13.11.1031']">У3-8.1.3.2.1: Элемент translation обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.11.1358"</assert>
			<assert test="@codeSystemName!=''">У3-8.1.3.2.1: Элемент translation обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@value!=''">У3-8.1.3.2.1: Элемент translation обязан содержать один атрибут @value с не пустым значением</assert>
			<assert test="@code!=''">У3-8.1.3.2.1: Элемент translation обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@displayName!=''">У3-8.1.3.2.1: Элемент translation обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-8.1.3.2.1: Элемент translation обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='PROGRAMINFO']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1146']/observation/entryRelationship[observation/code/@code='9093']">
			<assert test="count(@nullFlavor)=0">У3-8.1.4: Элемент entryRelationship не должен иметь атрибут @nullFlavor</assert>
			<assert test="@typeCode='COMP'">У3-8.1.4: Элемент entryRelationship обязан содержать один атрибут @typeCode со значением "COMP"</assert>
			<assert test="count(observation)=1">У3-8.1.4.1: Элемент entryRelationship ОБЯЗАН содержать один [1..1] элемент observation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='PROGRAMINFO']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1146']/observation/entryRelationship[observation/code/@code='9093']/observation">
			<assert test="count(@nullFlavor)=0">У3-8.1.4.1: Элемент observation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='OBS'">У3-8.1.4.1: Элемент observation обязан содержать один атрибут @classCode со значением "OBS"</assert>
			<assert test="@moodCode='EVN'">У3-8.1.4.1: Элемент observation обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(code)=1">У3-8.1.4.1.1: Элемент observation ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(value)=1">У3-8.1.4.1.2: Элемент observation ОБЯЗАН содержать один [1..1] элемент value</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='PROGRAMINFO']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1146']/observation/entryRelationship[observation/code/@code='9093']/observation/code">
			<assert test="count(@nullFlavor)=0">У3-8.1.4.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='9093'">У3-8.1.4.1.1: Элемент code обязан содержать один атрибут @code со значением "9093"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.166','1.2.643.5.1.13.2.1.1.1504.41','1.2.643.5.1.13.13.11.1380']">У3-8.1.4.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.166"</assert>
			<assert test="@codeSystemName!=''">У3-8.1.4.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У3-8.1.4.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-8.1.4.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='PROGRAMINFO']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1146']/observation/entryRelationship[observation/code/@code='9093']/observation/value">
			<assert test="count(@nullFlavor)=0">У3-8.1.4.1.2: Элемент value не должен иметь атрибут @nullFlavor</assert>
			<assert test="@xsi:type='ST'">У3-8.1.4.1.2: Элемент value обязан содержать один атрибут @xsi:type со значением "ST"</assert>
			<assert test=".!=''">У3-8.1.4.1.2: Элемент value должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='PROGRAMINFO']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1146']/observation/entryRelationship[observation/code/@code='9094']">
			<assert test="count(@nullFlavor)=0">У3-8.1.5: Элемент entryRelationship не должен иметь атрибут @nullFlavor</assert>
			<assert test="@typeCode='COMP'">У3-8.1.5: Элемент entryRelationship обязан содержать один атрибут @typeCode со значением "COMP"</assert>
			<assert test="count(observation)=1">У3-8.1.5.1: Элемент entryRelationship ОБЯЗАН содержать один [1..1] элемент observation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='PROGRAMINFO']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1146']/observation/entryRelationship[observation/code/@code='9094']/observation">
			<assert test="count(@nullFlavor)=0">У3-8.1.5.1: Элемент observation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='OBS'">У3-8.1.5.1: Элемент observation обязан содержать один атрибут @classCode со значением "OBS"</assert>
			<assert test="@moodCode='EVN'">У3-8.1.5.1: Элемент observation обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(code)=1">У3-8.1.5.1.1: Элемент observation ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(value)=1">У3-8.1.5.1.2: Элемент observation ОБЯЗАН содержать один [1..1] элемент value</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='PROGRAMINFO']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1146']/observation/entryRelationship[observation/code/@code='9094']/observation/code">
			<assert test="count(@nullFlavor)=0">У3-8.1.5.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='9094'">У3-8.1.5.1.1: Элемент code обязан содержать один атрибут @code со значением "9094"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.166','1.2.643.5.1.13.2.1.1.1504.41','1.2.643.5.1.13.13.11.1380']">У3-8.1.5.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.166"</assert>
			<assert test="@codeSystemName!=''">У3-8.1.5.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У3-8.1.5.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-8.1.5.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='PROGRAMINFO']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1146']/observation/entryRelationship[observation/code/@code='9094']/observation/value">
			<assert test="count(@nullFlavor)=0">У3-8.1.5.1.2: Элемент value не должен иметь атрибут @nullFlavor</assert>
			<assert test="@xsi:type='ST'">У3-8.1.5.1.2: Элемент value обязан содержать один атрибут @xsi:type со значением "ST"</assert>
			<assert test=".!=''">У3-8.1.5.1.2: Элемент value должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']">
			<assert test="count(@nullFlavor)=0">У2-3: Элемент component не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(section)=1">У2-3.1: Элемент component ОБЯЗАН содержать один [1..1] элемент section</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section">
			<assert test="count(@nullFlavor)=0">У2-3.1: Элемент section не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(code)=1">У2-3.1.1: Элемент section ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(entry[observation/code/@code='12649'])>=0 and count(entry[observation/code/@code='12649'])&lt;=1">У3-9: Элемент section МОЖЕТ содержать не более одного [0..1] элемента entry</assert>
			<assert test="count(entry[observation/code/@code='9095'])>=1">У3-10: Элемент section ОБЯЗАН содержать не менее одного [1..*] элемента entry</assert>
			<assert test="count(entry[observation/entryRelationship/observationMedia])>=0">У3-11: Элемент section МОЖЕТ содержать произвольное количество [0..*] элементов entry</assert>
			<assert test="count(entry[observation/code/@code='12664'])>=0">У3-12: Элемент section МОЖЕТ содержать произвольное количество [0..*] элементов entry</assert>
			<assert test="count(entry[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1149'])>=0">У3-13: Элемент section МОЖЕТ содержать произвольное количество [0..*] элементов entry</assert>
			<assert test="count(entry[observation/code/@code='12670'])>=0 and count(entry[observation/code/@code='12670'])&lt;=1">У3-14: Элемент section МОЖЕТ содержать не более одного [0..1] элемента entry</assert>
			<assert test="count(entry[observation/code/@code='12669'])>=0">У3-15: Элемент section МОЖЕТ содержать произвольное количество [0..*] элементов entry</assert>
			<assert test="count(entry[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1148'])>=0">У3-16: Элемент section МОЖЕТ содержать произвольное количество [0..*] элементов entry</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/code">
			<assert test="count(@nullFlavor)=0">У2-3.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='RESDIST'">У2-3.1.1: Элемент code обязан содержать один атрибут @code со значением "RESDIST"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.197','1.2.643.5.1.13.2.1.1.1504.23','1.2.643.5.1.13.13.11.1379']">У2-3.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.197"</assert>
			<assert test="@codeSystemName!=''">У2-3.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У2-3.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У2-3.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='12649']">
			<assert test="count(@nullFlavor)=0">У3-9: Элемент entry не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(observation)=1">У3-9.1: Элемент entry ОБЯЗАН содержать один [1..1] элемент observation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='12649']/observation">
			<assert test="count(@nullFlavor)=0">У3-9.1: Элемент observation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='OBS'">У3-9.1: Элемент observation обязан содержать один атрибут @classCode со значением "OBS"</assert>
			<assert test="@moodCode='EVN'">У3-9.1: Элемент observation обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(code)=1">У3-9.1.1: Элемент observation ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(effectiveTime)=1">У3-9.1.2: Элемент observation ОБЯЗАН содержать один [1..1] элемент effectiveTime</assert>
			<assert test="count(value)=1">У3-9.1.3: Элемент observation ОБЯЗАН содержать один [1..1] элемент value</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='12649']/observation/code">
			<assert test="count(@nullFlavor)=0">У3-9.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='12649'">У3-9.1.1: Элемент code обязан содержать один атрибут @code со значением "12649"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.166','1.2.643.5.1.13.2.1.1.1504.41','1.2.643.5.1.13.13.11.1380']">У3-9.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.166"</assert>
			<assert test="@codeSystemName!=''">У3-9.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У3-9.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-9.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='12649']/observation/effectiveTime">
			<assert test="count(@nullFlavor)=0">У3-9.1.2: Элемент effectiveTime не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(low)=1">У3-9.1.2.1: Элемент effectiveTime ОБЯЗАН содержать один [1..1] элемент low</assert>
			<assert test="count(high)=1">У3-9.1.2.2: Элемент effectiveTime ОБЯЗАН содержать один [1..1] элемент high</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='12649']/observation/effectiveTime/low">
			<assert test="count(@nullFlavor)=0">У3-9.1.2.1: Элемент low не должен иметь атрибут @nullFlavor</assert>
			<assert test="@value!=''">У3-9.1.2.1: Элемент low обязан содержать один атрибут @value с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='12649']/observation/effectiveTime/high">
			<assert test="count(@nullFlavor)=0">У3-9.1.2.2: Элемент high не должен иметь атрибут @nullFlavor</assert>
			<assert test="@value!=''">У3-9.1.2.2: Элемент high обязан содержать один атрибут @value с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='12649']/observation/value">
			<assert test="count(@nullFlavor)=0">У3-9.1.3: Элемент value не должен иметь атрибут @nullFlavor</assert>
			<assert test="@xsi:type='PQ'">У3-9.1.3: Элемент value обязан содержать один атрибут @xsi:type со значением "PQ"</assert>
			<assert test="@value!=''">У3-9.1.3: Элемент value обязан содержать один атрибут @value с не пустым значением</assert>
			<assert test="@unit=['d','wk','mo','a']">У3-9.1.3: Элемент value обязан содержать один атрибут @unit с не пустым значением; допустимые значения: "d","wk","mo","a"</assert>
			<assert test="count(translation[@codeSystem='1.2.643.5.1.13.13.11.1358'])=1">У3-9.1.3.1: Элемент value ОБЯЗАН содержать один [1..1] элемент translation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='12649']/observation/value/translation[@codeSystem='1.2.643.5.1.13.13.11.1358']">
			<assert test="count(@nullFlavor)=0">У3-9.1.3.1: Элемент translation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.11.1358','1.2.643.5.1.13.13.11.1031']">У3-9.1.3.1: Элемент translation обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.11.1358"</assert>
			<assert test="@codeSystemName!=''">У3-9.1.3.1: Элемент translation обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@value!=''">У3-9.1.3.1: Элемент translation обязан содержать один атрибут @value с не пустым значением</assert>
			<assert test="@code!=''">У3-9.1.3.1: Элемент translation обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-9.1.3.1: Элемент translation обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У3-9.1.3.1: Элемент translation обязан содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<!-- Альтернатива У3-9.1.3.1 -->
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='12649']/observation/value[@unit='d']/translation[@codeSystem='1.2.643.5.1.13.13.11.1358']">
			<assert test="@code='24'">У3-9.1.3.1: Элемент translation обязан содержать один атрибут @code со значением "24"</assert>
		</rule>
	</pattern>
	<!-- Альтернатива У3-9.1.3.1 -->
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='12649']/observation/value[@unit='wk']/translation[@codeSystem='1.2.643.5.1.13.13.11.1358']">
			<assert test="@code='520'">У3-9.1.3.1: Элемент translation обязан содержать один атрибут @code со значением "520"</assert>
		</rule>
	</pattern>
	<!-- Альтернатива У3-9.1.3.1 -->
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='12649']/observation/value[@unit='mo']/translation[@codeSystem='1.2.643.5.1.13.13.11.1358']">
			<assert test="@code='521'">У3-9.1.3.1: Элемент translation обязан содержать один атрибут @code со значением "521"</assert>
		</rule>
	</pattern>
	<!-- Альтернатива У3-9.1.3.1 -->
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='12649']/observation/value[@unit='a']/translation[@codeSystem='1.2.643.5.1.13.13.11.1358']">
			<assert test="@code='522'">У3-9.1.3.1: Элемент translation обязан содержать один атрибут @code со значением "522"</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='9095']">
			<assert test="count(@nullFlavor)=0">У3-10: Элемент entry не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(observation)=1">У3-10.1: Элемент entry ОБЯЗАН содержать один [1..1] элемент observation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='9095']/observation">
			<assert test="count(@nullFlavor)=0">У3-10.1: Элемент observation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='OBS'">У3-10.1: Элемент observation обязан содержать один атрибут @classCode со значением "OBS"</assert>
			<assert test="@moodCode='EVN'">У3-10.1: Элемент observation обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(code)=1">У3-10.1.1: Элемент observation ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(text)>=0 and count(text)&lt;=1">У3-10.1.2: Элемент observation МОЖЕТ содержать не более одного [0..1] элемента text</assert>
			<assert test="count(effectiveTime)=1">У3-10.1.3: Элемент observation ОБЯЗАН содержать один [1..1] элемент effectiveTime</assert>
			<assert test="count(entryRelationship[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1147'])>=1">У3-10.1.4: Элемент observation ОБЯЗАН содержать не менее одного [1..*] элемента entryRelationship</assert>
			<assert test="count(entryRelationship[observation/code/@code='12657'])>=0 and count(entryRelationship[observation/code/@code='12657'])&lt;=1">У3-10.1.5: Элемент observation МОЖЕТ содержать не более одного [0..1] элемента entryRelationship</assert>
			<assert test="count(entryRelationship[act/code/@code='PROGRAMINFO'])>=0 and count(entryRelationship[act/code/@code='PROGRAMINFO'])&lt;=1">У3-10.1.6: Элемент observation МОЖЕТ содержать не более одного [0..1] элемента entryRelationship</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='9095']/observation/code">
			<assert test="count(@nullFlavor)=0">У3-10.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='9095'">У3-10.1.1: Элемент code обязан содержать один атрибут @code со значением "9095"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.166','1.2.643.5.1.13.2.1.1.1504.41','1.2.643.5.1.13.13.11.1380']">У3-10.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.166"</assert>
			<assert test="@codeSystemName!=''">У3-10.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У3-10.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-10.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='9095']/observation/text">
			<assert test="count(@nullFlavor)=0">У3-10.1.2: Элемент text не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У3-10.1.2: Элемент text должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='9095']/observation/effectiveTime">
			<assert test="count(@nullFlavor)=0">У3-10.1.3: Элемент effectiveTime не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(low)=1">У3-10.1.3.1: Элемент effectiveTime ОБЯЗАН содержать один [1..1] элемент low</assert>
			<assert test="count(high)=1">У3-10.1.3.2: Элемент effectiveTime ОБЯЗАН содержать один [1..1] элемент high</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='9095']/observation/effectiveTime/low">
			<assert test="count(@nullFlavor)=0">У3-10.1.3.1: Элемент low не должен иметь атрибут @nullFlavor</assert>
			<assert test="@value!=''">У3-10.1.3.1: Элемент low обязан содержать один атрибут @value с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='9095']/observation/effectiveTime/high">
			<assert test="count(@nullFlavor)=0">У3-10.1.3.2: Элемент high не должен иметь атрибут @nullFlavor</assert>
			<assert test="@value!=''">У3-10.1.3.2: Элемент high обязан содержать один атрибут @value с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='9095']/observation/entryRelationship[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1147']">
			<assert test="count(@nullFlavor)=0">У3-10.1.4: Элемент entryRelationship не должен иметь атрибут @nullFlavor</assert>
			<assert test="@typeCode='COMP'">У3-10.1.4: Элемент entryRelationship обязан содержать один атрибут @typeCode со значением "COMP"</assert>
			<assert test="count(observation)=1">У3-10.1.4.1: Элемент entryRelationship ОБЯЗАН содержать один [1..1] элемент observation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='9095']/observation/entryRelationship[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1147']/observation">
			<assert test="count(@nullFlavor)=0">У3-10.1.4.1: Элемент observation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='OBS'">У3-10.1.4.1: Элемент observation обязан содержать один атрибут @classCode со значением "OBS"</assert>
			<assert test="@moodCode='EVN'">У3-10.1.4.1: Элемент observation обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(id[substring(@root, string-length(@root) - 2)='.52'])>=0 and count(id[substring(@root, string-length(@root) - 2)='.52'])&lt;=1">У3-10.1.4.1.1: Элемент observation МОЖЕТ содержать не более одного [0..1] элемента id (Элемент id обязан содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.52)</assert>
			<assert test="count(code)=1">У3-10.1.4.1.2: Элемент observation ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(value)>=0 and count(value)&lt;=1">У3-10.1.4.1.3: Элемент observation МОЖЕТ содержать не более одного [0..1] элемента value</assert>
			<assert test="count(entryRelationship[observation/code/@code='12651'])>=0 and count(entryRelationship[observation/code/@code='12651'])&lt;=1">У3-10.1.4.1.4: Элемент observation МОЖЕТ содержать не более одного [0..1] элемента entryRelationship</assert>
			<assert test="count(entryRelationship[observation/code/@code='12652'])>=0 and count(entryRelationship[observation/code/@code='12652'])&lt;=1">У3-10.1.4.1.5: Элемент observation МОЖЕТ содержать не более одного [0..1] элемента entryRelationship</assert>
			<assert test="count(entryRelationship[observation/code/@code='12655'])>=0 and count(entryRelationship[observation/code/@code='12655'])&lt;=1">У3-10.1.4.1.6: Элемент observation МОЖЕТ содержать не более одного [0..1] элемента entryRelationship</assert>
			<assert test="count(entryRelationship[observation/code/@code='12653'])>=0 and count(entryRelationship[observation/code/@code='12653'])&lt;=1">У3-10.1.4.1.7: Элемент observation МОЖЕТ содержать не более одного [0..1] элемента entryRelationship</assert>
			<assert test="count(entryRelationship[observation/code/@code='12654'])>=0 and count(entryRelationship[observation/code/@code='12654'])&lt;=1">У3-10.1.4.1.8: Элемент observation МОЖЕТ содержать не более одного [0..1] элемента entryRelationship</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='9095']/observation/entryRelationship[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1147']/observation/id[substring(@root, string-length(@root) - 2)='.52']">
			<assert test="count(@nullFlavor)=0">У3-10.1.4.1.1: Элемент id не должен иметь атрибут @nullFlavor</assert>
			<assert test="@root!=''">У3-10.1.4.1.1: Элемент id обязан содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.52</assert>
			<assert test="matches(@root,'^[0-2](\.([1-9][0-9]*|0))+\.52$')">У3-10.1.4.1.1: Элемент id обязан содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.52</assert>
			<assert test="@extension!=''">У3-10.1.4.1.1: Элемент id обязан содержать один атрибут @extension с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='9095']/observation/entryRelationship[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1147']/observation/code">
			<assert test="count(@nullFlavor)=0">У3-10.1.4.1.2: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@codeSystem='1.2.643.5.1.13.13.99.2.1147'">У3-10.1.4.1.2: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.1147"</assert>
			<assert test="@codeSystemName!=''">У3-10.1.4.1.2: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@code!=''">У3-10.1.4.1.2: Элемент code обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-10.1.4.1.2: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У3-10.1.4.1.2: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='9095']/observation/entryRelationship[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1147']/observation/value">
			<assert test="count(@nullFlavor)=0">У3-10.1.4.1.3: Элемент value не должен иметь атрибут @nullFlavor</assert>
			<assert test="@xsi:type='PQ'">У3-10.1.4.1.3: Элемент value обязан содержать один атрибут @xsi:type со значением "PQ"</assert>
			<assert test="@value!=''">У3-10.1.4.1.3: Элемент value обязан содержать один атрибут @value с не пустым значением</assert>
			<assert test="@unit!=''">У3-10.1.4.1.3: Элемент value обязан содержать один атрибут @unit с не пустым значением</assert>
			<assert test="count(translation[@codeSystem='1.2.643.5.1.13.13.11.1358'])>=0 and count(translation[@codeSystem='1.2.643.5.1.13.13.11.1358'])&lt;=1">У3-10.1.4.1.3.1: Элемент value МОЖЕТ содержать не более одного [0..1] элемента translation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='9095']/observation/entryRelationship[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1147']/observation/value/translation[@codeSystem='1.2.643.5.1.13.13.11.1358']">
			<assert test="count(@nullFlavor)=0">У3-10.1.4.1.3.1: Элемент translation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.11.1358','1.2.643.5.1.13.13.11.1031']">У3-10.1.4.1.3.1: Элемент translation обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.11.1358"</assert>
			<assert test="@codeSystemName!=''">У3-10.1.4.1.3.1: Элемент translation обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@value!=''">У3-10.1.4.1.3.1: Элемент translation обязан содержать один атрибут @value с не пустым значением</assert>
			<assert test="@code!=''">У3-10.1.4.1.3.1: Элемент translation обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-10.1.4.1.3.1: Элемент translation обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У3-10.1.4.1.3.1: Элемент translation обязан содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='9095']/observation/entryRelationship[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1147']/observation/entryRelationship[observation/code/@code='12651']">
			<assert test="count(@nullFlavor)=0">У3-10.1.4.1.4: Элемент entryRelationship не должен иметь атрибут @nullFlavor</assert>
			<assert test="@typeCode='COMP'">У3-10.1.4.1.4: Элемент entryRelationship обязан содержать один атрибут @typeCode со значением "COMP"</assert>
			<assert test="count(observation)=1">У3-10.1.4.1.4.1: Элемент entryRelationship ОБЯЗАН содержать один [1..1] элемент observation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='9095']/observation/entryRelationship[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1147']/observation/entryRelationship[observation/code/@code='12651']/observation">
			<assert test="count(@nullFlavor)=0">У3-10.1.4.1.4.1: Элемент observation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='OBS'">У3-10.1.4.1.4.1: Элемент observation обязан содержать один атрибут @classCode со значением "OBS"</assert>
			<assert test="@moodCode='EVN'">У3-10.1.4.1.4.1: Элемент observation обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(code)=1">У3-10.1.4.1.4.1.1: Элемент observation ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(value)>=0 and count(value)&lt;=1">У3-10.1.4.1.4.1.2: Элемент observation МОЖЕТ содержать не более одного [0..1] элемента value</assert>
			<assert test="count(entryRelationship[act/code/@code='VITALPARAM'])>=0 and count(entryRelationship[act/code/@code='VITALPARAM'])&lt;=1">У3-10.1.4.1.4.1.3: Элемент observation МОЖЕТ содержать не более одного [0..1] элемента entryRelationship</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='9095']/observation/entryRelationship[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1147']/observation/entryRelationship[observation/code/@code='12651']/observation/code">
			<assert test="count(@nullFlavor)=0">У3-10.1.4.1.4.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='12651'">У3-10.1.4.1.4.1.1: Элемент code обязан содержать один атрибут @code со значением "12651"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.166','1.2.643.5.1.13.2.1.1.1504.41','1.2.643.5.1.13.13.11.1380']">У3-10.1.4.1.4.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.166"</assert>
			<assert test="@codeSystemName!=''">У3-10.1.4.1.4.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У3-10.1.4.1.4.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-10.1.4.1.4.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='9095']/observation/entryRelationship[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1147']/observation/entryRelationship[observation/code/@code='12651']/observation/value">
			<assert test="count(@nullFlavor)=0">У3-10.1.4.1.4.1.2: Элемент value не должен иметь атрибут @nullFlavor</assert>
			<assert test="@xsi:type='PQ'">У3-10.1.4.1.4.1.2: Элемент value обязан содержать один атрибут @xsi:type со значением "PQ"</assert>
			<assert test="@value!=''">У3-10.1.4.1.4.1.2: Элемент value обязан содержать один атрибут @value с не пустым значением</assert>
			<assert test="@unit!=''">У3-10.1.4.1.4.1.2: Элемент value обязан содержать один атрибут @unit с не пустым значением</assert>
			<assert test="count(translation[@codeSystem='1.2.643.5.1.13.13.11.1358'])=1">У3-10.1.4.1.4.1.2.1: Элемент value ОБЯЗАН содержать один [1..1] элемент translation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='9095']/observation/entryRelationship[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1147']/observation/entryRelationship[observation/code/@code='12651']/observation/value/translation[@codeSystem='1.2.643.5.1.13.13.11.1358']">
			<assert test="count(@nullFlavor)=0">У3-10.1.4.1.4.1.2.1: Элемент translation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.11.1358','1.2.643.5.1.13.13.11.1031']">У3-10.1.4.1.4.1.2.1: Элемент translation обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.11.1358"</assert>
			<assert test="@codeSystemName!=''">У3-10.1.4.1.4.1.2.1: Элемент translation обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@value!=''">У3-10.1.4.1.4.1.2.1: Элемент translation обязан содержать один атрибут @value с не пустым значением</assert>
			<assert test="@code!=''">У3-10.1.4.1.4.1.2.1: Элемент translation обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-10.1.4.1.4.1.2.1: Элемент translation обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У3-10.1.4.1.4.1.2.1: Элемент translation обязан содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='9095']/observation/entryRelationship[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1147']/observation/entryRelationship[observation/code/@code='12651']/observation/entryRelationship[act/code/@code='VITALPARAM']">
			<assert test="count(@nullFlavor)=0">У3-10.1.4.1.4.1.3: Элемент entryRelationship не должен иметь атрибут @nullFlavor</assert>
			<assert test="@typeCode='REFR'">У3-10.1.4.1.4.1.3: Элемент entryRelationship обязан содержать один атрибут @typeCode со значением "REFR"</assert>
			<assert test="@inversionInd='false'">У3-10.1.4.1.4.1.3: Элемент entryRelationship обязан содержать один атрибут @inversionInd со значением "false"</assert>
			<assert test="count(act[code/@code='VITALPARAM'])=1">У3-10.1.4.1.4.1.3.1: Элемент entryRelationship ОБЯЗАН содержать один [1..1] элемент act</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='9095']/observation/entryRelationship[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1147']/observation/entryRelationship[observation/code/@code='12651']/observation/entryRelationship[act/code/@code='VITALPARAM']/act[code/@code='VITALPARAM']">
			<assert test="count(@nullFlavor)=0">У3-10.1.4.1.4.1.3.1: Элемент act не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='ACT'">У3-10.1.4.1.4.1.3.1: Элемент act обязан содержать один атрибут @classCode со значением "ACT"</assert>
			<assert test="@moodCode='EVN'">У3-10.1.4.1.4.1.3.1: Элемент act обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(id[substring(@root, string-length(@root) - 2)='.52'])=1">У3-10.1.4.1.4.1.3.1.1: Элемент act ОБЯЗАН содержать один [1..1] элемент id (Элемент id обязан содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.52)</assert>
			<assert test="count(code)=1">У3-10.1.4.1.4.1.3.1.2: Элемент act ОБЯЗАН содержать один [1..1] элемент code</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='9095']/observation/entryRelationship[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1147']/observation/entryRelationship[observation/code/@code='12651']/observation/entryRelationship[act/code/@code='VITALPARAM']/act[code/@code='VITALPARAM']/id[substring(@root, string-length(@root) - 2)='.52']">
			<assert test="count(@nullFlavor)=0">У3-10.1.4.1.4.1.3.1.1: Элемент id не должен иметь атрибут @nullFlavor</assert>
			<assert test="@root!=''">У3-10.1.4.1.4.1.3.1.1: Элемент id обязан содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.52</assert>
			<assert test="matches(@root,'^[0-2](\.([1-9][0-9]*|0))+\.52$')">У3-10.1.4.1.4.1.3.1.1: Элемент id обязан содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.52</assert>
			<assert test="@extension!=''">У3-10.1.4.1.4.1.3.1.1: Элемент id обязан содержать один атрибут @extension с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='9095']/observation/entryRelationship[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1147']/observation/entryRelationship[observation/code/@code='12651']/observation/entryRelationship[act/code/@code='VITALPARAM']/act[code/@code='VITALPARAM']/code">
			<assert test="count(@nullFlavor)=0">У3-10.1.4.1.4.1.3.1.2: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='VITALPARAM'">У3-10.1.4.1.4.1.3.1.2: Элемент code обязан содержать один атрибут @code со значением "VITALPARAM"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.197','1.2.643.5.1.13.2.1.1.1504.23','1.2.643.5.1.13.13.11.1379']">У3-10.1.4.1.4.1.3.1.2: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.197"</assert>
			<assert test="@codeSystemName!=''">У3-10.1.4.1.4.1.3.1.2: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У3-10.1.4.1.4.1.3.1.2: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-10.1.4.1.4.1.3.1.2: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='9095']/observation/entryRelationship[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1147']/observation/entryRelationship[observation/code/@code='12652']">
			<assert test="count(@nullFlavor)=0">У3-10.1.4.1.5: Элемент entryRelationship не должен иметь атрибут @nullFlavor</assert>
			<assert test="@typeCode='COMP'">У3-10.1.4.1.5: Элемент entryRelationship обязан содержать один атрибут @typeCode со значением "COMP"</assert>
			<assert test="count(observation)=1">У3-10.1.4.1.5.1: Элемент entryRelationship ОБЯЗАН содержать один [1..1] элемент observation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='9095']/observation/entryRelationship[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1147']/observation/entryRelationship[observation/code/@code='12652']/observation">
			<assert test="count(@nullFlavor)=0">У3-10.1.4.1.5.1: Элемент observation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='OBS'">У3-10.1.4.1.5.1: Элемент observation обязан содержать один атрибут @classCode со значением "OBS"</assert>
			<assert test="@moodCode='EVN'">У3-10.1.4.1.5.1: Элемент observation обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(code)=1">У3-10.1.4.1.5.1.1: Элемент observation ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(value)>=0 and count(value)&lt;=1">У3-10.1.4.1.5.1.2: Элемент observation МОЖЕТ содержать не более одного [0..1] элемента value</assert>
			<assert test="count(entryRelationship[act/code/@code='VITALPARAM'])>=0 and count(entryRelationship[act/code/@code='VITALPARAM'])&lt;=1">У3-10.1.4.1.5.1.3: Элемент observation МОЖЕТ содержать не более одного [0..1] элемента entryRelationship</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='9095']/observation/entryRelationship[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1147']/observation/entryRelationship[observation/code/@code='12652']/observation/code">
			<assert test="count(@nullFlavor)=0">У3-10.1.4.1.5.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='12652'">У3-10.1.4.1.5.1.1: Элемент code обязан содержать один атрибут @code со значением "12652"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.166','1.2.643.5.1.13.2.1.1.1504.41','1.2.643.5.1.13.13.11.1380']">У3-10.1.4.1.5.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.166"</assert>
			<assert test="@codeSystemName!=''">У3-10.1.4.1.5.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У3-10.1.4.1.5.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-10.1.4.1.5.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='9095']/observation/entryRelationship[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1147']/observation/entryRelationship[observation/code/@code='12652']/observation/value">
			<assert test="count(@nullFlavor)=0">У3-10.1.4.1.5.1.2: Элемент value не должен иметь атрибут @nullFlavor</assert>
			<assert test="@xsi:type='PQ'">У3-10.1.4.1.5.1.2: Элемент value обязан содержать один атрибут @xsi:type со значением "PQ"</assert>
			<assert test="@value!=''">У3-10.1.4.1.5.1.2: Элемент value обязан содержать один атрибут @value с не пустым значением</assert>
			<assert test="@unit!=''">У3-10.1.4.1.5.1.2: Элемент value обязан содержать один атрибут @unit с не пустым значением</assert>
			<assert test="count(translation[@codeSystem='1.2.643.5.1.13.13.11.1358'])=1">У3-10.1.4.1.5.1.2.1: Элемент value ОБЯЗАН содержать один [1..1] элемент translation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='9095']/observation/entryRelationship[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1147']/observation/entryRelationship[observation/code/@code='12652']/observation/value/translation[@codeSystem='1.2.643.5.1.13.13.11.1358']">
			<assert test="count(@nullFlavor)=0">У3-10.1.4.1.5.1.2.1: Элемент translation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.11.1358','1.2.643.5.1.13.13.11.1031']">У3-10.1.4.1.5.1.2.1: Элемент translation обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.11.1358"</assert>
			<assert test="@codeSystemName!=''">У3-10.1.4.1.5.1.2.1: Элемент translation обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@value!=''">У3-10.1.4.1.5.1.2.1: Элемент translation обязан содержать один атрибут @value с не пустым значением</assert>
			<assert test="@code!=''">У3-10.1.4.1.5.1.2.1: Элемент translation обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-10.1.4.1.5.1.2.1: Элемент translation обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У3-10.1.4.1.5.1.2.1: Элемент translation обязан содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='9095']/observation/entryRelationship[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1147']/observation/entryRelationship[observation/code/@code='12652']/observation/entryRelationship[act/code/@code='VITALPARAM']">
			<assert test="count(@nullFlavor)=0">У3-10.1.4.1.5.1.3: Элемент entryRelationship не должен иметь атрибут @nullFlavor</assert>
			<assert test="@typeCode='REFR'">У3-10.1.4.1.5.1.3: Элемент entryRelationship обязан содержать один атрибут @typeCode со значением "REFR"</assert>
			<assert test="@inversionInd='false'">У3-10.1.4.1.5.1.3: Элемент entryRelationship обязан содержать один атрибут @inversionInd со значением "false"</assert>
			<assert test="count(act[code/@code='VITALPARAM'])=1">У3-10.1.4.1.5.1.3.1: Элемент entryRelationship ОБЯЗАН содержать один [1..1] элемент act</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='9095']/observation/entryRelationship[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1147']/observation/entryRelationship[observation/code/@code='12652']/observation/entryRelationship[act/code/@code='VITALPARAM']/act[code/@code='VITALPARAM']">
			<assert test="count(@nullFlavor)=0">У3-10.1.4.1.5.1.3.1: Элемент act не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='ACT'">У3-10.1.4.1.5.1.3.1: Элемент act обязан содержать один атрибут @classCode со значением "ACT"</assert>
			<assert test="@moodCode='EVN'">У3-10.1.4.1.5.1.3.1: Элемент act обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(id[substring(@root, string-length(@root) - 2)='.52'])=1">У3-10.1.4.1.5.1.3.1.1: Элемент act ОБЯЗАН содержать один [1..1] элемент id (Элемент id обязан содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.52)</assert>
			<assert test="count(code)=1">У3-10.1.4.1.5.1.3.1.2: Элемент act ОБЯЗАН содержать один [1..1] элемент code</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='9095']/observation/entryRelationship[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1147']/observation/entryRelationship[observation/code/@code='12652']/observation/entryRelationship[act/code/@code='VITALPARAM']/act[code/@code='VITALPARAM']/id[substring(@root, string-length(@root) - 2)='.52']">
			<assert test="count(@nullFlavor)=0">У3-10.1.4.1.5.1.3.1.1: Элемент id не должен иметь атрибут @nullFlavor</assert>
			<assert test="@root!=''">У3-10.1.4.1.5.1.3.1.1: Элемент id обязан содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.52</assert>
			<assert test="matches(@root,'^[0-2](\.([1-9][0-9]*|0))+\.52$')">У3-10.1.4.1.5.1.3.1.1: Элемент id обязан содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.52</assert>
			<assert test="@extension!=''">У3-10.1.4.1.5.1.3.1.1: Элемент id обязан содержать один атрибут @extension с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='9095']/observation/entryRelationship[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1147']/observation/entryRelationship[observation/code/@code='12652']/observation/entryRelationship[act/code/@code='VITALPARAM']/act[code/@code='VITALPARAM']/code">
			<assert test="count(@nullFlavor)=0">У3-10.1.4.1.5.1.3.1.2: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='VITALPARAM'">У3-10.1.4.1.5.1.3.1.2: Элемент code обязан содержать один атрибут @code со значением "VITALPARAM"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.197','1.2.643.5.1.13.2.1.1.1504.23','1.2.643.5.1.13.13.11.1379']">У3-10.1.4.1.5.1.3.1.2: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.197"</assert>
			<assert test="@codeSystemName!=''">У3-10.1.4.1.5.1.3.1.2: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У3-10.1.4.1.5.1.3.1.2: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-10.1.4.1.5.1.3.1.2: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='9095']/observation/entryRelationship[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1147']/observation/entryRelationship[observation/code/@code='12655']">
			<assert test="count(@nullFlavor)=0">У3-10.1.4.1.6: Элемент entryRelationship не должен иметь атрибут @nullFlavor</assert>
			<assert test="@typeCode='COMP'">У3-10.1.4.1.6: Элемент entryRelationship обязан содержать один атрибут @typeCode со значением "COMP"</assert>
			<assert test="count(observation)=1">У3-10.1.4.1.6.1: Элемент entryRelationship ОБЯЗАН содержать один [1..1] элемент observation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='9095']/observation/entryRelationship[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1147']/observation/entryRelationship[observation/code/@code='12655']/observation">
			<assert test="count(@nullFlavor)=0">У3-10.1.4.1.6.1: Элемент observation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='OBS'">У3-10.1.4.1.6.1: Элемент observation обязан содержать один атрибут @classCode со значением "OBS"</assert>
			<assert test="@moodCode='EVN'">У3-10.1.4.1.6.1: Элемент observation обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(code)=1">У3-10.1.4.1.6.1.1: Элемент observation ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(value)=1">У3-10.1.4.1.6.1.2: Элемент observation ОБЯЗАН содержать один [1..1] элемент value</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='9095']/observation/entryRelationship[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1147']/observation/entryRelationship[observation/code/@code='12655']/observation/code">
			<assert test="count(@nullFlavor)=0">У3-10.1.4.1.6.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='12655'">У3-10.1.4.1.6.1.1: Элемент code обязан содержать один атрибут @code со значением "12655"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.166','1.2.643.5.1.13.2.1.1.1504.41','1.2.643.5.1.13.13.11.1380']">У3-10.1.4.1.6.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.166"</assert>
			<assert test="@codeSystemName!=''">У3-10.1.4.1.6.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У3-10.1.4.1.6.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-10.1.4.1.6.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='9095']/observation/entryRelationship[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1147']/observation/entryRelationship[observation/code/@code='12655']/observation/value">
			<assert test="count(@nullFlavor)=0">У3-10.1.4.1.6.1.2: Элемент value не должен иметь атрибут @nullFlavor</assert>
			<assert test="@xsi:type='BL'">У3-10.1.4.1.6.1.2: Элемент value обязан содержать один атрибут @xsi:type со значением "BL"</assert>
			<assert test="@value!=''">У3-10.1.4.1.6.1.2: Элемент value обязан содержать один атрибут @value с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='9095']/observation/entryRelationship[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1147']/observation/entryRelationship[observation/code/@code='12653']">
			<assert test="count(@nullFlavor)=0">У3-10.1.4.1.7: Элемент entryRelationship не должен иметь атрибут @nullFlavor</assert>
			<assert test="@typeCode='COMP'">У3-10.1.4.1.7: Элемент entryRelationship обязан содержать один атрибут @typeCode со значением "COMP"</assert>
			<assert test="count(observation)=1">У3-10.1.4.1.7.1: Элемент entryRelationship ОБЯЗАН содержать один [1..1] элемент observation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='9095']/observation/entryRelationship[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1147']/observation/entryRelationship[observation/code/@code='12653']/observation">
			<assert test="count(@nullFlavor)=0">У3-10.1.4.1.7.1: Элемент observation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='OBS'">У3-10.1.4.1.7.1: Элемент observation обязан содержать один атрибут @classCode со значением "OBS"</assert>
			<assert test="@moodCode='EVN'">У3-10.1.4.1.7.1: Элемент observation обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(code)=1">У3-10.1.4.1.7.1.1: Элемент observation ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(value)=1">У3-10.1.4.1.7.1.2: Элемент observation ОБЯЗАН содержать один [1..1] элемент value</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='9095']/observation/entryRelationship[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1147']/observation/entryRelationship[observation/code/@code='12653']/observation/code">
			<assert test="count(@nullFlavor)=0">У3-10.1.4.1.7.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='12653'">У3-10.1.4.1.7.1.1: Элемент code обязан содержать один атрибут @code со значением "12653"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.166','1.2.643.5.1.13.2.1.1.1504.41','1.2.643.5.1.13.13.11.1380']">У3-10.1.4.1.7.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.166"</assert>
			<assert test="@codeSystemName!=''">У3-10.1.4.1.7.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У3-10.1.4.1.7.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-10.1.4.1.7.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='9095']/observation/entryRelationship[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1147']/observation/entryRelationship[observation/code/@code='12653']/observation/value">
			<assert test="count(@nullFlavor)=0">У3-10.1.4.1.7.1.2: Элемент value не должен иметь атрибут @nullFlavor</assert>
			<assert test="@xsi:type='IVL_PQ'">У3-10.1.4.1.7.1.2: Элемент value обязан содержать один атрибут @xsi:type со значением "IVL_PQ"</assert>
			<assert test="count(low)>=0 and count(low)&lt;=1">У3-10.1.4.1.7.1.2.1: Элемент value МОЖЕТ содержать не более одного [0..1] элемента low</assert>
			<assert test="count(high)>=0 and count(high)&lt;=1">У3-10.1.4.1.7.1.2.2: Элемент value МОЖЕТ содержать не более одного [0..1] элемента high</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='9095']/observation/entryRelationship[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1147']/observation/entryRelationship[observation/code/@code='12653']/observation/value/low">
			<assert test="count(@nullFlavor)=0">У3-10.1.4.1.7.1.2.1: Элемент low не должен иметь атрибут @nullFlavor</assert>
			<assert test="@value!=''">У3-10.1.4.1.7.1.2.1: Элемент low обязан содержать один атрибут @value с не пустым значением</assert>
			<assert test="@unit!=''">У3-10.1.4.1.7.1.2.1: Элемент low обязан содержать один атрибут @unit с не пустым значением</assert>
			<assert test="count(translation[@codeSystem='1.2.643.5.1.13.13.11.1358'])=1">У3-10.1.4.1.7.1.2.1.1: Элемент low ОБЯЗАН содержать один [1..1] элемент translation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='9095']/observation/entryRelationship[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1147']/observation/entryRelationship[observation/code/@code='12653']/observation/value/low/translation[@codeSystem='1.2.643.5.1.13.13.11.1358']">
			<assert test="count(@nullFlavor)=0">У3-10.1.4.1.7.1.2.1.1: Элемент translation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.11.1358','1.2.643.5.1.13.13.11.1031']">У3-10.1.4.1.7.1.2.1.1: Элемент translation обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.11.1358"</assert>
			<assert test="@codeSystemName!=''">У3-10.1.4.1.7.1.2.1.1: Элемент translation обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@value!=''">У3-10.1.4.1.7.1.2.1.1: Элемент translation обязан содержать один атрибут @value с не пустым значением</assert>
			<assert test="@code!=''">У3-10.1.4.1.7.1.2.1.1: Элемент translation обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@displayName!=''">У3-10.1.4.1.7.1.2.1.1: Элемент translation обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-10.1.4.1.7.1.2.1.1: Элемент translation обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='9095']/observation/entryRelationship[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1147']/observation/entryRelationship[observation/code/@code='12653']/observation/value/high">
			<assert test="count(@nullFlavor)=0">У3-10.1.4.1.7.1.2.2: Элемент high не должен иметь атрибут @nullFlavor</assert>
			<assert test="@value!=''">У3-10.1.4.1.7.1.2.2: Элемент high обязан содержать один атрибут @value с не пустым значением</assert>
			<assert test="@unit!=''">У3-10.1.4.1.7.1.2.2: Элемент high обязан содержать один атрибут @unit с не пустым значением</assert>
			<assert test="count(translation[@codeSystem='1.2.643.5.1.13.13.11.1358'])=1">У3-10.1.4.1.7.1.2.2.1: Элемент high ОБЯЗАН содержать один [1..1] элемент translation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='9095']/observation/entryRelationship[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1147']/observation/entryRelationship[observation/code/@code='12653']/observation/value/high/translation[@codeSystem='1.2.643.5.1.13.13.11.1358']">
			<assert test="count(@nullFlavor)=0">У3-10.1.4.1.7.1.2.2.1: Элемент translation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.11.1358','1.2.643.5.1.13.13.11.1031']">У3-10.1.4.1.7.1.2.2.1: Элемент translation обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.11.1358"</assert>
			<assert test="@codeSystemName!=''">У3-10.1.4.1.7.1.2.2.1: Элемент translation обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@value!=''">У3-10.1.4.1.7.1.2.2.1: Элемент translation обязан содержать один атрибут @value с не пустым значением</assert>
			<assert test="@code!=''">У3-10.1.4.1.7.1.2.2.1: Элемент translation обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@displayName!=''">У3-10.1.4.1.7.1.2.2.1: Элемент translation обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-10.1.4.1.7.1.2.2.1: Элемент translation обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='9095']/observation/entryRelationship[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1147']/observation/entryRelationship[observation/code/@code='12654']">
			<assert test="count(@nullFlavor)=0">У3-10.1.4.1.8: Элемент entryRelationship не должен иметь атрибут @nullFlavor</assert>
			<assert test="@typeCode='COMP'">У3-10.1.4.1.8: Элемент entryRelationship обязан содержать один атрибут @typeCode со значением "COMP"</assert>
			<assert test="count(observation)=1">У3-10.1.4.1.8.1: Элемент entryRelationship ОБЯЗАН содержать один [1..1] элемент observation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='9095']/observation/entryRelationship[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1147']/observation/entryRelationship[observation/code/@code='12654']/observation">
			<assert test="count(@nullFlavor)=0">У3-10.1.4.1.8.1: Элемент observation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='OBS'">У3-10.1.4.1.8.1: Элемент observation обязан содержать один атрибут @classCode со значением "OBS"</assert>
			<assert test="@moodCode='EVN'">У3-10.1.4.1.8.1: Элемент observation обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(code)=1">У3-10.1.4.1.8.1.1: Элемент observation ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(value)=1">У3-10.1.4.1.8.1.2: Элемент observation ОБЯЗАН содержать один [1..1] элемент value</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='9095']/observation/entryRelationship[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1147']/observation/entryRelationship[observation/code/@code='12654']/observation/code">
			<assert test="count(@nullFlavor)=0">У3-10.1.4.1.8.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='12654'">У3-10.1.4.1.8.1.1: Элемент code обязан содержать один атрибут @code со значением "12654"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.166','1.2.643.5.1.13.2.1.1.1504.41','1.2.643.5.1.13.13.11.1380']">У3-10.1.4.1.8.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.166"</assert>
			<assert test="@codeSystemName!=''">У3-10.1.4.1.8.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У3-10.1.4.1.8.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-10.1.4.1.8.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='9095']/observation/entryRelationship[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1147']/observation/entryRelationship[observation/code/@code='12654']/observation/value">
			<assert test="count(@nullFlavor)=0">У3-10.1.4.1.8.1.2: Элемент value не должен иметь атрибут @nullFlavor</assert>
			<assert test="@xsi:type='BL'">У3-10.1.4.1.8.1.2: Элемент value обязан содержать один атрибут @xsi:type со значением "BL"</assert>
			<assert test="@value!=''">У3-10.1.4.1.8.1.2: Элемент value обязан содержать один атрибут @value с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='9095']/observation/entryRelationship[observation/code/@code='12657']">
			<assert test="count(@nullFlavor)=0">У3-10.1.5: Элемент entryRelationship не должен иметь атрибут @nullFlavor</assert>
			<assert test="@typeCode='COMP'">У3-10.1.5: Элемент entryRelationship обязан содержать один атрибут @typeCode со значением "COMP"</assert>
			<assert test="count(observation)=1">У3-10.1.5.1: Элемент entryRelationship ОБЯЗАН содержать один [1..1] элемент observation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='9095']/observation/entryRelationship[observation/code/@code='12657']/observation">
			<assert test="count(@nullFlavor)=0">У3-10.1.5.1: Элемент observation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='OBS'">У3-10.1.5.1: Элемент observation обязан содержать один атрибут @classCode со значением "OBS"</assert>
			<assert test="@moodCode='EVN'">У3-10.1.5.1: Элемент observation обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(code)=1">У3-10.1.5.1.1: Элемент observation ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(value)=1">У3-10.1.5.1.2: Элемент observation ОБЯЗАН содержать один [1..1] элемент value</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='9095']/observation/entryRelationship[observation/code/@code='12657']/observation/code">
			<assert test="count(@nullFlavor)=0">У3-10.1.5.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='12657'">У3-10.1.5.1.1: Элемент code обязан содержать один атрибут @code со значением "12657"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.166','1.2.643.5.1.13.2.1.1.1504.41','1.2.643.5.1.13.13.11.1380']">У3-10.1.5.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.166"</assert>
			<assert test="@codeSystemName!=''">У3-10.1.5.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У3-10.1.5.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-10.1.5.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='9095']/observation/entryRelationship[observation/code/@code='12657']/observation/value">
			<assert test="count(@nullFlavor)=0">У3-10.1.5.1.2: Элемент value не должен иметь атрибут @nullFlavor</assert>
			<assert test="@xsi:type='BL'">У3-10.1.5.1.2: Элемент value обязан содержать один атрибут @xsi:type со значением "BL"</assert>
			<assert test="@value!=''">У3-10.1.5.1.2: Элемент value обязан содержать один атрибут @value с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='9095']/observation/entryRelationship[act/code/@code='PROGRAMINFO']">
			<assert test="count(@nullFlavor)=0">У3-10.1.6: Элемент entryRelationship не должен иметь атрибут @nullFlavor</assert>
			<assert test="@typeCode='REFR'">У3-10.1.6: Элемент entryRelationship обязан содержать один атрибут @typeCode со значением "REFR"</assert>
			<assert test="@inversionInd='false'">У3-10.1.6: Элемент entryRelationship обязан содержать один атрибут @inversionInd со значением "false"</assert>
			<assert test="count(act[code/@code='PROGRAMINFO'])=1">У3-10.1.6.1: Элемент entryRelationship ОБЯЗАН содержать один [1..1] элемент act</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='9095']/observation/entryRelationship[act/code/@code='PROGRAMINFO']/act[code/@code='PROGRAMINFO']">
			<assert test="count(@nullFlavor)=0">У3-10.1.6.1: Элемент act не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='ACT'">У3-10.1.6.1: Элемент act обязан содержать один атрибут @classCode со значением "ACT"</assert>
			<assert test="@moodCode='EVN'">У3-10.1.6.1: Элемент act обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(id[substring(@root, string-length(@root) - 2)='.52'])=1">У3-10.1.6.1.1: Элемент act ОБЯЗАН содержать один [1..1] элемент id (Элемент id обязан содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.52)</assert>
			<assert test="count(code)=1">У3-10.1.6.1.2: Элемент act ОБЯЗАН содержать один [1..1] элемент code</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='9095']/observation/entryRelationship[act/code/@code='PROGRAMINFO']/act[code/@code='PROGRAMINFO']/id[substring(@root, string-length(@root) - 2)='.52']">
			<assert test="count(@nullFlavor)=0">У3-10.1.6.1.1: Элемент id не должен иметь атрибут @nullFlavor</assert>
			<assert test="@root!=''">У3-10.1.6.1.1: Элемент id обязан содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.52</assert>
			<assert test="matches(@root,'^[0-2](\.([1-9][0-9]*|0))+\.52$')">У3-10.1.6.1.1: Элемент id обязан содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.52</assert>
			<assert test="@extension!=''">У3-10.1.6.1.1: Элемент id обязан содержать один атрибут @extension с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='9095']/observation/entryRelationship[act/code/@code='PROGRAMINFO']/act[code/@code='PROGRAMINFO']/code">
			<assert test="count(@nullFlavor)=0">У3-10.1.6.1.2: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='PROGRAMINFO'">У3-10.1.6.1.2: Элемент code обязан содержать один атрибут @code со значением "PROGRAMINFO"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.197','1.2.643.5.1.13.2.1.1.1504.23','1.2.643.5.1.13.13.11.1379']">У3-10.1.6.1.2: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.197"</assert>
			<assert test="@codeSystemName!=''">У3-10.1.6.1.2: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У3-10.1.6.1.2: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-10.1.6.1.2: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/entryRelationship/observationMedia]">
			<assert test="count(@nullFlavor)=0">У3-11: Элемент entry не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(observation)=1">У3-11.1: Элемент entry ОБЯЗАН содержать один [1..1] элемент observation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/entryRelationship/observationMedia]/observation">
			<assert test="count(@nullFlavor)=0">У3-11.1: Элемент observation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='OBS'">У3-11.1: Элемент observation обязан содержать один атрибут @classCode со значением "OBS"</assert>
			<assert test="@moodCode='EVN'">У3-11.1: Элемент observation обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(code)=1">У3-11.1.1: Элемент observation ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(entryRelationship[observationMedia])=1">У3-11.1.2: Элемент observation ОБЯЗАН содержать один [1..1] элемент entryRelationship</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/entryRelationship/observationMedia]/observation/code">
			<assert test="count(@nullFlavor)=0">У3-11.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.166','1.2.643.5.1.13.2.1.1.1504.41','1.2.643.5.1.13.13.11.1380']">У3-11.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.166"</assert>
			<assert test="@codeSystemName!=''">У3-11.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@code=['12658','12659','12660','12661','12662','12663']">У3-11.1.1: Элемент code обязан содержать один атрибут @code с не пустым значением; допустимые значения: "12658", "12659", "12660", "12661", "12662", "12663"</assert>
			<assert test="@codeSystemVersion!=''">У3-11.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У3-11.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/entryRelationship/observationMedia]/observation/entryRelationship[observationMedia]">
			<assert test="count(@nullFlavor)=0">У3-11.1.2: Элемент entryRelationship не должен иметь атрибут @nullFlavor</assert>
			<assert test="@typeCode='COMP'">У3-11.1.2: Элемент entryRelationship обязан содержать один атрибут @typeCode со значением "COMP"</assert>
			<assert test="count(observationMedia)=1">У3-11.1.2.1: Элемент entryRelationship ОБЯЗАН содержать один [1..1] элемент observationMedia</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/entryRelationship/observationMedia]/observation/entryRelationship[observationMedia]/observationMedia">
			<assert test="count(@nullFlavor)=0">У3-11.1.2.1: Элемент observationMedia не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='OBS'">У3-11.1.2.1: Элемент observationMedia обязан содержать один атрибут @classCode со значением "OBS"</assert>
			<assert test="@moodCode='EVN'">У3-11.1.2.1: Элемент observationMedia обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="if (@ID) then @ID!='' else(not(@ID))">У3-11.1.2.1: Элемент observationMedia должен содержать один атрибут @ID с не пустым значением</assert>
			<assert test="count(value)=1">У3-11.1.2.1.1: Элемент observationMedia ДОЛЖЕН содержать один [1..1] элемент value</assert>
			<assert test="count(reference)>=0">У3-11.1.2.1.2: Элемент observationMedia МОЖЕТ содержать произвольное количество [0..*] элементов reference</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/entryRelationship/observationMedia]/observation/entryRelationship[observationMedia]/observationMedia/value[not(@nullFlavor)]">
			<assert test="@mediaType!=''">У3-11.1.2.1.1: Элемент value должен содержать один атрибут @mediaType с не пустым значением</assert>
			<assert test="count(reference)>=0 and count(reference)&lt;=1">У3-11.1.2.1.1.1: Элемент value МОЖЕТ содержать не более одного [0..1] элемента reference</assert>
		</rule>
	</pattern>
	<!-- Альтернатива У3-11.1.2.1.1.1 -->
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/entryRelationship/observationMedia]/observation/entryRelationship[observationMedia]/observationMedia/value[not(@representation)][not(@nullFlavor)]">
			<assert test="count(reference)=1">У3-11.1.2.1.1.1: Элемент reference обязан быть представлен</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/entryRelationship/observationMedia]/observation/entryRelationship[observationMedia]/observationMedia/value[@nullFlavor]">
			<assert test="count(@mediaType)=0">Атрибут @nullFlavor не должен быть представлен совместно с атрибутом @mediaType</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/entryRelationship/observationMedia]/observation/entryRelationship[observationMedia]/observationMedia/value/reference">
			<assert test="count(@nullFlavor)=0">У3-11.1.2.1.1.1: Элемент reference не должен иметь атрибут @nullFlavor</assert>
			<assert test="@value!=''">У3-11.1.2.1.1.1: Элемент reference обязан содержать один атрибут @value с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/entryRelationship/observationMedia]/observation/entryRelationship[observationMedia]/observationMedia/reference">
			<assert test="count(@nullFlavor)=0">У3-11.1.2.1.2: Элемент reference не должен иметь атрибут @nullFlavor</assert>
			<assert test="@typeCode='REFR'">У3-11.1.2.1.2: Элемент reference обязан содержать один атрибут @typeCode со значением "REFR"</assert>
			<assert test="count(externalDocument)=1">У3-11.1.2.1.2.1: Элемент reference ОБЯЗАН содержать один [1..1] элемент externalDocument</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/entryRelationship/observationMedia]/observation/entryRelationship[observationMedia]/observationMedia/reference/externalDocument">
			<assert test="count(@nullFlavor)=0">У3-11.1.2.1.2.1: Элемент externalDocument не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='DOCCLIN'">У3-11.1.2.1.2.1: Элемент externalDocument обязан содержать один атрибут @classCode со значением "DOCCLIN"</assert>
			<assert test="@moodCode='EVN'">У3-11.1.2.1.2.1: Элемент externalDocument обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(id[1])=1">У3-11.1.2.1.2.1.1: Элемент externalDocument ДОЛЖЕН содержать один [1..1] элемент id (Уникальный идентификатор документа в МИС)</assert>
			<assert test="count(id[1])=1">У3-11.1.2.1.2.1.2: Элемент externalDocument ДОЛЖЕН содержать один [1..1] элемент id (Уникальный идентификатор документа в РЭМИ)</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/entryRelationship/observationMedia]/observation/entryRelationship[observationMedia]/observationMedia/reference/externalDocument/id[1][not(@nullFlavor)]">
			<assert test="@root!=''">У3-11.1.2.1.2.1.1: Элемент id должен содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.51</assert>
			<assert test="matches(@root,'^[0-2](\.([1-9][0-9]*|0))+\.51$')">У3-11.1.2.1.2.1.1: Элемент id должен содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.51</assert>
			<assert test="@extension!=''">У3-11.1.2.1.2.1.1: Элемент id должен содержать один атрибут @extension с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/entryRelationship/observationMedia]/observation/entryRelationship[observationMedia]/observationMedia/reference/externalDocument/id[1][@nullFlavor]">
			<assert test="count(@root)=0">Атрибут @nullFlavor не должен быть представлен совместно с атрибутом @root</assert>
			<assert test="count(@extension)=0">Атрибут @nullFlavor не должен быть представлен совместно с атрибутом @extension</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/entryRelationship/observationMedia]/observation/entryRelationship[observationMedia]/observationMedia/reference/externalDocument/id[1][not(@nullFlavor)]">
			<assert test="@root='1.2.643.5.1.13.13.17.1.2'">У3-11.1.2.1.2.1.2: Элемент id должен содержать один атрибут @root со значением "1.2.643.5.1.13.13.17.1.2"</assert>
			<assert test="@extension!=''">У3-11.1.2.1.2.1.2: Элемент id должен содержать один атрибут @extension с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/entryRelationship/observationMedia]/observation/entryRelationship[observationMedia]/observationMedia/reference/externalDocument/id[1][@nullFlavor]">
			<assert test="count(@extension)=0">Атрибут @nullFlavor не должен быть представлен совместно с атрибутом @extension</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='12664']">
			<assert test="count(@nullFlavor)=0">У3-12: Элемент entry не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(observation)=1">У3-12.1: Элемент entry ОБЯЗАН содержать один [1..1] элемент observation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='12664']/observation">
			<assert test="count(@nullFlavor)=0">У3-12.1: Элемент observation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='OBS'">У3-12.1: Элемент observation обязан содержать один атрибут @classCode со значением "OBS"</assert>
			<assert test="@moodCode='EVN'">У3-12.1: Элемент observation обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(code)=1">У3-12.1.1: Элемент observation ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(text)>=0 and count(text)&lt;=1">У3-12.1.2: Элемент observation МОЖЕТ содержать не более одного [0..1] элемента text</assert>
			<assert test="count(effectiveTime)=1">У3-12.1.3: Элемент observation ОБЯЗАН содержать один [1..1] элемент effectiveTime</assert>
			<assert test="count(entryRelationship[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1150'])>=1">У3-12.1.4: Элемент observation ОБЯЗАН содержать не менее одного [1..*] элемента entryRelationship</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='12664']/observation/code">
			<assert test="count(@nullFlavor)=0">У3-12.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='12664'">У3-12.1.1: Элемент code обязан содержать один атрибут @code со значением "12664"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.166','1.2.643.5.1.13.2.1.1.1504.41','1.2.643.5.1.13.13.11.1380']">У3-12.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.166"</assert>
			<assert test="@codeSystemName!=''">У3-12.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У3-12.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-12.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='12664']/observation/text">
			<assert test="count(@nullFlavor)=0">У3-12.1.2: Элемент text не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У3-12.1.2: Элемент text должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='12664']/observation/effectiveTime">
			<assert test="count(@nullFlavor)=0">У3-12.1.3: Элемент effectiveTime не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(low)=1">У3-12.1.3.1: Элемент effectiveTime ОБЯЗАН содержать один [1..1] элемент low</assert>
			<assert test="count(high)=1">У3-12.1.3.2: Элемент effectiveTime ОБЯЗАН содержать один [1..1] элемент high</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='12664']/observation/effectiveTime/low">
			<assert test="count(@nullFlavor)=0">У3-12.1.3.1: Элемент low не должен иметь атрибут @nullFlavor</assert>
			<assert test="@value!=''">У3-12.1.3.1: Элемент low обязан содержать один атрибут @value с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='12664']/observation/effectiveTime/high">
			<assert test="count(@nullFlavor)=0">У3-12.1.3.2: Элемент high не должен иметь атрибут @nullFlavor</assert>
			<assert test="@value!=''">У3-12.1.3.2: Элемент high обязан содержать один атрибут @value с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='12664']/observation/entryRelationship[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1150']">
			<assert test="count(@nullFlavor)=0">У3-12.1.4: Элемент entryRelationship не должен иметь атрибут @nullFlavor</assert>
			<assert test="@typeCode='COMP'">У3-12.1.4: Элемент entryRelationship обязан содержать один атрибут @typeCode со значением "COMP"</assert>
			<assert test="count(observation)=1">У3-12.1.4.1: Элемент entryRelationship ОБЯЗАН содержать один [1..1] элемент observation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='12664']/observation/entryRelationship[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1150']/observation">
			<assert test="count(@nullFlavor)=0">У3-12.1.4.1: Элемент observation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='OBS'">У3-12.1.4.1: Элемент observation обязан содержать один атрибут @classCode со значением "OBS"</assert>
			<assert test="@moodCode='EVN'">У3-12.1.4.1: Элемент observation обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(code)=1">У3-12.1.4.1.1: Элемент observation ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(value)>=0 and count(value)&lt;=1">У3-12.1.4.1.2: Элемент observation МОЖЕТ содержать не более одного [0..1] элемента value</assert>
			<assert test="count(entryRelationship[observation/code/@code='12682'])>=0 and count(entryRelationship[observation/code/@code='12682'])&lt;=1">У3-12.1.4.1.3: Элемент observation МОЖЕТ содержать не более одного [0..1] элемента entryRelationship</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='12664']/observation/entryRelationship[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1150']/observation/code">
			<assert test="count(@nullFlavor)=0">У3-12.1.4.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@codeSystem='1.2.643.5.1.13.13.99.2.1150'">У3-12.1.4.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.1150"</assert>
			<assert test="@codeSystemName!=''">У3-12.1.4.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@code!=''">У3-12.1.4.1.1: Элемент code обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-12.1.4.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У3-12.1.4.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='12664']/observation/entryRelationship[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1150']/observation/value">
			<assert test="count(@nullFlavor)=0">У3-12.1.4.1.2: Элемент value не должен иметь атрибут @nullFlavor</assert>
			<assert test="@xsi:type='PQ'">У3-12.1.4.1.2: Элемент value обязан содержать один атрибут @xsi:type со значением "PQ"</assert>
			<assert test="@unit='%'">У3-12.1.4.1.2: Элемент value обязан содержать один атрибут @unit со значением "%"</assert>
			<assert test="@value!=''">У3-12.1.4.1.2: Элемент value обязан содержать один атрибут @value с не пустым значением</assert>
			<assert test="count(translation)=1">У3-12.1.4.1.2.1: Элемент value ОБЯЗАН содержать один [1..1] элемент translation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='12664']/observation/entryRelationship[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1150']/observation/value/translation">
			<assert test="count(@nullFlavor)=0">У3-12.1.4.1.2.1: Элемент translation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='53'">У3-12.1.4.1.2.1: Элемент translation обязан содержать один атрибут @code со значением "53"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.11.1358','1.2.643.5.1.13.13.11.1031']">У3-12.1.4.1.2.1: Элемент translation обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.11.1358"</assert>
			<assert test="@codeSystemName!=''">У3-12.1.4.1.2.1: Элемент translation обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У3-12.1.4.1.2.1: Элемент translation обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@value!=''">У3-12.1.4.1.2.1: Элемент translation обязан содержать один атрибут @value с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-12.1.4.1.2.1: Элемент translation обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='12664']/observation/entryRelationship[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1150']/observation/entryRelationship[observation/code/@code='12682']">
			<assert test="count(@nullFlavor)=0">У3-12.1.4.1.3: Элемент entryRelationship не должен иметь атрибут @nullFlavor</assert>
			<assert test="@typeCode='COMP'">У3-12.1.4.1.3: Элемент entryRelationship обязан содержать один атрибут @typeCode со значением "COMP"</assert>
			<assert test="count(observation)=1">У3-12.1.4.1.3.1: Элемент entryRelationship ОБЯЗАН содержать один [1..1] элемент observation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='12664']/observation/entryRelationship[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1150']/observation/entryRelationship[observation/code/@code='12682']/observation">
			<assert test="count(@nullFlavor)=0">У3-12.1.4.1.3.1: Элемент observation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='OBS'">У3-12.1.4.1.3.1: Элемент observation обязан содержать один атрибут @classCode со значением "OBS"</assert>
			<assert test="@moodCode='EVN'">У3-12.1.4.1.3.1: Элемент observation обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(code)=1">У3-12.1.4.1.3.1.1: Элемент observation ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(value)=1">У3-12.1.4.1.3.1.2: Элемент observation ОБЯЗАН содержать один [1..1] элемент value</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='12664']/observation/entryRelationship[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1150']/observation/entryRelationship[observation/code/@code='12682']/observation/code">
			<assert test="count(@nullFlavor)=0">У3-12.1.4.1.3.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='12682'">У3-12.1.4.1.3.1.1: Элемент code обязан содержать один атрибут @code со значением "12682"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.166','1.2.643.5.1.13.2.1.1.1504.41','1.2.643.5.1.13.13.11.1380']">У3-12.1.4.1.3.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.166"</assert>
			<assert test="@codeSystemName!=''">У3-12.1.4.1.3.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У3-12.1.4.1.3.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-12.1.4.1.3.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='12664']/observation/entryRelationship[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1150']/observation/entryRelationship[observation/code/@code='12682']/observation/value">
			<assert test="count(@nullFlavor)=0">У3-12.1.4.1.3.1.2: Элемент value не должен иметь атрибут @nullFlavor</assert>
			<assert test="@xsi:type='INT'">У3-12.1.4.1.3.1.2: Элемент value обязан содержать один атрибут @xsi:type со значением "INT"</assert>
			<assert test="@value!=''">У3-12.1.4.1.3.1.2: Элемент value обязан содержать один атрибут @value с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1149']">
			<assert test="count(@nullFlavor)=0">У3-13: Элемент entry не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(observation)=1">У3-13.1: Элемент entry ОБЯЗАН содержать один [1..1] элемент observation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1149']/observation">
			<assert test="count(@nullFlavor)=0">У3-13.1: Элемент observation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='OBS'">У3-13.1: Элемент observation обязан содержать один атрибут @classCode со значением "OBS"</assert>
			<assert test="@moodCode='EVN'">У3-13.1: Элемент observation обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(code)=1">У3-13.1.1: Элемент observation ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(effectiveTime)=1">У3-13.1.2: Элемент observation ОБЯЗАН содержать один [1..1] элемент effectiveTime</assert>
			<assert test="count(entryRelationship[observation/code/@code='8164'])>=0 and count(entryRelationship[observation/code/@code='8164'])&lt;=1">У3-13.1.3: Элемент observation МОЖЕТ содержать не более одного [0..1] элемента entryRelationship</assert>
			<assert test="count(entryRelationship[observation/code/@code='8165'])>=0 and count(entryRelationship[observation/code/@code='8165'])&lt;=1">У3-13.1.4: Элемент observation МОЖЕТ содержать не более одного [0..1] элемента entryRelationship</assert>
			<assert test="count(entryRelationship[act/code/@code='VITALPARAM'])>=0">У3-13.1.5: Элемент observation МОЖЕТ содержать произвольное количество [0..*] элементов entryRelationship</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1149']/observation/code">
			<assert test="count(@nullFlavor)=0">У3-13.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@codeSystem='1.2.643.5.1.13.13.99.2.1149'">У3-13.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.1149"</assert>
			<assert test="@codeSystemName!=''">У3-13.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@code!=''">У3-13.1.1: Элемент code обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-13.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У3-13.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1149']/observation/effectiveTime">
			<assert test="count(@nullFlavor)=0">У3-13.1.2: Элемент effectiveTime не должен иметь атрибут @nullFlavor</assert>
			<assert test="@value!=''">У3-13.1.2: Элемент effectiveTime обязан содержать один атрибут @value с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1149']/observation/entryRelationship[observation/code/@code='8164']">
			<assert test="count(@nullFlavor)=0">У3-13.1.3: Элемент entryRelationship не должен иметь атрибут @nullFlavor</assert>
			<assert test="@typeCode='COMP'">У3-13.1.3: Элемент entryRelationship обязан содержать один атрибут @typeCode со значением "COMP"</assert>
			<assert test="count(observation)=1">У3-13.1.3.1: Элемент entryRelationship ОБЯЗАН содержать один [1..1] элемент observation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1149']/observation/entryRelationship[observation/code/@code='8164']/observation">
			<assert test="count(@nullFlavor)=0">У3-13.1.3.1: Элемент observation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='OBS'">У3-13.1.3.1: Элемент observation обязан содержать один атрибут @classCode со значением "OBS"</assert>
			<assert test="@moodCode='EVN'">У3-13.1.3.1: Элемент observation обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(code)=1">У3-13.1.3.1.1: Элемент observation ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(value)=1">У3-13.1.3.1.2: Элемент observation ОБЯЗАН содержать один [1..1] элемент value</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1149']/observation/entryRelationship[observation/code/@code='8164']/observation/code">
			<assert test="count(@nullFlavor)=0">У3-13.1.3.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='8164'">У3-13.1.3.1.1: Элемент code обязан содержать один атрибут @code со значением "8164"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.166','1.2.643.5.1.13.2.1.1.1504.41','1.2.643.5.1.13.13.11.1380']">У3-13.1.3.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.166"</assert>
			<assert test="@codeSystemName!=''">У3-13.1.3.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У3-13.1.3.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-13.1.3.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1149']/observation/entryRelationship[observation/code/@code='8164']/observation/value">
			<assert test="count(@nullFlavor)=0">У3-13.1.3.1.2: Элемент value не должен иметь атрибут @nullFlavor</assert>
			<assert test="@xsi:type='ST'">У3-13.1.3.1.2: Элемент value обязан содержать один атрибут @xsi:type со значением "ST"</assert>
			<assert test=".!=''">У3-13.1.3.1.2: Элемент value должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1149']/observation/entryRelationship[observation/code/@code='8165']">
			<assert test="count(@nullFlavor)=0">У3-13.1.4: Элемент entryRelationship не должен иметь атрибут @nullFlavor</assert>
			<assert test="@typeCode='COMP'">У3-13.1.4: Элемент entryRelationship обязан содержать один атрибут @typeCode со значением "COMP"</assert>
			<assert test="count(observation)=1">У3-13.1.4.1: Элемент entryRelationship ОБЯЗАН содержать один [1..1] элемент observation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1149']/observation/entryRelationship[observation/code/@code='8165']/observation">
			<assert test="count(@nullFlavor)=0">У3-13.1.4.1: Элемент observation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='OBS'">У3-13.1.4.1: Элемент observation обязан содержать один атрибут @classCode со значением "OBS"</assert>
			<assert test="@moodCode='EVN'">У3-13.1.4.1: Элемент observation обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(code)=1">У3-13.1.4.1.1: Элемент observation ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(value)=1">У3-13.1.4.1.2: Элемент observation ОБЯЗАН содержать один [1..1] элемент value</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1149']/observation/entryRelationship[observation/code/@code='8165']/observation/code">
			<assert test="count(@nullFlavor)=0">У3-13.1.4.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='8165'">У3-13.1.4.1.1: Элемент code обязан содержать один атрибут @code со значением "8165"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.166','1.2.643.5.1.13.2.1.1.1504.41','1.2.643.5.1.13.13.11.1380']">У3-13.1.4.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.166"</assert>
			<assert test="@codeSystemName!=''">У3-13.1.4.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У3-13.1.4.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-13.1.4.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1149']/observation/entryRelationship[observation/code/@code='8165']/observation/value">
			<assert test="count(@nullFlavor)=0">У3-13.1.4.1.2: Элемент value не должен иметь атрибут @nullFlavor</assert>
			<assert test="@xsi:type='ST'">У3-13.1.4.1.2: Элемент value обязан содержать один атрибут @xsi:type со значением "ST"</assert>
			<assert test=".!=''">У3-13.1.4.1.2: Элемент value должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1149']/observation/entryRelationship[act/code/@code='VITALPARAM']">
			<assert test="count(@nullFlavor)=0">У3-13.1.5: Элемент entryRelationship не должен иметь атрибут @nullFlavor</assert>
			<assert test="@typeCode='REFR'">У3-13.1.5: Элемент entryRelationship обязан содержать один атрибут @typeCode со значением "REFR"</assert>
			<assert test="@inversionInd='false'">У3-13.1.5: Элемент entryRelationship обязан содержать один атрибут @inversionInd со значением "false"</assert>
			<assert test="count(act[code/@code='VITALPARAM'])=1">У3-13.1.5.1: Элемент entryRelationship ОБЯЗАН содержать один [1..1] элемент act</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1149']/observation/entryRelationship[act/code/@code='VITALPARAM']/act[code/@code='VITALPARAM']">
			<assert test="count(@nullFlavor)=0">У3-13.1.5.1: Элемент act не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='ACT'">У3-13.1.5.1: Элемент act обязан содержать один атрибут @classCode со значением "ACT"</assert>
			<assert test="@moodCode='EVN'">У3-13.1.5.1: Элемент act обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(id[substring(@root, string-length(@root) - 2)='.52'])=1">У3-13.1.5.1.1: Элемент act ОБЯЗАН содержать один [1..1] элемент id (Элемент id обязан содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.52)</assert>
			<assert test="count(code)=1">У3-13.1.5.1.2: Элемент act ОБЯЗАН содержать один [1..1] элемент code</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1149']/observation/entryRelationship[act/code/@code='VITALPARAM']/act[code/@code='VITALPARAM']/id[substring(@root, string-length(@root) - 2)='.52']">
			<assert test="count(@nullFlavor)=0">У3-13.1.5.1.1: Элемент id не должен иметь атрибут @nullFlavor</assert>
			<assert test="@root!=''">У3-13.1.5.1.1: Элемент id обязан содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.52</assert>
			<assert test="matches(@root,'^[0-2](\.([1-9][0-9]*|0))+\.52$')">У3-13.1.5.1.1: Элемент id обязан содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.52</assert>
			<assert test="@extension!=''">У3-13.1.5.1.1: Элемент id обязан содержать один атрибут @extension с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1149']/observation/entryRelationship[act/code/@code='VITALPARAM']/act[code/@code='VITALPARAM']/code">
			<assert test="count(@nullFlavor)=0">У3-13.1.5.1.2: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='VITALPARAM'">У3-13.1.5.1.2: Элемент code обязан содержать один атрибут @code со значением "VITALPARAM"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.197','1.2.643.5.1.13.2.1.1.1504.23','1.2.643.5.1.13.13.11.1379']">У3-13.1.5.1.2: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.197"</assert>
			<assert test="@codeSystemName!=''">У3-13.1.5.1.2: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У3-13.1.5.1.2: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-13.1.5.1.2: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='12670']">
			<assert test="count(@nullFlavor)=0">У3-14: Элемент entry не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(observation)=1">У3-14.1: Элемент entry ОБЯЗАН содержать один [1..1] элемент observation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='12670']/observation">
			<assert test="count(@nullFlavor)=0">У3-14.1: Элемент observation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='OBS'">У3-14.1: Элемент observation обязан содержать один атрибут @classCode со значением "OBS"</assert>
			<assert test="@moodCode='EVN'">У3-14.1: Элемент observation обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(code)=1">У3-14.1.1: Элемент observation ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(value)=1">У3-14.1.2: Элемент observation ОБЯЗАН содержать один [1..1] элемент value</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='12670']/observation/code">
			<assert test="count(@nullFlavor)=0">У3-14.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='12670'">У3-14.1.1: Элемент code обязан содержать один атрибут @code со значением "12670"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.166','1.2.643.5.1.13.2.1.1.1504.41','1.2.643.5.1.13.13.11.1380']">У3-14.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.166"</assert>
			<assert test="@codeSystemName!=''">У3-14.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У3-14.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-14.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='12670']/observation/value">
			<assert test="count(@nullFlavor)=0">У3-14.1.2: Элемент value не должен иметь атрибут @nullFlavor</assert>
			<assert test="@xsi:type='ST'">У3-14.1.2: Элемент value обязан содержать один атрибут @xsi:type со значением "ST"</assert>
			<assert test=".!=''">У3-14.1.2: Элемент value должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='12669']">
			<assert test="count(@nullFlavor)=0">У3-15: Элемент entry не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(observation)=1">У3-15.1: Элемент entry ОБЯЗАН содержать один [1..1] элемент observation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='12669']/observation">
			<assert test="count(@nullFlavor)=0">У3-15.1: Элемент observation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='OBS'">У3-15.1: Элемент observation обязан содержать один атрибут @classCode со значением "OBS"</assert>
			<assert test="@moodCode='EVN'">У3-15.1: Элемент observation обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(code)=1">У3-15.1.1: Элемент observation ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(text)>=0 and count(text)&lt;=1">У3-15.1.2: Элемент observation МОЖЕТ содержать не более одного [0..1] элемента text</assert>
			<assert test="count(entryRelationship[act/code/@codeSystem='1.2.643.5.1.13.13.99.2.197'])>=0">У3-15.1.3: Элемент observation МОЖЕТ содержать произвольное количество [0..*] элементов entryRelationship</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='12669']/observation/code">
			<assert test="count(@nullFlavor)=0">У3-15.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='12669'">У3-15.1.1: Элемент code обязан содержать один атрибут @code со значением "12669"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.166','1.2.643.5.1.13.2.1.1.1504.41','1.2.643.5.1.13.13.11.1380']">У3-15.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.166"</assert>
			<assert test="@codeSystemName!=''">У3-15.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У3-15.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-15.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='12669']/observation/text">
			<assert test="count(@nullFlavor)=0">У3-15.1.2: Элемент text не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У3-15.1.2: Элемент text должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='12669']/observation/entryRelationship[act/code/@codeSystem='1.2.643.5.1.13.13.99.2.197']">
			<assert test="count(@nullFlavor)=0">У3-15.1.3: Элемент entryRelationship не должен иметь атрибут @nullFlavor</assert>
			<assert test="@typeCode='REFR'">У3-15.1.3: Элемент entryRelationship обязан содержать один атрибут @typeCode со значением "REFR"</assert>
			<assert test="@inversionInd='false'">У3-15.1.3: Элемент entryRelationship обязан содержать один атрибут @inversionInd со значением "false"</assert>
			<assert test="count(act[code/@codeSystem='1.2.643.5.1.13.13.99.2.197'])=1">У3-15.1.3.1: Элемент entryRelationship ОБЯЗАН содержать один [1..1] элемент act</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='12669']/observation/entryRelationship[act/code/@codeSystem='1.2.643.5.1.13.13.99.2.197']/act[code/@codeSystem='1.2.643.5.1.13.13.99.2.197']">
			<assert test="count(@nullFlavor)=0">У3-15.1.3.1: Элемент act не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='ACT'">У3-15.1.3.1: Элемент act обязан содержать один атрибут @classCode со значением "ACT"</assert>
			<assert test="@moodCode='EVN'">У3-15.1.3.1: Элемент act обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(id[substring(@root, string-length(@root) - 2)='.52'])=1">У3-15.1.3.1.1: Элемент act ОБЯЗАН содержать один [1..1] элемент id (Элемент id обязан содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.52)</assert>
			<assert test="count(code)=1">У3-15.1.3.1.2: Элемент act ОБЯЗАН содержать один [1..1] элемент code</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='12669']/observation/entryRelationship[act/code/@codeSystem='1.2.643.5.1.13.13.99.2.197']/act[code/@codeSystem='1.2.643.5.1.13.13.99.2.197']/id[substring(@root, string-length(@root) - 2)='.52']">
			<assert test="count(@nullFlavor)=0">У3-15.1.3.1.1: Элемент id не должен иметь атрибут @nullFlavor</assert>
			<assert test="@root!=''">У3-15.1.3.1.1: Элемент id обязан содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.52</assert>
			<assert test="matches(@root,'^[0-2](\.([1-9][0-9]*|0))+\.52$')">У3-15.1.3.1.1: Элемент id обязан содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.52</assert>
			<assert test="@extension!=''">У3-15.1.3.1.1: Элемент id обязан содержать один атрибут @extension с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@code='12669']/observation/entryRelationship[act/code/@codeSystem='1.2.643.5.1.13.13.99.2.197']/act[code/@codeSystem='1.2.643.5.1.13.13.99.2.197']/code">
			<assert test="count(@nullFlavor)=0">У3-15.1.3.1.2: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.197','1.2.643.5.1.13.2.1.1.1504.23','1.2.643.5.1.13.13.11.1379']">У3-15.1.3.1.2: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.197"</assert>
			<assert test="@codeSystemName!=''">У3-15.1.3.1.2: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@code=['VITALPARAM','MEDDEVICE']">У3-15.1.3.1.2: Элемент code обязан содержать один атрибут @code с не пустым значением; допустимые значения: "VITALPARAM", "MEDDEVICE"</assert>
			<assert test="@codeSystemVersion!=''">У3-15.1.3.1.2: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У3-15.1.3.1.2: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1148']">
			<assert test="count(@nullFlavor)=0">У3-16: Элемент entry не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(observation)=1">У3-16.1: Элемент entry ОБЯЗАН содержать один [1..1] элемент observation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1148']/observation">
			<assert test="count(@nullFlavor)=0">У3-16.1: Элемент observation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='OBS'">У3-16.1: Элемент observation обязан содержать один атрибут @classCode со значением "OBS"</assert>
			<assert test="@moodCode='EVN'">У3-16.1: Элемент observation обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(code)=1">У3-16.1.1: Элемент observation ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(text)>=0 and count(text)&lt;=1">У3-16.1.2: Элемент observation МОЖЕТ содержать не более одного [0..1] элемента text</assert>
			<assert test="count(effectiveTime)=1">У3-16.1.3: Элемент observation ОБЯЗАН содержать один [1..1] элемент effectiveTime</assert>
			<assert test="count(value)>=0 and count(value)&lt;=1">У3-16.1.4: Элемент observation МОЖЕТ содержать не более одного [0..1] элемента value</assert>
			<assert test="count(entryRelationship[act/code/@code='VITALPARAM'])>=0">У3-16.1.5: Элемент observation МОЖЕТ содержать произвольное количество [0..*] элементов entryRelationship</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1148']/observation/code">
			<assert test="count(@nullFlavor)=0">У3-16.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@codeSystem='1.2.643.5.1.13.13.99.2.1148'">У3-16.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.1148"</assert>
			<assert test="@codeSystemName!=''">У3-16.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@code!=''">У3-16.1.1: Элемент code обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-16.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У3-16.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1148']/observation/text">
			<assert test="count(@nullFlavor)=0">У3-16.1.2: Элемент text не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У3-16.1.2: Элемент text должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1148']/observation/effectiveTime">
			<assert test="count(@nullFlavor)=0">У3-16.1.3: Элемент effectiveTime не должен иметь атрибут @nullFlavor</assert>
			<assert test="@value!=''">У3-16.1.3: Элемент effectiveTime обязан содержать один атрибут @value с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1148']/observation/value">
			<assert test="count(@nullFlavor)=0">У3-16.1.4: Элемент value не должен иметь атрибут @nullFlavor</assert>
			<assert test="@xsi:type=['PQ','ST','REAL','INT']">У3-16.1.4: Элемент value обязан содержать один атрибут @xsi:type с не пустым значением; допустимые значения: "PQ", "ST", "REAL", "INT"</assert>
			<assert test="count(translation[@codeSystem='1.2.643.5.1.13.13.11.1358'])>=0 and count(translation[@codeSystem='1.2.643.5.1.13.13.11.1358'])&lt;=1">У3-16.1.4.1: Элемент value МОЖЕТ содержать не более одного [0..1] элемента translation</assert>
		</rule>
	</pattern>
	<!-- Альтернатива У3-16.1.4.1 -->
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1148']/observation/value[@xsi:type='PQ']">
			<assert test="count(translation[@codeSystem='1.2.643.5.1.13.13.11.1358'])=1">У3-16.1.4.1: Элемент value/translation обязан быть представлен</assert>
		</rule>
	</pattern>
	<!-- Альтернатива У3-16.1.4.1 -->
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1148']/observation/value[@xsi:type!='PQ']">
			<assert test="count(translation[@codeSystem='1.2.643.5.1.13.13.11.1358'])=0">У3-16.1.4.1: Элемент value/translation должен отсутствовать</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1148']/observation/value/translation[@codeSystem='1.2.643.5.1.13.13.11.1358']">
			<assert test="count(@nullFlavor)=0">У3-16.1.4.1: Элемент translation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.11.1358','1.2.643.5.1.13.13.11.1031']">У3-16.1.4.1: Элемент translation обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.11.1358"</assert>
			<assert test="@codeSystemName!=''">У3-16.1.4.1: Элемент translation обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@value!=''">У3-16.1.4.1: Элемент translation обязан содержать один атрибут @value с не пустым значением</assert>
			<assert test="@code!=''">У3-16.1.4.1: Элемент translation обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-16.1.4.1: Элемент translation обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У3-16.1.4.1: Элемент translation обязан содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1148']/observation/entryRelationship[act/code/@code='VITALPARAM']">
			<assert test="count(@nullFlavor)=0">У3-16.1.5: Элемент entryRelationship не должен иметь атрибут @nullFlavor</assert>
			<assert test="@typeCode='REFR'">У3-16.1.5: Элемент entryRelationship обязан содержать один атрибут @typeCode со значением "REFR"</assert>
			<assert test="@inversionInd='false'">У3-16.1.5: Элемент entryRelationship обязан содержать один атрибут @inversionInd со значением "false"</assert>
			<assert test="count(act[code/@code='VITALPARAM'])=1">У3-16.1.5.1: Элемент entryRelationship ОБЯЗАН содержать один [1..1] элемент act</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1148']/observation/entryRelationship[act/code/@code='VITALPARAM']/act[code/@code='VITALPARAM']">
			<assert test="count(@nullFlavor)=0">У3-16.1.5.1: Элемент act не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='ACT'">У3-16.1.5.1: Элемент act обязан содержать один атрибут @classCode со значением "ACT"</assert>
			<assert test="@moodCode='EVN'">У3-16.1.5.1: Элемент act обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(id[substring(@root, string-length(@root) - 2)='.52'])=1">У3-16.1.5.1.1: Элемент act ОБЯЗАН содержать один [1..1] элемент id (Элемент id обязан содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.52)</assert>
			<assert test="count(code)=1">У3-16.1.5.1.2: Элемент act ОБЯЗАН содержать один [1..1] элемент code</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1148']/observation/entryRelationship[act/code/@code='VITALPARAM']/act[code/@code='VITALPARAM']/id[substring(@root, string-length(@root) - 2)='.52']">
			<assert test="count(@nullFlavor)=0">У3-16.1.5.1.1: Элемент id не должен иметь атрибут @nullFlavor</assert>
			<assert test="@root!=''">У3-16.1.5.1.1: Элемент id обязан содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.52</assert>
			<assert test="matches(@root,'^[0-2](\.([1-9][0-9]*|0))+\.52$')">У3-16.1.5.1.1: Элемент id обязан содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.52</assert>
			<assert test="@extension!=''">У3-16.1.5.1.1: Элемент id обязан содержать один атрибут @extension с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESDIST']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.1148']/observation/entryRelationship[act/code/@code='VITALPARAM']/act[code/@code='VITALPARAM']/code">
			<assert test="count(@nullFlavor)=0">У3-16.1.5.1.2: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='VITALPARAM'">У3-16.1.5.1.2: Элемент code обязан содержать один атрибут @code со значением "VITALPARAM"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.197','1.2.643.5.1.13.2.1.1.1504.23','1.2.643.5.1.13.13.11.1379']">У3-16.1.5.1.2: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.197"</assert>
			<assert test="@codeSystemName!=''">У3-16.1.5.1.2: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У3-16.1.5.1.2: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-16.1.5.1.2: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='ANAM']">
			<assert test="count(@nullFlavor)=0">У2-4: Элемент component не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(section)=1">У2-4.1: Элемент component ОБЯЗАН содержать один [1..1] элемент section</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='ANAM']/section">
			<assert test="count(@nullFlavor)=0">У2-4.1: Элемент section не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(code)=1">У2-4.1.1: Элемент section ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(entry[observation/code/@code='4102'])=1">У3-17: Элемент section ОБЯЗАН содержать один [1..1] элемент entry</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='ANAM']/section/code">
			<assert test="count(@nullFlavor)=0">У2-4.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='ANAM'">У2-4.1.1: Элемент code обязан содержать один атрибут @code со значением "ANAM"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.197','1.2.643.5.1.13.2.1.1.1504.23','1.2.643.5.1.13.13.11.1379']">У2-4.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.197"</assert>
			<assert test="@codeSystemName!=''">У2-4.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У2-4.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У2-4.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='ANAM']/section/entry[observation/code/@code='4102']">
			<assert test="count(@nullFlavor)=0">У3-17: Элемент entry не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(observation)=1">У3-17.1: Элемент entry ОБЯЗАН содержать один [1..1] элемент observation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='ANAM']/section/entry[observation/code/@code='4102']/observation">
			<assert test="count(@nullFlavor)=0">У3-17.1: Элемент observation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='OBS'">У3-17.1: Элемент observation обязан содержать один атрибут @classCode со значением "OBS"</assert>
			<assert test="@moodCode='EVN'">У3-17.1: Элемент observation обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(code)=1">У3-17.1.1: Элемент observation ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(value)=1">У3-17.1.2: Элемент observation ОБЯЗАН содержать один [1..1] элемент value</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='ANAM']/section/entry[observation/code/@code='4102']/observation/code">
			<assert test="count(@nullFlavor)=0">У3-17.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='4102'">У3-17.1.1: Элемент code обязан содержать один атрибут @code со значением "4102"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.166','1.2.643.5.1.13.2.1.1.1504.41','1.2.643.5.1.13.13.11.1380']">У3-17.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.166"</assert>
			<assert test="@codeSystemName!=''">У3-17.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У3-17.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-17.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='ANAM']/section/entry[observation/code/@code='4102']/observation/value">
			<assert test="count(@nullFlavor)=0">У3-17.1.2: Элемент value не должен иметь атрибут @nullFlavor</assert>
			<assert test="@xsi:type='ST'">У3-17.1.2: Элемент value обязан содержать один атрибут @xsi:type со значением "ST"</assert>
			<assert test=".!=''">У3-17.1.2: Элемент value должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='LANAM']">
			<assert test="count(@nullFlavor)=0">У2-5: Элемент component не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(section)=1">У2-5.1: Элемент component ОБЯЗАН содержать один [1..1] элемент section</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='LANAM']/section">
			<assert test="count(@nullFlavor)=0">У2-5.1: Элемент section не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(code)=1">У2-5.1.1: Элемент section ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(entry[observation/code/@code='4103'])=1">У3-18: Элемент section ОБЯЗАН содержать один [1..1] элемент entry</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='LANAM']/section/code">
			<assert test="count(@nullFlavor)=0">У2-5.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='LANAM'">У2-5.1.1: Элемент code обязан содержать один атрибут @code со значением "LANAM"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.197','1.2.643.5.1.13.2.1.1.1504.23','1.2.643.5.1.13.13.11.1379']">У2-5.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.197"</assert>
			<assert test="@codeSystemName!=''">У2-5.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У2-5.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У2-5.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='LANAM']/section/entry[observation/code/@code='4103']">
			<assert test="count(@nullFlavor)=0">У3-18: Элемент entry не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(observation)=1">У3-18.1: Элемент entry ОБЯЗАН содержать один [1..1] элемент observation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='LANAM']/section/entry[observation/code/@code='4103']/observation">
			<assert test="count(@nullFlavor)=0">У3-18.1: Элемент observation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='OBS'">У3-18.1: Элемент observation обязан содержать один атрибут @classCode со значением "OBS"</assert>
			<assert test="@moodCode='EVN'">У3-18.1: Элемент observation обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(code)=1">У3-18.1.1: Элемент observation ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(value)=1">У3-18.1.2: Элемент observation ОБЯЗАН содержать один [1..1] элемент value</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='LANAM']/section/entry[observation/code/@code='4103']/observation/code">
			<assert test="count(@nullFlavor)=0">У3-18.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='4103'">У3-18.1.1: Элемент code обязан содержать один атрибут @code со значением "4103"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.166','1.2.643.5.1.13.2.1.1.1504.41','1.2.643.5.1.13.13.11.1380']">У3-18.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.166"</assert>
			<assert test="@codeSystemName!=''">У3-18.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У3-18.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-18.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='LANAM']/section/entry[observation/code/@code='4103']/observation/value">
			<assert test="count(@nullFlavor)=0">У3-18.1.2: Элемент value не должен иметь атрибут @nullFlavor</assert>
			<assert test="@xsi:type='ST'">У3-18.1.2: Элемент value обязан содержать один атрибут @xsi:type со значением "ST"</assert>
			<assert test=".!=''">У3-18.1.2: Элемент value должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DGN']">
			<assert test="count(@nullFlavor)=0">У2-6: Элемент component не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(section)=1">У2-6.1: Элемент component ОБЯЗАН содержать один [1..1] элемент section</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DGN']/section">
			<assert test="count(@nullFlavor)=0">У2-6.1: Элемент section не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(code)=1">У2-6.1.1: Элемент section ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(entry[observation/code/@codeSystem='1.2.643.5.1.13.13.11.1077'])>=1">У3-19: Элемент section ОБЯЗАН содержать не менее одного [1..*] элемента entry</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DGN']/section/code">
			<assert test="count(@nullFlavor)=0">У2-6.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='DGN'">У2-6.1.1: Элемент code обязан содержать один атрибут @code со значением "DGN"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.197','1.2.643.5.1.13.2.1.1.1504.23','1.2.643.5.1.13.13.11.1379']">У2-6.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.197"</assert>
			<assert test="@codeSystemName!=''">У2-6.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У2-6.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У2-6.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DGN']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.11.1077']">
			<assert test="count(@nullFlavor)=0">У3-19: Элемент entry не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(observation)=1">У3-19.1: Элемент entry ОБЯЗАН содержать один [1..1] элемент observation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DGN']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.11.1077']/observation">
			<assert test="count(@nullFlavor)=0">У3-19.1: Элемент observation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='OBS'">У3-19.1: Элемент observation обязан содержать один атрибут @classCode со значением "OBS"</assert>
			<assert test="@moodCode='EVN'">У3-19.1: Элемент observation обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(code)=1">У3-19.1.1: Элемент observation ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(text)>=0 and count(text)&lt;=1">У3-19.1.2: Элемент observation МОЖЕТ содержать не более одного [0..1] элемента text</assert>
			<assert test="count(effectiveTime)>=0 and count(effectiveTime)&lt;=1">У3-19.1.3: Элемент observation МОЖЕТ содержать не более одного [0..1] элемента effectiveTime</assert>
			<assert test="count(value)=1">У3-19.1.4: Элемент observation ОБЯЗАН содержать один [1..1] элемент value</assert>
			<assert test="count(entryRelationship[observation/code/@code='7026'])>=0 and count(entryRelationship[observation/code/@code='7026'])&lt;=1">У3-19.1.5: Элемент observation МОЖЕТ содержать не более одного [0..1] элемента entryRelationship</assert>
			<assert test="count(entryRelationship[observation/code/@code='12014'])>=0 and count(entryRelationship[observation/code/@code='12014'])&lt;=1">У3-19.1.6: Элемент observation МОЖЕТ содержать не более одного [0..1] элемента entryRelationship</assert>
			<assert test="count(entryRelationship[observation/code/@code='12120'])>=0 and count(entryRelationship[observation/code/@code='12120'])&lt;=1">У3-19.1.7: Элемент observation МОЖЕТ содержать не более одного [0..1] элемента entryRelationship</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DGN']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.11.1077']/observation/code">
			<assert test="count(@nullFlavor)=0">У3-19.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.11.1077','1.2.643.5.1.13.2.1.1.1504.4']">У3-19.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.11.1077"</assert>
			<assert test="@codeSystemName!=''">У3-19.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@code!=''">У3-19.1.1: Элемент code обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-19.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У3-19.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DGN']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.11.1077']/observation/text">
			<assert test="count(@nullFlavor)=0">У3-19.1.2: Элемент text не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У3-19.1.2: Элемент text должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DGN']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.11.1077']/observation/effectiveTime">
			<assert test="count(@nullFlavor)=0">У3-19.1.3: Элемент effectiveTime не должен иметь атрибут @nullFlavor</assert>
			<assert test="@value!=''">У3-19.1.3: Элемент effectiveTime обязан содержать один атрибут @value с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DGN']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.11.1077']/observation/value">
			<assert test="count(@nullFlavor)=0">У3-19.1.4: Элемент value не должен иметь атрибут @nullFlavor</assert>
			<assert test="@xsi:type='CD'">У3-19.1.4: Элемент value обязан содержать один атрибут @xsi:type со значением "CD"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.11.1005','1.2.643.5.1.13.2.1.1.641','1.2.643.5.1.13.2.1.1.718']">У3-19.1.4: Элемент value обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.11.1005"</assert>
			<assert test="@codeSystemName!=''">У3-19.1.4: Элемент value обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@code!=''">У3-19.1.4: Элемент value обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-19.1.4: Элемент value обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У3-19.1.4: Элемент value обязан содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DGN']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.11.1077']/observation/entryRelationship[observation/code/@code='7026']">
			<assert test="count(@nullFlavor)=0">У3-19.1.5: Элемент entryRelationship не должен иметь атрибут @nullFlavor</assert>
			<assert test="@typeCode='COMP'">У3-19.1.5: Элемент entryRelationship обязан содержать один атрибут @typeCode со значением "COMP"</assert>
			<assert test="count(observation)=1">У3-19.1.5.1: Элемент entryRelationship ОБЯЗАН содержать один [1..1] элемент observation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DGN']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.11.1077']/observation/entryRelationship[observation/code/@code='7026']/observation">
			<assert test="count(@nullFlavor)=0">У3-19.1.5.1: Элемент observation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='OBS'">У3-19.1.5.1: Элемент observation обязан содержать один атрибут @classCode со значением "OBS"</assert>
			<assert test="@moodCode='EVN'">У3-19.1.5.1: Элемент observation обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(code)=1">У3-19.1.5.1.1: Элемент observation ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(value)=1">У3-19.1.5.1.2: Элемент observation ОБЯЗАН содержать один [1..1] элемент value</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DGN']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.11.1077']/observation/entryRelationship[observation/code/@code='7026']/observation/code">
			<assert test="count(@nullFlavor)=0">У3-19.1.5.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='7026'">У3-19.1.5.1.1: Элемент code обязан содержать один атрибут @code со значением "7026"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.166','1.2.643.5.1.13.2.1.1.1504.41','1.2.643.5.1.13.13.11.1380']">У3-19.1.5.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.166"</assert>
			<assert test="@codeSystemName!=''">У3-19.1.5.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У3-19.1.5.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-19.1.5.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DGN']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.11.1077']/observation/entryRelationship[observation/code/@code='7026']/observation/value">
			<assert test="count(@nullFlavor)=0">У3-19.1.5.1.2: Элемент value не должен иметь атрибут @nullFlavor</assert>
			<assert test="@xsi:type='CD'">У3-19.1.5.1.2: Элемент value обязан содержать один атрибут @xsi:type со значением "CD"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.795','1.2.643.5.1.13.13.11.1076']">У3-19.1.5.1.2: Элемент value обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.795"</assert>
			<assert test="@codeSystemName!=''">У3-19.1.5.1.2: Элемент value обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@code!=''">У3-19.1.5.1.2: Элемент value обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-19.1.5.1.2: Элемент value обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У3-19.1.5.1.2: Элемент value обязан содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DGN']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.11.1077']/observation/entryRelationship[observation/code/@code='12014']">
			<assert test="count(@nullFlavor)=0">У3-19.1.6: Элемент entryRelationship не должен иметь атрибут @nullFlavor</assert>
			<assert test="@typeCode='COMP'">У3-19.1.6: Элемент entryRelationship обязан содержать один атрибут @typeCode со значением "COMP"</assert>
			<assert test="count(observation)=1">У3-19.1.6.1: Элемент entryRelationship ОБЯЗАН содержать один [1..1] элемент observation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DGN']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.11.1077']/observation/entryRelationship[observation/code/@code='12014']/observation">
			<assert test="count(@nullFlavor)=0">У3-19.1.6.1: Элемент observation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='OBS'">У3-19.1.6.1: Элемент observation обязан содержать один атрибут @classCode со значением "OBS"</assert>
			<assert test="@moodCode='EVN'">У3-19.1.6.1: Элемент observation обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(code)=1">У3-19.1.6.1.1: Элемент observation ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(value)=1">У3-19.1.6.1.2: Элемент observation ДОЛЖЕН содержать один [1..1] элемент value</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DGN']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.11.1077']/observation/entryRelationship[observation/code/@code='12014']/observation/code">
			<assert test="count(@nullFlavor)=0">У3-19.1.6.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='12014'">У3-19.1.6.1.1: Элемент code обязан содержать один атрибут @code со значением "12014"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.166','1.2.643.5.1.13.2.1.1.1504.41','1.2.643.5.1.13.13.11.1380']">У3-19.1.6.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.166"</assert>
			<assert test="@codeSystemName!=''">У3-19.1.6.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У3-19.1.6.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-19.1.6.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DGN']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.11.1077']/observation/entryRelationship[observation/code/@code='12014']/observation/value[not(@nullFlavor)]">
			<assert test="@xsi:type='CD'">У3-19.1.6.1.2: Элемент value обязан содержать один атрибут @xsi:type со значением "CD"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.11.1049','1.2.643.5.1.13.2.1.1.586']">У3-19.1.6.1.2: Элемент value должен содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.11.1049"</assert>
			<assert test="@codeSystemName!=''">У3-19.1.6.1.2: Элемент value должен содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@code!=''">У3-19.1.6.1.2: Элемент value должен содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-19.1.6.1.2: Элемент value должен содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У3-19.1.6.1.2: Элемент value должен содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DGN']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.11.1077']/observation/entryRelationship[observation/code/@code='12014']/observation/value[@nullFlavor]">
			<assert test="@xsi:type='CD'">У3-19.1.6.1.2: Элемент value обязан содержать один атрибут @xsi:type со значением "CD"</assert>
			<assert test="count(@code)=0">Атрибут @nullFlavor не должен быть представлен совместно с атрибутом @code</assert>
			<assert test="count(@displayName)=0">Атрибут @nullFlavor не должен быть представлен совместно с атрибутом @displayName</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DGN']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.11.1077']/observation/entryRelationship[observation/code/@code='12120']">
			<assert test="count(@nullFlavor)=0">У3-19.1.7: Элемент entryRelationship не должен иметь атрибут @nullFlavor</assert>
			<assert test="@typeCode='COMP'">У3-19.1.7: Элемент entryRelationship обязан содержать один атрибут @typeCode со значением "COMP"</assert>
			<assert test="count(observation)=1">У3-19.1.7.1: Элемент entryRelationship ОБЯЗАН содержать один [1..1] элемент observation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DGN']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.11.1077']/observation/entryRelationship[observation/code/@code='12120']/observation">
			<assert test="count(@nullFlavor)=0">У3-19.1.7.1: Элемент observation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='OBS'">У3-19.1.7.1: Элемент observation обязан содержать один атрибут @classCode со значением "OBS"</assert>
			<assert test="@moodCode='EVN'">У3-19.1.7.1: Элемент observation обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(code)=1">У3-19.1.7.1.1: Элемент observation ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(effectiveTime)>=0 and count(effectiveTime)&lt;=1">У3-19.1.7.1.2: Элемент observation МОЖЕТ содержать не более одного [0..1] элемента effectiveTime</assert>
			<assert test="count(value)=1">У3-19.1.7.1.3: Элемент observation ОБЯЗАН содержать один [1..1] элемент value</assert>
			<assert test="count(entryRelationship[observation/code/@code='12393'])>=0 and count(entryRelationship[observation/code/@code='12393'])&lt;=1">У3-19.1.7.1.4: Элемент observation МОЖЕТ содержать не более одного [0..1] элемента entryRelationship</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DGN']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.11.1077']/observation/entryRelationship[observation/code/@code='12120']/observation/code">
			<assert test="count(@nullFlavor)=0">У3-19.1.7.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='12120'">У3-19.1.7.1.1: Элемент code обязан содержать один атрибут @code со значением "12120"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.166','1.2.643.5.1.13.2.1.1.1504.41','1.2.643.5.1.13.13.11.1380']">У3-19.1.7.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.166"</assert>
			<assert test="@codeSystemName!=''">У3-19.1.7.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У3-19.1.7.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-19.1.7.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DGN']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.11.1077']/observation/entryRelationship[observation/code/@code='12120']/observation/effectiveTime">
			<assert test="count(@nullFlavor)=0">У3-19.1.7.1.2: Элемент effectiveTime не должен иметь атрибут @nullFlavor</assert>
			<assert test="@value!=''">У3-19.1.7.1.2: Элемент effectiveTime обязан содержать один атрибут @value с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DGN']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.11.1077']/observation/entryRelationship[observation/code/@code='12120']/observation/value">
			<assert test="count(@nullFlavor)=0">У3-19.1.7.1.3: Элемент value не должен иметь атрибут @nullFlavor</assert>
			<assert test="@xsi:type='CD'">У3-19.1.7.1.3: Элемент value обязан содержать один атрибут @xsi:type со значением "CD"</assert>
			<assert test="@codeSystem='1.2.643.5.1.13.13.99.2.770'">У3-19.1.7.1.3: Элемент value обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.770"</assert>
			<assert test="@codeSystemName!=''">У3-19.1.7.1.3: Элемент value обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@code!=''">У3-19.1.7.1.3: Элемент value обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-19.1.7.1.3: Элемент value обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У3-19.1.7.1.3: Элемент value обязан содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DGN']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.11.1077']/observation/entryRelationship[observation/code/@code='12120']/observation/entryRelationship[observation/code/@code='12393']">
			<assert test="count(@nullFlavor)=0">У3-19.1.7.1.4: Элемент entryRelationship не должен иметь атрибут @nullFlavor</assert>
			<assert test="@typeCode='COMP'">У3-19.1.7.1.4: Элемент entryRelationship обязан содержать один атрибут @typeCode со значением "COMP"</assert>
			<assert test="count(observation)=1">У3-19.1.7.1.4.1: Элемент entryRelationship ОБЯЗАН содержать один [1..1] элемент observation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DGN']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.11.1077']/observation/entryRelationship[observation/code/@code='12120']/observation/entryRelationship[observation/code/@code='12393']/observation">
			<assert test="count(@nullFlavor)=0">У3-19.1.7.1.4.1: Элемент observation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='OBS'">У3-19.1.7.1.4.1: Элемент observation обязан содержать один атрибут @classCode со значением "OBS"</assert>
			<assert test="@moodCode='EVN'">У3-19.1.7.1.4.1: Элемент observation обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(code)=1">У3-19.1.7.1.4.1.1: Элемент observation ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(value)=1">У3-19.1.7.1.4.1.2: Элемент observation ОБЯЗАН содержать один [1..1] элемент value</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DGN']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.11.1077']/observation/entryRelationship[observation/code/@code='12120']/observation/entryRelationship[observation/code/@code='12393']/observation/code">
			<assert test="count(@nullFlavor)=0">У3-19.1.7.1.4.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='12393'">У3-19.1.7.1.4.1.1: Элемент code обязан содержать один атрибут @code со значением "12393"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.166','1.2.643.5.1.13.2.1.1.1504.41','1.2.643.5.1.13.13.11.1380']">У3-19.1.7.1.4.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.166"</assert>
			<assert test="@codeSystemName!=''">У3-19.1.7.1.4.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У3-19.1.7.1.4.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-19.1.7.1.4.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DGN']/section/entry[observation/code/@codeSystem='1.2.643.5.1.13.13.11.1077']/observation/entryRelationship[observation/code/@code='12120']/observation/entryRelationship[observation/code/@code='12393']/observation/value">
			<assert test="count(@nullFlavor)=0">У3-19.1.7.1.4.1.2: Элемент value не должен иметь атрибут @nullFlavor</assert>
			<assert test="@xsi:type='INT'">У3-19.1.7.1.4.1.2: Элемент value обязан содержать один атрибут @xsi:type со значением "INT"</assert>
			<assert test="@value!=''">У3-19.1.7.1.4.1.2: Элемент value обязан содержать один атрибут @value с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DRUG']">
			<assert test="count(@nullFlavor)=0">У2-7: Элемент component не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(section)=1">У2-7.1: Элемент component ОБЯЗАН содержать один [1..1] элемент section</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DRUG']/section">
			<assert test="count(@nullFlavor)=0">У2-7.1: Элемент section не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(code)=1">У2-7.1.1: Элемент section ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(entry[substanceAdministration/consumable/manufacturedProduct/manufacturedMaterial/@classCode='MMAT'])>=1">У3-20: Элемент section ОБЯЗАН содержать не менее одного [1..*] элемента entry</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DRUG']/section/code">
			<assert test="count(@nullFlavor)=0">У2-7.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='DRUG'">У2-7.1.1: Элемент code обязан содержать один атрибут @code со значением "DRUG"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.197','1.2.643.5.1.13.2.1.1.1504.23','1.2.643.5.1.13.13.11.1379']">У2-7.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.197"</assert>
			<assert test="@codeSystemName!=''">У2-7.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У2-7.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У2-7.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DRUG']/section/entry[substanceAdministration/consumable/manufacturedProduct/manufacturedMaterial/@classCode='MMAT']">
			<assert test="count(@nullFlavor)=0">У3-20: Элемент entry не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(substanceAdministration)=1">У3-20.1: Элемент entry ОБЯЗАН содержать один [1..1] элемент substanceAdministration</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DRUG']/section/entry[substanceAdministration/consumable/manufacturedProduct/manufacturedMaterial/@classCode='MMAT']/substanceAdministration">
			<assert test="count(@nullFlavor)=0">У3-20.1: Элемент substanceAdministration не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='SBADM'">У3-20.1: Элемент substanceAdministration обязан содержать один атрибут @classCode со значением "SBADM"</assert>
			<assert test="@moodCode='EVN'">У3-20.1: Элемент substanceAdministration обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(code)=1">У3-20.1.1: Элемент substanceAdministration ДОЛЖЕН содержать один [1..1] элемент code</assert>
			<assert test="count(text)>=0 and count(text)&lt;=1">У3-20.1.2: Элемент substanceAdministration МОЖЕТ содержать не более одного [0..1] элемента text</assert>
			<assert test="count(effectiveTime[@xsi:type='IVL_TS'])=1">У3-20.1.3: Элемент substanceAdministration ДОЛЖЕН содержать один [1..1] элемент effectiveTime</assert>
			<assert test="count(effectiveTime[@xsi:type='PIVL_TS'])=1">У3-20.1.4: Элемент substanceAdministration ДОЛЖЕН содержать один [1..1] элемент effectiveTime</assert>
			<assert test="count(routeCode)=1">У3-20.1.5: Элемент substanceAdministration ОБЯЗАН содержать один [1..1] элемент routeCode</assert>
			<assert test="count(doseQuantity)=1">У3-20.1.6: Элемент substanceAdministration ОБЯЗАН содержать один [1..1] элемент doseQuantity</assert>
			<assert test="count(administrationUnitCode)>=0 and count(administrationUnitCode)&lt;=1">У3-20.1.7: Элемент substanceAdministration МОЖЕТ содержать не более одного [0..1] элемента administrationUnitCode</assert>
			<assert test="count(consumable)=1">У3-20.1.8: Элемент substanceAdministration ОБЯЗАН содержать один [1..1] элемент consumable</assert>
			<assert test="count(precondition)>=0 and count(precondition)&lt;=1">У3-20.1.9: Элемент substanceAdministration МОЖЕТ содержать не более одного [0..1] элемента precondition</assert>
		</rule>
	</pattern>
	<!-- Альтернатива У3-20.1.7 -->
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DRUG']/section/entry[substanceAdministration/consumable/manufacturedProduct/manufacturedMaterial/@classCode='MMAT']/substanceAdministration[consumable/manufacturedProduct/manufacturedMaterial/code[@nullFlavor]]">
			<assert test="count(administrationUnitCode)=1">У3-20.1.7: Элемент administrationUnitCode обязан быть представлен</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DRUG']/section/entry[substanceAdministration/consumable/manufacturedProduct/manufacturedMaterial/@classCode='MMAT']/substanceAdministration/code">
			<assert test="@nullFlavor='NI'">У3-20.1.1: Элемент code обязан содержать один атрибут @nullFlavor со значением "NI"</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DRUG']/section/entry[substanceAdministration/consumable/manufacturedProduct/manufacturedMaterial/@classCode='MMAT']/substanceAdministration/text">
			<assert test="count(@nullFlavor)=0">У3-20.1.2: Элемент text не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У3-20.1.2: Элемент text должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DRUG']/section/entry[substanceAdministration/consumable/manufacturedProduct/manufacturedMaterial/@classCode='MMAT']/substanceAdministration/effectiveTime[@xsi:type='IVL_TS'][not(@nullFlavor)]">
			<assert test="@xsi:type='IVL_TS'">У3-20.1.3: Элемент effectiveTime обязан содержать один атрибут @xsi:type со значением "IVL_TS"</assert>
			<assert test="count(width)>=0 and count(width)&lt;=1">У3-20.1.3.1: Элемент effectiveTime МОЖЕТ содержать не более одного [0..1] элемента width</assert>
			<assert test="count(low)>=0 and count(low)&lt;=1">У3-20.1.3.2: Элемент effectiveTime МОЖЕТ содержать не более одного [0..1] элемента low</assert>
			<assert test="count(high)>=0 and count(high)&lt;=1">У3-20.1.3.3: Элемент effectiveTime МОЖЕТ содержать не более одного [0..1] элемента high</assert>
			<!-- Альтернатива У3-20.1.3 -->
			<assert test="count(width)=1 or (count(low)=1 and count(high)&lt;=1)">У3-20.1.3.1: Элемент effectiveTime обязан ИЛИ содержать элемент effectiveTime/width, ИЛИ содержать элементы effectiveTime/low и effectiveTime/high</assert>
		</rule>
	</pattern>
	<!-- Альтернатива У3-20.1.3.1 -->
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DRUG']/section/entry[substanceAdministration/consumable/manufacturedProduct/manufacturedMaterial/@classCode='MMAT']/substanceAdministration/effectiveTime[@xsi:type='IVL_TS'][not(@nullFlavor)][width]">
			<assert test="count(low)=0">У3-20.1.3.2: Элемент effectiveTime/low не может быть представлен одновременно с элементом effectiveTime/width</assert>
			<assert test="count(high)=0">У3-20.1.3.3: Элемент effectiveTime/high не может быть представлен одновременно с элементом effectiveTime/width</assert>
		</rule>
	</pattern>
	<!-- Альтернатива У3-20.1.3.2 -->
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DRUG']/section/entry[substanceAdministration/consumable/manufacturedProduct/manufacturedMaterial/@classCode='MMAT']/substanceAdministration/effectiveTime[@xsi:type='IVL_TS'][not(@nullFlavor)][high]">
			<assert test="count(low)=1">У3-20.1.3.2: Элемент effectiveTime/low обязан быть представлен совместно с элементом effectiveTime/high</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DRUG']/section/entry[substanceAdministration/consumable/manufacturedProduct/manufacturedMaterial/@classCode='MMAT']/substanceAdministration/effectiveTime[@xsi:type='IVL_TS'][@nullFlavor]">
			<assert test="@xsi:type='IVL_TS'">У3-20.1.3: Элемент effectiveTime обязан содержать один атрибут @xsi:type со значением "IVL_TS"</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DRUG']/section/entry[substanceAdministration/consumable/manufacturedProduct/manufacturedMaterial/@classCode='MMAT']/substanceAdministration/effectiveTime[@xsi:type='IVL_TS']/width">
			<assert test="count(@nullFlavor)=0">У3-20.1.3.1: Элемент width не должен иметь атрибут @nullFlavor</assert>
			<assert test="@value!=''">У3-20.1.3.1: Элемент width обязан содержать один атрибут @value с не пустым значением</assert>
			<assert test="@unit!=''">У3-20.1.3.1: Элемент width обязан содержать один атрибут @unit с не пустым значением</assert>
			<assert test="count(translation[@codeSystem='1.2.643.5.1.13.13.11.1358'])=1">У3-20.1.3.1.1: Элемент width ОБЯЗАН содержать один [1..1] элемент translation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DRUG']/section/entry[substanceAdministration/consumable/manufacturedProduct/manufacturedMaterial/@classCode='MMAT']/substanceAdministration/effectiveTime[@xsi:type='IVL_TS']/width/translation[@codeSystem='1.2.643.5.1.13.13.11.1358']">
			<assert test="count(@nullFlavor)=0">У3-20.1.3.1.1: Элемент translation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.11.1358','1.2.643.5.1.13.13.11.1031']">У3-20.1.3.1.1: Элемент translation обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.11.1358"</assert>
			<assert test="@codeSystemName!=''">У3-20.1.3.1.1: Элемент translation обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@value!=''">У3-20.1.3.1.1: Элемент translation обязан содержать один атрибут @value с не пустым значением</assert>
			<assert test="@code!=''">У3-20.1.3.1.1: Элемент translation обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@displayName!=''">У3-20.1.3.1.1: Элемент translation обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-20.1.3.1.1: Элемент translation обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DRUG']/section/entry[substanceAdministration/consumable/manufacturedProduct/manufacturedMaterial/@classCode='MMAT']/substanceAdministration/effectiveTime[@xsi:type='IVL_TS']/low">
			<assert test="count(@nullFlavor)=0">У3-20.1.3.2: Элемент low не должен иметь атрибут @nullFlavor</assert>
			<assert test="@value!=''">У3-20.1.3.2: Элемент low обязан содержать один атрибут @value с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DRUG']/section/entry[substanceAdministration/consumable/manufacturedProduct/manufacturedMaterial/@classCode='MMAT']/substanceAdministration/effectiveTime[@xsi:type='IVL_TS']/high">
			<assert test="count(@nullFlavor)=0">У3-20.1.3.3: Элемент high не должен иметь атрибут @nullFlavor</assert>
			<assert test="@value!=''">У3-20.1.3.3: Элемент high обязан содержать один атрибут @value с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DRUG']/section/entry[substanceAdministration/consumable/manufacturedProduct/manufacturedMaterial/@classCode='MMAT']/substanceAdministration/effectiveTime[@xsi:type='PIVL_TS'][not(@nullFlavor)]">
			<assert test="@xsi:type='PIVL_TS'">У3-20.1.4: Элемент effectiveTime обязан содержать один атрибут @xsi:type со значением "PIVL_TS"</assert>
			<assert test="@institutionSpecified=['true','false']">У3-20.1.4: Элемент effectiveTime должен содержать один атрибут @institutionSpecified с не пустым значением</assert>
			<assert test="count(period)=1">У3-20.1.4.1: Элемент effectiveTime ОБЯЗАН содержать один [1..1] элемент period</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DRUG']/section/entry[substanceAdministration/consumable/manufacturedProduct/manufacturedMaterial/@classCode='MMAT']/substanceAdministration/effectiveTime[@xsi:type='PIVL_TS'][@nullFlavor]">
			<assert test="@xsi:type='PIVL_TS'">У3-20.1.4: Элемент effectiveTime обязан содержать один атрибут @xsi:type со значением "PIVL_TS"</assert>
			<assert test="count(@institutionSpecified)=0">Атрибут @nullFlavor не должен быть представлен совместно с атрибутом @institutionSpecified</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DRUG']/section/entry[substanceAdministration/consumable/manufacturedProduct/manufacturedMaterial/@classCode='MMAT']/substanceAdministration/effectiveTime[@xsi:type='PIVL_TS']/period">
			<assert test="count(@nullFlavor)=0">У3-20.1.4.1: Элемент period не должен иметь атрибут @nullFlavor</assert>
			<assert test="@value!=''">У3-20.1.4.1: Элемент period обязан содержать один атрибут @value с не пустым значением</assert>
			<assert test="@unit=['min','h','d','wk','mo','a']">У3-20.1.4.1: Элемент period обязан содержать один атрибут @unit с не пустым значением; допустимые значения: "min", "h", "d", "wk", "mo", "a"</assert>
			<assert test="count(translation[@codeSystem='1.2.643.5.1.13.13.11.1358'])=1">У3-20.1.4.1.1: Элемент period ОБЯЗАН содержать один [1..1] элемент translation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DRUG']/section/entry[substanceAdministration/consumable/manufacturedProduct/manufacturedMaterial/@classCode='MMAT']/substanceAdministration/effectiveTime[@xsi:type='PIVL_TS']/period/translation[@codeSystem='1.2.643.5.1.13.13.11.1358']">
			<assert test="count(@nullFlavor)=0">У3-20.1.4.1.1: Элемент translation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.11.1358','1.2.643.5.1.13.13.11.1031']">У3-20.1.4.1.1: Элемент translation обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.11.1358"</assert>
			<assert test="@codeSystemName!=''">У3-20.1.4.1.1: Элемент translation обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@value!=''">У3-20.1.4.1.1: Элемент translation обязан содержать один атрибут @value с не пустым значением</assert>
			<assert test="@code!=''">У3-20.1.4.1.1: Элемент translation обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@displayName!=''">У3-20.1.4.1.1: Элемент translation обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-20.1.4.1.1: Элемент translation обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<!-- Альтернатива У3-20.1.4.1.1 -->
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DRUG']/section/entry[substanceAdministration/consumable/manufacturedProduct/manufacturedMaterial/@classCode='MMAT']/substanceAdministration/effectiveTime[@xsi:type='PIVL_TS']/period[@unit='min']/translation[@codeSystem='1.2.643.5.1.13.13.11.1358']">
			<assert test="@code='22'">У3-20.1.4.1.1: Элемент translation обязан содержать один атрибут @code со значением "22"</assert>
		</rule>
	</pattern>
	<!-- Альтернатива У3-20.1.4.1.1 -->
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DRUG']/section/entry[substanceAdministration/consumable/manufacturedProduct/manufacturedMaterial/@classCode='MMAT']/substanceAdministration/effectiveTime[@xsi:type='PIVL_TS']/period[@unit='h']/translation[@codeSystem='1.2.643.5.1.13.13.11.1358']">
			<assert test="@code='23'">У3-20.1.4.1.1: Элемент translation обязан содержать один атрибут @code со значением "23"</assert>
		</rule>
	</pattern>
	<!-- Альтернатива У3-20.1.4.1.1 -->
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DRUG']/section/entry[substanceAdministration/consumable/manufacturedProduct/manufacturedMaterial/@classCode='MMAT']/substanceAdministration/effectiveTime[@xsi:type='PIVL_TS']/period[@unit='d']/translation[@codeSystem='1.2.643.5.1.13.13.11.1358']">
			<assert test="@code='24'">У3-20.1.4.1.1: Элемент translation обязан содержать один атрибут @code со значением "24"</assert>
		</rule>
	</pattern>
	<!-- Альтернатива У3-20.1.4.1.1 -->
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DRUG']/section/entry[substanceAdministration/consumable/manufacturedProduct/manufacturedMaterial/@classCode='MMAT']/substanceAdministration/effectiveTime[@xsi:type='PIVL_TS']/period[@unit='wk']/translation[@codeSystem='1.2.643.5.1.13.13.11.1358']">
			<assert test="@code='520'">У3-20.1.4.1.1: Элемент translation обязан содержать один атрибут @code со значением "520"</assert>
		</rule>
	</pattern>
	<!-- Альтернатива У3-20.1.4.1.1 -->
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DRUG']/section/entry[substanceAdministration/consumable/manufacturedProduct/manufacturedMaterial/@classCode='MMAT']/substanceAdministration/effectiveTime[@xsi:type='PIVL_TS']/period[@unit='mo']/translation[@codeSystem='1.2.643.5.1.13.13.11.1358']">
			<assert test="@code='521'">У3-20.1.4.1.1: Элемент translation обязан содержать один атрибут @code со значением "521"</assert>
		</rule>
	</pattern>
	<!-- Альтернатива У3-20.1.4.1.1 -->
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DRUG']/section/entry[substanceAdministration/consumable/manufacturedProduct/manufacturedMaterial/@classCode='MMAT']/substanceAdministration/effectiveTime[@xsi:type='PIVL_TS']/period[@unit='a']/translation[@codeSystem='1.2.643.5.1.13.13.11.1358']">
			<assert test="@code='522'">У3-20.1.4.1.1: Элемент translation обязан содержать один атрибут @code со значением "522"</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DRUG']/section/entry[substanceAdministration/consumable/manufacturedProduct/manufacturedMaterial/@classCode='MMAT']/substanceAdministration/routeCode">
			<assert test="count(@nullFlavor)=0">У3-20.1.5: Элемент routeCode не должен иметь атрибут @nullFlavor</assert>
			<assert test="@codeSystem='1.2.643.5.1.13.13.11.1468'">У3-20.1.5: Элемент routeCode обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.11.1468"</assert>
			<assert test="@codeSystemName!=''">У3-20.1.5: Элемент routeCode обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@code!=''">У3-20.1.5: Элемент routeCode обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-20.1.5: Элемент routeCode обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У3-20.1.5: Элемент routeCode обязан содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DRUG']/section/entry[substanceAdministration/consumable/manufacturedProduct/manufacturedMaterial/@classCode='MMAT']/substanceAdministration/doseQuantity">
			<assert test="count(@nullFlavor)=0">У3-20.1.6: Элемент doseQuantity не должен иметь атрибут @nullFlavor</assert>
			<assert test="@value!=''">У3-20.1.6: Элемент doseQuantity обязан содержать один атрибут @value с не пустым значением</assert>
			<assert test="if (@unit) then @unit!='' else(not(@unit))">У3-20.1.6: Элемент doseQuantity должен содержать один атрибут @unit с не пустым значением</assert>
			<assert test="count(translation[@codeSystem='1.2.643.5.1.13.13.11.1358'])>=0 and count(translation[@codeSystem='1.2.643.5.1.13.13.11.1358'])&lt;=1">У3-20.1.6.1: Элемент doseQuantity МОЖЕТ содержать не более одного [0..1] элемента translation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DRUG']/section/entry[substanceAdministration/consumable/manufacturedProduct/manufacturedMaterial/@classCode='MMAT']/substanceAdministration/doseQuantity/translation[@codeSystem='1.2.643.5.1.13.13.11.1358']">
			<assert test="count(@nullFlavor)=0">У3-20.1.6.1: Элемент translation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.11.1358','1.2.643.5.1.13.13.11.1031']">У3-20.1.6.1: Элемент translation обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.11.1358"</assert>
			<assert test="@codeSystemName!=''">У3-20.1.6.1: Элемент translation обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@value!=''">У3-20.1.6.1: Элемент translation обязан содержать один атрибут @value с не пустым значением</assert>
			<assert test="@code!=''">У3-20.1.6.1: Элемент translation обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-20.1.6.1: Элемент translation обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У3-20.1.6.1: Элемент translation обязан содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<!-- Альтернатива У3-20.1.6 -->
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DRUG']/section/entry[substanceAdministration/consumable/manufacturedProduct/manufacturedMaterial/@classCode='MMAT']/substanceAdministration[consumable/manufacturedProduct/manufacturedMaterial/code[@nullFlavor]]/doseQuantity">
			<assert test="@unit!=''">У3-20.1.6: Элемент doseQuantity обязан содержать один атрибут @unit с не пустым значением</assert>
		</rule>
	</pattern>
	<!-- Альтернатива У3-20.1.6 -->
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DRUG']/section/entry[substanceAdministration/consumable/manufacturedProduct/manufacturedMaterial/@classCode='MMAT']/substanceAdministration[consumable/manufacturedProduct/manufacturedMaterial/code[not(@nullFlavor)]]/doseQuantity">
			<assert test="count(@unit)=0">У3-20.1.6: Элемент doseQuantity не должен иметь атрибут @unit</assert>
		</rule>
	</pattern>
	<!-- Альтернатива У3-20.1.6.1 -->
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DRUG']/section/entry[substanceAdministration/consumable/manufacturedProduct/manufacturedMaterial/@classCode='MMAT']/substanceAdministration/doseQuantity[@unit]">
			<assert test="count(translation[@codeSystem='1.2.643.5.1.13.13.11.1358'])=1">У3-20.1.6.1: Элемент translation обязан быть представлен</assert>
		</rule>
	</pattern>
	<!-- Альтернатива У3-20.1.6.1 -->
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DRUG']/section/entry[substanceAdministration/consumable/manufacturedProduct/manufacturedMaterial/@classCode='MMAT']/substanceAdministration/doseQuantity[not(@unit)]">
			<assert test="count(translation[@codeSystem='1.2.643.5.1.13.13.11.1358'])=0">У3-20.1.6.1: Элемент translation должен отсутствовать</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DRUG']/section/entry[substanceAdministration/consumable/manufacturedProduct/manufacturedMaterial/@classCode='MMAT']/substanceAdministration/administrationUnitCode">
			<assert test="count(@nullFlavor)=0">У3-20.1.7: Элемент administrationUnitCode не должен иметь атрибут @nullFlavor</assert>
			<assert test="@codeSystem='1.2.643.5.1.13.13.11.1466'">У3-20.1.7: Элемент administrationUnitCode обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.11.1466"</assert>
			<assert test="@codeSystemName!=''">У3-20.1.7: Элемент administrationUnitCode обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@code!=''">У3-20.1.7: Элемент administrationUnitCode обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-20.1.7: Элемент administrationUnitCode обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У3-20.1.7: Элемент administrationUnitCode обязан содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DRUG']/section/entry[substanceAdministration/consumable/manufacturedProduct/manufacturedMaterial/@classCode='MMAT']/substanceAdministration/consumable">
			<assert test="count(@nullFlavor)=0">У3-20.1.8: Элемент consumable не должен иметь атрибут @nullFlavor</assert>
			<assert test="@typeCode='CSM'">У3-20.1.8: Элемент consumable обязан содержать один атрибут @typeCode со значением "CSM"</assert>
			<assert test="count(manufacturedProduct)=1">У3-20.1.8.1: Элемент consumable ОБЯЗАН содержать один [1..1] элемент manufacturedProduct</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DRUG']/section/entry[substanceAdministration/consumable/manufacturedProduct/manufacturedMaterial/@classCode='MMAT']/substanceAdministration/consumable/manufacturedProduct">
			<assert test="count(@nullFlavor)=0">У3-20.1.8.1: Элемент manufacturedProduct не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='MANU'">У3-20.1.8.1: Элемент manufacturedProduct обязан содержать один атрибут @classCode со значением "MANU"</assert>
			<assert test="count(manufacturedMaterial)=1">У3-20.1.8.1.1: Элемент manufacturedProduct ОБЯЗАН содержать один [1..1] элемент manufacturedMaterial</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DRUG']/section/entry[substanceAdministration/consumable/manufacturedProduct/manufacturedMaterial/@classCode='MMAT']/substanceAdministration/consumable/manufacturedProduct/manufacturedMaterial">
			<assert test="count(@nullFlavor)=0">У3-20.1.8.1.1: Элемент manufacturedMaterial не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='MMAT'">У3-20.1.8.1.1: Элемент manufacturedMaterial обязан содержать один атрибут @classCode со значением "MMAT"</assert>
			<assert test="@determinerCode='KIND'">У3-20.1.8.1.1: Элемент manufacturedMaterial обязан содержать один атрибут @determinerCode со значением "KIND"</assert>
			<assert test="count(code)=1">У3-20.1.8.1.1.1: Элемент manufacturedMaterial ДОЛЖЕН содержать один [1..1] элемент code</assert>
			<assert test="count(name)>=0 and count(name)&lt;=1">У3-20.1.8.1.1.2: Элемент manufacturedMaterial МОЖЕТ содержать не более одного [0..1] элемента name</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DRUG']/section/entry[substanceAdministration/consumable/manufacturedProduct/manufacturedMaterial/@classCode='MMAT']/substanceAdministration/consumable/manufacturedProduct/manufacturedMaterial/code[not(@nullFlavor)]">
			<assert test="@codeSystem='1.2.643.5.1.13.13.99.2.611'">У3-20.1.8.1.1.1: Элемент code должен содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.611"</assert>
			<assert test="@codeSystemName!=''">У3-20.1.8.1.1.1: Элемент code должен содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@code!=''">У3-20.1.8.1.1.1: Элемент code должен содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-20.1.8.1.1.1: Элемент code должен содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У3-20.1.8.1.1.1: Элемент code должен содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="count(translation[@codeSystem='1.2.643.5.1.13.13.11.1367'])>=0 and count(translation[@codeSystem='1.2.643.5.1.13.13.11.1367'])&lt;=1">У3-20.1.8.1.1.1.1: Элемент code МОЖЕТ содержать не более одного [0..1] элемента translation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DRUG']/section/entry[substanceAdministration/consumable/manufacturedProduct/manufacturedMaterial/@classCode='MMAT']/substanceAdministration/consumable/manufacturedProduct/manufacturedMaterial/code[@nullFlavor]">
			<assert test="count(@code)=0">Атрибут @nullFlavor не должен быть представлен совместно с атрибутом @code</assert>
			<assert test="count(@displayName)=0">Атрибут @nullFlavor не должен быть представлен совместно с атрибутом @displayName</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DRUG']/section/entry[substanceAdministration/consumable/manufacturedProduct/manufacturedMaterial/@classCode='MMAT']/substanceAdministration/consumable/manufacturedProduct/manufacturedMaterial/code/translation[@codeSystem='1.2.643.5.1.13.13.11.1367']">
			<assert test="count(@nullFlavor)=0">У3-20.1.8.1.1.1.1: Элемент translation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.11.1367','1.2.643.5.1.13.2.1.1.644']">У3-20.1.8.1.1.1.1: Элемент translation обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.11.1367"</assert>
			<assert test="@codeSystemName!=''">У3-20.1.8.1.1.1.1: Элемент translation обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@code!=''">У3-20.1.8.1.1.1.1: Элемент translation обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-20.1.8.1.1.1.1: Элемент translation обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У3-20.1.8.1.1.1.1: Элемент translation обязан содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<!-- Альтернатива У3-20.1.8.1.1.1.1 -->
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DRUG']/section/entry[substanceAdministration/consumable/manufacturedProduct/manufacturedMaterial/@classCode='MMAT']/substanceAdministration/consumable/manufacturedProduct/manufacturedMaterial[not(name) and code[@nullFlavor]]">
			<assert test="count(code/translation)=1">У3-20.1.8.1.1.1.1: Элемент code МОЖЕТ содержать не более одного [0..1] элемента translation; Если элемент name не представлен и атрибут code/@nullFlavor представлен, то элемент обязан быть представлен</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DRUG']/section/entry[substanceAdministration/consumable/manufacturedProduct/manufacturedMaterial/@classCode='MMAT']/substanceAdministration/consumable/manufacturedProduct/manufacturedMaterial/name">
			<assert test="count(@nullFlavor)=0">У3-20.1.8.1.1.2: Элемент name не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У3-20.1.8.1.1.2: Элемент name должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DRUG']/section/entry[substanceAdministration/consumable/manufacturedProduct/manufacturedMaterial/@classCode='MMAT']/substanceAdministration/precondition">
			<assert test="count(@nullFlavor)=0">У3-20.1.9: Элемент precondition не должен иметь атрибут @nullFlavor</assert>
			<assert test="@typeCode='PRCN'">У3-20.1.9: Элемент precondition обязан содержать один атрибут @typeCode со значением "PRCN"</assert>
			<assert test="count(criterion)=1">У3-20.1.9.1: Элемент precondition ОБЯЗАН содержать один [1..1] элемент criterion</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DRUG']/section/entry[substanceAdministration/consumable/manufacturedProduct/manufacturedMaterial/@classCode='MMAT']/substanceAdministration/precondition/criterion">
			<assert test="count(@nullFlavor)=0">У3-20.1.9.1: Элемент criterion не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(code)=1">У3-20.1.9.1.1: Элемент criterion ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(value)=1">У3-20.1.9.1.2: Элемент criterion ОБЯЗАН содержать один [1..1] элемент value</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DRUG']/section/entry[substanceAdministration/consumable/manufacturedProduct/manufacturedMaterial/@classCode='MMAT']/substanceAdministration/precondition/criterion/code">
			<assert test="count(@nullFlavor)=0">У3-20.1.9.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='ASSERTION'">У3-20.1.9.1.1: Элемент code обязан содержать один атрибут @code со значением "ASSERTION"</assert>
			<assert test="@codeSystem='2.16.840.1.113883.5.4'">У3-20.1.9.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "2.16.840.1.113883.5.4"</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='DRUG']/section/entry[substanceAdministration/consumable/manufacturedProduct/manufacturedMaterial/@classCode='MMAT']/substanceAdministration/precondition/criterion/value">
			<assert test="count(@nullFlavor)=0">У3-20.1.9.1.2: Элемент value не должен иметь атрибут @nullFlavor</assert>
			<assert test="@xsi:type='ST'">У3-20.1.9.1.2: Элемент value обязан содержать один атрибут @xsi:type со значением "ST"</assert>
			<assert test=".!=''">У3-20.1.9.1.2: Элемент value должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='VITALPARAM']">
			<assert test="count(@nullFlavor)=0">У2-8: Элемент component не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(section)=1">У2-8.1: Элемент component ОБЯЗАН содержать один [1..1] элемент section</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='VITALPARAM']/section">
			<assert test="count(@nullFlavor)=0">У2-8.1: Элемент section не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(code)=1">У2-8.1.1: Элемент section ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(entry[organizer/component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262'])>=1">У3-21: Элемент section ОБЯЗАН содержать не менее одного [1..*] элемента entry</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='VITALPARAM']/section/code">
			<assert test="count(@nullFlavor)=0">У2-8.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='VITALPARAM'">У2-8.1.1: Элемент code обязан содержать один атрибут @code со значением "VITALPARAM"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.197','1.2.643.5.1.13.2.1.1.1504.23','1.2.643.5.1.13.13.11.1379']">У2-8.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.197"</assert>
			<assert test="@codeSystemName!=''">У2-8.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У2-8.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У2-8.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='VITALPARAM']/section/entry[organizer/component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']">
			<assert test="count(@nullFlavor)=0">У3-21: Элемент entry не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(organizer[component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262'])=1">У3-21.1: Элемент entry ОБЯЗАН содержать один [1..1] элемент organizer</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='VITALPARAM']/section/entry[organizer/component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/organizer[component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']">
			<assert test="count(@nullFlavor)=0">У3-21.1: Элемент organizer не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='CLUSTER'">У3-21.1: Элемент organizer обязан содержать один атрибут @classCode со значением "CLUSTER"</assert>
			<assert test="@moodCode='EVN'">У3-21.1: Элемент organizer обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(statusCode)=1">У3-21.1.1: Элемент organizer ОБЯЗАН содержать один [1..1] элемент statusCode</assert>
			<assert test="count(effectiveTime)=1">У3-21.1.2: Элемент organizer ОБЯЗАН содержать один [1..1] элемент effectiveTime</assert>
			<assert test="count(precondition)>=0 and count(precondition)&lt;=1">У3-21.1.3: Элемент organizer МОЖЕТ содержать не более одного [0..1] элемента precondition</assert>
			<assert test="count(component[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262'])>=1 and count(component[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262'])&lt;=2">У3-21.1.4: Элемент organizer ОБЯЗАН содержать от одного до двух [1..2] элементов component</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='VITALPARAM']/section/entry[organizer/component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/organizer[component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/statusCode">
			<assert test="count(@nullFlavor)=0">У3-21.1.1: Элемент statusCode не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='completed'">У3-21.1.1: Элемент statusCode обязан содержать один атрибут @code со значением "completed"</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='VITALPARAM']/section/entry[organizer/component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/organizer[component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/effectiveTime">
			<assert test="count(@nullFlavor)=0">У3-21.1.2: Элемент effectiveTime не должен иметь атрибут @nullFlavor</assert>
			<assert test="@value!=''">У3-21.1.2: Элемент effectiveTime обязан содержать один атрибут @value с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='VITALPARAM']/section/entry[organizer/component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/organizer[component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/precondition">
			<assert test="count(@nullFlavor)=0">У3-21.1.3: Элемент precondition не должен иметь атрибут @nullFlavor</assert>
			<assert test="@typeCode='PRCN'">У3-21.1.3: Элемент precondition обязан содержать один атрибут @typeCode со значением "PRCN"</assert>
			<assert test="count(criterion)=1">У3-21.1.3.1: Элемент precondition ОБЯЗАН содержать один [1..1] элемент criterion</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='VITALPARAM']/section/entry[organizer/component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/organizer[component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/precondition/criterion">
			<assert test="count(@nullFlavor)=0">У3-21.1.3.1: Элемент criterion не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(code)=1">У3-21.1.3.1.1: Элемент criterion ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(value)=1">У3-21.1.3.1.2: Элемент criterion ОБЯЗАН содержать один [1..1] элемент value</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='VITALPARAM']/section/entry[organizer/component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/organizer[component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/precondition/criterion/code">
			<assert test="count(@nullFlavor)=0">У3-21.1.3.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='ASSERTION'">У3-21.1.3.1.1: Элемент code обязан содержать один атрибут @code со значением "ASSERTION"</assert>
			<assert test="@codeSystem='2.16.840.1.113883.5.4'">У3-21.1.3.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "2.16.840.1.113883.5.4"</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='VITALPARAM']/section/entry[organizer/component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/organizer[component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/precondition/criterion/value">
			<assert test="count(@nullFlavor)=0">У3-21.1.3.1.2: Элемент value не должен иметь атрибут @nullFlavor</assert>
			<assert test="@xsi:type='ST'">У3-21.1.3.1.2: Элемент value обязан содержать один атрибут @xsi:type со значением "ST"</assert>
			<assert test=".!=''">У3-21.1.3.1.2: Элемент value должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='VITALPARAM']/section/entry[organizer/component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/organizer[component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/component[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']">
			<assert test="count(@nullFlavor)=0">У3-21.1.4: Элемент component не должен иметь атрибут @nullFlavor</assert>
			<assert test="@typeCode='COMP'">У3-21.1.4: Элемент component обязан содержать один атрибут @typeCode со значением "COMP"</assert>
			<assert test="count(observation)=1">У3-21.1.4.1: Элемент component ОБЯЗАН содержать один [1..1] элемент observation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='VITALPARAM']/section/entry[organizer/component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/organizer[component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/component[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/observation">
			<assert test="count(@nullFlavor)=0">У3-21.1.4.1: Элемент observation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='OBS'">У3-21.1.4.1: Элемент observation обязан содержать один атрибут @classCode со значением "OBS"</assert>
			<assert test="@moodCode='EVN'">У3-21.1.4.1: Элемент observation обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(id[substring(@root, string-length(@root) - 2)='.52'])=1">У3-21.1.4.1.1: Элемент observation ОБЯЗАН содержать один [1..1] элемент id (Элемент id обязан содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.52)</assert>
			<assert test="count(code)=1">У3-21.1.4.1.2: Элемент observation ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(value)=1">У3-21.1.4.1.3: Элемент observation ДОЛЖЕН содержать один [1..1] элемент value</assert>
			<assert test="count(entryRelationship[observation/code/@code='6034'])>=0 and count(entryRelationship[observation/code/@code='6034'])&lt;=1">У3-21.1.4.1.4: Элемент observation МОЖЕТ содержать не более одного [0..1] элемента entryRelationship</assert>
			<assert test="count(entryRelationship[observation/code/@code='8034'])>=0 and count(entryRelationship[observation/code/@code='8034'])&lt;=1">У3-21.1.4.1.5: Элемент observation МОЖЕТ содержать не более одного [0..1] элемента entryRelationship</assert>
			<assert test="count(referenceRange)>=0 and count(referenceRange)&lt;=1">У3-21.1.4.1.6: Элемент observation МОЖЕТ содержать не более одного [0..1] элемента referenceRange</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='VITALPARAM']/section/entry[organizer/component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/organizer[component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/component[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/observation/id[substring(@root, string-length(@root) - 2)='.52']">
			<assert test="count(@nullFlavor)=0">У3-21.1.4.1.1: Элемент id не должен иметь атрибут @nullFlavor</assert>
			<assert test="@root!=''">У3-21.1.4.1.1: Элемент id обязан содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.52</assert>
			<assert test="matches(@root,'^[0-2](\.([1-9][0-9]*|0))+\.52$')">У3-21.1.4.1.1: Элемент id обязан содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.52</assert>
			<assert test="@extension!=''">У3-21.1.4.1.1: Элемент id обязан содержать один атрибут @extension с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='VITALPARAM']/section/entry[organizer/component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/organizer[component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/component[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/observation/code">
			<assert test="count(@nullFlavor)=0">У3-21.1.4.1.2: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.262','1.2.643.5.1.13.13.11.1010']">У3-21.1.4.1.2: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.262"</assert>
			<assert test="@codeSystemName!=''">У3-21.1.4.1.2: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@code!=''">У3-21.1.4.1.2: Элемент code обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-21.1.4.1.2: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У3-21.1.4.1.2: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='VITALPARAM']/section/entry[organizer/component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/organizer[component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/component[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/observation/value[not(@nullFlavor)]">
			<assert test="@xsi:type!=''">У3-21.1.4.1.3: Элемент value обязан содержать один атрибут @xsi:type с не пустым значением</assert>
			<assert test="count(translation[@codeSystem='1.2.643.5.1.13.13.11.1358'])>=0 and count(translation[@codeSystem='1.2.643.5.1.13.13.11.1358'])&lt;=1">У3-21.1.4.1.3.1: Элемент value МОЖЕТ содержать не более одного [0..1] элемента translation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='VITALPARAM']/section/entry[organizer/component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/organizer[component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/component[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/observation/value[@nullFlavor]">
			<assert test="@xsi:type!=''">У3-21.1.4.1.3: Элемент value обязан содержать один атрибут @xsi:type с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='VITALPARAM']/section/entry[organizer/component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/organizer[component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/component[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/observation/value/translation[@codeSystem='1.2.643.5.1.13.13.11.1358']">
			<assert test="count(@nullFlavor)=0">У3-21.1.4.1.3.1: Элемент translation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.11.1358','1.2.643.5.1.13.13.11.1031']">У3-21.1.4.1.3.1: Элемент translation обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.11.1358"</assert>
			<assert test="@codeSystemName!=''">У3-21.1.4.1.3.1: Элемент translation обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@value!=''">У3-21.1.4.1.3.1: Элемент translation обязан содержать один атрибут @value с не пустым значением</assert>
			<assert test="@code!=''">У3-21.1.4.1.3.1: Элемент translation обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@displayName!=''">У3-21.1.4.1.3.1: Элемент translation обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-21.1.4.1.3.1: Элемент translation обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<!-- Альтернатива У3-21.1.4.1.3.1 -->
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='VITALPARAM']/section/entry[organizer/component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/organizer[component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/component[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/observation/value[@xsi:type='PQ'][not(@nullFlavor)]">
			<assert test="count(translation[@codeSystem='1.2.643.5.1.13.13.11.1358'])=1">У3-21.1.4.1.3.1: Элемент value/translation обязан быть представлен</assert>
		</rule>
	</pattern>
	<!-- Альтернатива У3-21.1.4.1.3.1 -->
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='VITALPARAM']/section/entry[organizer/component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/organizer[component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/component[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/observation/value[@xsi:type!='PQ'][not(@nullFlavor)]">
			<assert test="count(translation[@codeSystem='1.2.643.5.1.13.13.11.1358'])=0">У3-21.1.4.1.3.1: Элемент value/translation должен отсутствовать</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='VITALPARAM']/section/entry[organizer/component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/organizer[component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/component[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/observation/entryRelationship[observation/code/@code='6034']">
			<assert test="count(@nullFlavor)=0">У3-21.1.4.1.4: Элемент entryRelationship не должен иметь атрибут @nullFlavor</assert>
			<assert test="@typeCode='COMP'">У3-21.1.4.1.4: Элемент entryRelationship обязан содержать один атрибут @typeCode со значением "COMP"</assert>
			<assert test="count(observation)=1">У3-21.1.4.1.4.1: Элемент entryRelationship ОБЯЗАН содержать один [1..1] элемент observation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='VITALPARAM']/section/entry[organizer/component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/organizer[component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/component[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/observation/entryRelationship[observation/code/@code='6034']/observation">
			<assert test="count(@nullFlavor)=0">У3-21.1.4.1.4.1: Элемент observation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='OBS'">У3-21.1.4.1.4.1: Элемент observation обязан содержать один атрибут @classCode со значением "OBS"</assert>
			<assert test="@moodCode='EVN'">У3-21.1.4.1.4.1: Элемент observation обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(code)=1">У3-21.1.4.1.4.1.1: Элемент observation ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(value)=1">У3-21.1.4.1.4.1.2: Элемент observation ДОЛЖЕН содержать один [1..1] элемент value</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='VITALPARAM']/section/entry[organizer/component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/organizer[component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/component[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/observation/entryRelationship[observation/code/@code='6034']/observation/code">
			<assert test="count(@nullFlavor)=0">У3-21.1.4.1.4.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='6034'">У3-21.1.4.1.4.1.1: Элемент code обязан содержать один атрибут @code со значением "6034"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.166','1.2.643.5.1.13.2.1.1.1504.41','1.2.643.5.1.13.13.11.1380']">У3-21.1.4.1.4.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.166"</assert>
			<assert test="@codeSystemName!=''">У3-21.1.4.1.4.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У3-21.1.4.1.4.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-21.1.4.1.4.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='VITALPARAM']/section/entry[organizer/component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/organizer[component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/component[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/observation/entryRelationship[observation/code/@code='6034']/observation/value[not(@nullFlavor)]">
			<assert test="@xsi:type='CD'">У3-21.1.4.1.4.1.2: Элемент value обязан содержать один атрибут @xsi:type со значением "CD"</assert>
			<assert test="@codeSystem='1.2.643.5.1.13.13.99.2.778'">У3-21.1.4.1.4.1.2: Элемент value должен содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.778"</assert>
			<assert test="@codeSystemName!=''">У3-21.1.4.1.4.1.2: Элемент value должен содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@code!=''">У3-21.1.4.1.4.1.2: Элемент value должен содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-21.1.4.1.4.1.2: Элемент value должен содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У3-21.1.4.1.4.1.2: Элемент value должен содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='VITALPARAM']/section/entry[organizer/component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/organizer[component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/component[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/observation/entryRelationship[observation/code/@code='6034']/observation/value[@nullFlavor]">
			<assert test="@xsi:type='CD'">У3-21.1.4.1.4.1.2: Элемент value обязан содержать один атрибут @xsi:type со значением "CD"</assert>
			<assert test="count(@code)=0">Атрибут @nullFlavor не должен быть представлен совместно с атрибутом @code</assert>
			<assert test="count(@displayName)=0">Атрибут @nullFlavor не должен быть представлен совместно с атрибутом @displayName</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='VITALPARAM']/section/entry[organizer/component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/organizer[component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/component[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/observation/entryRelationship[observation/code/@code='8034']">
			<assert test="count(@nullFlavor)=0">У3-21.1.4.1.5: Элемент entryRelationship не должен иметь атрибут @nullFlavor</assert>
			<assert test="@typeCode='COMP'">У3-21.1.4.1.5: Элемент entryRelationship обязан содержать один атрибут @typeCode со значением "COMP"</assert>
			<assert test="count(observation)=1">У3-21.1.4.1.5.1: Элемент entryRelationship ОБЯЗАН содержать один [1..1] элемент observation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='VITALPARAM']/section/entry[organizer/component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/organizer[component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/component[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/observation/entryRelationship[observation/code/@code='8034']/observation">
			<assert test="count(@nullFlavor)=0">У3-21.1.4.1.5.1: Элемент observation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='OBS'">У3-21.1.4.1.5.1: Элемент observation обязан содержать один атрибут @classCode со значением "OBS"</assert>
			<assert test="@moodCode='EVN'">У3-21.1.4.1.5.1: Элемент observation обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(code)=1">У3-21.1.4.1.5.1.1: Элемент observation ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(value)=1">У3-21.1.4.1.5.1.2: Элемент observation ОБЯЗАН содержать один [1..1] элемент value</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='VITALPARAM']/section/entry[organizer/component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/organizer[component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/component[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/observation/entryRelationship[observation/code/@code='8034']/observation/code">
			<assert test="count(@nullFlavor)=0">У3-21.1.4.1.5.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='8034'">У3-21.1.4.1.5.1.1: Элемент code обязан содержать один атрибут @code со значением "8034"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.166','1.2.643.5.1.13.2.1.1.1504.41','1.2.643.5.1.13.13.11.1380']">У3-21.1.4.1.5.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.166"</assert>
			<assert test="@codeSystemName!=''">У3-21.1.4.1.5.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У3-21.1.4.1.5.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-21.1.4.1.5.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='VITALPARAM']/section/entry[organizer/component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/organizer[component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/component[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/observation/entryRelationship[observation/code/@code='8034']/observation/value">
			<assert test="count(@nullFlavor)=0">У3-21.1.4.1.5.1.2: Элемент value не должен иметь атрибут @nullFlavor</assert>
			<assert test="@xsi:type='INT'">У3-21.1.4.1.5.1.2: Элемент value обязан содержать один атрибут @xsi:type со значением "INT"</assert>
			<assert test="@value!=''">У3-21.1.4.1.5.1.2: Элемент value обязан содержать один атрибут @value с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='VITALPARAM']/section/entry[organizer/component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/organizer[component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/component[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/observation/referenceRange">
			<assert test="count(@nullFlavor)=0">У3-21.1.4.1.6: Элемент referenceRange не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(observationRange)=1">У3-21.1.4.1.6.1: Элемент referenceRange ОБЯЗАН содержать один [1..1] элемент observationRange</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='VITALPARAM']/section/entry[organizer/component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/organizer[component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/component[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/observation/referenceRange/observationRange">
			<assert test="count(@nullFlavor)=0">У3-21.1.4.1.6.1: Элемент observationRange не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(text)=1">У3-21.1.4.1.6.1.1: Элемент observationRange ОБЯЗАН содержать один [1..1] элемент text</assert>
			<assert test="count(value)=1">У3-21.1.4.1.6.1.2: Элемент observationRange ОБЯЗАН содержать один [1..1] элемент value</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='VITALPARAM']/section/entry[organizer/component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/organizer[component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/component[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/observation/referenceRange/observationRange/text">
			<assert test="count(@nullFlavor)=0">У3-21.1.4.1.6.1.1: Элемент text не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У3-21.1.4.1.6.1.1: Элемент text должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='VITALPARAM']/section/entry[organizer/component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/organizer[component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/component[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/observation/referenceRange/observationRange/value">
			<assert test="count(@nullFlavor)=0">У3-21.1.4.1.6.1.2: Элемент value не должен иметь атрибут @nullFlavor</assert>
			<assert test="@xsi:type='IVL_PQ'">У3-21.1.4.1.6.1.2: Элемент value обязан содержать один атрибут @xsi:type со значением "IVL_PQ"</assert>
			<assert test="count(low)=1">У3-21.1.4.1.6.1.2.1: Элемент value ДОЛЖЕН содержать один [1..1] элемент low</assert>
			<assert test="count(high)=1">У3-21.1.4.1.6.1.2.2: Элемент value ДОЛЖЕН содержать один [1..1] элемент high</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='VITALPARAM']/section/entry[organizer/component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/organizer[component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/component[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/observation/referenceRange/observationRange/value/low[not(@nullFlavor)]">
			<assert test="@value!=''">У3-21.1.4.1.6.1.2.1: Элемент low должен содержать один атрибут @value с не пустым значением</assert>
			<assert test="@unit!=''">У3-21.1.4.1.6.1.2.1: Элемент low должен содержать один атрибут @unit с не пустым значением</assert>
			<assert test="count(translation[@codeSystem='1.2.643.5.1.13.13.11.1358'])=1">У3-21.1.4.1.6.1.2.1.1: Элемент low ОБЯЗАН содержать один [1..1] элемент translation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='VITALPARAM']/section/entry[organizer/component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/organizer[component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/component[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/observation/referenceRange/observationRange/value/low[@nullFlavor]">
			<assert test="count(@value)=0">Атрибут @nullFlavor не должен быть представлен совместно с атрибутом @value</assert>
			<assert test="count(@unit)=0">Атрибут @nullFlavor не должен быть представлен совместно с атрибутом @unit</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='VITALPARAM']/section/entry[organizer/component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/organizer[component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/component[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/observation/referenceRange/observationRange/value/low/translation[@codeSystem='1.2.643.5.1.13.13.11.1358']">
			<assert test="count(@nullFlavor)=0">У3-21.1.4.1.6.1.2.1.1: Элемент translation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.11.1358','1.2.643.5.1.13.13.11.1031']">У3-21.1.4.1.6.1.2.1.1: Элемент translation обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.11.1358"</assert>
			<assert test="@codeSystemName!=''">У3-21.1.4.1.6.1.2.1.1: Элемент translation обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@value!=''">У3-21.1.4.1.6.1.2.1.1: Элемент translation обязан содержать один атрибут @value с не пустым значением</assert>
			<assert test="@code!=''">У3-21.1.4.1.6.1.2.1.1: Элемент translation обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@displayName!=''">У3-21.1.4.1.6.1.2.1.1: Элемент translation обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-21.1.4.1.6.1.2.1.1: Элемент translation обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='VITALPARAM']/section/entry[organizer/component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/organizer[component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/component[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/observation/referenceRange/observationRange/value/high[not(@nullFlavor)]">
			<assert test="@value!=''">У3-21.1.4.1.6.1.2.2: Элемент high должен содержать один атрибут @value с не пустым значением</assert>
			<assert test="@unit!=''">У3-21.1.4.1.6.1.2.2: Элемент high должен содержать один атрибут @unit с не пустым значением</assert>
			<assert test="count(translation[@codeSystem='1.2.643.5.1.13.13.11.1358'])=1">У3-21.1.4.1.6.1.2.2.1: Элемент high ОБЯЗАН содержать один [1..1] элемент translation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='VITALPARAM']/section/entry[organizer/component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/organizer[component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/component[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/observation/referenceRange/observationRange/value/high[@nullFlavor]">
			<assert test="count(@value)=0">Атрибут @nullFlavor не должен быть представлен совместно с атрибутом @value</assert>
			<assert test="count(@unit)=0">Атрибут @nullFlavor не должен быть представлен совместно с атрибутом @unit</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='VITALPARAM']/section/entry[organizer/component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/organizer[component/observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/component[observation/code/@codeSystem='1.2.643.5.1.13.13.99.2.262']/observation/referenceRange/observationRange/value/high/translation[@codeSystem='1.2.643.5.1.13.13.11.1358']">
			<assert test="count(@nullFlavor)=0">У3-21.1.4.1.6.1.2.2.1: Элемент translation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.11.1358','1.2.643.5.1.13.13.11.1031']">У3-21.1.4.1.6.1.2.2.1: Элемент translation обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.11.1358"</assert>
			<assert test="@codeSystemName!=''">У3-21.1.4.1.6.1.2.2.1: Элемент translation обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@value!=''">У3-21.1.4.1.6.1.2.2.1: Элемент translation обязан содержать один атрибут @value с не пустым значением</assert>
			<assert test="@code!=''">У3-21.1.4.1.6.1.2.2.1: Элемент translation обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@displayName!=''">У3-21.1.4.1.6.1.2.2.1: Элемент translation обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-21.1.4.1.6.1.2.2.1: Элемент translation обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESINFO']">
			<assert test="count(@nullFlavor)=0">У2-9: Элемент component не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(section)=1">У2-9.1: Элемент component ОБЯЗАН содержать один [1..1] элемент section</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESINFO']/section">
			<assert test="count(@nullFlavor)=0">У2-9.1: Элемент section не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(code)=1">У2-9.1.1: Элемент section ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(entry[observation/code/@code='837'])>=1">У3-22: Элемент section ОБЯЗАН содержать не менее одного [1..*] элемента entry</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESINFO']/section/code">
			<assert test="count(@nullFlavor)=0">У2-9.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='RESINFO'">У2-9.1.1: Элемент code обязан содержать один атрибут @code со значением "RESINFO"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.197','1.2.643.5.1.13.2.1.1.1504.23','1.2.643.5.1.13.13.11.1379']">У2-9.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.197"</assert>
			<assert test="@codeSystemName!=''">У2-9.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У2-9.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У2-9.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESINFO']/section/entry[observation/code/@code='837']">
			<assert test="count(@nullFlavor)=0">У3-22: Элемент entry не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(observation)=1">У3-22.1: Элемент entry ОБЯЗАН содержать один [1..1] элемент observation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESINFO']/section/entry[observation/code/@code='837']/observation">
			<assert test="count(@nullFlavor)=0">У3-22.1: Элемент observation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='OBS'">У3-22.1: Элемент observation обязан содержать один атрибут @classCode со значением "OBS"</assert>
			<assert test="@moodCode='EVN'">У3-22.1: Элемент observation обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(code)=1">У3-22.1.1: Элемент observation ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(text)>=0 and count(text)&lt;=1">У3-22.1.2: Элемент observation МОЖЕТ содержать не более одного [0..1] элемента text</assert>
			<assert test="count(effectiveTime)>=0 and count(effectiveTime)&lt;=1">У3-22.1.3: Элемент observation МОЖЕТ содержать не более одного [0..1] элемента effectiveTime</assert>
			<assert test="count(value)=1">У3-22.1.4: Элемент observation ДОЛЖЕН содержать один [1..1] элемент value</assert>
			<assert test="count(entryRelationship[act/code/@codeSystem='1.2.643.5.1.13.13.99.2.197'])>=0">У3-22.1.5: Элемент observation МОЖЕТ содержать произвольное количество [0..*] элементов entryRelationship</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESINFO']/section/entry[observation/code/@code='837']/observation/code">
			<assert test="count(@nullFlavor)=0">У3-22.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='837'">У3-22.1.1: Элемент code обязан содержать один атрибут @code со значением "837"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.166','1.2.643.5.1.13.2.1.1.1504.41','1.2.643.5.1.13.13.11.1380']">У3-22.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.166"</assert>
			<assert test="@codeSystemName!=''">У3-22.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У3-22.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-22.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<!-- Альтернатива У3-22.1.2, У3-22.1.3 -->
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESINFO']/section/entry[observation/code/@code='837']/observation[value[@nullFlavor]]">
			<assert test="count(text)=1">У3-22.1.2: Если атрибут value/@nullFlavor представлен, то элемент text обязан быть представлен</assert>
			<assert test="count(effectiveTime)=0">У3-22.1.3: Если атрибут value/@nullFlavor представлен, то элемент effectiveTime не должен быть представлен</assert>
		</rule>
	</pattern>
	<!-- Альтернатива У3-22.1.2 -->
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESINFO']/section/entry[observation/code/@code='837']/observation[value[not(@nullFlavor)]]">
			<assert test="count(text)=0">У3-22.1.2: Элемент text не должен быть представлен</assert>
		</rule>
	</pattern>
	<!-- Альтернатива У3-22.1.4 -->
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESINFO']/section/entry[observation/code/@code='837']/observation[text]/value">
			<assert test="count(@nullFlavor)=1">У3-22.1.4: Элемент value обязан иметь атрибут @nullFlavor</assert>
		</rule>
	</pattern>
	<!-- Альтернатива У3-22.1.4 -->
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESINFO']/section/entry[observation/code/@code='837']/observation[not(text)]/value">
			<assert test="count(@nullFlavor)=0">У3-22.1.4: Элемент value не должен иметь атрибут @nullFlavor</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESINFO']/section/entry[observation/code/@code='837']/observation/text">
			<assert test="count(@nullFlavor)=0">У3-22.1.2: Элемент text не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У3-22.1.2: Элемент text должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESINFO']/section/entry[observation/code/@code='837']/observation/effectiveTime">
			<assert test="count(@nullFlavor)=0">У3-22.1.3: Элемент effectiveTime не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(low)=1">У3-22.1.3.1: Элемент effectiveTime ОБЯЗАН содержать один [1..1] элемент low</assert>
			<assert test="count(high)=1">У3-22.1.3.2: Элемент effectiveTime ДОЛЖЕН содержать один [1..1] элемент high</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESINFO']/section/entry[observation/code/@code='837']/observation/effectiveTime/low">
			<assert test="count(@nullFlavor)=0">У3-22.1.3.1: Элемент low не должен иметь атрибут @nullFlavor</assert>
			<assert test="@value!=''">У3-22.1.3.1: Элемент low обязан содержать один атрибут @value с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESINFO']/section/entry[observation/code/@code='837']/observation/effectiveTime/high[not(@nullFlavor)]">
			<assert test="@value!=''">У3-22.1.3.2: Элемент high должен содержать один атрибут @value с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESINFO']/section/entry[observation/code/@code='837']/observation/effectiveTime/high[@nullFlavor]">
			<assert test="count(@value)=0">Атрибут @nullFlavor не должен быть представлен совместно с атрибутом @value</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESINFO']/section/entry[observation/code/@code='837']/observation/value[not(@nullFlavor)]">
			<assert test="@codeSystem='1.2.643.5.1.13.13.99.2.1184'">У3-22.1.4: Элемент value должен содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.1184"</assert>
			<assert test="@codeSystemName!=''">У3-22.1.4: Элемент value должен содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@code!=''">У3-22.1.4: Элемент value должен содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-22.1.4: Элемент value должен содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У3-22.1.4: Элемент value должен содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESINFO']/section/entry[observation/code/@code='837']/observation/value[@nullFlavor]">
			<assert test="count(@code)=0">Атрибут @nullFlavor не должен быть представлен совместно с атрибутом @code</assert>
			<assert test="count(@displayName)=0">Атрибут @nullFlavor не должен быть представлен совместно с атрибутом @displayName</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESINFO']/section/entry[observation/code/@code='837']/observation/entryRelationship[act/code/@codeSystem='1.2.643.5.1.13.13.99.2.197']">
			<assert test="count(@nullFlavor)=0">У3-22.1.5: Элемент entryRelationship не должен иметь атрибут @nullFlavor</assert>
			<assert test="@typeCode='REFR'">У3-22.1.5: Элемент entryRelationship обязан содержать один атрибут @typeCode со значением "REFR"</assert>
			<assert test="@inversionInd='false'">У3-22.1.5: Элемент entryRelationship обязан содержать один атрибут @inversionInd со значением "false"</assert>
			<assert test="count(act[code/@codeSystem='1.2.643.5.1.13.13.99.2.197'])=1">У3-22.1.5.1: Элемент entryRelationship ОБЯЗАН содержать один [1..1] элемент act</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESINFO']/section/entry[observation/code/@code='837']/observation/entryRelationship[act/code/@codeSystem='1.2.643.5.1.13.13.99.2.197']/act[code/@codeSystem='1.2.643.5.1.13.13.99.2.197']">
			<assert test="count(@nullFlavor)=0">У3-22.1.5.1: Элемент act не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='ACT'">У3-22.1.5.1: Элемент act обязан содержать один атрибут @classCode со значением "ACT"</assert>
			<assert test="@moodCode='EVN'">У3-22.1.5.1: Элемент act обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(id[substring(@root, string-length(@root) - 2)='.52'])=1">У3-22.1.5.1.1: Элемент act ОБЯЗАН содержать один [1..1] элемент id (Элемент id обязан содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.52)</assert>
			<assert test="count(code)=1">У3-22.1.5.1.2: Элемент act ОБЯЗАН содержать один [1..1] элемент code</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESINFO']/section/entry[observation/code/@code='837']/observation/entryRelationship[act/code/@codeSystem='1.2.643.5.1.13.13.99.2.197']/act[code/@codeSystem='1.2.643.5.1.13.13.99.2.197']/id[substring(@root, string-length(@root) - 2)='.52']">
			<assert test="count(@nullFlavor)=0">У3-22.1.5.1.1: Элемент id не должен иметь атрибут @nullFlavor</assert>
			<assert test="@root!=''">У3-22.1.5.1.1: Элемент id обязан содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.52</assert>
			<assert test="matches(@root,'^[0-2](\.([1-9][0-9]*|0))+\.52$')">У3-22.1.5.1.1: Элемент id обязан содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.52</assert>
			<assert test="@extension!=''">У3-22.1.5.1.1: Элемент id обязан содержать один атрибут @extension с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='RESINFO']/section/entry[observation/code/@code='837']/observation/entryRelationship[act/code/@codeSystem='1.2.643.5.1.13.13.99.2.197']/act[code/@codeSystem='1.2.643.5.1.13.13.99.2.197']/code">
			<assert test="count(@nullFlavor)=0">У3-22.1.5.1.2: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.197','1.2.643.5.1.13.2.1.1.1504.23','1.2.643.5.1.13.13.11.1379']">У3-22.1.5.1.2: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.197"</assert>
			<assert test="@codeSystemName!=''">У3-22.1.5.1.2: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@code!=''">У3-22.1.5.1.2: Элемент code обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-22.1.5.1.2: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У3-22.1.5.1.2: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='REGIME']">
			<assert test="count(@nullFlavor)=0">У2-10: Элемент component не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(section)=1">У2-10.1: Элемент component ОБЯЗАН содержать один [1..1] элемент section</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='REGIME']/section">
			<assert test="count(@nullFlavor)=0">У2-10.1: Элемент section не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(code)=1">У2-10.1.1: Элемент section ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(entry[observation/code/@code='12667'])>=1">У3-23: Элемент section ОБЯЗАН содержать не менее одного [1..*] элемента entry</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='REGIME']/section/code">
			<assert test="count(@nullFlavor)=0">У2-10.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='REGIME'">У2-10.1.1: Элемент code обязан содержать один атрибут @code со значением "REGIME"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.197','1.2.643.5.1.13.2.1.1.1504.23','1.2.643.5.1.13.13.11.1379']">У2-10.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.197"</assert>
			<assert test="@codeSystemName!=''">У2-10.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У2-10.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У2-10.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='REGIME']/section/entry[observation/code/@code='12667']">
			<assert test="count(@nullFlavor)=0">У3-23: Элемент entry не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(observation)=1">У3-23.1: Элемент entry ОБЯЗАН содержать один [1..1] элемент observation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='REGIME']/section/entry[observation/code/@code='12667']/observation">
			<assert test="count(@nullFlavor)=0">У3-23.1: Элемент observation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='OBS'">У3-23.1: Элемент observation обязан содержать один атрибут @classCode со значением "OBS"</assert>
			<assert test="@moodCode='EVN'">У3-23.1: Элемент observation обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(code)=1">У3-23.1.1: Элемент observation ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(value)=1">У3-23.1.2: Элемент observation ДОЛЖЕН содержать один [1..1] элемент value</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='REGIME']/section/entry[observation/code/@code='12667']/observation/code">
			<assert test="count(@nullFlavor)=0">У3-23.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='12667'">У3-23.1.1: Элемент code обязан содержать один атрибут @code со значением "12667"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.166','1.2.643.5.1.13.2.1.1.1504.41','1.2.643.5.1.13.13.11.1380']">У3-23.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.166"</assert>
			<assert test="@codeSystemName!=''">У3-23.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У3-23.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-23.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='REGIME']/section/entry[observation/code/@code='12667']/observation/value[not(@nullFlavor)]">
			<assert test="@xsi:type='CD'">У3-23.1.2: Элемент value обязан содержать один атрибут @xsi:type со значением "CD"</assert>
			<assert test="@codeSystem='1.2.643.5.1.13.13.99.2.1144'">У3-23.1.2: Элемент value должен содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.1144"</assert>
			<assert test="@codeSystemName!=''">У3-23.1.2: Элемент value должен содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@code!=''">У3-23.1.2: Элемент value должен содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-23.1.2: Элемент value должен содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У3-23.1.2: Элемент value должен содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="count(originalText)>=0 and count(originalText)&lt;=1">У3-23.1.2.1: Элемент value МОЖЕТ содержать не более одного [0..1] элемента originalText</assert>
		</rule>
	</pattern>
	<!-- Альтернатива У3-23.1.2.1 -->
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='REGIME']/section/entry[observation/code/@code='12667']/observation/value[@nullFlavor='OTH']">
			<assert test="count(originalText)=1">У3-23.1.2.1: Элемент value/originalText обязан быть представлен</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='REGIME']/section/entry[observation/code/@code='12667']/observation/value[@nullFlavor]">
			<assert test="@xsi:type='CD'">У3-23.1.2: Элемент value обязан содержать один атрибут @xsi:type со значением "CD"</assert>
			<assert test="count(@code)=0">Атрибут @nullFlavor не должен быть представлен совместно с атрибутом @code</assert>
			<assert test="count(@displayName)=0">Атрибут @nullFlavor не должен быть представлен совместно с атрибутом @displayName</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='REGIME']/section/entry[observation/code/@code='12667']/observation/value/originalText">
			<assert test="count(@nullFlavor)=0">У3-23.1.2.1: Элемент originalText не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У3-23.1.2.1: Элемент originalText должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='SERVICES']">
			<assert test="count(@nullFlavor)=0">У2-11: Элемент component не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(section)=1">У2-11.1: Элемент component ОБЯЗАН содержать один [1..1] элемент section</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='SERVICES']/section">
			<assert test="count(@nullFlavor)=0">У2-11.1: Элемент section не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(code)=1">У2-11.1.1: Элемент section ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(entry[observation/code/@code='12168'])>=1">У3-24: Элемент section ОБЯЗАН содержать не менее одного [1..*] элемента entry</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='SERVICES']/section/code">
			<assert test="count(@nullFlavor)=0">У2-11.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='SERVICES'">У2-11.1.1: Элемент code обязан содержать один атрибут @code со значением "SERVICES"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.197','1.2.643.5.1.13.2.1.1.1504.23','1.2.643.5.1.13.13.11.1379']">У2-11.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.197"</assert>
			<assert test="@codeSystemName!=''">У2-11.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У2-11.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У2-11.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='SERVICES']/section/entry[observation/code/@code='12168']">
			<assert test="count(@nullFlavor)=0">У3-24: Элемент entry не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(observation)=1">У3-24.1: Элемент entry ОБЯЗАН содержать один [1..1] элемент observation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='SERVICES']/section/entry[observation/code/@code='12168']/observation">
			<assert test="count(@nullFlavor)=0">У3-24.1: Элемент observation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='OBS'">У3-24.1: Элемент observation обязан содержать один атрибут @classCode со значением "OBS"</assert>
			<assert test="@moodCode='EVN'">У3-24.1: Элемент observation обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(code)=1">У3-24.1.1: Элемент observation ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(text)>=0 and count(text)&lt;=1">У3-24.1.2: Элемент observation МОЖЕТ содержать не более одного [0..1] элемента text</assert>
			<assert test="count(effectiveTime)=1">У3-24.1.3: Элемент observation ОБЯЗАН содержать один [1..1] элемент effectiveTime</assert>
			<assert test="count(value)=1">У3-24.1.4: Элемент observation ОБЯЗАН содержать один [1..1] элемент value</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='SERVICES']/section/entry[observation/code/@code='12168']/observation/code">
			<assert test="count(@nullFlavor)=0">У3-24.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='12168'">У3-24.1.1: Элемент code обязан содержать один атрибут @code со значением "12168"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.166','1.2.643.5.1.13.2.1.1.1504.41','1.2.643.5.1.13.13.11.1380']">У3-24.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.166"</assert>
			<assert test="@codeSystemName!=''">У3-24.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У3-24.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-24.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='SERVICES']/section/entry[observation/code/@code='12168']/observation/text">
			<assert test="count(@nullFlavor)=0">У3-24.1.2: Элемент text не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У3-24.1.2: Элемент text должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='SERVICES']/section/entry[observation/code/@code='12168']/observation/effectiveTime">
			<assert test="count(@nullFlavor)=0">У3-24.1.3: Элемент effectiveTime не должен иметь атрибут @nullFlavor</assert>
			<assert test="@value!=''">У3-24.1.3: Элемент effectiveTime обязан содержать один атрибут @value с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='SERVICES']/section/entry[observation/code/@code='12168']/observation/value">
			<assert test="count(@nullFlavor)=0">У3-24.1.4: Элемент value не должен иметь атрибут @nullFlavor</assert>
			<assert test="@xsi:type='CD'">У3-24.1.4: Элемент value обязан содержать один атрибут @xsi:type со значением "CD"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.11.1070','1.2.643.5.1.13.2.1.1.473']">У3-24.1.4: Элемент value обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.11.1070"</assert>
			<assert test="@codeSystemName!=''">У3-24.1.4: Элемент value обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@code!=''">У3-24.1.4: Элемент value обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-24.1.4: Элемент value обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У3-24.1.4: Элемент value обязан содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='LINKDOCS']">
			<assert test="count(@nullFlavor)=0">У2-12: Элемент component не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(section)=1">У2-12.1: Элемент component ОБЯЗАН содержать один [1..1] элемент section</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='LINKDOCS']/section">
			<assert test="count(@nullFlavor)=0">У2-12.1: Элемент section не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(code)=1">У2-12.1.1: Элемент section ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(entry[act/code/@codeSystem=['1.2.643.5.1.13.13.99.2.1079','1.2.643.5.1.13.13.11.1522']])>=1">У3-25: Элемент section ОБЯЗАН содержать не менее одного [1..*] элемента entry</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='LINKDOCS']/section/code">
			<assert test="count(@nullFlavor)=0">У2-12.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='LINKDOCS'">У2-12.1.1: Элемент code обязан содержать один атрибут @code со значением "LINKDOCS"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.197','1.2.643.5.1.13.2.1.1.1504.23','1.2.643.5.1.13.13.11.1379']">У2-12.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.197"</assert>
			<assert test="@codeSystemName!=''">У2-12.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У2-12.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У2-12.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='LINKDOCS']/section/entry[act/code/@codeSystem=['1.2.643.5.1.13.13.99.2.1079','1.2.643.5.1.13.13.11.1522']]">
			<assert test="count(@nullFlavor)=0">У3-25: Элемент entry не должен иметь атрибут @nullFlavor</assert>
			<assert test="count(act[code/@codeSystem=['1.2.643.5.1.13.13.99.2.1079','1.2.643.5.1.13.13.11.1522']])=1">У3-25.1: Элемент entry ОБЯЗАН содержать один [1..1] элемент act</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='LINKDOCS']/section/entry[act/code/@codeSystem=['1.2.643.5.1.13.13.99.2.1079','1.2.643.5.1.13.13.11.1522']]/act[code/@codeSystem=['1.2.643.5.1.13.13.99.2.1079','1.2.643.5.1.13.13.11.1522']]">
			<assert test="count(@nullFlavor)=0">У3-25.1: Элемент act не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='ACT'">У3-25.1: Элемент act обязан содержать один атрибут @classCode со значением "ACT"</assert>
			<assert test="@moodCode='EVN'">У3-25.1: Элемент act обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(code)=1">У3-25.1.1: Элемент act ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(text)>=0 and count(text)&lt;=1">У3-25.1.2: Элемент act МОЖЕТ содержать не более одного [0..1] элемента text</assert>
			<assert test="count(effectiveTime)=1">У3-25.1.3: Элемент act ОБЯЗАН содержать один [1..1] элемент effectiveTime</assert>
			<assert test="count(entryRelationship[observation/code/@code='11002'])>=0 and count(entryRelationship[observation/code/@code='11002'])&lt;=1">У3-25.1.4: Элемент act МОЖЕТ содержать не более одного [0..1] элемента entryRelationship</assert>
			<assert test="count(entryRelationship[observation/code/@code='11003'])>=0 and count(entryRelationship[observation/code/@code='11003'])&lt;=1">У3-25.1.5: Элемент act МОЖЕТ содержать не более одного [0..1] элемента entryRelationship</assert>
			<assert test="count(entryRelationship[observation/code/@code='6058'])>=0 and count(entryRelationship[observation/code/@code='6058'])&lt;=1">У3-25.1.6: Элемент act МОЖЕТ содержать не более одного [0..1] элемента entryRelationship</assert>
			<assert test="count(reference)=1">У3-25.1.7: Элемент act ОБЯЗАН содержать один [1..1] элемент reference</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='LINKDOCS']/section/entry[act/code/@codeSystem=['1.2.643.5.1.13.13.99.2.1079','1.2.643.5.1.13.13.11.1522']]/act[code/@codeSystem=['1.2.643.5.1.13.13.99.2.1079','1.2.643.5.1.13.13.11.1522']]/code">
			<assert test="count(@nullFlavor)=0">У3-25.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code!=''">У3-25.1.1: Элемент code обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystem!=''">У3-25.1.1: Элемент code обязан содержать один атрибут @codeSystem с не пустым значением; допустимые значения: "1.2.643.5.1.13.13.99.2.1079", "1.2.643.5.1.13.13.11.1522"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.1079', '1.2.643.5.1.13.13.11.1522','1.2.643.5.1.13.2.1.1.646','1.2.643.5.1.13.13.11.1115','1.2.643.5.1.13.13.99.2.195']">У3-25.1.1: Элемент code обязан содержать один атрибут @codeSystem с не пустым значением; допустимые значения: "1.2.643.5.1.13.13.99.2.1079", "1.2.643.5.1.13.13.11.1522"</assert>
			<assert test="@codeSystemVersion!=''">У3-25.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@codeSystemName!=''">У3-25.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У3-25.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='LINKDOCS']/section/entry[act/code/@codeSystem=['1.2.643.5.1.13.13.99.2.1079','1.2.643.5.1.13.13.11.1522']]/act[code/@codeSystem=['1.2.643.5.1.13.13.99.2.1079','1.2.643.5.1.13.13.11.1522']]/text">
			<assert test="count(@nullFlavor)=0">У3-25.1.2: Элемент text не должен иметь атрибут @nullFlavor</assert>
			<assert test=".!=''">У3-25.1.2: Элемент text должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='LINKDOCS']/section/entry[act/code/@codeSystem=['1.2.643.5.1.13.13.99.2.1079','1.2.643.5.1.13.13.11.1522']]/act[code/@codeSystem=['1.2.643.5.1.13.13.99.2.1079','1.2.643.5.1.13.13.11.1522']]/effectiveTime">
			<assert test="count(@nullFlavor)=0">У3-25.1.3: Элемент effectiveTime не должен иметь атрибут @nullFlavor</assert>
			<assert test="@value!=''">У3-25.1.3: Элемент effectiveTime обязан содержать один атрибут @value с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='LINKDOCS']/section/entry[act/code/@codeSystem=['1.2.643.5.1.13.13.99.2.1079','1.2.643.5.1.13.13.11.1522']]/act[code/@codeSystem=['1.2.643.5.1.13.13.99.2.1079','1.2.643.5.1.13.13.11.1522']]/entryRelationship[observation/code/@code='11002']">
			<assert test="count(@nullFlavor)=0">У3-25.1.4: Элемент entryRelationship не должен иметь атрибут @nullFlavor</assert>
			<assert test="@typeCode='COMP'">У3-25.1.4: Элемент entryRelationship обязан содержать один атрибут @typeCode со значением "COMP"</assert>
			<assert test="count(observation)=1">У3-25.1.4.1: Элемент entryRelationship ОБЯЗАН содержать один [1..1] элемент observation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='LINKDOCS']/section/entry[act/code/@codeSystem=['1.2.643.5.1.13.13.99.2.1079','1.2.643.5.1.13.13.11.1522']]/act[code/@codeSystem=['1.2.643.5.1.13.13.99.2.1079','1.2.643.5.1.13.13.11.1522']]/entryRelationship[observation/code/@code='11002']/observation">
			<assert test="count(@nullFlavor)=0">У3-25.1.4.1: Элемент observation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='OBS'">У3-25.1.4.1: Элемент observation обязан содержать один атрибут @classCode со значением "OBS"</assert>
			<assert test="@moodCode='EVN'">У3-25.1.4.1: Элемент observation обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(code)=1">У3-25.1.4.1.1: Элемент observation ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(value)=1">У3-25.1.4.1.2: Элемент observation ОБЯЗАН содержать один [1..1] элемент value</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='LINKDOCS']/section/entry[act/code/@codeSystem=['1.2.643.5.1.13.13.99.2.1079','1.2.643.5.1.13.13.11.1522']]/act[code/@codeSystem=['1.2.643.5.1.13.13.99.2.1079','1.2.643.5.1.13.13.11.1522']]/entryRelationship[observation/code/@code='11002']/observation/code">
			<assert test="count(@nullFlavor)=0">У3-25.1.4.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='11002'">У3-25.1.4.1.1: Элемент code обязан содержать один атрибут @code со значением "11002"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.166','1.2.643.5.1.13.2.1.1.1504.41','1.2.643.5.1.13.13.11.1380']">У3-25.1.4.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.166"</assert>
			<assert test="@codeSystemName!=''">У3-25.1.4.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У3-25.1.4.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-25.1.4.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='LINKDOCS']/section/entry[act/code/@codeSystem=['1.2.643.5.1.13.13.99.2.1079','1.2.643.5.1.13.13.11.1522']]/act[code/@codeSystem=['1.2.643.5.1.13.13.99.2.1079','1.2.643.5.1.13.13.11.1522']]/entryRelationship[observation/code/@code='11002']/observation/value">
			<assert test="count(@nullFlavor)=0">У3-25.1.4.1.2: Элемент value не должен иметь атрибут @nullFlavor</assert>
			<assert test="@xsi:type='ST'">У3-25.1.4.1.2: Элемент value обязан содержать один атрибут @xsi:type со значением "ST"</assert>
			<assert test=".!=''">У3-25.1.4.1.2: Элемент value должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='LINKDOCS']/section/entry[act/code/@codeSystem=['1.2.643.5.1.13.13.99.2.1079','1.2.643.5.1.13.13.11.1522']]/act[code/@codeSystem=['1.2.643.5.1.13.13.99.2.1079','1.2.643.5.1.13.13.11.1522']]/entryRelationship[observation/code/@code='11003']">
			<assert test="count(@nullFlavor)=0">У3-25.1.5: Элемент entryRelationship не должен иметь атрибут @nullFlavor</assert>
			<assert test="@typeCode='COMP'">У3-25.1.5: Элемент entryRelationship обязан содержать один атрибут @typeCode со значением "COMP"</assert>
			<assert test="count(observation)=1">У3-25.1.5.1: Элемент entryRelationship ОБЯЗАН содержать один [1..1] элемент observation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='LINKDOCS']/section/entry[act/code/@codeSystem=['1.2.643.5.1.13.13.99.2.1079','1.2.643.5.1.13.13.11.1522']]/act[code/@codeSystem=['1.2.643.5.1.13.13.99.2.1079','1.2.643.5.1.13.13.11.1522']]/entryRelationship[observation/code/@code='11003']/observation">
			<assert test="count(@nullFlavor)=0">У3-25.1.5.1: Элемент observation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='OBS'">У3-25.1.5.1: Элемент observation обязан содержать один атрибут @classCode со значением "OBS"</assert>
			<assert test="@moodCode='EVN'">У3-25.1.5.1: Элемент observation обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(code)=1">У3-25.1.5.1.1: Элемент observation ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(value)=1">У3-25.1.5.1.2: Элемент observation ОБЯЗАН содержать один [1..1] элемент value</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='LINKDOCS']/section/entry[act/code/@codeSystem=['1.2.643.5.1.13.13.99.2.1079','1.2.643.5.1.13.13.11.1522']]/act[code/@codeSystem=['1.2.643.5.1.13.13.99.2.1079','1.2.643.5.1.13.13.11.1522']]/entryRelationship[observation/code/@code='11003']/observation/code">
			<assert test="count(@nullFlavor)=0">У3-25.1.5.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='11003'">У3-25.1.5.1.1: Элемент code обязан содержать один атрибут @code со значением "11003"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.166','1.2.643.5.1.13.2.1.1.1504.41','1.2.643.5.1.13.13.11.1380']">У3-25.1.5.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.166"</assert>
			<assert test="@codeSystemName!=''">У3-25.1.5.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У3-25.1.5.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-25.1.5.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='LINKDOCS']/section/entry[act/code/@codeSystem=['1.2.643.5.1.13.13.99.2.1079','1.2.643.5.1.13.13.11.1522']]/act[code/@codeSystem=['1.2.643.5.1.13.13.99.2.1079','1.2.643.5.1.13.13.11.1522']]/entryRelationship[observation/code/@code='11003']/observation/value">
			<assert test="count(@nullFlavor)=0">У3-25.1.5.1.2: Элемент value не должен иметь атрибут @nullFlavor</assert>
			<assert test="@xsi:type='ST'">У3-25.1.5.1.2: Элемент value обязан содержать один атрибут @xsi:type со значением "ST"</assert>
			<assert test=".!=''">У3-25.1.5.1.2: Элемент value должен содержать не пустое текстовое наполнение</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='LINKDOCS']/section/entry[act/code/@codeSystem=['1.2.643.5.1.13.13.99.2.1079','1.2.643.5.1.13.13.11.1522']]/act[code/@codeSystem=['1.2.643.5.1.13.13.99.2.1079','1.2.643.5.1.13.13.11.1522']]/entryRelationship[observation/code/@code='6058']">
			<assert test="count(@nullFlavor)=0">У3-25.1.6: Элемент entryRelationship не должен иметь атрибут @nullFlavor</assert>
			<assert test="@typeCode='COMP'">У3-25.1.6: Элемент entryRelationship обязан содержать один атрибут @typeCode со значением "COMP"</assert>
			<assert test="count(observation)=1">У3-25.1.6.1: Элемент entryRelationship ОБЯЗАН содержать один [1..1] элемент observation</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='LINKDOCS']/section/entry[act/code/@codeSystem=['1.2.643.5.1.13.13.99.2.1079','1.2.643.5.1.13.13.11.1522']]/act[code/@codeSystem=['1.2.643.5.1.13.13.99.2.1079','1.2.643.5.1.13.13.11.1522']]/entryRelationship[observation/code/@code='6058']/observation">
			<assert test="count(@nullFlavor)=0">У3-25.1.6.1: Элемент observation не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='OBS'">У3-25.1.6.1: Элемент observation обязан содержать один атрибут @classCode со значением "OBS"</assert>
			<assert test="@moodCode='EVN'">У3-25.1.6.1: Элемент observation обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(code)=1">У3-25.1.6.1.1: Элемент observation ОБЯЗАН содержать один [1..1] элемент code</assert>
			<assert test="count(value)=1">У3-25.1.6.1.2: Элемент observation ОБЯЗАН содержать один [1..1] элемент value</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='LINKDOCS']/section/entry[act/code/@codeSystem=['1.2.643.5.1.13.13.99.2.1079','1.2.643.5.1.13.13.11.1522']]/act[code/@codeSystem=['1.2.643.5.1.13.13.99.2.1079','1.2.643.5.1.13.13.11.1522']]/entryRelationship[observation/code/@code='6058']/observation/code">
			<assert test="count(@nullFlavor)=0">У3-25.1.6.1.1: Элемент code не должен иметь атрибут @nullFlavor</assert>
			<assert test="@code='6058'">У3-25.1.6.1.1: Элемент code обязан содержать один атрибут @code со значением "6058"</assert>
			<assert test="@codeSystem=['1.2.643.5.1.13.13.99.2.166','1.2.643.5.1.13.2.1.1.1504.41','1.2.643.5.1.13.13.11.1380']">У3-25.1.6.1.1: Элемент code обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.166"</assert>
			<assert test="@codeSystemName!=''">У3-25.1.6.1.1: Элемент code обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@displayName!=''">У3-25.1.6.1.1: Элемент code обязан содержать один атрибут @displayName с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-25.1.6.1.1: Элемент code обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='LINKDOCS']/section/entry[act/code/@codeSystem=['1.2.643.5.1.13.13.99.2.1079','1.2.643.5.1.13.13.11.1522']]/act[code/@codeSystem=['1.2.643.5.1.13.13.99.2.1079','1.2.643.5.1.13.13.11.1522']]/entryRelationship[observation/code/@code='6058']/observation/value">
			<assert test="count(@nullFlavor)=0">У3-25.1.6.1.2: Элемент value не должен иметь атрибут @nullFlavor</assert>
			<assert test="@xsi:type='CD'">У3-25.1.6.1.2: Элемент value обязан содержать один атрибут @xsi:type со значением "CD"</assert>
			<assert test="@codeSystem='1.2.643.5.1.13.13.99.2.1008'">У3-25.1.6.1.2: Элемент value обязан содержать один атрибут @codeSystem со значением "1.2.643.5.1.13.13.99.2.1008"</assert>
			<assert test="@codeSystemName!=''">У3-25.1.6.1.2: Элемент value обязан содержать один атрибут @codeSystemName с не пустым значением</assert>
			<assert test="@code!=''">У3-25.1.6.1.2: Элемент value обязан содержать один атрибут @code с не пустым значением</assert>
			<assert test="@codeSystemVersion!=''">У3-25.1.6.1.2: Элемент value обязан содержать один атрибут @codeSystemVersion с не пустым значением</assert>
			<assert test="@displayName!=''">У3-25.1.6.1.2: Элемент value обязан содержать один атрибут @displayName с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='LINKDOCS']/section/entry[act/code/@codeSystem=['1.2.643.5.1.13.13.99.2.1079','1.2.643.5.1.13.13.11.1522']]/act[code/@codeSystem=['1.2.643.5.1.13.13.99.2.1079','1.2.643.5.1.13.13.11.1522']]/reference">
			<assert test="count(@nullFlavor)=0">У3-25.1.7: Элемент reference не должен иметь атрибут @nullFlavor</assert>
			<assert test="@typeCode='REFR'">У3-25.1.7: Элемент reference обязан содержать один атрибут @typeCode со значением "REFR"</assert>
			<assert test="count(externalDocument)=1">У3-25.1.7.1: Элемент reference ОБЯЗАН содержать один [1..1] элемент externalDocument</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='LINKDOCS']/section/entry[act/code/@codeSystem=['1.2.643.5.1.13.13.99.2.1079','1.2.643.5.1.13.13.11.1522']]/act[code/@codeSystem=['1.2.643.5.1.13.13.99.2.1079','1.2.643.5.1.13.13.11.1522']]/reference/externalDocument">
			<assert test="count(@nullFlavor)=0">У3-25.1.7.1: Элемент externalDocument не должен иметь атрибут @nullFlavor</assert>
			<assert test="@classCode='DOCCLIN'">У3-25.1.7.1: Элемент externalDocument обязан содержать один атрибут @classCode со значением "DOCCLIN"</assert>
			<assert test="@moodCode='EVN'">У3-25.1.7.1: Элемент externalDocument обязан содержать один атрибут @moodCode со значением "EVN"</assert>
			<assert test="count(id[1])=1">У3-25.1.7.1.1: Элемент externalDocument ДОЛЖЕН содержать один [1..1] элемент id (Уникальный идентификатор документа в МИС)</assert>
			<assert test="count(id[2])=1">У3-25.1.7.1.2: Элемент externalDocument ДОЛЖЕН содержать один [1..1] элемент id (Уникальный идентификатор документа в РЭМД)</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='LINKDOCS']/section/entry[act/code/@codeSystem=['1.2.643.5.1.13.13.99.2.1079','1.2.643.5.1.13.13.11.1522']]/act[code/@codeSystem=['1.2.643.5.1.13.13.99.2.1079','1.2.643.5.1.13.13.11.1522']]/reference/externalDocument/id[1][not(@nullFlavor)]">
			<assert test="@root!=''">У3-25.1.7.1.1: Элемент id должен содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.51</assert>
			<assert test="matches(@root,'^[0-2](\.([1-9][0-9]*|0))+\.51$')">У3-25.1.7.1.1: Элемент id должен содержать один атрибут @root с не пустым значением; допустимый формат значения: OID_медицинской_организации.100.НомерМИС.НомерЭкзМИС.51</assert>
			<assert test="@extension!=''">У3-25.1.7.1.1: Элемент id должен содержать один атрибут @extension с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='LINKDOCS']/section/entry[act/code/@codeSystem=['1.2.643.5.1.13.13.99.2.1079','1.2.643.5.1.13.13.11.1522']]/act[code/@codeSystem=['1.2.643.5.1.13.13.99.2.1079','1.2.643.5.1.13.13.11.1522']]/reference/externalDocument/id[1][@nullFlavor]">
			<assert test="count(@root)=0">Атрибут @nullFlavor не должен быть представлен совместно с атрибутом @root</assert>
			<assert test="count(@extension)=0">Атрибут @nullFlavor не должен быть представлен совместно с атрибутом @extension</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='LINKDOCS']/section/entry[act/code/@codeSystem=['1.2.643.5.1.13.13.99.2.1079','1.2.643.5.1.13.13.11.1522']]/act[code/@codeSystem=['1.2.643.5.1.13.13.99.2.1079','1.2.643.5.1.13.13.11.1522']]/reference/externalDocument/id[2][not(@nullFlavor)]">
			<assert test="@root='1.2.643.5.1.13.13.17.1.1'">У3-25.1.7.1.2: Элемент id должен содержать один атрибут @root со значением "1.2.643.5.1.13.13.17.1.1"</assert>
			<assert test="@extension!=''">У3-25.1.7.1.2: Элемент id должен содержать один атрибут @extension с не пустым значением</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/component/structuredBody/component[section/code/@code='LINKDOCS']/section/entry[act/code/@codeSystem=['1.2.643.5.1.13.13.99.2.1079','1.2.643.5.1.13.13.11.1522']]/act[code/@codeSystem=['1.2.643.5.1.13.13.99.2.1079','1.2.643.5.1.13.13.11.1522']]/reference/externalDocument/id[2][@nullFlavor]">
			<assert test="count(@extension)=0">Атрибут @nullFlavor не должен быть представлен совместно с атрибутом @extension</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="//id[not(@nullFlavor)]">
			<assert test="matches(@root,'^[0-2](\.([1-9][0-9]*|0))+$')">Элемент //id должен иметь синтаксически корректное значение атрибута @root, соответствующее регулярному выражению '([0-2])([.]([1-9][0-9]*|0))+'.</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="//id[@root='1.2.643.100.3'][not(@nullFlavor)]">
			<assert test="matches(@extension,'^([0-9]{3}[-\s]{0,1}){3}[0-9]{2}$')">Элемент //id[@root='1.2.643.100.3'] должен иметь синтаксически корректное значение атрибута @extension, соответствующее СНИЛС: должно состоять из 11 цифр, цифры могут группироваться по 3+3+3+2, между группами может ставиться пробел или тире.</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="//postalCode[not(@nullFlavor)]">
			<assert test="matches(.,'^[0-9]{6}$')">Элемент //postalCode должен иметь синтаксически корректное значение, соответствующее почтовому индексу: должно состоять из 6 цифр без разделителей.</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="//id[not(@nullFlavor)][@root='1.2.643.5.1.13.13.17.1.1']">
			<assert test="matches(@extension,'(^[0-9]{2}[.][0-9]{2}[.][0-9]{3,4}[.][0-9]{9}$|^[0-9]{1,3}[.][0-9]{2}[.][0-9]{2}[.][0-9]{2}[.][0-9]{9}$)')">Элемент //id[@root='1.2.643.5.1.13.13.17.1.1'] должен иметь синтаксически корректное значение атрибута @extension, соответствующее регулярному выражению '^[0-9]{2}[.][0-9]{2}[.][0-9]{3,4}[.][0-9]{9}$' или '^[0-9]{1,3}[.][0-9]{2}[.][0-9]{2}[.][0-9]{2}[.][0-9]{9}$'.</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="//effectiveTime[not(low|high|width)][not(@nullFlavor)][not(@xsi:type=['IVL_TS','PIVL_TS'])]">
			<assert test="matches(@value,'^[1-2]{1}[0-9]{3}$') or matches(@value,'^[1-2]{1}[0-9]{3}[0-1]{1}[0-9]{1}$') or matches(@value,'^[1-2]{1}[0-9]{3}[0-1]{1}[0-9]{1}[0-3]{1}[0-9]{1}$') or matches(@value,'^[1-2]{1}[0-9]{3}[0-1]{1}[0-9]{1}[0-3]{1}[0-9]{1}[0-2]{1}[0-9]{1}[0-5]{1}[0-9]{1}\+[0-2]{1}[0-9]{1}[0-5]{1}[0]{1}$') or matches(@value,'^[1-2]{1}[0-9]{3}[0-1]{1}[0-9]{1}[0-3]{1}[0-9]{1}[0-2]{1}[0-9]{1}[0-5]{1}[0-9]{1}[0-5]{1}[0-9]{1}\+[0-2]{1}[0-9]{1}[0-5]{1}[0]{1}$')">Дата должна соответствовать формату "YYYYMMDDHHmmSS +| ZZZZ", где "YYYY" – год, "ММ" – месяц, "HH" - часы, "mm" - минуты, "SS" - секунды, " +| ZZZZ" - указатель временной зоны.</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="//birthTime[not(@nullFlavor)]|//time[not(@nullFlavor)]|//effectiveTime/low[not(@nullFlavor)]|//effectiveTime/high[not(@nullFlavor)]|//value[@xsi:type='TS'][not(@nullFlavor)]">
			<assert test="matches(@value,'^[1-2]{1}[0-9]{3}$') or matches(@value,'^[1-2]{1}[0-9]{3}[0-1]{1}[0-9]{1}$') or matches(@value,'^[1-2]{1}[0-9]{3}[0-1]{1}[0-9]{1}[0-3]{1}[0-9]{1}$') or matches(@value,'^[1-2]{1}[0-9]{3}[0-1]{1}[0-9]{1}[0-3]{1}[0-9]{1}[0-2]{1}[0-9]{1}[0-5]{1}[0-9]{1}\+[0-2]{1}[0-9]{1}[0-5]{1}[0]{1}$') or matches(@value,'^[1-2]{1}[0-9]{3}[0-1]{1}[0-9]{1}[0-3]{1}[0-9]{1}[0-2]{1}[0-9]{1}[0-5]{1}[0-9]{1}[0-5]{1}[0-9]{1}\+[0-2]{1}[0-9]{1}[0-5]{1}[0]{1}$')">Дата должна соответствовать формату "YYYYMMDDHHmmSS +| ZZZZ", где "YYYY" – год, "ММ" – месяц, "HH" - часы, "mm" - минуты, "SS" - секунды, " +| ZZZZ" - указатель временной зоны.</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="//identity:effectiveTime/identity:low[not(@nullFlavor)]">
			<assert test="matches(@value,'^[1-2]{1}[0-9]{3}$') or matches(@value,'^[1-2]{1}[0-9]{3}[0-1]{1}[0-9]{1}$') or matches(@value,'^[1-2]{1}[0-9]{3}[0-1]{1}[0-9]{1}[0-3]{1}[0-9]{1}$') or matches(@value,'^[1-2]{1}[0-9]{3}[0-1]{1}[0-9]{1}[0-3]{1}[0-9]{1}[0-2]{1}[0-9]{1}[0-5]{1}[0-9]{1}\+[0-2]{1}[0-9]{1}[0-5]{1}[0]{1}$') or matches(@value,'^[1-2]{1}[0-9]{3}[0-1]{1}[0-9]{1}[0-3]{1}[0-9]{1}[0-2]{1}[0-9]{1}[0-5]{1}[0-9]{1}[0-5]{1}[0-9]{1}\+[0-2]{1}[0-9]{1}[0-5]{1}[0]{1}$')">Дата должна соответствовать формату "YYYYMMDDHHmmSS +| ZZZZ", где "YYYY" – год, "ММ" – месяц, "HH" - часы, "mm" - минуты, "SS" - секунды, " +| ZZZZ" - указатель временной зоны.</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="//identity:effectiveTime/identity:high[not(@nullFlavor)]">
			<assert test="matches(@value,'^[1-2]{1}[0-9]{3}$') or matches(@value,'^[1-2]{1}[0-9]{3}[0-1]{1}[0-9]{1}$') or matches(@value,'^[1-2]{1}[0-9]{3}[0-1]{1}[0-9]{1}[0-3]{1}[0-9]{1}$') or matches(@value,'^[1-2]{1}[0-9]{3}[0-1]{1}[0-9]{1}[0-3]{1}[0-9]{1}[0-2]{1}[0-9]{1}[0-5]{1}[0-9]{1}\+[0-2]{1}[0-9]{1}[0-5]{1}[0]{1}$') or matches(@value,'^[1-2]{1}[0-9]{3}[0-1]{1}[0-9]{1}[0-3]{1}[0-9]{1}[0-2]{1}[0-9]{1}[0-5]{1}[0-9]{1}[0-5]{1}[0-9]{1}\+[0-2]{1}[0-9]{1}[0-5]{1}[0]{1}$')">Дата должна соответствовать формату "YYYYMMDDHHmmSS +| ZZZZ", где "YYYY" – год, "ММ" – месяц, "HH" - часы, "mm" - минуты, "SS" - секунды, " +| ZZZZ" - указатель временной зоны.</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="//identity:IssueDate[not(@nullFlavor)]">
			<assert test="matches(@value,'^[1-2]{1}[0-9]{3}$') or matches(@value,'^[1-2]{1}[0-9]{3}[0-1]{1}[0-9]{1}$') or matches(@value,'^[1-2]{1}[0-9]{3}[0-1]{1}[0-9]{1}[0-3]{1}[0-9]{1}$') or matches(@value,'^[1-2]{1}[0-9]{3}[0-1]{1}[0-9]{1}[0-3]{1}[0-9]{1}[0-2]{1}[0-9]{1}[0-5]{1}[0-9]{1}\+[0-2]{1}[0-9]{1}[0-5]{1}[0]{1}$') or matches(@value,'^[1-2]{1}[0-9]{3}[0-1]{1}[0-9]{1}[0-3]{1}[0-9]{1}[0-2]{1}[0-9]{1}[0-5]{1}[0-9]{1}[0-5]{1}[0-9]{1}\+[0-2]{1}[0-9]{1}[0-5]{1}[0]{1}$')">Дата должна соответствовать формату "YYYYMMDDHHmmSS +| ZZZZ", где "YYYY" – год, "ММ" – месяц, "HH" - часы, "mm" - минуты, "SS" - секунды, " +| ZZZZ" - указатель временной зоны.</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="//identity:IssueDate[not(@nullFlavor)]">
			<assert test="matches(@value,'^[1-2]{1}[0-9]{3}$') or matches(@value,'^[1-2]{1}[0-9]{3}[0-1]{1}[0-9]{1}$') or matches(@value,'^[1-2]{1}[0-9]{3}[0-1]{1}[0-9]{1}[0-3]{1}[0-9]{1}$') or matches(@value,'^[1-2]{1}[0-9]{3}[0-1]{1}[0-9]{1}[0-3]{1}[0-9]{1}[0-2]{1}[0-9]{1}[0-5]{1}[0-9]{1}\+[0-2]{1}[0-9]{1}[0-5]{1}[0]{1}$') or matches(@value,'^[1-2]{1}[0-9]{3}[0-1]{1}[0-9]{1}[0-3]{1}[0-9]{1}[0-2]{1}[0-9]{1}[0-5]{1}[0-9]{1}[0-5]{1}[0-9]{1}\+[0-2]{1}[0-9]{1}[0-5]{1}[0]{1}$')">Дата должна соответствовать формату "YYYYMMDDHHmmSS +| ZZZZ", где "YYYY" – год, "ММ" – месяц, "HH" - часы, "mm" - минуты, "SS" - секунды, " +| ZZZZ" - указатель временной зоны.</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument[id/@root][setId/@root]">
			<assert test="id/@root != setId/@root">Значения атрибута @root элементов ClinicalDocument/id и ClinicalDocument/setId должны различаться.</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="//identity:Props[not(@nullFlavor)][identity:Ogrn or identity:Ogrnip]">
			<assert test="(identity:Ogrn and not(identity:Ogrnip)) or (identity:Ogrnip and not(identity:Ogrn)) or (identity:Ogrn and identity:Ogrnip/@nullFlavor) or (identity:Ogrn/@nullFlavor and identity:Ogrnip)">ОГРН и ОГРНИП не могут быть указаны совместно.</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="//*[@xsi:type='PQ'][not(@nullFlavor)]">
			<assert test="@value!=''">Элемент, содержащий @xsi:type='PQ', должен иметь не пустое значение атрибута @value.</assert>
			<assert test="@unit!=''">Элемент, содержащий @xsi:type='PQ', должен иметь не пустое значение атрибута @unit.</assert>
			<assert test="count(translation)&lt;=1">Элемент, содержащий @xsi:type='PQ', должен иметь не более 1 элемента translation.</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="//*[@xsi:type='ST'][not(@nullFlavor)]">
			<assert test=".!=''">Элемент, содержащий @xsi:type='ST', должен иметь не пустое значение.</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="//*[@xsi:type='BL'][not(@nullFlavor)]">
			<assert test="@value=['true','false']">Элемент, содержащий @xsi:type='BL', должен иметь значение атрибута @value равное 'true' или 'false'.</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="//*[@xsi:type='CD'][not(@nullFlavor)]">
			<assert test="@codeSystem!=''">Элемент, содержащий @xsi:type='CD', должен иметь не пустое значение атрибута @codeSystem.</assert>
			<assert test="@codeSystemName!=''">Элемент, содержащий @xsi:type='CD', должен иметь не пустое значение атрибута @codeSystemName.</assert>
			<assert test="@code!=''">Элемент, содержащий @xsi:type='CD', должен иметь не пустое значение атрибута @code.</assert>
			<assert test="@codeSystemVersion!=''">Элемент, содержащий @xsi:type='CD', должен иметь не пустое значение атрибута @codeSystemVersion.</assert>
			<assert test="@displayName!=''">Элемент, содержащий @xsi:type='CD', должен иметь не пустое значение атрибута @displayName.</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="//*[@xsi:type='INT'][not(@nullFlavor)]">
			<assert test="@value!=''">Элемент, содержащий @xsi:type='INT', должен иметь не пустое значение атрибута @value.</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="//*[@xsi:type='REAL'][not(@nullFlavor)]">
			<assert test="@value!=''">Элемент, содержащий @xsi:type='REAL', должен иметь не пустое значение атрибута @value.</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="//*[@xsi:type='TS'][not(@nullFlavor)]">
			<assert test="@value!=''">Элемент, содержащий @xsi:type='TS', должен иметь не пустое значение атрибута @value.</assert>
			<assert test="matches(@value,'^[1-2]{1}[0-9]{3}$') or matches(@value,'^[1-2]{1}[0-9]{3}[0-1]{1}[0-9]{1}$') or matches(@value,'^[1-2]{1}[0-9]{3}[0-1]{1}[0-9]{1}[0-3]{1}[0-9]{1}$') or matches(@value,'^[1-2]{1}[0-9]{3}[0-1]{1}[0-9]{1}[0-3]{1}[0-9]{1}[0-2]{1}[0-9]{1}[0-5]{1}[0-9]{1}\+[0-2]{1}[0-9]{1}[0-5]{1}[0]{1}$') or matches(@value,'^[1-2]{1}[0-9]{3}[0-1]{1}[0-9]{1}[0-3]{1}[0-9]{1}[0-2]{1}[0-9]{1}[0-5]{1}[0-9]{1}[0-5]{1}[0-9]{1}\+[0-2]{1}[0-9]{1}[0-5]{1}[0]{1}$')">Дата должна соответствовать формату "YYYYMMDDHHmmSS +| ZZZZ", где "YYYY" – год, "ММ" – месяц, "HH" - часы, "mm" - минуты, "SS" - секунды, " +| ZZZZ" - указатель временной зоны.</assert>
		</rule>
	</pattern>
	<!-- Проверка наличия корневого элемента -->
	
	<pattern>
		<rule context="/">
			<assert test="count(ClinicalDocument)=1">Main01-1. Документ должен иметь 1 корневой элемент ClinicalDocument.</assert>
		</rule>
	</pattern>
	
	<!-- Для периода времени -->
	
	<pattern>
		<rule context="//*[@xsi:type = 'IVL_TS'][not(@nullFlavor)]">
			<assert test="count(low)&lt;= 1">Элемент, содержащий @xsi:type='IVL_TS', обязан иметь 1 элемент low.</assert>
			<assert test="count(high)&lt;= 1">Элемент, содержащий @xsi:type='IVL_TS', обязан иметь 1 элемент high.</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="//*[@xsi:type = 'IVL_TS'][not(@nullFlavor)][high][low]">
			<assert test="low[not(@nullFlavor)]/@value != ''">Элемент, содержащий @xsi:type='IVL_TS', должен иметь не пустое значение атрибута low/@value.</assert>
			<assert test="matches(low[not(@nullFlavor)]/@value, '^[1-2]{1}[0-9]{3}$') or matches(low[not(@nullFlavor)]/@value, '^[1-2]{1}[0-9]{3}[0-1]{1}[0-9]{1}$') or matches(low[not(@nullFlavor)]/@value, '^[1-2]{1}[0-9]{3}[0-1]{1}[0-9]{1}[0-3]{1}[0-9]{1}$') or matches(low[not(@nullFlavor)]/@value, '^[1-2]{1}[0-9]{3}[0-1]{1}[0-9]{1}[0-3]{1}[0-9]{1}[0-2]{1}[0-9]{1}[0-5]{1}[0-9]{1}\+[0-2]{1}[0-9]{1}[0-5]{1}[0]{1}$') or matches(low[not(@nullFlavor)]/@value, '^[1-2]{1}[0-9]{3}[0-1]{1}[0-9]{1}[0-3]{1}[0-9]{1}[0-2]{1}[0-9]{1}[0-5]{1}[0-9]{1}[0-5]{1}[0-9]{1}\+[0-2]{1}[0-9]{1}[0-5]{1}[0]{1}$')">Дата должна соответствовать формату "YYYYMMDDHHmmSS +| ZZZZ", где "YYYY" – год, "ММ" – месяц, "HH" - часы, "mm" - минуты, "SS" - секунды, " +| ZZZZ" - указатель временной зоны.</assert>
			<assert test="high[not(@nullFlavor)]/@value != ''">Элемент, содержащий @xsi:type='IVL_TS', должен иметь не пустое значение атрибута high/@value.</assert>
			<assert test="matches(high[not(@nullFlavor)]/@value, '^[1-2]{1}[0-9]{3}$') or matches(high[not(@nullFlavor)]/@value, '^[1-2]{1}[0-9]{3}[0-1]{1}[0-9]{1}$') or matches(high[not(@nullFlavor)]/@value, '^[1-2]{1}[0-9]{3}[0-1]{1}[0-9]{1}[0-3]{1}[0-9]{1}$') or matches(high[not(@nullFlavor)]/@value, '^[1-2]{1}[0-9]{3}[0-1]{1}[0-9]{1}[0-3]{1}[0-9]{1}[0-2]{1}[0-9]{1}[0-5]{1}[0-9]{1}\+[0-2]{1}[0-9]{1}[0-5]{1}[0]{1}$') or matches(high[not(@nullFlavor)]/@value, '^[1-2]{1}[0-9]{3}[0-1]{1}[0-9]{1}[0-3]{1}[0-9]{1}[0-2]{1}[0-9]{1}[0-5]{1}[0-9]{1}[0-5]{1}[0-9]{1}\+[0-2]{1}[0-9]{1}[0-5]{1}[0]{1}$')">Дата должна соответствовать формату "YYYYMMDDHHmmSS +| ZZZZ", где "YYYY" – год, "ММ" – месяц, "HH" - часы, "mm" - минуты, "SS" - секунды, " +| ZZZZ" - указатель временной зоны.</assert>
		</rule>
	</pattern>
	
	<!-- Дополнительные правила для блока "Сведения об источнике оплаты" -->
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode = 'IND']/associatedEntity[identity:DocInfo][code/@code = ['8', '9', '10', '11', '12']]">
			<assert test="identity:DocInfo/@nullFlavor = ['NA', 'NAV']">Main07-1. Элемент ClinicalDocument/participant/associatedEntity/identity:DocInfo должен иметь значение атрибута @nullFlavor равное 'NA' или 'NAV'.</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode = 'IND']/associatedEntity[identity:DocInfo/identity:IdentityDocType][code/@code = '1']">
			<assert test="identity:DocInfo/identity:IdentityDocType/@code = '1'">Main07-1. Элемент ClinicalDocument/participant/associatedEntity/identity:DocInfo/identity:IdentityDocType должен иметь значение атрибута @code равное '1'.</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode = 'IND']/associatedEntity[identity:DocInfo/identity:IdentityDocType][code/@code = '3']">
			<assert test="identity:DocInfo/identity:IdentityDocType/@code = '2'">Main07-1. Элемент ClinicalDocument/participant/associatedEntity/identity:DocInfo/identity:IdentityDocType должен иметь значение атрибута @code равное '2'.</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode = 'IND']/associatedEntity[identity:DocInfo/identity:IdentityDocType][code/@code = ['4', '5', '6']]">
			<assert test="identity:DocInfo/identity:IdentityDocType/@code = '3'">Main07-1. Элемент ClinicalDocument/participant/associatedEntity/identity:DocInfo/identity:IdentityDocType должен иметь значение атрибута @code равное '3'.</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode = 'IND']/associatedEntity[identity:DocInfo/identity:InsurancePolicyType/@nullFlavor][identity:DocInfo/identity:IdentityDocType/@code = '1']">
			<assert test="identity:DocInfo/identity:InsurancePolicyType/@nullFlavor = 'NAV'">Main07-1. Элемент
				ClinicalDocument/participant/associatedEntity/identity:DocInfo/identity:InsurancePolicyType должен иметь значение атрибута @nullFlavor равное 'NAV'.</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode = 'IND']/associatedEntity[identity:DocInfo/identity:InsurancePolicyType][identity:DocInfo/identity:IdentityDocType/@code = ['2', '3']]">
			<assert test="identity:DocInfo/identity:InsurancePolicyType/@nullFlavor = 'NA'">Main07-1. Элемент ClinicalDocument/participant/associatedEntity/identity:DocInfo/identity:InsurancePolicyType должен иметь значение атрибута @nullFlavor равное 'NA'.</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode = 'IND']/associatedEntity[identity:DocInfo/identity:Number][identity:DocInfo/identity:InsurancePolicyType/@nullFlavor = 'NAV']">
			<assert test="identity:DocInfo/identity:Number/@nullFlavor = 'NAV'">Main07-1. Элемент ClinicalDocument/participant/associatedEntity/identity:DocInfo/identity:Number должен иметь значение атрибута @nullFlavor равное 'NAV'.</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode = 'IND']/associatedEntity[identity:DocInfo/identity:Number][identity:DocInfo/identity:InsurancePolicyType[not(@nullFlavor = 'NAV')]]">
			<assert test="identity:DocInfo/identity:Number != ''">Main07-1. Элемент ClinicalDocument/participant/associatedEntity/identity:DocInfo/identity:Number должен иметь не пустое значение.</assert>
			<assert test="count(identity:DocInfo/identity:Number[@nullFlavor])=0">Main07-1. Элемент ClinicalDocument/participant/associatedEntity/identity:DocInfo/identity:Number не должен иметь атрибут @nullFlavor.</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode = 'IND']/associatedEntity[identity:DocInfo/identity:effectiveTime][identity:DocInfo/identity:InsurancePolicyType/@nullFlavor = 'NAV']">
			<assert test="identity:DocInfo/identity:effectiveTime/@nullFlavor = ['NAV', 'NASK']">Main07-1. Элемент ClinicalDocument/participant/associatedEntity/identity:DocInfo/identity:effectiveTime должен иметь значение атрибута @nullFlavor равное 'NAV' или 'NASK'.</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode = 'IND']/associatedEntity/scopingOrganization/id[@nullFlavor]">
			<assert test="@nullFlavor = 'NA'">Main07-1. Элемент ClinicalDocument/participant/associatedEntity/scopingOrganization/id должен иметь значение атрибута @nullFlavor равное 'NA'.</assert>
		</rule>
	</pattern>
	
	<!-- Соответствие наполнения таблице для блока "Сведения об источнике оплаты" --> 
	
	<pattern>
		<rule context="ClinicalDocument/participant[@typeCode = 'IND']/associatedEntity[identity:DocInfo][code/@code = ['1', '3', '4', '5', '6']]">
			<assert test="count(identity:DocInfo[@nullFlavor])=0"> Элемент ClinicalDocument/participant/associatedEntity/identity:DocInfo не должен иметь атрибут @nullFlavor при указании данного типа источника оплаты в соответствии с Таблицей "Обязательность заполнения элементов в зависимости от источника оплаты", представленной в руководстве по реализации в разделе "Сведения об источнике оплаты".</assert>
		</rule>
	</pattern>

	<pattern>
		<rule context="ClinicalDocument/documentationOf/serviceEvent[performer/@typeCode = 'SPRF']">
			<assert test="exists(performer[@typeCode = 'PPRF'])">Элемент performer со значением атрибута typeCode= "SPRF" (ассистент) не должен использоваться при отсутствии элемента performer со значением атрибута typeCode="PPRF" (непосредственный исполнитель).</assert>
		</rule>
	</pattern>
    <pattern>
    	<rule context="//administrativeGenderCode[@codeSystem='1.2.643.5.1.13.13.11.1040']">
    		<assert test="@code=['1','2']">Допустимые значения для элементов administrativeGenderCode[@codeSystem='1.2.643.5.1.13.13.11.1040']: 1, 2</assert>
        </rule>
    </pattern>
    <pattern>
        <rule context="//code[@codeSystem='1.2.643.5.1.13.13.11.1077']">
            <assert test="@code=['1','2','3']">Допустимые значения для элементов code[@codeSystem='1.2.643.5.1.13.13.11.1077']: 1, 2, 3</assert>
        </rule>
    </pattern>
    <pattern>
    	<rule context="//address:Type[@codeSystem='1.2.643.5.1.13.13.11.1504']">
    		<assert test="@code=['1','2','3']">Допустимые значения для элементов address:Type[@codeSystem='1.2.643.5.1.13.13.11.1504']: 1, 2, 3</assert>
        </rule>
    </pattern>
    <pattern>
        <rule context="//code[@codeSystem='1.2.643.5.1.13.13.11.1520']">
            <assert test="@code=['262']">Допустимые значения для элементов code[@codeSystem='1.2.643.5.1.13.13.11.1520']: 262</assert>
        </rule>
    </pattern>
    <pattern>
        <rule context="//code[@codeSystem='1.2.643.5.1.13.13.99.2.166']">
        	<assert test="@code=['837','4102','4103','6034','6058','7026','8034','8163','8164','8165','9085','9086','9087','9088','9093','9094','9095','11002','11003','12014','12120','12154','12168','12393','12646','12647','12648','12649','12651','12652','12653','12654','12655','12657','12658','12659','12660','12661','12664','12667','12669','12670','12682','12662','12663']">Допустимые значения для элементов code[@codeSystem='1.2.643.5.1.13.13.99.2.166']: 837, 4102, 4103, 6034, 6058, 7026, 8034, 8163, 8164, 8165, 9085, 9086, 9087, 9088, 9093, 9094, 9095, 11002, 11003, 12014, 12120, 12154, 12168, 12393, 12646, 12647, 12648, 12649, 12651, 12652, 12653, 12654, 12655, 12657, 12658, 12659, 12660, 12661, 12664, 12667, 12669, 12670, 12682, 12662, 12663</assert>
        </rule>
    </pattern>
    <pattern>
        <rule context="//code[@codeSystem='1.2.643.5.1.13.13.99.2.197']">
            <assert test="@code=['ANAM','DGN','DRUG','LANAM','LINKDOCS','MEDDEVICE','PROGRAMINFO','REGIME','RESDIST','RESINFO','SERVICES','VITALPARAM']">Допустимые значения для элементов code[@codeSystem='1.2.643.5.1.13.13.99.2.197']: ANAM, DGN, DRUG, LANAM, LINKDOCS, MEDDEVICE, PROGRAMINFO, REGIME, RESDIST, RESINFO, SERVICES, VITALPARAM</assert>
        </rule>
    </pattern>
	<pattern>
		<rule context="//section[code/@code='MEDDEVICE']/entry/observation/code[@codeSystem='1.2.643.5.1.13.13.99.2.166']">
			<assert test="@code=['9085','9086']">Допустимые значения для элементов code[@codeSystem='1.2.643.5.1.13.13.99.2.166']: 9085, 9086</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="//section[code/@code='MEDDEVICE']/entry/observation[code/@code='9085']/entryRelationship/observation/code[@codeSystem='1.2.643.5.1.13.13.99.2.166']">
			<assert test="@code=['12646','12154']">Допустимые значения для элементов code[@codeSystem='1.2.643.5.1.13.13.99.2.166']: 12646, 12154</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="//section[code/@code='PROGRAMINFO']/entry/observation/code[@codeSystem='1.2.643.5.1.13.13.99.2.166']">
			<assert test="@code=['11003','8163','9087','12647','12648']">Допустимые значения для элементов code[@codeSystem='1.2.643.5.1.13.13.99.2.166']: 11003, 8163, 9087, 12647, 12648</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="//section[code/@code='PROGRAMINFO']/entry/observation[code/@code='9087']/entryRelationship/observation/code[@codeSystem='1.2.643.5.1.13.13.99.2.166']">
			<assert test="@code=['9088']">Допустимые значения для элементов code[@codeSystem='1.2.643.5.1.13.13.99.2.166']: 9088</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="//section[code/@code='PROGRAMINFO']/entry/observation[code/@codeSystem='1.2.643.5.1.13.13.99.2.1146']/entryRelationship/observation/code[@codeSystem='1.2.643.5.1.13.13.99.2.166']">
			<assert test="@code=['9093','9094']">Допустимые значения для элементов code[@codeSystem='1.2.643.5.1.13.13.99.2.166']: 9093, 9094</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="//section[code/@code='RESDIST']/entry/observation/code[@codeSystem='1.2.643.5.1.13.13.99.2.166']">
			<assert test="@code=['12649','9095','12658','12659','12660','12661','12662','12663','12664','12670','12669']">Допустимые значения для элементов code[@codeSystem='1.2.643.5.1.13.13.99.2.166']: 12649, 9095, 12658, 12659, 12660, 12661, 12662, 12663, 12664, 12670, 12669</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="//section[code/@code='RESDIST']/entry/observation[code/@code='9095']/entryRelationship/observation[code/@codeSystem='1.2.643.5.1.13.13.99.2.1147']/entryRelationship/observation/code[@codeSystem='1.2.643.5.1.13.13.99.2.166']">
			<assert test="@code=['12651','12652','12655','12653','12654']">Допустимые значения для элементов code[@codeSystem='1.2.643.5.1.13.13.99.2.166']: 12651, 12652, 12655, 12653, 12654</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="//section[code/@code='RESDIST']/entry/observation[code/@code='9095']/entryRelationship/observation/code[@codeSystem='1.2.643.5.1.13.13.99.2.166']">
			<assert test="@code=['12657']">Допустимые значения для элементов code[@codeSystem='1.2.643.5.1.13.13.99.2.166']: 12657</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="//section[code/@code='RESDIST']/entry/observation[code/@code='12664']/entryRelationship/observation/entryRelationship/observation/code[@codeSystem='1.2.643.5.1.13.13.99.2.166']">
			<assert test="@code=['12682']">Допустимые значения для элементов code[@codeSystem='1.2.643.5.1.13.13.99.2.166']: 12682</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="//section[code/@code='RESDIST']/entry/observation[code/@codeSystem='1.2.643.5.1.13.13.99.2.1149']/entryRelationship/observation/code[@codeSystem='1.2.643.5.1.13.13.99.2.166']">
			<assert test="@code=['8164','8165']">Допустимые значения для элементов code[@codeSystem='1.2.643.5.1.13.13.99.2.166']: 8164, 8165</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="//section[code/@code='ANAM']/entry/observation/code[@codeSystem='1.2.643.5.1.13.13.99.2.166']">
			<assert test="@code=['4102']">Допустимые значения для элементов code[@codeSystem='1.2.643.5.1.13.13.99.2.166']: 4102</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="//section[code/@code='LANAM']/entry/observation/code[@codeSystem='1.2.643.5.1.13.13.99.2.166']">
			<assert test="@code=['4103']">Допустимые значения для элементов code[@codeSystem='1.2.643.5.1.13.13.99.2.166']: 4103</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="//section[code/@code='DGN']/entry/observation/entryRelationship/observation/code[@codeSystem='1.2.643.5.1.13.13.99.2.166']">
			<assert test="@code=['7026','12014','12120']">Допустимые значения для элементов code[@codeSystem='1.2.643.5.1.13.13.99.2.166']: 7026, 12014, 12120</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="//section[code/@code='DGN']/entry/observation/entryRelationship/observation[code/@code='12120']/entryRelationship/observation/code[@codeSystem='1.2.643.5.1.13.13.99.2.166']">
			<assert test="@code=['12393']">Допустимые значения для элементов code[@codeSystem='1.2.643.5.1.13.13.99.2.166']: 12393</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="//section[code/@code='VITALPARAM']/entry/organizer/component/observation/entryRelationship/observation/code[@codeSystem='1.2.643.5.1.13.13.99.2.166']">
			<assert test="@code=['6034','8034']">Допустимые значения для элементов code[@codeSystem='1.2.643.5.1.13.13.99.2.166']: 6034, 8034</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="//section[code/@code='RESINFO']/entry/observation/code[@codeSystem='1.2.643.5.1.13.13.99.2.166']">
			<assert test="@code=['837']">Допустимые значения для элементов code[@codeSystem='1.2.643.5.1.13.13.99.2.166']: 837</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="//section[code/@code='REGIME']/entry/observation/code[@codeSystem='1.2.643.5.1.13.13.99.2.166']">
			<assert test="@code=['12667']">Допустимые значения для элементов code[@codeSystem='1.2.643.5.1.13.13.99.2.166']: 12667</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="//section[code/@code='SERVICES']/entry/observation/code[@codeSystem='1.2.643.5.1.13.13.99.2.166']">
			<assert test="@code=['12168']">Допустимые значения для элементов code[@codeSystem='1.2.643.5.1.13.13.99.2.166']: 12168</assert>
		</rule>
	</pattern>
	<pattern>
		<rule context="//section[code/@code='LINKDOCS']/entry/act/entryRelationship/observation/code[@codeSystem='1.2.643.5.1.13.13.99.2.166']">
			<assert test="@code=['11002','11003','6058']">Допустимые значения для элементов code[@codeSystem='1.2.643.5.1.13.13.99.2.166']: 11002, 11003, 6058</assert>
		</rule>
	</pattern>
    <pattern>
    	<rule context="//functionCode[@codeSystem='1.2.643.5.1.13.13.99.2.368']">
    		<assert test="@code=['DOCTOR','ATTENDING_PHYSICIAN','DEP_CHIEF','HEAD_DOCTOR']">Допустимые значения для элементов functionCode[@codeSystem='1.2.643.5.1.13.13.99.2.368']: DOCTOR, ATTENDING_PHYSICIAN, DEP_CHIEF, HEAD_DOCTOR</assert>
        </rule>
    </pattern>
    <pattern>
        <rule context="//code[@codeSystem='1.2.643.5.1.13.13.99.2.726']">
            <assert test="@code=['76']">Допустимые значения для элементов code[@codeSystem='1.2.643.5.1.13.13.99.2.726']: 76</assert>
        </rule>
    </pattern>
    <pattern>
    	<rule context="//value[@codeSystem='1.2.643.5.1.13.13.99.2.795']">
    		<assert test="@code=['1','2','3']">Допустимые значения для элементов value[@codeSystem='1.2.643.5.1.13.13.99.2.795']: 1, 2, 3</assert>
        </rule>
    </pattern>
</schema>
