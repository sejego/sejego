---
layout: project
image: /assets/images/sus.jpeg
title: Cataract surgery simulator
description: Building a medical surgery training simulator
---

Surgical Science develops an eye surgery simulator for [HelpMeSee](https://helpmesee.org/), a nonprofit organization focused on cataract surgical training. The simulator supports different cataract procedures and training scenarios. My work spans the simulation software, surgical instrument integration, and the systems used to build and test the product.

{:refdef: style="text-align: center;"}
![A student using an eye surgery simulator]({{ '/assets/images/helpmesee-surgery-simulator.jpg' | relative_url }} "Eye surgery simulation training")<br>
<small>A student using an eye surgery simulator.<br>Image source: <a href="https://healthcare.utah.edu/moran/news/2021/05/new-collaboration-accelerates-manual-small-incision-cataract-surgery-training">University of Utah</a>.</small>
{: refdef}

## My role

I am a Software Developer at Surgical Science, working on the simulator and its development infrastructure.

## What I worked on

My work spans a wide range of assignments, from integrating new surgical assignments to replacing and tuning haptic and VR software. Below are some of my achievements:

I integrate ophthalmic surgical instruments into a custom C++ and Python simulation engine. When doing that, I often have to implement instrument–tissue interactions and surgical effects for new training exercises. This work requires a detailed understanding of the medical procedures and communication with eye surgeons to define the requirements. Based on requirements and feedback from surgeons, I polish the interactions and improve the realism of the assignments to match the real-life conditions of the surgical procedure.

I was also responsible for migrating the CI/CD infrastructure from an on-premises Buildbot setup to Jenkins hosted on AWS. I reviewed existing pipelines, refactored and optimized them based on our current needs, and provided a new design for the CI/CD infrastructure. I managed the transition and ensured a timely migration.

I also worked on adjusting the simulation for the Meta Quest 3 headset to provide a means for remote development of the simulation. The headset allows the wearer to stream the simulation to it and interact with it through VR controllers, technically allowing the simulation to be carried out with a VR headset.

## Tools and technologies

C++, Python, H3D graphics engine, CI/CD, haptics, VR, Windows

## Outcome

The new exercises expanded the cataract procedures and training scenarios supported by the simulator.
