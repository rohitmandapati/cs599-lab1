<AutoPilot:project xmlns:AutoPilot="com.autoesl.autopilot.project" projectType="C/C++" top="cordic" name="fixed_32_16_20.prj" ideType="classic">
    <files>
        <file name="cordic.cpp" sc="0" tb="false" cflags="-DFIXED_TYPE -DFULL_WIDTH=32 -DI_WIDTH=16" csimflags="" blackbox="false"/>
        <file name="../../cordic_test.cpp" sc="0" tb="1" cflags="-DFIXED_TYPE -DFULL_WIDTH=32 -DI_WIDTH=16 -Wno-unknown-pragmas" csimflags="" blackbox="false"/>
    </files>
    <solutions>
        <solution name="solution1" status=""/>
    </solutions>
    <Simulation argv="">
        <SimFlow name="csim" setup="false" optimizeCompile="false" clean="false" ldflags="" mflags=""/>
    </Simulation>
</AutoPilot:project>

