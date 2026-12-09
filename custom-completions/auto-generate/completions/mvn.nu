# Mvn shared options
type mvn-flags-1 = [
    --also-make  # If project list is specified, also build projects required by the list
    --also-make-dependents  # If project list is specified, also build projects that depend on projects on the list
    --batch-mode  # Run in non-interactive (batch) mode
    --strict-checksums  # Fail the build if checksums don't match
    --lax-checksums  # Warn if checksums don't match
    --check-plugin-updates  # Ineffective, only kept for backward compatibility
    --define  # Define a system property
    --errors  # Produce execution error messages
    --encrypt-master-password  # Encrypt master security password
    --encrypt-password  # Encrypt server password
    --fail-at-end  # Only fail the build afterwards; allow all non-impacted builds to continue
    --fail-fast  # Stop at first failure in reactorized builds
    --fail-never  # NEVER fail the build, regardless of project result
    --help  # Display help information
    --legacy-local-repository  # Use Maven 2 Legacy Local Repository behaviour, ie no use of _remote.repositories
    --non-recursive  # Do not recurse into sub-projects
    --no-plugin-registry  # Ineffective, only kept for backward compatibility
    --no-plugin-updates  # Ineffective, only kept for backward compatibility
    --no-snapshot-updates  # Suppress SNAPSHOT updates
    --offline  # Work offline
    --quiet  # Quiet output - only show errors
    --update-snapshots  # Forces a check for missing releases and updated snapshots on remote repositories
    --update-plugins  # Ineffective, only kept for backward compatibility
    --show-version  # Display version information WITHOUT stopping build
    --version  # Display version information
    --debug  # Produce execution debug output
]

# 
extern "mvn pre-clean clean post-clean validate initialize generate-sources process-sources generate-resources process-resources compile process-classes generate-test-sources process-test-sources generate-test-resources process-test-resources test-compile process-test-classes testprepare-package package pre-integration-test integration-test post-integration-test verify install deploy pre-site site post-site site-deploy" [
	...mvn-flags-1
	...args
]

# If project list is specified, also build projects required by the list
extern "mvn" [
	...mvn-flags-1
	...args
]

# Clean the build
extern "mvn clean:clean" [
	...mvn-flags-1
	...args
]

# Display help information on maven-clean-plugin
extern "mvn clean:help" [
	...mvn-flags-1
	...args
]

# Compiles application sources
extern "mvn compiler:compile" [
	...mvn-flags-1
	...args
]

# Display help information on maven-compiler-plugin
extern "mvn compiler:help" [
	...mvn-flags-1
	...args
]

# Compiles application test sources.
extern "mvn compiler:testCompile" [
	...mvn-flags-1
	...args
]

# Display help information on maven-deploy-plugin
extern "mvn deploy:help" [
	...mvn-flags-1
	...args
]

# Installs the artifact in the remote repository.
extern "mvn deploy:deploy-file" [
	...mvn-flags-1
	...args
]

# Deploys an artifact to remote repository.
extern "mvn deploy:deploy" [
	...mvn-flags-1
	...args
]

# Display help information on maven-failsafe-plugin
extern "mvn failsafe:help" [
	...mvn-flags-1
	...args
]

# Run integration tests using Surefire.
extern "mvn failsafe:integration-test" [
	...mvn-flags-1
	...args
]

# Verify integration tests ran using Surefire.
extern "mvn failsafe:verify" [
	...mvn-flags-1
	...args
]

# Installs the project's main artifact, and any other artifacts attached by other plugins in the lifecycle, to the local repository.
extern "mvn install:install" [
	...mvn-flags-1
	...args
]

# Display help information on maven-install-plugin
extern "mvn install:help" [
	...mvn-flags-1
	...args
]

# Installs a file in the local repository.
extern "mvn install:install-file" [
	...mvn-flags-1
	...args
]

# Copy resources for the test source code to the test output directory
extern "mvn resources:testResources" [
	...mvn-flags-1
	...args
]

# Copy resources of the configured plugin attribute resources
extern "mvn resources:copy-resources" [
	...mvn-flags-1
	...args
]

# Display help information on maven-resources-plugin
extern "mvn resources:help" [
	...mvn-flags-1
	...args
]

# Copy resources for the main source code to the main output directory
extern "mvn resources:resources" [
	...mvn-flags-1
	...args
]

# Adds the site descriptor (site.xml) to the list of files to be installed/deployed
extern "mvn site:attach-descriptor" [
	...mvn-flags-1
	...args
]

# Deploys the generated site
extern "mvn site:deploy" [
	...mvn-flags-1
	...args
]

# Displays the effective site descriptor
extern "mvn site:effective-site" [
	...mvn-flags-1
	...args
]

# Display help information on maven-site-plugin
extern "mvn site:help" [
	...mvn-flags-1
	...args
]

# Bundles the site output into a JAR so that it can be deployed to a repository.
extern "mvn site:jar" [
	...mvn-flags-1
	...args
]

# Starts the site up, rendering documents as requested for faster editing. It uses Jetty as the web server.
extern "mvn site:run" [
	...mvn-flags-1
	...args
]

# Generates the site for a single project
extern "mvn site:site" [
	...mvn-flags-1
	...args
]

# Deploys the generated site to a local staging or mock directory
extern "mvn site:stage" [
	...mvn-flags-1
	...args
]

# Deploys the generated site to a staging or mock URL
extern "mvn site:stage-deploy" [
	...mvn-flags-1
	...args
]

# Display help information on maven-surefire-plugin
extern "mvn surefire:help" [
	...mvn-flags-1
	...args
]

# Run tests using Surefire.
extern "mvn surefire:test" [
	...mvn-flags-1
	...args
]

# Display help information on maven-verifier-plugin
extern "mvn verifier:help" [
	...mvn-flags-1
	...args
]

# Verifies the existence or non-existence of files/directories and optionally checks file content against a regular expression.
extern "mvn verifier:verify" [
	...mvn-flags-1
	...args
]

# Builds J2EE Enterprise Archive (EAR) files.
extern "mvn ear:ear" [
	...mvn-flags-1
	...args
]

# Generates the EAR deployment descriptor file(s).
extern "mvn ear:generate-application-xml" [
	...mvn-flags-1
	...args
]

# Display help information on maven-ear-plugin
extern "mvn ear:help" [
	...mvn-flags-1
	...args
]

# Build an EJB (and optional client) from the current project.
extern "mvn ejb:ejb" [
	...mvn-flags-1
	...args
]

# Display help information on maven-ejb-plugin
extern "mvn ejb:help" [
	...mvn-flags-1
	...args
]

# Display help information on maven-jar-plugin
extern "mvn jar:help" [
	...mvn-flags-1
	...args
]

# Build a JAR from the current project.
extern "mvn jar:jar" [
	...mvn-flags-1
	...args
]

# Build a JAR of the test classes for the current project.
extern "mvn jar:test-jar" [
	...mvn-flags-1
	...args
]

# Display help information on maven-rar-plugin
extern "mvn rar:help" [
	...mvn-flags-1
	...args
]

# Builds J2EE Resource Adapter Archive (RAR) files.
extern "mvn rar:rar" [
	...mvn-flags-1
	...args
]

# Display help information on maven-shade-plugin
extern "mvn shade:help" [
	...mvn-flags-1
	...args
]

# Mojo that performs shading delegating to the Shader component.
extern "mvn shade:shade" [
	...mvn-flags-1
	...args
]

# Aggregate sources for all modules in an aggregator project.
extern "mvn source:aggregate" [
	...mvn-flags-1
	...args
]

# This plugin bundles all the sources into a jar archive.
extern "mvn source:jar" [
	...mvn-flags-1
	...args
]

# This goal bundles all the test sources into a jar archive
extern "mvn source:test-jar-no-fork" [
	...mvn-flags-1
	...args
]

# This plugin bundles all the test sources into a jar archive.
extern "mvn source:test-jar" [
	...mvn-flags-1
	...args
]

# This plugin bundles all the test sources into a jar archive.
extern "mvn source:generated-test-jar" [
	...mvn-flags-1
	...args
]

# Display help information on maven-source-plugin
extern "mvn source:help" [
	...mvn-flags-1
	...args
]

# This goal bundles all the sources into a jar archive
extern "mvn source:jar-no-fork" [
	...mvn-flags-1
	...args
]

# Generate a changelog report.
extern "mvn changelog:changelog" [
	...mvn-flags-1
	...args
]

# Generate a file activity report.
extern "mvn changelog:file-activity" [
	...mvn-flags-1
	...args
]

# Generate a developer activity report.
extern "mvn changelog:dev-activity" [
	...mvn-flags-1
	...args
]

# Display help information on maven-changelog-plugin
extern "mvn changelog:help" [
	...mvn-flags-1
	...args
]

# Goal which validate the changes.xml file.
extern "mvn changes:changes-validate" [
	...mvn-flags-1
	...args
]

# Check that changes.xml has the necessary data for a release announcement
extern "mvn changes:changes-check" [
	...mvn-flags-1
	...args
]

# Goal which downloads issues from GitHub and generates a report.
extern "mvn changes:github-report" [
	...mvn-flags-1
	...args
]

# Goal which generate an announcement from the announcement template.
extern "mvn changes:announcement-generate" [
	...mvn-flags-1
	...args
]

# Goal which downloads issues from the Issue Tracking System and generates a report.
extern "mvn changes:trac-report" [
	...mvn-flags-1
	...args
]

# Goal which creates a nicely formatted Changes Report in html format from a changes.xml file.
extern "mvn changes:changes-report" [
	...mvn-flags-1
	...args
]

# Goal which sends an announcement through email.
extern "mvn changes:announcement-mail" [
	...mvn-flags-1
	...args
]

# Goal which downloads issues from the Issue Tracking System and generates a report.
extern "mvn changes:jira-report" [
	...mvn-flags-1
	...args
]

# Display help information on maven-changes-plugin
extern "mvn changes:help" [
	...mvn-flags-1
	...args
]

# Perform Checkstyle analysis
extern "mvn checkstyle:check" [
	...mvn-flags-1
	...args
]

# Perform Checkstyle analysis and generate an HTML report
extern "mvn checkstyle:checkstyle" [
	...mvn-flags-1
	...args
]

# Perform Checkstyle analysis and generate an aggregate HTML report
extern "mvn checkstyle:checkstyle-aggregate" [
	...mvn-flags-1
	...args
]

# Display help information on maven-checkstyle-plugin
extern "mvn checkstyle:help" [
	...mvn-flags-1
	...args
]

# Generate a Description of a Project (DOAP) file
extern "mvn doap:generate" [
	...mvn-flags-1
	...args
]

# Display help information on maven-doap-plugin
extern "mvn doap:help" [
	...mvn-flags-1
	...args
]

# Checks a plugin's documentation for the standard minimums.
extern "mvn docck:check" [
	...mvn-flags-1
	...args
]

# Display help information on maven-docck-plugin
extern "mvn docck:help" [
	...mvn-flags-1
	...args
]

# Generates documentation for the Java code in an aggregator project using the standard Javadoc Tool.
extern "mvn javadoc:aggregate" [
	...mvn-flags-1
	...args
]

# Bundles the Javadoc documentation for main Java code in an aggregator project into a jar using the standard Javadoc Tool.
extern "mvn javadoc:aggregate-jar" [
	...mvn-flags-1
	...args
]

# Fix Javadoc documentation and tags for the Java code for the project. See Where Tags Can Be Used.
extern "mvn javadoc:fix" [
	...mvn-flags-1
	...args
]

# Display help information on maven-javadoc-plugin
extern "mvn javadoc:help" [
	...mvn-flags-1
	...args
]

# Bundle the Javadoc into a jar
extern "mvn javadoc:jar" [
	...mvn-flags-1
	...args
]

# Generate documentation
extern "mvn javadoc:javadoc" [
	...mvn-flags-1
	...args
]

# Generate documentation
extern "mvn javadoc:javadoc-no-fork" [
	...mvn-flags-1
	...args
]

# Bundle AbstractJavadocMojo.javadocDirectory
extern "mvn javadoc:resource-bundle" [
	...mvn-flags-1
	...args
]

