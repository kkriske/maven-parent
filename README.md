## Maven Parent Playground

### Parent SBOM

The [parent-sbom](parent-sbom) directory showcases how to get an SBOM of a parent-style dependencyManagement pom, using
the [cyclonedx-maven-plugin](https://github.com/CycloneDX/cyclonedx-maven-plugin).

The CycloneDX plugin only supports generating an SBOM of the actual dependencies of a project, rather than the managed
dependencies. The `parent-sbom` project works around this by first generating an effective pom, which inlines all
dependency management. Then the `dependencyManagement/dependencies` are transformed to `dependencies` which makes all
managed dependencies direct dependencies.

As a last step, it runs the CycloneDX plugin on the modified pom which now generates as full overview of all
dependencies.

```shell
mvn -f parent-pom/pom.xml install
mvn -f parent-sbom/pom.xml package
cat parent-sbom/target/bom.cdx.json
```

One caveat in this setup is that the `--ignore-transitive-repositories` flag proved to be required,
in order to avoid transitive dependency resolution bailouts on outdated ancient unavailable repositories.
For example, [javax.xml.bind:jaxb-api:2.3.0-b170201.1204](https://central.sonatype.com/artifact/javax.xml.bind/jaxb-api/2.3.0-b170201.1204)
referencing the [net.java:jvnet-parent:5](https://central.sonatype.com/artifact/net.java/jvnet-parent) parent pom,
specifying the `maven.java.net` repository which has an expired https certificate and fails resolution.
