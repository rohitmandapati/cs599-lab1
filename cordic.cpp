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
  const cos_sin_type K = (cos_sin_type)0.6072529350088812561694;

  cos_sin_type x = K;
  cos_sin_type y = 0;

FIXED_STEP_LOOP:
  for (int i = 0; i < NUM_ITER; i++) {
    // sign = sign(theta)
    cos_sin_type sign = (theta >= 0) ? (cos_sin_type)1 : (cos_sin_type)-1;

    cos_sin_type x_new = x - sign * (y >> i);
    cos_sin_type y_new = y + sign * (x >> i);
    theta_type t_new = theta - sign * cordic_ctab[i];
    x = x_new;
    y = y_new;
    theta = t_new;
  }

  c = x;
  s = y;
#else // floating point design

FLOAT_STEP_LOOP:
  for (int step = 0; step < NUM_ITER; step++) {

  }

#endif

}
