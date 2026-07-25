#!/usr/bin/env bash
set -euo pipefail

ruby -ryaml -e '
  workflow = YAML.load_file(".github/workflows/release.yml")
  release = workflow.fetch("jobs").fetch("release")
  steps = release.fetch("steps")

  root_key = release.fetch("env").fetch("WTS_EXPERIENCE_ROOT_PUBLIC_KEY")
  abort "Release must verify against the configured public root" unless root_key.include?("WTS_EXPERIENCE_ROOT_PUBLIC_KEY")

  verify = steps.find { |step| step["name"] == "Verify tag and contracts" }
  abort "Release must validate the committed Experience root" unless verify && verify.fetch("run").include?("scripts/verify-release-root.sh")

  artifacts = steps.find { |step| step["name"] == "Test and assemble release artifacts" }
  abort "Release must verify the root inside the assembled AAR" unless artifacts && artifacts.fetch("run").include?("scripts/verify-aar-root.sh")

  registry = steps.find { |step| step["id"] == "maven_registry" }
  abort "Missing Maven Central registry preflight" unless registry
  run = registry.fetch("run")
  abort "Registry preflight must inspect the exact POM URL" unless run.include?("repo.maven.apache.org/maven2/co/wetus/wts-sdk")
  abort "Registry preflight must distinguish existing artifacts" unless run.include?("published=true") && run.include?("published=false")

  publish = steps.find { |step| step["name"] == "Publish Maven artifact" }
  abort "Missing Maven publish step" unless publish
  abort "Maven publish must be conditional on registry absence" unless publish["if"] == "steps.maven_registry.outputs.published != '\''true'\''"
  abort "Maven publish command is missing" unless publish.fetch("run").include?(":sdk:publishToMavenCentral")

  status_workflow = YAML.load_file(".github/workflows/maven-deployment-status.yml")
  status_steps = status_workflow.fetch("jobs").fetch("status").fetch("steps")
  status_query = status_steps.find { |step| step["name"] == "Query Central Portal deployment" }
  abort "Missing Central deployment status query" unless status_query
  status_run = status_query.fetch("run")
  abort "Central status API requires POST" unless status_run.include?("--request POST")
  abort "Central status API must not use GET" if status_run.include?("--get")
'
