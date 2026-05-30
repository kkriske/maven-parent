package io.github.kkriske.depmgmt.ext;

import org.apache.maven.AbstractMavenLifecycleParticipant;
import org.apache.maven.execution.MavenSession;
import org.apache.maven.model.Dependency;
import org.apache.maven.model.DependencyManagement;
import org.apache.maven.model.Model;
import org.apache.maven.project.*;
import org.codehaus.plexus.logging.Logger;

import javax.inject.Inject;
import javax.inject.Named;
import javax.inject.Singleton;

@Named
@Singleton
public class DependencyInjector extends AbstractMavenLifecycleParticipant {

    @Inject
    private Logger logger;

    @Override
    public void afterProjectsRead(MavenSession session) {
        MavenProject project = session.getCurrentProject();
        Model model = project.getModel();

        DependencyManagement depMgmt = model.getDependencyManagement();
        for (Dependency dependency : depMgmt.getDependencies()) {
            logger.info(dependency.toString());
                model.addDependency(dependency);
        }
    }
}
