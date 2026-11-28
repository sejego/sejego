---
layout: project
image: /assets/images/motor.jpeg
title: Digital twin for a propulsion drive system
description: Built a middleware that connects a physical motor with its digital twin
---

At Tallinn University of Technology (TalTech), the PSG-453 research project developed a digital twin for the propulsion drive of IseAuto, an autonomous electric vehicle. The system connects a physical motor test bench with software models to support monitoring and analysis of the drive system. My work covered the communication layer between the traction motor and its analytical model, as well as software for the loading motors that simulate the drive's load.

{:refdef: style="text-align: center;"}
![Electric motor test bench with motors, wiring, and a monitor]({{ '/assets/images/motor.jpeg' | relative_url }} "Propulsion drive test bench")<br>
<small>Propulsion drive test bench in the TalTech lab</small>
{: refdef}

## My role

During my MSc studies I worked on integrating the project's motor hardware and simulation software. The traction motor integration was the subject of my master's thesis, *Middleware framework for Digital Twin entities communication*.

## What I worked on

I designed and implemented a ROS 2 middleware framework that carries data between the motor test bench and an analytical motor model. I used a Teensy 4.0 microcontroller and micro-ROS to sample voltage and current from the traction motor's frequency converter, package the measurements as ROS messages, and publish them to the rest of the system.

I connected the MATLAB/Simulink motor model to the middleware so it could receive measurements and publish calculated torque and angular velocity. I also tested message latency and delivery. When the MATLAB runtime dropped messages at the required frequency, I generated and ran the model as a C++ ROS 2 node and repeated the test.

I also built the [ROS 2 loading motor digital twin package](https://github.com/TalTech-PSG453/ros2-loading_motor_dt). It accepts voltage and current data from ROS 2 topics or recorded CSV files and connects the loading motor to MATLAB-generated C++ service nodes and a Unity visualization.

## Tools and technologies

ROS 2, micro-ROS, C++, MATLAB/Simulink, Unity, Teensy 4.0, and the propulsion drive motor test bench.

## Outcome

The resulting middleware connected the physical traction motor with its analytical model. In the latency test, the generated C++ node delivered all 60,000 test messages, compared with 560 delivered by the MATLAB runtime. The C++ version had an average measured latency of 197 microseconds.

The work served as topic for [my master's thesis](https://digikogu.taltech.ee/et/Download/852bc888-4089-4d96-b0c4-23e85542ab37) which was successfully defended with distinction. The source code is available at [loading motor digital twin repository](https://github.com/TalTech-PSG453/ros2-loading_motor_dt). The broader research project is described in [Estonian Research Portal](https://www.etis.ee/Portal/Projects/Display/72b66c74-e911-49c3-ac6a-6716f9e72ba5). My work has also was used in writing several academic publications (available below) that were accepted to journals and presented at conferences.

## Publications

- S. Jegorov et al., "Novel Digital Twin Concept for Industrial Application. Study Case: Propulsion Drive System." Proceedings of the ASME 2022 International Mechanical Engineering Congress and Exposition. Volume 2B: Advanced Manufacturing. Columbus, Ohio, USA. October 30–November 3, 2022. V02BT02A011. ASME. doi: [10.1115/IMECE2022-97243](https://doi.org/10.1115/IMECE2022-97243)

- M. Ibrahim et al., "Conceptual Modelling of an EV-Permanent Magnet Synchronous Motor Digital Twin." *IEEE-PEMC International Power Electronics and Motion Control Conference.* Brasov, Romania. September 25-29, 2022. IEEE. link: [ETIS](https://www.etis.ee/Portal/Publications/Display/30c67d44-e946-4e58-9949-5bb56b54d92d)

- V. Rjabtšikov et al., "Digital Twin Service Unit for AC Motor Stator Inter-Turn Short Circuit Fault Detection," *2021 28th International Workshop on Electric Drives: Improving Reliability of Electric Drives (IWED)*, 2021, pp. 1-5, doi: [10.1109/IWED52055.2021.9376328](https://doi.org/10.1109/IWED52055.2021.9376328).

- V. Kuts et al., ‘ROS middle-layer integration to Unity 3D as an interface option for propulsion drive simulations of autonomous vehicles’, *IOP Conference Series: Materials Science and Engineering*, vol. 1140, no.1, pp. 012008, May 2021, doi: [10.1088/1757-899X/1140/1/012008](https://doi.org/10.1088/1757-899X/1140/1/012008).

- V. Kuts et al., "Digital Twin: Universal User Interface for Online Management of the Manufacturing System." *Proceedings of the ASME 2021 International Mechanical Engineering Congress and Exposition. Volume 2B: Advanced Manufacturing.* Virtual, Online. November 1–5, 2021. V02BT02A003. ASME. doi: [10.1115/IMECE2021-69092](https://doi.org/10.1115/IMECE2021-69092).