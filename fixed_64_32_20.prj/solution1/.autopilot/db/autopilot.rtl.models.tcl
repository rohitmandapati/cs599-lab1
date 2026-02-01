set SynModuleInfo {
  {SRCNAME cordic MODELNAME cordic RTLNAME cordic IS_TOP 1
    SUBMODULES {
      {MODELNAME mul_32ns_33s_65_1_1 RTLNAME cordic_mul_32ns_33s_65_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME mul_64s_33s_96_1_1 RTLNAME cordic_mul_64s_33s_96_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME cordic_ctab_ROM_AUTO_1R RTLNAME cordic_cordic_ctab_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME control_s_axi RTLNAME cordic_control_s_axi BINDTYPE interface TYPE interface_s_axilite}
      {MODELNAME flow_control_loop_pipe RTLNAME cordic_flow_control_loop_pipe BINDTYPE interface TYPE internal_upc_flow_control INSTNAME cordic_flow_control_loop_pipe_U}
    }
  }
}