# Generates documentation for the Java Test code
extern "mvn javadoc:test-aggregate" [
	...mvn-flags-1
	...args
]

# Bundle documentation for Java Test Code into a jar
extern "mvn javadoc:test-aggregate-jar" [
	...mvn-flags-1
	...args
]

# Fix Javadoc documentation and tags for the Test Java code
extern "mvn javadoc:test-fix" [
	...mvn-flags-1
	...args
]

# Bundles the Javadoc documentation for test Java code into a jar
extern "mvn javadoc:test-jar" [
	...mvn-flags-1
	...args
]

# Generates documentation for the Java Test code
extern "mvn javadoc:test-javadoc" [
	...mvn-flags-1
	...args
]

# Generate documentation for the Java Test code
extern "mvn javadoc:test-javadoc-no-fork" [
	...mvn-flags-1
	...args
]

# Bundle TestJavadocJar.testJavadocDirectory
extern "mvn javadoc:test-resource-bundle" [
	...mvn-flags-1
	...args
]

# Generates a combined JXR report in an aggregating project.
extern "mvn jxr:aggregate" [
	...mvn-flags-1
	...args
]

# Display help information on maven-jxr-plugin
extern "mvn jxr:help" [
	...mvn-flags-1
	...args
]

# Creates an html-based, cross referenced version of Java source code for a project.
extern "mvn jxr:jxr" [
	...mvn-flags-1
	...args
]

# Generates a combined JXR report for test code in an aggregating project.
extern "mvn jxr:test-aggregate" [
	...mvn-flags-1
	...args
]

# Creates an html-based, cross referenced version of Java source code for a project's test sources.
extern "mvn jxr:test-jxr" [
	...mvn-flags-1
	...args
]

# Generates a Linkcheck report.
extern "mvn linkcheck:linkcheck" [
	...mvn-flags-1
	...args
]

# Display help information on maven-linkcheck-plugin
extern "mvn linkcheck:help" [
	...mvn-flags-1
	...args
]

# Fail the build if there were any PMD violations in the source code.
extern "mvn pmd:check" [
	...mvn-flags-1
	...args
]

# Creates a report for PMD's CPD tool. See http://pmd.sourceforge.net/cpd.html for more detail.
extern "mvn pmd:cpd" [
	...mvn-flags-1
	...args
]

# Fail the build if there were any CPD violations in the source code.
extern "mvn pmd:cpd-check" [
	...mvn-flags-1
	...args
]

# Display help information on maven-pmd-plugin
extern "mvn pmd:help" [
	...mvn-flags-1
	...args
]

# Creates a PMD report.
extern "mvn pmd:pmd" [
	...mvn-flags-1
	...args
]

# Generates the Project Continuous Integration System report.
extern "mvn project-info-reports:cim" [
	...mvn-flags-1
	...args
]

# Generates the Project Dependencies report.
extern "mvn project-info-reports:dependencies" [
	...mvn-flags-1
	...args
]

# Generates the Dependency Convergence report for reactor builds.
extern "mvn project-info-reports:dependency-convergence" [
	...mvn-flags-1
	...args
]

# Generates code snippets to be added to build tools.
extern "mvn project-info-reports:dependency-info" [
	...mvn-flags-1
	...args
]

# Generates the Project Dependency Management report.
extern "mvn project-info-reports:dependency-management" [
	...mvn-flags-1
	...args
]

# Generates the Project Distribution Management report.
extern "mvn project-info-reports:distribution-management" [
	...mvn-flags-1
	...args
]

# Display help information on maven-project-info-reports-plugin
extern "mvn project-info-reports:help" [
	...mvn-flags-1
	...args
]

# Generates the project index page.
extern "mvn project-info-reports:index" [
	...mvn-flags-1
	...args
]

# Generates the Project Issue Tracking report.
extern "mvn project-info-reports:issue-tracking" [
	...mvn-flags-1
	...args
]

# Generates the Project License report.
extern "mvn project-info-reports:license" [
	...mvn-flags-1
	...args
]

# Generates the Mailing List report.
extern "mvn project-info-reports:mailing-list" [
	...mvn-flags-1
	...args
]

# Generates the Project Modules report.
extern "mvn project-info-reports:modules" [
	...mvn-flags-1
	...args
]

# Generates the Project Plugin Management report.
extern "mvn project-info-reports:plugin-management" [
	...mvn-flags-1
	...args
]

# Generates the Project Plugins report.
extern "mvn project-info-reports:plugins" [
	...mvn-flags-1
	...args
]

# Generates the Project Team report.
extern "mvn project-info-reports:project-team" [
	...mvn-flags-1
	...args
]

# Generates the Project Source Code Management (SCM) report.
extern "mvn project-info-reports:scm" [
	...mvn-flags-1
	...args
]

# Generates the project information reports summary.
extern "mvn project-info-reports:summary" [
	...mvn-flags-1
	...args
]

# Create Failsafe Test Report html 
extern "mvn surefire-report:failsafe-report-only" [
	...mvn-flags-1
	...args
]

# Display help information on maven-surefire-report-plugin
extern "mvn surefire-report:help" [
	...mvn-flags-1
	...args
]

# Create Surefire Test Report html
extern "mvn surefire-report:report" [
	...mvn-flags-1
	...args
]

# Create Surefire Test Report html
extern "mvn surefire-report:report-only" [
	...mvn-flags-1
	...args
]

# Generate Ant build files.
extern "mvn ant:ant" [
	...mvn-flags-1
	...args
]

# Clean all Ant build files.
extern "mvn ant:clean" [
	...mvn-flags-1
	...args
]

# Display help information on maven-ant-plugin
extern "mvn ant:help" [
	...mvn-flags-1
	...args
]

# Display help information on maven-antrun-plugin
extern "mvn antrun:help" [
	...mvn-flags-1
	...args
]

# Maven AntRun Mojo
extern "mvn antrun:run" [
	...mvn-flags-1
	...args
]

# Crawl a Maven repository (filesystem, not HTTP) and creates a catalog file.
extern "mvn archetype:crawl" [
	...mvn-flags-1
	...args
]

# Retrieve an archetype from the remote repository
extern "mvn archetype:create" [
	...mvn-flags-1
	...args
]

# Creates an archetype project from the current project
extern "mvn archetype:create-from-project" [
	...mvn-flags-1
	...args
]

# Generate new project from an archetype, or update project if using a partial archetype
extern "mvn archetype:generate" [
	...mvn-flags-1
	...args
]

# Display help information on maven-archetype-plugin
extern "mvn archetype:help" [
	...mvn-flags-1
	...args
]

# Execute the archetype integration tests
extern "mvn archetype:integration-test" [
	...mvn-flags-1
	...args
]

# Build a JAR from the current Archetype project.
extern "mvn archetype:jar" [
	...mvn-flags-1
	...args
]

# Updates the local catalog
extern "mvn archetype:update-local-catalog" [
	...mvn-flags-1
	...args
]

# Assemble an application bundle or distribution using an assembly descriptor from the command line
extern "mvn assembly:assembly" [
	...mvn-flags-1
	...args
]

# Assemble an application bundle or distribution from an assembly descriptor
extern "mvn assembly:attached" [
	...mvn-flags-1
	...args
]

# Assemble an application bundle or distribution
extern "mvn assembly:directory" [
	...mvn-flags-1
	...args
]

# Like assembly:attached, but ignore the <formats/> section
extern "mvn assembly:directory-inline" [
	...mvn-flags-1
	...args
]

# Assemble an application bundle or distribution from an assembly descriptor
extern "mvn assembly:directory-single" [
	...mvn-flags-1
	...args
]

# Display help information on maven-assembly-plugin
extern "mvn assembly:help" [
	...mvn-flags-1
	...args
]

# Assemble an application bundle or distribution from an assembly descriptor
extern "mvn assembly:single" [
	...mvn-flags-1
	...args
]

# Unpack project dependencies. Currently supports dependencies of type jar and zip.
extern "mvn assembly:unpack" [
	...mvn-flags-1
	...args
]

# Analyzes the dependencies of this project
extern "mvn dependency:analyze" [
	...mvn-flags-1
	...args
]

# Look for dependency mismatches in your dependencyManagement section
extern "mvn dependency:analyze-dep-mgt" [
	...mvn-flags-1
	...args
]

# Determine duplicate dependencies
extern "mvn dependency:analyze-duplicate" [
	...mvn-flags-1
	...args
]

# Analyze the dependencies of this project
extern "mvn dependency:analyze-only" [
	...mvn-flags-1
	...args
]

# Analyze the dependencies of this project and produce a report
extern "mvn dependency:analyze-report" [
	...mvn-flags-1
	...args
]

# This goal will output a classpath string of dependencies from the local repository to a file or log.
extern "mvn dependency:build-classpath" [
	...mvn-flags-1
	...args
]

# Goal that copies a list of artifacts from the repository to defined locations.
extern "mvn dependency:copy" [
	...mvn-flags-1
	...args
]

# Goal that copies the project dependencies from the repository to a defined location.
extern "mvn dependency:copy-dependencies" [
	...mvn-flags-1
	...args
]

# Displays all ancestor POMs of the project
extern "mvn dependency:display-ancestors" [
	...mvn-flags-1
	...args
]

# Resolves a single artifact, eventually transitively, from the specified remote repositories
extern "mvn dependency:get" [
	...mvn-flags-1
	...args
]

# Resolve all project dependencies
extern "mvn dependency:go-offline" [
	...mvn-flags-1
	...args
]

# Display help information on maven-dependency-plugin
extern "mvn dependency:help" [
	...mvn-flags-1
	...args
]

# Displays the list of dependencies for this project.
extern "mvn dependency:list" [
	...mvn-flags-1
	...args
]

# Resolve all project dependencies and then lists the repositories used
extern "mvn dependency:list-repositories" [
	...mvn-flags-1
	...args
]

# Set a property pointing to the artifact file for each project dependency
extern "mvn dependency:properties" [
	...mvn-flags-1
	...args
]

# Remove the project dependencies from the local repository, and optionally re-resolve them.
extern "mvn dependency:purge-local-repository" [
	...mvn-flags-1
	...args
]

# Resolve project dependencies
extern "mvn dependency:resolve" [
	...mvn-flags-1
	...args
]

# Goal that resolves all project plugins and reports and their dependencies.
extern "mvn dependency:resolve-plugins" [
	...mvn-flags-1
	...args
]

# Goal that resolves the project source dependencies from the repository.
extern "mvn dependency:sources" [
	...mvn-flags-1
	...args
]

# Displays the dependency tree for this project.
extern "mvn dependency:tree" [
	...mvn-flags-1
	...args
]

# Goal that retrieves a list of artifacts from the repository and unpacks them in a defined location.
extern "mvn dependency:unpack" [
	...mvn-flags-1
	...args
]

# Goal that unpacks the project dependencies from the repository to a defined location.
extern "mvn dependency:unpack-dependencies" [
	...mvn-flags-1
	...args
]

# This goal displays the current platform information.
extern "mvn enforcer:display-info" [
	...mvn-flags-1
	...args
]

# This goal executes the defined enforcer-rules once per module.
extern "mvn enforcer:enforce" [
	...mvn-flags-1
	...args
]

# Display help information on maven-enforcer-plugin
extern "mvn enforcer:help" [
	...mvn-flags-1
	...args
]

# Display help information on maven-gpg-plugin
extern "mvn gpg:help" [
	...mvn-flags-1
	...args
]

# Sign project artifact, the POM, and attached artifacts with GnuPG for deployment.
extern "mvn gpg:sign" [
	...mvn-flags-1
	...args
]

# Signs artifacts and installs the artifact in the remote repository.
extern "mvn gpg:sign-and-deploy-file" [
	...mvn-flags-1
	...args
]

# Displays the supported Plugin expressions used by Maven.
extern "mvn help:expressions" [
	...mvn-flags-1
	...args
]

# Displays a list of the profiles which are currently active for this build.
extern "mvn help:active-profiles" [
	...mvn-flags-1
	...args
]

# Displays the calculated settings as XML for this project
extern "mvn help:effective-settings" [
	...mvn-flags-1
	...args
]

