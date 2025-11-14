# EXAMPLE
This is an example readme for a Mule project.  Make sure to fill out all the sections below.  Add sections as necessary.
**Note** when running in studio make sure the `app.runtime property` in the `pom.xml` matches the one in studio. Also make sure you have the [latest settings.xml][settings]

> All instructions to filling out sections will be in block quotes just like this **at the beginning** of each section.
> Make sure to remove these when filling this out.  Also replace the example text in each section with the specific text for your API.
>
> How to proceed now ? 
>
> Immediate Next Steps :
>
> - Clone the code from above repositories on your local system - instruction how to do it you will find [here][clone-repo]
> - Update the runtime version and connector versions (if required).
> - Update the code for the logic.
> - Update the API ID in {env}.yaml files
> - Deploy the code on your local system using the steps mentioned on this [link][developers-life] and test the code logic.
> - Push the code to development branch - please find more [here][deplo-to-dev]
> - After the deployment has been successfully completed, test the health check endpoint mentioned above and then perform unit testing.
> - Detailed instruction for the same have been provided on the following [page][developers-life]
> - For application lifecycle please refer to this [link][app-lifecycle]
>
> clientApp.clientId and clientApp.clientSecret
>
> - both values are provided by GIS Support Team
> - they are related to client application registered - done by GIS Operations Team - on the Exchange
> - they are created seprately for each environment (LOCAL/DEV, TEST, STAGE, PROD)
> - they are used to access all other Mule based APIs in Roche and also common services e.g. Notification or Authorization service
>
> IN CASE OF PROBLEMS BEFORE YOU CONTACT SUPPOERT PLEASE ALWAYS CHECK [KNOWLEDGE BASE][knownledge-base] SECTION OF THE PORTAL


[developers-life]: <https://rochewiki.roche.com/confluence/display/APIGOV/Day+of+Developer%27s+Life>
[deploy-to-dev]: <https://rochewiki.roche.com/confluence/display/APIGOV/Deployment+to+DEV>
[app-lifecycle]: <https://rochewiki.roche.com/confluence/display/APIGOV/Application+Lifecycle>
[clone-repo]: <https://rochewiki.roche.com/confluence/display/APIGOV/Repository+Cloning+and+App+Import>
[knownledge-base]: <https://rochewiki.roche.com/confluence/display/APIGOV/Knowledge+Base+-+Common>
**Remove this EXAMPLE section.** 

