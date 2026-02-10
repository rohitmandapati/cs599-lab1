//=========================================================================
// cordic.cpp
//=========================================================================
// @brief : A CORDIC implementation of sine and cosine functions.

#include "cordic.h"
#include <math.h>

#include <iostream>

//-----------------------------------
// cordic function
//-----------------------------------
// @param[in]  : theta - input angle
// @param[out] : s - sine output
// @param[out] : c - cosine output
void cordic(theta_type theta, cos_sin_type &s, cos_sin_type &c) {
// -----------------------------
// YOUR CODE GOES HERE
// -----------------------------



#ifdef FIXED_TYPE // fixed-point design
FIXED_STEP_LOOP:
  // All values are of type cos_sin_type, which is a fixed-point type defined in cordic.h
  // This allows the same code to vary the bit-width of the fixed-point representation

   // K is scaling factor from "Parallel Programming for FPGAs"
  const cos_sin_type K = (cos_sin_type)0.6072529350088812561694; 

  cos_sin_type x = K;
  cos_sin_type y = 0;
  
UNROLL_LOOP: // This is for the unroll optimization directive
  for (int i = 0; i < NUM_ITER; i++) {
    // checks if our angle is above or below the target angle, and performs the appropriate rotation
    if (theta >= 0) {
      cos_sin_type x_new = x - (y >> i);
      cos_sin_type y_new = y + (x >> i);
      theta_type t_new = theta - cordic_ctab[i];
      x = x_new;
      y = y_new;
      theta = t_new;
    } else {
      cos_sin_type x_new = x + (y >> i);
      cos_sin_type y_new = y - (x >> i);
      theta_type t_new = theta + cordic_ctab[i];
      x = x_new;
      y = y_new;
      theta = t_new;    
    }

  }

  c = x;
  s = y;
#else // floating point design

FLOAT_STEP_LOOP:
   // K is scaling factor from "Parallel Programming for FPGAs"
  const double K = (double)0.6072529350088812561694; 

  double x = K;
  double y = 0;

  // This iteration loop is essentially the same as the fixed point version
  for (int i = 0; i < NUM_ITER; i++) {
    double sign = (theta >= 0) ? (double)1 : (double)-1;

    double x_new = x - sign * (std::ldexp(y, -i)); // std::ldexp(y, -i) is equivalent to y * 2^(-i) which is more efficient than using pow(2, -i)
    double y_new = y + sign * (std::ldexp(x, -i)); // Using >> with floats leads to undefined behavior so we cannot use it here
    double t_new = theta - sign * cordic_ctab[i];
    x = x_new;
    y = y_new;
    theta = t_new;
  }
  c = x;
  s = y;

#endif

}