# Displays a list of the platform details like system properties and environment variables.
extern "mvn help:system" [
	...mvn-flags-1
	...args
]

# Displays the effective POM as an XML for this build, with the active profiles factored in.
extern "mvn help:effective-pom" [
	...mvn-flags-1
	...args
]

# Display help information on maven-help-plugin
extern "mvn help:help" [
	...mvn-flags-1
	...args
]

# Displays a list of available profiles under the current project
extern "mvn help:all-profiles" [
	...mvn-flags-1
	...args
]

# Displays a list of the attributes for a Maven Plugin and/or goals (aka Mojo - Maven plain Old Java Object).
extern "mvn help:describe" [
	...mvn-flags-1
	...args
]

# Evaluates Maven expressions given by the user in an interactive mode.
extern "mvn help:evaluate" [
	...mvn-flags-1
	...args
]

# Display help information on maven-invoker-plugin
extern "mvn invoker:help" [
	...mvn-flags-1
	...args
]

# Installs the project artifacts of the main build into the local repository
extern "mvn invoker:install" [
	...mvn-flags-1
	...args
]

# Searches for integration test Maven projects, and executes each, collecting a log in the project directory
extern "mvn invoker:integration-test" [
	...mvn-flags-1
	...args
]

# Generate a report based on the results of the Maven invocations
extern "mvn invoker:report" [
	...mvn-flags-1
	...args
]

# Searches for integration test Maven projects, and executes each, collecting a log in the project directory, and outputting the results to the command line.
extern "mvn invoker:run" [
	...mvn-flags-1
	...args
]

# Checks the results of maven-invoker-plugin based integration tests and fails the build if any tests failed.
extern "mvn invoker:verify" [
	...mvn-flags-1
	...args
]

# Display help information on maven-jarsigner-plugin
extern "mvn jarsigner:help" [
	...mvn-flags-1
	...args
]

# Signs a project artifact and attachments using jarsigner.
extern "mvn jarsigner:sign" [
	...mvn-flags-1
	...args
]

# Checks the signatures of a project artifact and attachments using jarsigner.
extern "mvn jarsigner:verify" [
	...mvn-flags-1
	...args
]

# Apply one or more patches to project sources.
extern "mvn patch:apply" [
	...mvn-flags-1
	...args
]

# Display help information on maven-patch-plugin
extern "mvn patch:help" [
	...mvn-flags-1
	...args
]

# Display help information on maven-pdf-plugin
extern "mvn pdf:help" [
	...mvn-flags-1
	...args
]

# Generates a PDF document for a project.
extern "mvn pdf:pdf" [
	...mvn-flags-1
	...args
]

# Update the user plugin registry (if it's in use) to reflect the version we're installing.
extern "mvn plugin:updateRegistry" [
	...mvn-flags-1
	...args
]

# Generates the Plugin's documentation report.
extern "mvn plugin:report" [
	...mvn-flags-1
	...args
]

# Generate Xdoc files for the project mojos or goals.
extern "mvn plugin:xdoc" [
	...mvn-flags-1
	...args
]

# Inject any plugin-specific artifact metadata to the project's artifact, for subsequent installation and deployment
extern "mvn plugin:addPluginArtifactMetadata" [
	...mvn-flags-1
	...args
]

# Display help information on maven-plugin-plugin
extern "mvn plugin:help" [
	...mvn-flags-1
	...args
]

# Generates a HelpMojo class.
extern "mvn plugin:helpmojo" [
	...mvn-flags-1
	...args
]

# Generate a plugin descriptor
extern "mvn plugin:descriptor" [
	...mvn-flags-1
	...args
]

# Perform a release from SCM
extern "mvn release:perform" [
	...mvn-flags-1
	...args
]

# Rollback changes made by a previous release
extern "mvn release:rollback" [
	...mvn-flags-1
	...args
]

# Prepare for a release in SCM, fully resolving dependencies for the purpose of producing a 'release POM'.
extern "mvn release:prepare-with-pom" [
	...mvn-flags-1
	...args
]

# Perform a release from SCM to a staging repository
extern "mvn release:stage" [
	...mvn-flags-1
	...args
]

# Update the POM versions for a project
extern "mvn release:update-versions" [
	...mvn-flags-1
	...args
]

# Prepare for a release in SCM
extern "mvn release:prepare" [
	...mvn-flags-1
	...args
]

# Clean up after a release preparation
extern "mvn release:clean" [
	...mvn-flags-1
	...args
]

# Display help information on maven-release-plugin
extern "mvn release:help" [
	...mvn-flags-1
	...args
]

# Branch a project in SCM
extern "mvn release:branch" [
	...mvn-flags-1
	...args
]

# Pull down resourceBundles containing remote resources and process the resources contained inside
extern "mvn remote-resources:process" [
	...mvn-flags-1
	...args
]

# Display help information on maven-remote-resources-plugin
extern "mvn remote-resources:help" [
	...mvn-flags-1
	...args
]

# Bundle up resources that should be considered as a remote-resource.
extern "mvn remote-resources:bundle" [
	...mvn-flags-1
	...args
]

# Goal which creates an upload bundle for a project built with Maven.
extern "mvn repository:bundle-create" [
	...mvn-flags-1
	...args
]

# Packs artifacts already available in a local repository in a bundle for an upload requests
extern "mvn repository:bundle-pack" [
	...mvn-flags-1
	...args
]

# Display help information on maven-repository-plugin
extern "mvn repository:help" [
	...mvn-flags-1
	...args
]

# Display the modification status of the files in the configured scm url.
extern "mvn scm:status" [
	...mvn-flags-1
	...args
]

# Branch the project.
extern "mvn scm:branch" [
	...mvn-flags-1
	...args
]

# Validate scm connection string.
extern "mvn scm:validate" [
	...mvn-flags-1
	...args
]

# Commit changes to the configured scm url.
extern "mvn scm:checkin" [
	...mvn-flags-1
	...args
]

# Display the difference of the working copy with the latest copy in the configured scm url.
extern "mvn scm:diff" [
	...mvn-flags-1
	...args
]

# Update the local working copy with the latest source from the configured scm url.
extern "mvn scm:update" [
	...mvn-flags-1
	...args
]

# Add a file set to the project.
extern "mvn scm:add" [
	...mvn-flags-1
	...args
]

# Mark a set of files for deletion.
extern "mvn scm:remove" [
	...mvn-flags-1
	...args
]

# Unedit/unlock a set of files.
extern "mvn scm:unedit" [
	...mvn-flags-1
	...args
]

# Pull the project source from the configured scm and execute the configured goals.
extern "mvn scm:bootstrap" [
	...mvn-flags-1
	...args
]

# Get a fresh copy of the latest source from the configured scm url.
extern "mvn scm:checkout" [
	...mvn-flags-1
	...args
]

# Tag the project.
extern "mvn scm:tag" [
	...mvn-flags-1
	...args
]

# Edit/lock a set of files.
extern "mvn scm:edit" [
	...mvn-flags-1
	...args
]

# This mojo will fail the build if there is any local modifications
extern "mvn scm:check-local-modification" [
	...mvn-flags-1
	...args
]

# Get the list of project files.
extern "mvn scm:list" [
	...mvn-flags-1
	...args
]

# Dump changelog contents to console. It is mainly used to test maven-scm-api's changelog command.
extern "mvn scm:changelog" [
	...mvn-flags-1
	...args
]

# Display help information on maven-scm-plugin
extern "mvn scm:help" [
	...mvn-flags-1
	...args
]

# Get a fresh exported copy of the latest source from the configured scm url.
extern "mvn scm:export" [
	...mvn-flags-1
	...args
]

# Updates all projects in a multi project build
extern "mvn scm:update-subprojects" [
	...mvn-flags-1
	...args
]

# Publish a content to scm
extern "mvn scm-publish:publish-scm" [
	...mvn-flags-1
	...args
]

# Display help information on maven-scm-publish-plugin
extern "mvn scm-publish:help" [
	...mvn-flags-1
	...args
]

# Empty goal, provided only to set loose the lifecycle.
extern "mvn scm-publish:scmpublish" [
	...mvn-flags-1
	...args
]

# Copies artifacts from one repository to another repository.
extern "mvn stage:copy" [
	...mvn-flags-1
	...args
]

# Display help information on maven-stage-plugin
extern "mvn stage:help" [
	...mvn-flags-1
	...args
]

# Display help information on maven-toolchains-plugin
extern "mvn toolchains:help" [
	...mvn-flags-1
	...args
]

# Check that toolchains requirements are met by currently configured toolchains
extern "mvn toolchains:toolchain" [
	...mvn-flags-1
	...args
]

# Deletes the .project, .classpath, .wtpmodules files and .settings folder used by Eclipse.
extern "mvn eclipse:clean" [
	...mvn-flags-1
	...args
]

# Configure Eclipse Workspace features
extern "mvn eclipse:configure-workspace" [
	...mvn-flags-1
	...args
]

# Generate Eclipse configuration files
extern "mvn eclipse:eclipse" [
	...mvn-flags-1
	...args
]

# Display help information on maven-eclipse-plugin
extern "mvn eclipse:help" [
	...mvn-flags-1
	...args
]

# Install plugins resolved from the Maven repository system into an Eclipse instance.
extern "mvn eclipse:install-plugins" [
	...mvn-flags-1
	...args
]

# Generates MyEclipse configuration files
extern "mvn eclipse:myeclipse" [
	...mvn-flags-1
	...args
]

# Deletes configuration files used by MyEclipse
extern "mvn eclipse:myeclipse-clean" [
	...mvn-flags-1
	...args
]

# Generates the rad-6 configuration files.
extern "mvn eclipse:rad" [
	...mvn-flags-1
	...args
]

# Deletes the config files used by Rad-6. the files .j2ee and the file .websettings
extern "mvn eclipse:rad-clean" [
	...mvn-flags-1
	...args
]

# Removes the not-available marker files from the repository.
extern "mvn eclipse:remove-cache" [
	...mvn-flags-1
	...args
]

# For all projects currently part of the workspace, all references to the M2_REPO classpath variable are resolved
extern "mvn eclipse:resolve-workspace-dependencies" [
	...mvn-flags-1
	...args
]

# Add eclipse artifacts from an eclipse installation to the local repo
extern "mvn eclipse:to-maven" [
	...mvn-flags-1
	...args
]

# Builds a deployable JBoss Hibernate exploded Archive.
extern "mvn jboss-packaging:har-exploded" [
	...mvn-flags-1
	...args
]

# Builds a deployable JBoss ESB Archive.
extern "mvn jboss-packaging:esb" [
	...mvn-flags-1
	...args
]

# Builds a deployable JBoss ESB exploded Archive.
extern "mvn jboss-packaging:esb-exploded" [
	...mvn-flags-1
	...args
]

# Builds a deployable JBoss AOP Archive.
extern "mvn jboss-packaging:aop" [
	...mvn-flags-1
	...args
]

# Builds a deployable JBoss Spring Archive.
extern "mvn jboss-packaging:spring" [
	...mvn-flags-1
	...args
]

# Builds a deployable JBoss Hibernate Archive
extern "mvn jboss-packaging:har" [
	...mvn-flags-1
	...args
]

# Display help information on jboss-packaging-maven-plugin
extern "mvn jboss-packaging:help" [
	...mvn-flags-1
	...args
]

# Builds a deployable JBoss Process Archive.
extern "mvn jboss-packaging:par" [
	...mvn-flags-1
	...args
]

# Builds a deployable JBoss Service Archive.
extern "mvn jboss-packaging:sar" [
	...mvn-flags-1
	...args
]

# Builds a deployable JBoss Service in place exploded Archive.
extern "mvn jboss-packaging:sar-inplace" [
	...mvn-flags-1
	...args
]

# Builds a deployable JBoss Service exploded Archive.
extern "mvn jboss-packaging:sar-exploded" [
	...mvn-flags-1
	...args
]

# The wsadmin goal executes the WebSphere command-line administration tool with the specified arguments.
extern "mvn was6:wsAdmin" [
	...mvn-flags-1
	...args
]

