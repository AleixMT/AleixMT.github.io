---
layout: default
title: OneDrive Docker healthcheck
permalink: /Organizations/Personal-Projects-AleixMT/onedrive-docker-healthcheck
parent: Personal projects (AleixMT)
grand_parent: Organizations
nav_order: 9
categories: projects
tags: projects
---

An open-source contribution to [abraunegg/onedrive](https://github.com/abraunegg/onedrive), the OneDrive Client for
Linux, merged in December 2026. It adds an opt-in healthcheck for the client's Docker and Podman images, based on the
`monitor-status.json` file that the client writes. A single `jq` invocation validates the schema version, PID, process
state and initial-sync flag. The script also checks that the PID belongs to a running `onedrive` process started before
the file was last written, which fixes a false "healthy" after a `SIGKILL` and container restart. The staleness limit
and the status-file path are configurable and validated. The contribution also documents the healthcheck for Docker,
Docker Compose and Podman (rootless operation, SELinux, `--health-on-failure`, Quadlet). It adds an end-to-end test case
that runs a real `--monitor` client through startup, staleness, `SIGKILL`, restart and orderly shutdown. It went through
two rounds of maintainer review (#3908, then #3978).

[Pull request](https://github.com/abraunegg/onedrive/pull/3978)
