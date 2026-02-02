set SynModuleInfo {
  {SRCNAME cordic MODELNAME cordic RTLNAME cordic IS_TOP 1
    SUBMODULES {
      {MODELNAME cordic_dsub_64ns_64ns_64_5_full_dsp_1 RTLNAME cordic_dsub_64ns_64ns_64_5_full_dsp_1 BINDTYPE op TYPE dsub IMPL fulldsp LATENCY 4 ALLOW_PRAGMA 1}
      {MODELNAME cordic_dadd_64ns_64ns_64_5_full_dsp_1 RTLNAME cordic_dadd_64ns_64ns_64_5_full_dsp_1 BINDTYPE op TYPE dadd IMPL fulldsp LATENCY 4 ALLOW_PRAGMA 1}
      {MODELNAME cordic_dmul_64ns_64ns_64_5_max_dsp_1 RTLNAME cordic_dmul_64ns_64ns_64_5_max_dsp_1 BINDTYPE op TYPE dmul IMPL maxdsp LATENCY 4 ALLOW_PRAGMA 1}
      {MODELNAME cordic_dcmp_64ns_64ns_1_2_no_dsp_1 RTLNAME cordic_dcmp_64ns_64ns_1_2_no_dsp_1 BINDTYPE op TYPE dcmp IMPL auto LATENCY 1 ALLOW_PRAGMA 1}
      {MODELNAME cordic_sparsemux_7_2_64_1_1 RTLNAME cordic_sparsemux_7_2_64_1_1 BINDTYPE op TYPE sparsemux IMPL onehotencoding_realdef}
      {MODELNAME cordic_cordic_ctab_ROM_AUTO_1R RTLNAME cordic_cordic_ctab_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME cordic_control_s_axi RTLNAME cordic_control_s_axi BINDTYPE interface TYPE interface_s_axilite}
      {MODELNAME cordic_flow_control_loop_pipe RTLNAME cordic_flow_control_loop_pipe BINDTYPE interface TYPE internal_upc_flow_control INSTNAME cordic_flow_control_loop_pipe_U}
    }
  }
}
