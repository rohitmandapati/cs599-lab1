set SynModuleInfo {
  {SRCNAME cordic MODELNAME cordic RTLNAME cordic IS_TOP 1
    SUBMODULES {
      {MODELNAME cordic_cordic_ctab_ROM_AUTO_1R RTLNAME cordic_cordic_ctab_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cordic_control_s_axi RTLNAME cordic_control_s_axi BINDTYPE interface TYPE interface_s_axilite}
      {MODELNAME cordic_flow_control_loop_pipe RTLNAME cordic_flow_control_loop_pipe BINDTYPE interface TYPE internal_upc_flow_control INSTNAME cordic_flow_control_loop_pipe_U}
    }
  }
}