# mdm-businesspartners-s4h-proc
*Bitbucket:* [*mdm-businesspartners-s4h-proc*](https://stash.intranet.roche.com/stash/projects/RPEIP/repos/mdm-businesspartners-s4h-proc)

## Builds
*Note: the build status is only available on the Roche Corporate Network.*

| Environment   | Status        | 
| :-------------: |:-------------:| 
| Development   |![Build Status](http://bamboo.intranet.roche.com/bamboo/plugins/servlet/wittified/build-status/<environment>)| 
| Test   |![Build Status](http://bamboo.intranet.roche.com/bamboo/plugins/servlet/wittified/build-status/<environment>)| 
| Stage   |![Build Status](http://bamboo.intranet.roche.com/bamboo/plugins/servlet/wittified/build-status/<environment>)| 
| Production   |![Build Status](http://bamboo.intranet.roche.com/bamboo/plugins/servlet/wittified/build-status/<environment>)| 

## Description
> Description of the API.  Include all applicable information, including considerations for different regions or on-premise vs cloud.

This service raises notifications on behalf of the requester to the specified targets.

All mule apps should send errors or notifications to a standard service so that the actual details of notification (emails, ServiceNow incident creation, CloudHub business event) are abstracted away from each application.  The Notification Service provides the ability for apps to properly notify the appropriate teams regarding errors.

## Features
> Provide list of high level features; this can include the main resources supported.

- Sends notification as an email message to the list of recipients.
- Supports sending via SMTP and SMTPS.  Set `email.IsSmtps="true"` in properties to enable SMTPS.

## Healthcheck
> List the Healthcheck path and what is implemented.

- Healthcheck endpoint is available at the path below.  Only the timestamp feature is implemented.
```/```

------

# Development, Testing, & Operations

## Configuration
> Define specific configuration items that operations can set for the API.  The properties section is defined below, but there may be other configuration items as well.

### Properties
- `email.IsSmtps="true"`:  Set to `true` to enable SMTPS, otherwise SMTP is used.

## Flow descriptions
> List all the flow xml files with brief descriptions.

- create-notifications: top level flow for creating notifications.
- send-email: flow to send a notification to a SMTP server.

## Dependencies
> List all external dependencies.  These can be Systems of Record for System APIs, data stores, external libraries, etc.

- SMTP email server

## PGP Encryption Support
Template application provides PGP public and private keys. For Local and DEV they are already available in the application.
For TEST, STAGE and PROD they are injected by CI/CD during deployment to higher environment.

Example of configuration for PGP:

```
	<crypto:pgp-config name="mulesoft-pgp-config" doc:name="Crypto Pgp" doc:id="172db63a-5083-4d81-875f-6b8563a3889f" privateKeyring="encryption/PGP/Private/mule-gis-pgp-private-key-${mule.env}.asc" >
		<crypto:pgp-key-infos >
			<crypto:pgp-asymmetric-key-info keyId="${pgp.keyId}" fingerprint="${pgp.fingerprint}" passphrase="${secure::pgp.privateKeyPassword}" />
		</crypto:pgp-key-infos>
	</crypto:pgp-config>
```

## SSH Encryption Support
Template application provides SSH public and private keys. For Local and DEV they are already available in the application.
For TEST, STAGE and PROD they are injected by CI/CD during deployment to higher environment.

Keys format for SSH:

- mule-gis-ssh-private-key-openssh-dev/local - OpenSSH 7.8
- mule-gis-ssh-private-key-rsa-dev/local - old PEM format

Example of configuration for SFTP:

For OpenSSH format:
```
	<sftp:config name="sftp-config" doc:name="SFTP Config" doc:id="9a7b5f05-5b63-4637-a5f2-2931f84ebd39" >
		<sftp:connection host="${sftp.host}" port="${sftp.port}" username="${sftp.username}" identityFile="encryption/SSH/Private/mule-gis-ssh-private-key-openssh-${mule.env}" passphrase="${secure::ssh.privateKeyPassword}" >
			<reconnection >
				<reconnect frequency="${reconnection.frequency}" count="${reconnection.attempts}" />
			</reconnection>
		</sftp:connection>
	</sftp:config>
```	
For RSA format:
```
	<sftp:config name="sftp-config" doc:name="SFTP Config" doc:id="9a7b5f05-5b63-4637-a5f2-2931f84ebd39" >
		<sftp:connection host="${sftp.host}" port="${sftp.port}" username="${sftp.username}" identityFile="encryption/SSH/Private/mule-gis-ssh-private-key-rsa-${mule.env}" passphrase="${secure::ssh.privateKeyPassword}" >
			<reconnection >
				<reconnect frequency="${reconnection.frequency}" count="${reconnection.attempts}" />
			</reconnection>
		</sftp:connection>
	</sftp:config>	
```

## Testing Locally
> List all local testing information here. Values below are default for the application generated from Maven archetype. Change them accordingly and describe anything needs additional detail.

The project uses the external properties below, which must be provided externally as system properties in Studio or the runtime.
  - mule.env
  - mule.vault.key
  - munit.env
  - munit.vault.key
  
  Example system properties for testing in Studio:
  
  ```
  -Dmule.env=local -Dmule.vault.key="Rpj)8w2H?NC2UCEEUZAL=hThj]}!b[z=" -Danypoint.platform.gatekeeper=disabled -Dmunit.env=local -Dmunit.vault.key="Rpj)8w2H?NC2UCEEUZAL=hThj]}!b[z="
  ```
  
For MUnit testing to control variables:

 - munit.app.coverage - controls minimal coverage required
 - munit.coverage.fail.build - controls if too low coverage will fail the build

in Anypoint Studio go to Window->Preferences->Maven->Base command line for build and add: 
  
  ```
  -Dmunit.app.coverage=20 -Dmunit.coverage.fail.build=true
  ```
  
When testing in Studio locally and not connecting to an API in API Manager, then use the system property `anypoint.platform.gatekeeper=disabled` so the API is available; otherwise you will get 503 error when hitting it.

To get the API working with API Manager, take the actions below.
  1. Ensure runtime is connected to the Anypoint Platform.  It is connected if managed by Runtime Manager.
  2. Set the `api.id` property to match the ID per environment in API Manager.
  3. Set `anypoint.platform.client_id` and `anypoint.platform.client_secret` system properties.  These are the business group's client id and secret where the API resides in API Manager.

## Testing
> List all testing information here.  This includes MUnit and Postman collections in the project.  Describe anything needs additional detail.

- MUnit tests available at `src/test/munit`
- Postman Test API collection is available at `src/test/resources/test-postman-collection.json`
- Unit test cases available in HP/ALM


*Application template generated using the Pharma Cloudhub/RTF combined Archetype v3.1.1.*

[settings]: <https://stash.intranet.roche.com/stash/projects/RPEIP/repos/pharma-maven/browse/settings.xml>