# Lists all the applications installed on a WebSphere Server or Cell
extern "mvn was6:wsListApps" [
	...mvn-flags-1
	...args
]

# Starts a standalone server instance
extern "mvn was6:wsStartServer" [
	...mvn-flags-1
	...args
]

# Start an application on a WebSphere Server or in a WebSphere Cell
extern "mvn was6:wsStartApp" [
	...mvn-flags-1
	...args
]

# Cleans out temporary resources and generated sources.
extern "mvn was6:clean" [
	...mvn-flags-1
	...args
]

# Stop a standalone server instance
extern "mvn was6:wsStopServer" [
	...mvn-flags-1
	...args
]

# Stop an application on a WebSphere Server or in a WebSphere Cell
extern "mvn was6:wsStopApp" [
	...mvn-flags-1
	...args
]

# Executes the ServiceDeploy command against an archive file (Ear, Zip or Jar) to produce an ear file that can be deployed on Process Server
extern "mvn was6:servicedeploy" [
	...mvn-flags-1
	...args
]

# Installs an EAR into WebSphere Application Server.
extern "mvn was6:installApp" [
	...mvn-flags-1
	...args
]

# Generate default IBM WebSphere Bindings for the specified EAR file
extern "mvn was6:wsDefaultBindings" [
	...mvn-flags-1
	...args
]

# Executes the endpoint enabler ant task on the EAR archive.
extern "mvn was6:endpointEnabler" [
	...mvn-flags-1
	...args
]

# Creates Java classes and deployment descriptor templates from a Web Services Description Language (WSDL) file
extern "mvn was6:wsdl2java" [
	...mvn-flags-1
	...args
]

# Display help information on was6-maven-plugin
extern "mvn was6:help" [
	...mvn-flags-1
	...args
]

# Generates EJB RMIC stub sources
extern "mvn was6:ejbdeploy" [
	...mvn-flags-1
	...args
]

# Uninstall an existing application from a WebSphere Server or Cell
extern "mvn was6:wsUninstallApp" [
	...mvn-flags-1
	...args
]

# Stop an artifact on Weblogic server(s) or cluster(s).
extern "mvn weblogic:stop" [
	...mvn-flags-1
	...args
]

# Start an artifact on Weblogic server(s) or cluster(s).
extern "mvn weblogic:start" [
	...mvn-flags-1
	...args
]

# Undeploy artifacts from Weblogic server(s) or cluster(s).
extern "mvn weblogic:undeploy" [
	...mvn-flags-1
	...args
]

# Run the weblogic appc compiler against an artifact.
extern "mvn weblogic:appc" [
	...mvn-flags-1
	...args
]

# Runs Client Gen on a given WSDL
extern "mvn weblogic:clientgen9" [
	...mvn-flags-1
	...args
]

# List the atifacts on Weblogic server(s) or cluster(s).
extern "mvn weblogic:listapps" [
	...mvn-flags-1
	...args
]

# Display help information on weblogic-maven-plugin
extern "mvn weblogic:help" [
	...mvn-flags-1
	...args
]

# This class generates wsdl from ear/war package
extern "mvn weblogic:wsdlgen" [
	...mvn-flags-1
	...args
]

# Redeploy artifact on Weblogic server(s) or cluster(s).
extern "mvn weblogic:redeploy" [
	...mvn-flags-1
	...args
]

# Runs the JWSC compiler task for web service enabled code.
extern "mvn weblogic:jwsc" [
	...mvn-flags-1
	...args
]

# Runs Service Gen on a given WSDL.
extern "mvn weblogic:servicegen" [
	...mvn-flags-1
	...args
]

# Deploy an artifact to Weblogic servers(s) or cluster(s).
extern "mvn weblogic:deploy" [
	...mvn-flags-1
	...args
]

# Display help information on antlr-maven-plugin
extern "mvn antlr:help" [
	...mvn-flags-1
	...args
]

# Generates Antlr documentation from grammar files.
extern "mvn antlr:html" [
	...mvn-flags-1
	...args
]

# Generates files based on grammar files with Antlr tool.
extern "mvn antlr:generate" [
	...mvn-flags-1
	...args
]

# Creates an AspectJ HTML report using the ajdoc tool and format.
extern "mvn aspectj:aspectj-report" [
	...mvn-flags-1
	...args
]

# Weaves all main classes.
extern "mvn aspectj:compile" [
	...mvn-flags-1
	...args
]

# Create eclipse configuration of aspectJ
extern "mvn aspectj:EclipseAjcMojo" [
	...mvn-flags-1
	...args
]

# Display help information on aspectj-maven-plugin
extern "mvn aspectj:help" [
	...mvn-flags-1
	...args
]

# Weaves all test classes.
extern "mvn aspectj:test-compile" [
	...mvn-flags-1
	...args
]

# A Plugin for generating WSDL files using Axis Java2WSDL.
extern "mvn axistools:java2wsdl" [
	...mvn-flags-1
	...args
]

# Display help information on axistools-maven-plugin
extern "mvn axistools:help" [
	...mvn-flags-1
	...args
]

# A Plugin for generating stubs for WSDL files using Axis WSDL2Java.
extern "mvn axistools:wsdl2java" [
	...mvn-flags-1
	...args
]

# Utility for turning xml into Axis deployment operations (wraps org.apache.axis.utils.Admin)
extern "mvn axistools:admin" [
	...mvn-flags-1
	...args
]

# Display help information on castor-maven-plugin
extern "mvn castor:help" [
	...mvn-flags-1
	...args
]

# A mojo that uses Castor MappingTool to generate mapping files from a set of Classes. MappingTool.
extern "mvn castor:mappings" [
	...mvn-flags-1
	...args
]

# A mojo that uses Castor MappingTool to generate mapping files from a single Class. MappingTool.
extern "mvn castor:mapping" [
	...mvn-flags-1
	...args
]

# A mojo that uses Castor to generate a collection of javabeans from an XSD
extern "mvn castor:generate" [
	...mvn-flags-1
	...args
]

# Commons-attributes compiler.
extern "mvn commons-attributes:compile" [
	...mvn-flags-1
	...args
]

# Commons-attributes compiler for tests.
extern "mvn commons-attributes:test-compile" [
	...mvn-flags-1
	...args
]

# Runs the project with a debugger port hook (optionally suspended).
extern "mvn gwt:debug" [
	...mvn-flags-1
	...args
]

# Merges GWT servlet elements into deployment descriptor (and non GWT servlets into shell)
extern "mvn gwt:mergewebxml" [
	...mvn-flags-1
	...args
]

# Display help information on gwt-maven-plugin
extern "mvn gwt:help" [
	...mvn-flags-1
	...args
]

# Invokes the GWT Compiler
extern "mvn gwt:compile" [
	...mvn-flags-1
	...args
]

# Add GWT java source code and module descriptor as resources to project jar
extern "mvn gwt:source-jar" [
	...mvn-flags-1
	...args
]

# Copy GWT java source code and module descriptor as resources in the build outputDirectory
extern "mvn gwt:resources" [
	...mvn-flags-1
	...args
]

# see http://code.google.com/webtoolkit/doc/latest/DevGuideCompileReport.html#Usage
extern "mvn gwt:compile-report" [
	...mvn-flags-1
	...args
]

# Creates CSS interfaces for css files
extern "mvn gwt:css" [
	...mvn-flags-1
	...args
]

# Runs GWT modules with Super Dev Mode.
extern "mvn gwt:run-codeserver" [
	...mvn-flags-1
	...args
]

# Goal which creates Eclipse lauch configurations for GWTTestCases.
extern "mvn gwt:eclipseTest" [
	...mvn-flags-1
	...args
]

# Mimic surefire to run GWTTestCases during integration-test phase, until SUREFIRE-508 is fixed
extern "mvn gwt:test" [
	...mvn-flags-1
	...args
]

# Cleanup the webapp directory for GWT module compilation output
extern "mvn gwt:clean" [
	...mvn-flags-1
	...args
]

# Goal which generate Async interface.
extern "mvn gwt:generateAsync" [
	...mvn-flags-1
	...args
]

# Creates I18N interfaces for constants and messages files.
extern "mvn gwt:i18n" [
	...mvn-flags-1
	...args
]

# Runs the project in the GWT (Classic or Super) Dev Mode for development.
extern "mvn gwt:run" [
	...mvn-flags-1
	...args
]

# Goal which creates Eclipse lauch configurations for GWT modules.
extern "mvn gwt:eclipse" [
	...mvn-flags-1
	...args
]

# 'hbm2doc' generates html documentation a'la javadoc for the database schema.
extern "mvn hibernate3:hbm2doc" [
	...mvn-flags-1
	...args
]

# Generate a set of .hbm files
extern "mvn hibernate3:hbm2hbmxml" [
	...mvn-flags-1
	...args
]

# Generate a set of DAOs.
extern "mvn hibernate3:hbm2dao" [
	...mvn-flags-1
	...args
]

# Execute a HQL query statements
extern "mvn hibernate3:query" [
	...mvn-flags-1
	...args
]

# Goal for 'cglib' or 'javassist' instrumentation.
extern "mvn hibernate3:instrument" [
	...mvn-flags-1
	...args
]

# 'AntRun' wrapper.
extern "mvn hibernate3:run" [
	...mvn-flags-1
	...args
]

# 'hbmtemplate' generic exporter that can be controlled by a user provided template or class.
extern "mvn hibernate3:hbmtemplate" [
	...mvn-flags-1
	...args
]

# 'hbm2cfgxml' generates a hibernate.cfg.xml
extern "mvn hibernate3:hbm2cfgxml" [
	...mvn-flags-1
	...args
]

# 'hbm2ddl' lets you run schemaexport and schemaupdate which generates the appropriate SQL DDL
extern "mvn hibernate3:hbm2ddl" [
	...mvn-flags-1
	...args
]

# Display help information on hibernate3-maven-plugin
extern "mvn hibernate3:help" [
	...mvn-flags-1
	...args
]

# 'hbmlint' scans mappings for errors
extern "mvn hibernate3:hbmlint" [
	...mvn-flags-1
	...args
]

# 'hbm2java' is a java code generator
extern "mvn hibernate3:hbm2java" [
	...mvn-flags-1
	...args
]

# Process CORBA IDL test files in IDLJ
extern "mvn idlj:generate-test" [
	...mvn-flags-1
	...args
]

# Display help information on idlj-maven-plugin
extern "mvn idlj:help" [
	...mvn-flags-1
	...args
]

# Process CORBA IDL files in IDLJ.
extern "mvn idlj:generate" [
	...mvn-flags-1
	...args
]

# Parses a JJTree grammar file (*.jjt) and transforms it to Java source files and a JavaCC grammar file
extern "mvn javacc:jjtree" [
	...mvn-flags-1
	...args
]

# Parses a JTB file and transforms it into source files for an AST and a JavaCC grammar file which automatically builds the AST
extern "mvn javacc:jtb" [
	...mvn-flags-1
	...args
]

# JJDoc takes a JavaCC parser specification and produces documentation for the BNF grammar
extern "mvn javacc:jjdoc" [
	...mvn-flags-1
	...args
]

# Preprocesses ordinary grammar files (*.jtb) with JTB and passes the output to JavaCC in order to finally generate a parser with parse tree actions
extern "mvn javacc:jtb-javacc" [
	...mvn-flags-1
	...args
]

# Display help information on javacc-maven-plugin
extern "mvn javacc:help" [
	...mvn-flags-1
	...args
]

# Preprocesses decorated grammar files (*.jjt) with JJTree and passes the output to JavaCC in order to finally generate a parser with parse tree actions.
extern "mvn javacc:jjtree-javacc" [
	...mvn-flags-1
	...args
]

# Parses a JavaCC grammar file (*.jj) and transforms it to Java source files. Detailed information about the JavaCC options can be found on the JavaCC website.
extern "mvn javacc:javacc" [
	...mvn-flags-1
	...args
]

# Display help information on jaxb2-maven-plugin
extern "mvn jaxb2:help" [
	...mvn-flags-1
	...args
]

