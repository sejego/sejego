---
layout: project
image: /assets/images/auve.jpeg
title: Autonomous vehicles
description: Software and hardware integration for a Level 4 autonomous passenger shuttle
---

Auve Tech develops autonomous passenger shuttles for last-mile transport. Its IseAuto and MiCa vehicles have operated in settings including open traffic, parks, and airports. My work involved adapting the autonomous driving software to a new vehicle model and integrating its hardware.

{:refdef: style="text-align: center;"}
![Auve Tech MiCa autonomous shuttle]({{ '/assets/images/mica_auve_tech-1.webp' | relative_url }} "Auve Tech MiCa autonomous shuttle")<br>
<small>Auve Tech MiCa autonomous shuttle.<br>Image source: <a href="https://hypeandhyper.com/estonian-company-launches/">Hype&Hyper Magazine</a>.</small>
{: refdef}

## My role

I was a Software Developer at Auve Tech, working on hardware–software integration and the autonomous driving stack.

## What I worked on

When Auve Tech developed a new vehicle model, I adapted the existing software stack to its sensor configuration and the communication protocols of its drive platform.

I integrated lidar, radar, IMU/GPS devices, and cameras. I profiled sensor software and data transfer, worked on synchronizing sensor data, and built a framework for automatic sensor setup and validation. The framework also supported real-time monitoring of device health across the fleet.

I developed safety features designed to keep vehicles on their intended route and added safeguards at both the low-level communication and higher-level software layers.

## Tools and technologies

C++, Python, ROS, Ubuntu, Docker, Jenkins

## Outcome

My work contributed to the deployment and operation of more than 20 new vehicles across 17 countries. The sensor framework provided a consistent way to set up, validate, and monitor devices across the fleet, while the additional safety features strengthened checks in the driving stack.

<iframe class="video" src="https://www.youtube.com/embed/miIVMDiqajU" title="MiCa vehicle operating in different countries" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" allowfullscreen></iframe>
