# dcit26-compilation

A compilation of Flutter and Dart laboratory activities for DCIT 26 – Application Development and Emerging Technologies.

## Labs

- Lab 1 – Hello World: `lab1_hello_world/`
- Lab 2 – Student Profile: `lab2_student_profile/`
- Lab 3 – Input and List: `lab3_input_list/`
- Lab 4 – Modal and Scrolling: `lab4_modal/`
- Lab 5 – Navigation: `lab5_navigation/`
- Lab 6 – Passing Product Data: `lab6_products/`
- Lab 7 – Networking: `lab7_networking/`

## Navigation structure

Lab 5 uses one root `Navigator` with named and `MaterialPageRoute` routes. `About` is a distinct route, while the Drawer remains available on the Home, Profile, and About screens.

## Network data

Lab 7 requests generated sample profiles from Random User Generator. The app uses the exact fetched user for its detail screen and does not display password or hash fields.