# Mojo that creates XML schema(s) from compile-scope Java sources or binaries by invoking the JAXB SchemaGenerator
extern "mvn jaxb2:schemagen" [
	...mvn-flags-1
	...args
]

# Mojo that creates XML schema(s) from test-scope Java testSources or binaries by invoking the JAXB SchemaGenerator
extern "mvn jaxb2:testSchemagen" [
	...mvn-flags-1
	...args
]

# Mojo that creates test-scope Java source or binaries from XML schema(s) by invoking the JAXB XJC binding compiler
extern "mvn jaxb2:testXjc" [
	...mvn-flags-1
	...args
]

# Mojo that creates compile-scope Java source or binaries from XML schema(s) by invoking the JAXB XJC binding compiler
extern "mvn jaxb2:xjc" [
	...mvn-flags-1
	...args
]

# 
extern "mvn jpox:enhance" [
	...mvn-flags-1
	...args
]

# Generates the Schema from the JDO mappings and the enhanced class files.
extern "mvn jpox:schema-create" [
	...mvn-flags-1
	...args
]

# Provides detailed information about the database - limits and datatypes support
extern "mvn jpox:schema-dbinfo" [
	...mvn-flags-1
	...args
]

# Deletes all database tables required for a set of JDO MetaData files (and enhanced classes) from the database schema.
extern "mvn jpox:schema-delete" [
	...mvn-flags-1
	...args
]

# Provides a detailed information about the database schema. The output is written to console/terminal. 
extern "mvn jpox:schema-info" [
	...mvn-flags-1
	...args
]

# Validates all database tables required for a set of JDO MetaData files (and classes) for correct structure
extern "mvn jpox:schema-validate" [
	...mvn-flags-1
	...args
]

# Goal which reports on the test source files using JSLint.
extern "mvn jslint:test-jslint" [
	...mvn-flags-1
	...args
]

# Goal which reports on the source files using JSLint.
extern "mvn jslint:jslint" [
	...mvn-flags-1
	...args
]

# Display help information on jslint-maven-plugin
extern "mvn jslint:help" [
	...mvn-flags-1
	...args
]

# Test goal implementation of the generate html mojo.
extern "mvn js-import:test-generate-html" [
	...mvn-flags-1
	...args
]

# Main goal implementation of the generate html mojo.
extern "mvn js-import:generate-html" [
	...mvn-flags-1
	...args
]

# Test goal implementation of the import mojo.
extern "mvn js-import:test-import-js" [
	...mvn-flags-1
	...args
]

# Main goal implementation of the import mojo.
extern "mvn js-import:import-js" [
	...mvn-flags-1
	...args
]

# Display help information on js-import-maven-plugin
extern "mvn js-import:help" [
	...mvn-flags-1
	...args
]

# 
extern "mvn jspc:compile" [
	...mvn-flags-1
	...args
]

# 
extern "mvn jspc:testCompile" [
	...mvn-flags-1
	...args
]

# Processes Application model classes and enhances them by running Open JPA Enhancer tool.
extern "mvn openjpa:test-enhance" [
	...mvn-flags-1
	...args
]

# Display help information on openjpa-maven-plugin
extern "mvn openjpa:help" [
	...mvn-flags-1
	...args
]

# Processes Application model classes and enhances them by running Open JPA Enhancer tool
extern "mvn openjpa:enhance" [
	...mvn-flags-1
	...args
]

# Executes the schema generation via the OpenJPA MappingTool.
extern "mvn openjpa:schema" [
	...mvn-flags-1
	...args
]

# Executes the SQL generation via the OpenJPA MappingTool.
extern "mvn openjpa:sql" [
	...mvn-flags-1
	...args
]

# Display help information on rmic-maven-plugin
extern "mvn rmic:help" [
	...mvn-flags-1
	...args
]

# Compiles rmi stubs and skeleton classes from a remote implementation class
extern "mvn rmic:test-rmic" [
	...mvn-flags-1
	...args
]

# Compiles rmi stubs and skeleton classes from a remote implementation class.
extern "mvn rmic:rmic" [
	...mvn-flags-1
	...args
]

# Creates a jar containing the rmic generated classes.
extern "mvn rmic:package" [
	...mvn-flags-1
	...args
]

# A plugin for processing grammar files in SableCC.
extern "mvn sablecc:generate" [
	...mvn-flags-1
	...args
]

# Translates SQLJ source code using the SQLJ Translator.
extern "mvn sqlj:sqlj" [
	...mvn-flags-1
	...args
]

# Cleans out generated stale resources.
extern "mvn sqlj:clean" [
	...mvn-flags-1
	...args
]

# Display help information on sqlj-maven-plugin
extern "mvn sqlj:help" [
	...mvn-flags-1
	...args
]

# Display help information on xdoclet-maven-plugin
extern "mvn xdoclet:help" [
	...mvn-flags-1
	...args
]

# Runs XDoclet.
extern "mvn xdoclet:xdoclet" [
	...mvn-flags-1
	...args
]

# A Maven 2 plugin which parses xsd files and produces a corresponding object model based on the Apache XML Beans parser
extern "mvn xmlbeans:xmlbeans-test" [
	...mvn-flags-1
	...args
]

# Display help information on xmlbeans-maven-plugin
extern "mvn xmlbeans:help" [
	...mvn-flags-1
	...args
]

# A Maven 2 plugin which parses xsd files and produces a corresponding object model based on the Apache XML Beans parser
extern "mvn xmlbeans:xmlbeans" [
	...mvn-flags-1
	...args
]

# Create the NetBeans auto update site definition.
extern "mvn nbm:autoupdate" [
	...mvn-flags-1
	...args
]

# Package branding resources for NetBeans platform/IDE based application
extern "mvn nbm:branding" [
	...mvn-flags-1
	...args
]

# Build installers for Mavenized NetBeans application
extern "mvn nbm:build-installers" [
	...mvn-flags-1
	...args
]

# Create the NetBeans module clusters from reactor
extern "mvn nbm:cluster" [
	...mvn-flags-1
	...args
]

# Create the NetBeans module clusters/application for the 'nbm-application' packaging projects
extern "mvn nbm:cluster-app" [
	...mvn-flags-1
	...args
]

# Display help information on nbm-maven-plugin
extern "mvn nbm:help" [
	...mvn-flags-1
	...args
]

# Goal for generating NetBeans module system specific manifest entries, part of nbm lifecycle/packaging
extern "mvn nbm:manifest" [
	...mvn-flags-1
	...args
]

# Create the NetBeans module artifact (nbm file), part of 'nbm' lifecycle/packaging.
extern "mvn nbm:nbm" [
	...mvn-flags-1
	...args
]

# Run NetBeans IDE with additional custom module clusters, to be used in conjunction with nbm:cluster
extern "mvn nbm:run-ide" [
	...mvn-flags-1
	...args
]

# Run a branded application on top of NetBeans Platform
extern "mvn nbm:run-platform" [
	...mvn-flags-1
	...args
]

# Create a standalone application out of the composed clusters of nbm-application
extern "mvn nbm:standalone-zip" [
	...mvn-flags-1
	...args
]

# Create webstartable binaries for a 'nbm-application'.
extern "mvn nbm:webstart-app" [
	...mvn-flags-1
	...args
]

# Generate a report from the Clirr output.
extern "mvn clirr:clirr" [
	...mvn-flags-1
	...args
]

# Check for compatibility between two arbitrary artifact sets.
extern "mvn clirr:check-arbitrary" [
	...mvn-flags-1
	...args
]

# Display help information on clirr-maven-plugin
extern "mvn clirr:help" [
	...mvn-flags-1
	...args
]

# Check for compatibility with previous version.
extern "mvn clirr:check" [
	...mvn-flags-1
	...args
]

# Check for compatibility with previous version without forking the project
extern "mvn clirr:check-no-fork" [
	...mvn-flags-1
	...args
]

# Check the coverage percentages for unit tests from the last instrumentation, and optionally fail the build if the targets are not met
extern "mvn cobertura:check" [
	...mvn-flags-1
	...args
]

# Check the coverage percentages for unit tests and integration tests from the last instrumentation, and optionally fail the build if the targets are not met
extern "mvn cobertura:check-integration-test" [
	...mvn-flags-1
	...args
]

# Clean up the files that Cobertura Maven Plugin has created during instrumentation.
extern "mvn cobertura:clean" [
	...mvn-flags-1
	...args
]

# Instrument the compiled classes, run the unit tests and generate a Cobertura report.
extern "mvn cobertura:cobertura" [
	...mvn-flags-1
	...args
]

# Instrument the compiled classes, run the unit tests and integration tests and generate a Cobertura report.
extern "mvn cobertura:cobertura-integration-test" [
	...mvn-flags-1
	...args
]

# Output the contents of Cobertura's data file to the command line.
extern "mvn cobertura:dump-datafile" [
	...mvn-flags-1
	...args
]

# Display help information on cobertura-maven-plugin
extern "mvn cobertura:help" [
	...mvn-flags-1
	...args
]

# Instrument the compiled classes.
extern "mvn cobertura:instrument" [
	...mvn-flags-1
	...args
]

# Goal which produces a changelog report based on the Subversion logs.
extern "mvn scmchangelog:report" [
	...mvn-flags-1
	...args
]

# Display help information on scmchangelog-maven-plugin
extern "mvn scmchangelog:help" [
	...mvn-flags-1
	...args
]

# Display help information on sonar-maven-plugin
extern "mvn sonar:help" [
	...mvn-flags-1
	...args
]

# Analyze project
extern "mvn sonar:sonar" [
	...mvn-flags-1
	...args
]

# Scans the source files for tags and generates a report on their occurrences.
extern "mvn taglist:taglist" [
	...mvn-flags-1
	...args
]

# Display help information on taglist-maven-plugin
extern "mvn taglist:help" [
	...mvn-flags-1
	...args
]

# Check the build if for any Method with a ccn greater than a limit in the source code
extern "mvn javancss:check" [
	...mvn-flags-1
	...args
]

# Display help information on javancss-maven-plugin
extern "mvn javancss:help" [
	...mvn-flags-1
	...args
]

# Generates a JavaNCSS report based on this module's source code.
extern "mvn javancss:report" [
	...mvn-flags-1
	...args
]

# Run JDepend and generate a site report
extern "mvn jdepend:generate-no-fork" [
	...mvn-flags-1
	...args
]

# Display help information on jdepend-maven-plugin
extern "mvn jdepend:help" [
	...mvn-flags-1
	...args
]

# Run JDepend and generate a site report
extern "mvn jdepend:generate" [
	...mvn-flags-1
	...args
]

# Create a CodeNarc Report.
extern "mvn codenarc:codenarc" [
	...mvn-flags-1
	...args
]

# Display help information on codenarc-maven-plugin
extern "mvn codenarc:help" [
	...mvn-flags-1
	...args
]

# 
extern "mvn findbugs:check" [
	...mvn-flags-1
	...args
]

# 
extern "mvn findbugs:findbugs" [
	...mvn-flags-1
	...args
]

# Open the findbugs GUI to browse the report
extern "mvn findbugs:gui" [
	...mvn-flags-1
	...args
]

# Display help information on findbugs-maven-plugin
extern "mvn findbugs:help" [
	...mvn-flags-1
	...args
]

# This goal uses the fitnesse.runner.TestRunner class for getting result of a remote FitNesse web page execution
extern "mvn fitnesse:remotecall" [
	...mvn-flags-1
	...args
]

# Display help information on fitnesse-maven-plugin
extern "mvn fitnesse:help" [
	...mvn-flags-1
	...args
]

# This goal uses the fitnesse.runner.TestRunner class for calling a remote FitNesse web page and executes the tests or suites locally into a forked JVM
extern "mvn fitnesse:run" [
	...mvn-flags-1
	...args
]

# Generates a FitNesse report from a FitNesse web server
extern "mvn fitnesse:fitnesse" [
	...mvn-flags-1
	...args
]

# Start the Selenium server.
extern "mvn selenium:start-server" [
	...mvn-flags-1
	...args
]

# Starts an Xvfb instance suitable for handling X11 displays for headless systems
extern "mvn selenium:xvfb" [
	...mvn-flags-1
	...args
]

# Stop the Selenium server.
extern "mvn selenium:stop-server" [
	...mvn-flags-1
	...args
]

# Run a suite of HTML Selenese tests.
extern "mvn selenium:selenese" [
	...mvn-flags-1
	...args
]

# Display help information on selenium-maven-plugin
extern "mvn selenium:help" [
	...mvn-flags-1
	...args
]

# Display help information on webtest-maven-plugin
extern "mvn webtest:help" [
	...mvn-flags-1
	...args
]

# Allows grepping through a set of files to find particular text strings and fail the build if one or matches are found
extern "mvn webtest:verify-filecontent" [
	...mvn-flags-1
	...args
]

# Remove temporary data from running the Canoo WebTests
extern "mvn webtest:clean" [
	...mvn-flags-1
	...args
]

# Runs a Canoo WebTest defined in an ANT script.
extern "mvn webtest:test" [
	...mvn-flags-1
	...args
]

# Runs a Canoo WebTest in a loop until an error or failure occurs
extern "mvn webtest:loop" [
	...mvn-flags-1
	...args
]

# Prints the configuration settings.
extern "mvn webtest:info" [
	...mvn-flags-1
	...args
]

# Creates the HTML report for a test run based on XSLT.
extern "mvn webtest:report" [
	...mvn-flags-1
	...args
]

# Checks the webtest result file for test failures and throws an exception if one or more tests failed
extern "mvn webtest:verify-result" [
	...mvn-flags-1
	...args
]

# Invokes JMeter
extern "mvn chronos-jmeter:jmeter" [
	...mvn-flags-1
	...args
]

# Checks the latest performancetests to verify that performance targets have been met
extern "mvn chronos-jmeter:check" [
	...mvn-flags-1
	...args
]

# Invokes the JMeter gui
extern "mvn chronos-jmeter:jmetergui" [
	...mvn-flags-1
	...args
]

# Analyzes output from JMeter
extern "mvn chronos-jmeter:jmeteroutput" [
	...mvn-flags-1
	...args
]

# Display help information on chronos-jmeter-maven-plugin
extern "mvn chronos-jmeter:help" [
	...mvn-flags-1
	...args
]

# Save a snapshot of the currently executed test to enable later historic reports.
extern "mvn chronos-jmeter:savehistory" [
	...mvn-flags-1
	...args
]

# Display help information on chronos-surefire-maven-plugin
extern "mvn chronos-surefire:help" [
	...mvn-flags-1
	...args
]

# Goal which collects the execution of each performed unittest, and compares the execution time to previous measured execution times for the same test
extern "mvn chronos-surefire:collect" [
	...mvn-flags-1
	...args
]

# Creates a historic report of performance test results.
extern "mvn chronos-report:historyreport" [
	...mvn-flags-1
	...args
]

# Creates a report of the currently executed performancetest in html format.
extern "mvn chronos-report:report" [
	...mvn-flags-1
	...args
]

# Display help information on chronos-report-maven-plugin
extern "mvn chronos-report:help" [
	...mvn-flags-1
	...args
]

# Generates an API Signature from at least one of: the java runtime, the module dependencies and the module classes.
extern "mvn animal-sniffer:build" [
	...mvn-flags-1
	...args
]

# Checks the classes compiled by this module.
extern "mvn animal-sniffer:check" [
	...mvn-flags-1
	...args
]

# Display help information on animal-sniffer-maven-plugin
extern "mvn animal-sniffer:help" [
	...mvn-flags-1
	...args
]

# Generates JSW based daemon wrappers.
extern "mvn appassembler:generate-daemons" [
	...mvn-flags-1
	...args
]

# Assembles the artifacts and generates bin scripts for the configured applications
extern "mvn appassembler:assemble" [
	...mvn-flags-1
	...args
]

# Creates an appassembler repository
extern "mvn appassembler:create-repository" [
	...mvn-flags-1
	...args
]

# Display help information on appassembler-maven-plugin
extern "mvn appassembler:help" [
	...mvn-flags-1
	...args
]

# Parse a version string and set properties containing the component parts of the version
extern "mvn build-helper:parse-version" [
	...mvn-flags-1
	...args
]

# Define one or many properties as a result of a Beanshell script invocation
extern "mvn build-helper:bsh-property" [
	...mvn-flags-1
	...args
]

# Add more resource directories to the POM.
extern "mvn build-helper:add-resource" [
	...mvn-flags-1
	...args
]

# Store the maven core version in a property maven.version.
extern "mvn build-helper:maven-version" [
	...mvn-flags-1
	...args
]

# Attach additional artifacts to be installed and deployed.
extern "mvn build-helper:attach-artifact" [
	...mvn-flags-1
	...args
]

# Add test source directories to the POM.
extern "mvn build-helper:add-test-source" [
	...mvn-flags-1
	...args
]

# Resolve the latest released version of this project
extern "mvn build-helper:released-version" [
	...mvn-flags-1
	...args
]

# Retrieve current host IP address and place it under a configurable project property
extern "mvn build-helper:local-ip" [
	...mvn-flags-1
	...args
]

# Reserve a list of random and not in use network ports and place them in a configurable project properties.
extern "mvn build-helper:reserve-network-port" [
	...mvn-flags-1
	...args
]

# Remove project's artifacts from local repository
extern "mvn build-helper:remove-project-artifact" [
	...mvn-flags-1
	...args
]

# Add more source directories to the POM.
extern "mvn build-helper:add-source" [
	...mvn-flags-1
	...args
]

# Add more test resource directories to the POM.
extern "mvn build-helper:add-test-resource" [
	...mvn-flags-1
	...args
]

# Retrieve number of CPUs with project factor, and place it under a configurable project property
extern "mvn build-helper:cpu-count" [
	...mvn-flags-1
	...args
]

# Sets a property based on the current date and time.
extern "mvn build-helper:timestamp-property" [
	...mvn-flags-1
	...args
]

# Sets a property by applying a regex replacement rule to a supplied value
extern "mvn build-helper:regex-properties" [
	...mvn-flags-1
	...args
]

# Sets a property by applying a regex replacement rule to a supplied value.
extern "mvn build-helper:regex-property" [
	...mvn-flags-1
	...args
]

# Display help information on build-helper-maven-plugin
extern "mvn build-helper:help" [
	...mvn-flags-1
	...args
]

# This mojo is designed to give you a timestamp available through one or more properties
extern "mvn buildnumber:create-timestamp" [
	...mvn-flags-1
	...args
]

# This mojo is designed to give you a build number
extern "mvn buildnumber:create" [
	...mvn-flags-1
	...args
]

# Display help information on buildnumber-maven-plugin
extern "mvn buildnumber:help" [
	...mvn-flags-1
	...args
]

# Goal which sets project properties for changeSet and changeSetDate from the current Mercurial repository.
extern "mvn buildnumber:hgchangeset" [
	...mvn-flags-1
	...args
]

# Display help information on cassandra-maven-plugin
extern "mvn cassandra:help" [
	...mvn-flags-1
	...args
]

# Loads a cassandra-cli bscript into a Cassandra instance.
extern "mvn cassandra:load" [
	...mvn-flags-1
	...args
]

# Deletes the Cassandra home directory that we create for running Cassandra.
extern "mvn cassandra:delete" [
	...mvn-flags-1
	...args
]

# Starts a Cassandra instance in the background.
extern "mvn cassandra:start-cluster" [
	...mvn-flags-1
	...args
]

# Loads a CassandraUnit DataSet into a Cassandra instance.
extern "mvn cassandra:cu-load" [
	...mvn-flags-1
	...args
]

# Stops a background Cassandra instance.
extern "mvn cassandra:stop-cluster" [
	...mvn-flags-1
	...args
]

# Runs nodetool repair on a Cassandra instance.
extern "mvn cassandra:repair" [
	...mvn-flags-1
	...args
]

# Executes cql statements from maven.
extern "mvn cassandra:cql-exec" [
	...mvn-flags-1
	...args
]

# Stops a background Cassandra instance.
extern "mvn cassandra:stop" [
	...mvn-flags-1
	...args
]

# Runs nodetool flush on a Cassandra instance.
extern "mvn cassandra:flush" [
	...mvn-flags-1
	...args
]

# Runs Cassandra in the foreground.
extern "mvn cassandra:run" [
	...mvn-flags-1
	...args
]

# Starts a Cassandra instance in the background.
extern "mvn cassandra:start" [
	...mvn-flags-1
	...args
]

# Runs nodetool cleanup on a Cassandra instance.
extern "mvn cassandra:cleanup" [
	...mvn-flags-1
	...args
]

# Runs nodetool compact on a Cassandra instance.
extern "mvn cassandra:compact" [
	...mvn-flags-1
	...args
]

# Display help information on ditaot-maven-plugin
extern "mvn ditaot:help" [
	...mvn-flags-1
	...args
]

# Display DITA Open Toolkit's built-in version, with option to insert a custom version found under \${dita.dir}/ditaotVersionPath, via version property to Maven's \${versionName}
extern "mvn ditaot:version" [
	...mvn-flags-1
	...args
]

# Generate http://www.dita-op.org's Eclipse configuration to allow editing, previewing DITA under Eclipse IDE.
extern "mvn ditaot:eclipse" [
	...mvn-flags-1
	...args
]

# Display DITA Open Toolkit's common Ant properties usage
extern "mvn ditaot:print-help" [
	...mvn-flags-1
	...args
]

# Convert DITA Open Toolkit's Microsoft CHM output file, produced by htmlhelp transtype, to pure HTML set of files
extern "mvn ditaot:chm2web" [
	...mvn-flags-1
	...args
]

# Execute DITA Open Toolkit's Ant command line to transform DITA files to desired output format
extern "mvn ditaot:run" [
	...mvn-flags-1
	...args
]

# A Plugin for executing external programs.
extern "mvn exec:exec" [
	...mvn-flags-1
	...args
]

# Display help information on exec-maven-plugin
extern "mvn exec:help" [
	...mvn-flags-1
	...args
]

# Executes the supplied java class in the current VM with the enclosing project's dependencies as classpath.
extern "mvn exec:java" [
	...mvn-flags-1
	...args
]

# A Mojo that deletes a generated keystore file.
extern "mvn keytool:clean" [
	...mvn-flags-1
	...args
]

# To export a certificate from a keystore
extern "mvn keytool:exportCertificate" [
	...mvn-flags-1
	...args
]

# To change the key password of an entry of a keystore
extern "mvn keytool:changeKeyPassword" [
	...mvn-flags-1
	...args
]

# To generate a secret key into a keystore
extern "mvn keytool:generateSecretKey" [
	...mvn-flags-1
	...args
]

# To import all entries of a keystore to another keystore
extern "mvn keytool:importKeystore" [
	...mvn-flags-1
	...args
]

# To change the store password of a keystore
extern "mvn keytool:changeStorePassword" [
	...mvn-flags-1
	...args
]

# To import a certificate into a keystore
extern "mvn keytool:importCertificate" [
	...mvn-flags-1
	...args
]

# To generate certificate request
extern "mvn keytool:generateCertificateRequest" [
	...mvn-flags-1
	...args
]

# To list entries in a keystore
extern "mvn keytool:list" [
	...mvn-flags-1
	...args
]

# To print the content of a certificate request
extern "mvn keytool:printCertificateRequest" [
	...mvn-flags-1
	...args
]

# To print the content of a certificate
extern "mvn keytool:printCertificate" [
	...mvn-flags-1
	...args
]

# To delete an entry alias from a keystore
extern "mvn keytool:deleteAlias" [
	...mvn-flags-1
	...args
]

# Display help information on keytool-maven-plugin
extern "mvn keytool:help" [
	...mvn-flags-1
	...args
]

# To generate a key pair into a keystore
extern "mvn keytool:generateKeyPair" [
	...mvn-flags-1
	...args
]

# To change an entry alias into a keystore
extern "mvn keytool:changeAlias" [
	...mvn-flags-1
	...args
]

# To print the content of a CRL file
extern "mvn keytool:printCRLFile" [
	...mvn-flags-1
	...args
]

# To generate certificate from a certificate request from a keystore
extern "mvn keytool:generateCertificate" [
	...mvn-flags-1
	...args
]

# Display help information on latex-maven-plugin
extern "mvn latex:help" [
	...mvn-flags-1
	...args
]

# LaTeX documents building goal.
extern "mvn latex:latex" [
	...mvn-flags-1
	...args
]

# Generates a report of all third-parties detected in the module.
extern "mvn license:third-party-report" [
	...mvn-flags-1
	...args
]

# The goal to check if the state of header on project source files.
extern "mvn license:check-file-header" [
	...mvn-flags-1
	...args
]

# Goal to generate the third-party license file
extern "mvn license:add-third-party" [
	...mvn-flags-1
	...args
]

# Updates (or creates) the main project license file according to the given license defines as licenseName
extern "mvn license:update-project-license" [
	...mvn-flags-1
	...args
]

# Display help information on license-maven-plugin
extern "mvn license:help" [
	...mvn-flags-1
	...args
]

# This goal forks executions of the add-third-party goal for all the leaf projects of the tree of modules below the point where it is executed
extern "mvn license:aggregate-add-third-party" [
	...mvn-flags-1
	...args
]

# Display all available licenses.
extern "mvn license:license-list" [
	...mvn-flags-1
	...args
]

# Displays all the available comment style to box file headers.
extern "mvn license:comment-style-list" [
	...mvn-flags-1
	...args
]

# The goal to update (or add) the header on project source files
extern "mvn license:update-file-header" [
	...mvn-flags-1
	...args
]

# Download the license files of all the current project's dependencies, and generate a summary file containing a list of all dependencies and their licenses.
extern "mvn license:download-licenses" [
	...mvn-flags-1
	...args
]

# Generate the scan results as part of the site.
extern "mvn ounce:report" [
	...mvn-flags-1
	...args
]

# This mojo generates an Ounce application file
extern "mvn ounce:application" [
	...mvn-flags-1
	...args
]

# This mojo allows an on demand scan of an application and the optional publishing of the results.
extern "mvn ounce:scan" [
	...mvn-flags-1
	...args
]

# This mojo generates an Ounce project file
extern "mvn ounce:project-only" [
	...mvn-flags-1
	...args
]

# This mojo generates an Ounce project file
extern "mvn ounce:project" [
	...mvn-flags-1
	...args
]

# Display help information on ounce-maven-plugin
extern "mvn ounce:help" [
	...mvn-flags-1
	...args
]

# Construct the RPM file and attaches it as a secondary artifact.
extern "mvn rpm:attached-rpm" [
	...mvn-flags-1
	...args
]

# Display help information on rpm-maven-plugin
extern "mvn rpm:help" [
	...mvn-flags-1
	...args
]

# Construct the RPM file.
extern "mvn rpm:rpm" [
	...mvn-flags-1
	...args
]

# Makes the rpm version and release attributes available as properties.
extern "mvn rpm:version" [
	...mvn-flags-1
	...args
]

# Call mvn siteskinner:skin on a maven project
extern "mvn siteskinner:skin" [
	...mvn-flags-1
	...args
]

# Display help information on siteskinner-maven-plugin
extern "mvn siteskinner:help" [
	...mvn-flags-1
	...args
]

# Display help information on sql-maven-plugin
extern "mvn sql:help" [
	...mvn-flags-1
	...args
]

# Executes SQL against a database.
extern "mvn sql:execute" [
	...mvn-flags-1
	...args
]

# List all files in the archive.
extern "mvn truezip:list" [
	...mvn-flags-1
	...args
]

# Display an archive's list to console
extern "mvn truezip:ls" [
	...mvn-flags-1
	...args
]

# Copy an archive/directory to another archive/directory
extern "mvn truezip:cp" [
	...mvn-flags-1
	...args
]

# Remove a set of files from an existing archive.
extern "mvn truezip:remove" [
	...mvn-flags-1
	...args
]

# Copy a set of files in and out of an existing archive.
extern "mvn truezip:copy" [
	...mvn-flags-1
	...args
]

# Move a single file or multiple files (via FileSet) between archives or directories.
extern "mvn truezip:move" [
	...mvn-flags-1
	...args
]

# Display help information on truezip-maven-plugin
extern "mvn truezip:help" [
	...mvn-flags-1
	...args
]

# Update open archives immediately, flush cached data to disk.
extern "mvn truezip:update" [
	...mvn-flags-1
	...args
]

# Removes the initial backup of the pom, thereby accepting the changes.
extern "mvn versions:commit" [
	...mvn-flags-1
	...args
]

# Compare dependency versions of the current project to dependencies or dependency management of a remote repository project
extern "mvn versions:compare-dependencies" [
	...mvn-flags-1
	...args
]

# Generates a report of available updates for the dependencies of a project.
extern "mvn versions:dependency-updates-report" [
	...mvn-flags-1
	...args
]

# Displays all dependencies that have newer versions available.
extern "mvn versions:display-dependency-updates" [
	...mvn-flags-1
	...args
]

# Displays any updates of the project's parent project
extern "mvn versions:display-parent-updates" [
	...mvn-flags-1
	...args
]

# Displays all plugins that have newer versions available.
extern "mvn versions:display-plugin-updates" [
	...mvn-flags-1
	...args
]

# Displays properties that are linked to artifact versions and have updates available.
extern "mvn versions:display-property-updates" [
	...mvn-flags-1
	...args
]

# Replaces any -SNAPSHOT versions with a release version, older if necessary (if there has been a release).
extern "mvn versions:force-releases" [
	...mvn-flags-1
	...args
]

# Display help information on versions-maven-plugin
extern "mvn versions:help" [
	...mvn-flags-1
	...args
]

# Attempts to resolve unlocked snapshot dependency versions to the locked timestamp versions used in the build
extern "mvn versions:lock-snapshots" [
	...mvn-flags-1
	...args
]

# Generates a report of available updates for the plugins of a project.
extern "mvn versions:plugin-updates-report" [
	...mvn-flags-1
	...args
]

# Generates a report of available updates for properties of a project which are linked to the dependencies and/or plugins of a project.
extern "mvn versions:property-updates-report" [
	...mvn-flags-1
	...args
]

# Attempts to resolve dependency version ranges to the specific version being used in the build
extern "mvn versions:resolve-ranges" [
	...mvn-flags-1
	...args
]

# Restores the pom from the initial backup.
extern "mvn versions:revert" [
	...mvn-flags-1
	...args
]

# Sets the current project's version and based on that change propagates that change onto any child modules as necessary.
extern "mvn versions:set" [
	...mvn-flags-1
	...args
]

# Attempts to resolve unlocked snapshot dependency versions to the locked timestamp versions used in the build
extern "mvn versions:unlock-snapshots" [
	...mvn-flags-1
	...args
]

# Scans the current projects child modules, updating the versions of any which use the current project to the version of the current project.
extern "mvn versions:update-child-modules" [
	...mvn-flags-1
	...args
]

# Sets the parent version to the latest parent version.
extern "mvn versions:update-parent" [
	...mvn-flags-1
	...args
]

# Sets properties to the latest versions of specific artifacts.
extern "mvn versions:update-properties" [
	...mvn-flags-1
	...args
]

# Sets a property to the latest version in a given range of associated artifacts.
extern "mvn versions:update-property" [
	...mvn-flags-1
	...args
]

# Replaces any release versions with the latest release version.
extern "mvn versions:use-latest-releases" [
	...mvn-flags-1
	...args
]

# Replaces any release versions with the latest snapshot version (if it has been deployed).
extern "mvn versions:use-latest-snapshots" [
	...mvn-flags-1
	...args
]

# Replaces any version with the latest version.
extern "mvn versions:use-latest-versions" [
	...mvn-flags-1
	...args
]

# Replaces any release versions with the next release version (if it has been released).
extern "mvn versions:use-next-releases" [
	...mvn-flags-1
	...args
]

# Replaces any release versions with the next snapshot version (if it has been deployed).
extern "mvn versions:use-next-snapshots" [
	...mvn-flags-1
	...args
]

# Replaces any version with the latest version.
extern "mvn versions:use-next-versions" [
	...mvn-flags-1
	...args
]

# Replaces any versions with the corresponding version from the reactor.
extern "mvn versions:use-reactor" [
	...mvn-flags-1
	...args
]

# Replaces any -SNAPSHOT versions with the corresponding release version (if it has been released).
extern "mvn versions:use-releases" [
	...mvn-flags-1
	...args
]

# Copy files from one VFS to another VFS
extern "mvn vfs:copy" [
	...mvn-flags-1
	...args
]

# Display help information on vfs-maven-plugin
extern "mvn vfs:help" [
	...mvn-flags-1
	...args
]

# Display file list of a virtual file system.
extern "mvn vfs:list" [
	...mvn-flags-1
	...args
]

# Merge Maven repository from one VFS to another VFS
extern "mvn vfs:merge-maven-repositories" [
	...mvn-flags-1
	...args
]

# Move files from a virtual file system to another
extern "mvn vfs:move" [
	...mvn-flags-1
	...args
]

# Remove files from a virtual file system
extern "mvn vfs:remove" [
	...mvn-flags-1
	...args
]

# The ValidatorMojo's task is the validation of XML files against a given schema.
extern "mvn xml:validate" [
	...mvn-flags-1
	...args
]

# Display help information on xml-maven-plugin
extern "mvn xml:help" [
	...mvn-flags-1
	...args
]

# The TransformMojo is used for transforming a set of files using a common stylesheet.
extern "mvn xml:transform" [
	...mvn-flags-1
	...args
]

# Releases a single closed Nexus staging repository into a permanent Nexus repository for general consumption.
extern "mvn nexus-staging:rc-release" [
	...mvn-flags-1
	...args
]

# Closes a Nexus staging repository.
extern "mvn nexus-staging:close" [
	...mvn-flags-1
	...args
]

# Alternative deploy mojo, that will select proper DeployStrategy to perform deploys
extern "mvn nexus-staging:deploy" [
	...mvn-flags-1
	...args
]

# Promotes a closed Nexus staging repository into a Nexus Build Promotion Profile.
extern "mvn nexus-staging:promote" [
	...mvn-flags-1
	...args
]

# Deploys the (previously) locally staged artifacts from nexus-staging repository, that were staged using DeployMojo and having the DeployMojo.skipRemoteStaging flag set to true.
extern "mvn nexus-staging:deploy-staged" [
	...mvn-flags-1
	...args
]

# Drops a Nexus staging repository that is either open or closed.
extern "mvn nexus-staging:rc-drop" [
	...mvn-flags-1
	...args
]

# Promotes a closed Nexus staging repository into a Nexus Build Promotion Profile.
extern "mvn nexus-staging:rc-promote" [
	...mvn-flags-1
	...args
]

# Display help information on nexus-staging-maven-plugin
extern "mvn nexus-staging:help" [
	...mvn-flags-1
	...args
]

# Drops a Nexus staging repository that is either open or closed.
extern "mvn nexus-staging:drop" [
	...mvn-flags-1
	...args
]

# Deploys the (previously) staged artifacts from some local repository, that were staged using maven-deploy-plugin together with switch altDeploymentRepository for cases when POM modifications are not possible for some reason
extern "mvn nexus-staging:deploy-staged-repository" [
	...mvn-flags-1
	...args
]

# Releases a single closed Nexus staging repository into a permanent Nexus repository for general consumption.
extern "mvn nexus-staging:release" [
	...mvn-flags-1
	...args
]

# Lists staging repositories accessible by current user available on Nexus.
extern "mvn nexus-staging:rc-list" [
	...mvn-flags-1
	...args
]

# Lists staging profiles accessible by current user available on Nexus.
extern "mvn nexus-staging:rc-list-profiles" [
	...mvn-flags-1
	...args
]

# Closes a Nexus staging repository.
extern "mvn nexus-staging:rc-close" [
	...mvn-flags-1
	...args
]

# Delete unused indexes from application.
extern "mvn appengine:vacuum_indexes" [
	...mvn-flags-1
	...args
]

# Starts the App Engine development server and does not wait.
extern "mvn appengine:devserver_start" [
	...mvn-flags-1
	...args
]

# Start the specified backend.
extern "mvn appengine:backends_start" [
	...mvn-flags-1
	...args
]

# Stops the App Engine development server.
extern "mvn appengine:devserver_stop" [
	...mvn-flags-1
	...args
]

# Roll back a previously in-progress update.
extern "mvn appengine:backends_rollback" [
	...mvn-flags-1
	...args
]

# Start the specified module version.
extern "mvn appengine:start_module_version" [
	...mvn-flags-1
	...args
]

# Change the default version, but more gently than set_default_version.
extern "mvn appengine:migrate_traffic" [
	...mvn-flags-1
	...args
]

# Update application dispatch.xml.
extern "mvn appengine:update_dispatch" [
	...mvn-flags-1
	...args
]

# App Engine endpoints get-client-lib … command.
extern "mvn appengine:endpoints_get_client_lib" [
	...mvn-flags-1
	...args
]

# Debug the specified VM Runtime instance.
extern "mvn appengine:debug" [
	...mvn-flags-1
	...args
]

# Set the default serving version.
extern "mvn appengine:set_default_version" [
	...mvn-flags-1
	...args
]

# Runs the datanucleus enhancer.
extern "mvn appengine:enhance" [
	...mvn-flags-1
	...args
]

# Create or update an app version.
extern "mvn appengine:update" [
	...mvn-flags-1
	...args
]

# Maven project version is dot based, e.g '1.9.15' , whereas appengine-web.xml is dash based, e.g
extern "mvn appengine:create-property" [
	...mvn-flags-1
	...args
]

# Configure the specified backend.
extern "mvn appengine:backends_configure" [
	...mvn-flags-1
	...args
]

# Update application cron jobs.
extern "mvn appengine:update_cron" [
	...mvn-flags-1
	...args
]

# Runs the App Engine development server.
extern "mvn appengine:devserver" [
	...mvn-flags-1
	...args
]

# Delete the specified backend.
extern "mvn appengine:backends_delete" [
	...mvn-flags-1
	...args
]

# Update the specified backend or all backends.
extern "mvn appengine:backends_update" [
	...mvn-flags-1
	...args
]

# Update application indexes.
extern "mvn appengine:update_indexes" [
	...mvn-flags-1
	...args
]

# Update application task queue definitions.
extern "mvn appengine:update_queues" [
	...mvn-flags-1
	...args
]

# Stop the specified module version.
extern "mvn appengine:stop_module_version" [
	...mvn-flags-1
	...args
]

# Rollback an in-progress update.
extern "mvn appengine:rollback" [
	...mvn-flags-1
	...args
]

# Update application DoS protection configuration.
extern "mvn appengine:update_dos" [
	...mvn-flags-1
	...args
]

# App Engine endpoints get-discovery-doc command.
extern "mvn appengine:endpoints_get_discovery_doc" [
	...mvn-flags-1
	...args
]

# Stop the specified backend.
extern "mvn appengine:backends_stop" [
	...mvn-flags-1
	...args
]

# Creates an Android Archive (aar) file
extern "mvn android:aar" [
	...mvn-flags-1
	...args
]

# Creates the apk file
extern "mvn android:apk" [
	...mvn-flags-1
	...args
]

# Creates the apklib file
extern "mvn android:apklib" [
	...mvn-flags-1
	...args
]

# 
extern "mvn android:clean" [
	...mvn-flags-1
	...args
]

# Connect external IP addresses to the ADB server.
extern "mvn android:connect" [
	...mvn-flags-1
	...args
]

# Deploys the apk(s) of the current project(s) to all attached devices and emulators
extern "mvn android:deploy" [
	...mvn-flags-1
	...args
]

# Deploys a specified Android application apk to attached devices and emulators
extern "mvn android:deploy-apk" [
	...mvn-flags-1
	...args
]

# Deploys all directly declared dependencies of <type>apk</type> in this project's pom
extern "mvn android:deploy-dependencies" [
	...mvn-flags-1
	...args
]

# DevicesMojo lists all attached devices and emulators found with the android debug bridge
extern "mvn android:devices" [
	...mvn-flags-1
	...args
]

# Converts compiled Java classes to the Android dex format.
extern "mvn android:dex" [
	...mvn-flags-1
	...args
]

# Disconnect external IP addresses from the ADB server.
extern "mvn android:disconnect" [
	...mvn-flags-1
	...args
]

# After compiled Java classes use emma tool
extern "mvn android:emma" [
	...mvn-flags-1
	...args
]

# EmulatorStartMojo can start the Android Emulator with a specified Android Virtual Device (avd).
extern "mvn android:emulator-start" [
	...mvn-flags-1
	...args
]

# EmulatorStartMojo can stop the Android Emulator with a specified Android Virtual Device (avd).
extern "mvn android:emulator-stop" [
	...mvn-flags-1
	...args
]

# EmulatorStopeAllMojo will stop all attached devices.
extern "mvn android:emulator-stop-all" [
	...mvn-flags-1
	...args
]

# Generates R.java based on resources specified by the resources configuration parameter
extern "mvn android:generate-sources" [
	...mvn-flags-1
	...args
]

# Display help information on android-maven-plugin
extern "mvn android:help" [
	...mvn-flags-1
	...args
]

# Runs the instrumentation apk on device.
extern "mvn android:instrument" [
	...mvn-flags-1
	...args
]

# Internal
extern "mvn android:internal-integration-test" [
	...mvn-flags-1
	...args
]

# Internal
extern "mvn android:internal-pre-integration-test" [
	...mvn-flags-1
	...args
]

# LintMojo can run the lint command against the project
extern "mvn android:lint" [
	...mvn-flags-1
	...args
]

# Manifest Merger V2 AndroidManifest.xml file
extern "mvn android:manifest-merger" [
	...mvn-flags-1
	...args
]

# Updates various version attributes present in the AndroidManifest.xml file.
extern "mvn android:manifest-update" [
	...mvn-flags-1
	...args
]

# Execute tests using UI/Application Exerciser Monkey
extern "mvn android:monkey" [
	...mvn-flags-1
	...args
]

# Execute monkey runner programs
extern "mvn android:monkeyrunner" [
	...mvn-flags-1
	...args
]

# 
extern "mvn android:ndk-build" [
	...mvn-flags-1
	...args
]

# Process both application and dependency classes using the ProGuard byte code obfuscator, minimzer, and optimizer
extern "mvn android:proguard" [
	...mvn-flags-1
	...args
]

# 
extern "mvn android:publish-apk" [
	...mvn-flags-1
	...args
]

# 
extern "mvn android:publish-listing" [
	...mvn-flags-1
	...args
]

# Copy file or directory from all the attached (or specified) devices/emulators.
extern "mvn android:pull" [
	...mvn-flags-1
	...args
]

# Copy file to all the attached (or specified) devices/emulators.
extern "mvn android:push" [
	...mvn-flags-1
	...args
]

# Undeploys and the deploys (= redeploys) the apk(s) of the current project(s) to all attached devices and emulators
extern "mvn android:redeploy" [
	...mvn-flags-1
	...args
]

# Reploys a specified Android application apk to attached devices and emulators
extern "mvn android:redeploy-apk" [
	...mvn-flags-1
	...args
]

# Runs the first Activity shown in the top-level launcher as determined by its Intent filters
extern "mvn android:run" [
	...mvn-flags-1
	...args
]

# Can execute tests using ui uiautomator
extern "mvn android:uiautomator" [
	...mvn-flags-1
	...args
]

# Undeploys the apk(s) of the current project(s) to all attached devices and emulators
extern "mvn android:undeploy" [
	...mvn-flags-1
	...args
]

# Undeploys a specified Android application apk from attached devices and emulators
extern "mvn android:undeploy-apk" [
	...mvn-flags-1
	...args
]

# Unpack libraries code and dependencies into target
extern "mvn android:unpack" [
	...mvn-flags-1
	...args
]

# ZipalignMojo can run the zipalign command against the apk
extern "mvn android:zipalign" [
	...mvn-flags-1
	...args
]

# Removes any Liquibase updater locks from the current database.
extern "mvn liquibase:releaseLocks" [
	...mvn-flags-1
	...args
]

# Writes a Liquibase tag to the database.
extern "mvn liquibase:tag" [
	...mvn-flags-1
	...args
]

# Drops all database objects in the configured schema(s)
extern "mvn liquibase:dropAll" [
	...mvn-flags-1
	...args
]

# Generates the SQL that is required to update the database to the current version as specified in the DatabaseChangeLogs.
extern "mvn liquibase:updateSQL" [
	...mvn-flags-1
	...args
]

# Lists all Liquibase updater locks on the current database.
extern "mvn liquibase:listLocks" [
	...mvn-flags-1
	...args
]

# Liquibase Migration Maven plugin
extern "mvn liquibase:migrate" [
	...mvn-flags-1
	...args
]

# Marks all unapplied changes to the database as applied in the change log.
extern "mvn liquibase:changelogSync" [
	...mvn-flags-1
	...args
]

# Clears all checksums in the current changelog, so they will be recalculated next update.
extern "mvn liquibase:clearCheckSums" [
	...mvn-flags-1
	...args
]

# Generates dbDocs against the database.
extern "mvn liquibase:dbDoc" [
	...mvn-flags-1
	...args
]

# Generates the SQL that is required to rollback the database to the specified pointing attributes 'rollbackCount', 'rollbackTag'
extern "mvn liquibase:rollbackSQL" [
	...mvn-flags-1
	...args
]

# Prints which changesets need to be applied to the database.
extern "mvn liquibase:status" [
	...mvn-flags-1
	...args
]

# Generates SQL that marks all unapplied changes as applied.
extern "mvn liquibase:changelogSyncSQL" [
	...mvn-flags-1
	...args
]

# Applies the DatabaseChangeLogs to the database, testing rollback
extern "mvn liquibase:updateTestingRollback" [
	...mvn-flags-1
	...args
]

# Display help information on liquibase-maven-plugin
extern "mvn liquibase:help" [
	...mvn-flags-1
	...args
]

# Invokes Liquibase rollbacks on a database.
extern "mvn liquibase:rollback" [
	...mvn-flags-1
	...args
]

# Generates the SQL that is required to rollback the database to current state after the next update.
extern "mvn liquibase:futureRollbackSQL" [
	...mvn-flags-1
	...args
]

# Generates a diff between the specified database and the reference database
extern "mvn liquibase:diff" [
	...mvn-flags-1
	...args
]

# Applies the DatabaseChangeLogs to the database
extern "mvn liquibase:update" [
	...mvn-flags-1
	...args
]

# Generates SQL that marks all unapplied changes as applied.
extern "mvn liquibase:generateChangeLog" [
	...mvn-flags-1
	...args
]

# Creates an SQL migration script using the provided DatabaseChangeLog(s)
extern "mvn liquibase:migrateSQL" [
	...mvn-flags-1
	...args
]

# 
extern "mvn jgitflow:feature-deploy" [
	...mvn-flags-1
	...args
]

# Finishes a release
extern "mvn jgitflow:release-finish" [
	...mvn-flags-1
	...args
]

# Starts a hotfix
extern "mvn jgitflow:hotfix-start" [
	...mvn-flags-1
	...args
]

# Finishes a hotfix
extern "mvn jgitflow:hotfix-finish" [
	...mvn-flags-1
	...args
]

# Finishes a feature branch
extern "mvn jgitflow:feature-finish" [
	...mvn-flags-1
	...args
]

# Updates the pom versions in the current branch by adding a build number label
extern "mvn jgitflow:build-number" [
	...mvn-flags-1
	...args
]

# Starts a release
extern "mvn jgitflow:release-start" [
	...mvn-flags-1
	...args
]

# Starts a feature branch
extern "mvn jgitflow:feature-start" [
	...mvn-flags-1
	...args
]

# Display help information on spring-boot-maven-plugin
extern "mvn spring-boot:help" [
	...mvn-flags-1
	...args
]

# Repackage JAR and WAR for use with java -jar
extern "mvn spring-boot:repackage" [
	...mvn-flags-1
	...args
]

# Run an executable archive application
extern "mvn spring-boot:run" [
	...mvn-flags-1
	...args
]