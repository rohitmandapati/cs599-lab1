// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2025.1 (64-bit)
// Tool Version Limit: 2025.05
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
/***************************** Include Files *********************************/
#include "xcordic.h"

/************************** Function Implementation *************************/
#ifndef __linux__
int XCordic_CfgInitialize(XCordic *InstancePtr, XCordic_Config *ConfigPtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(ConfigPtr != NULL);

    InstancePtr->Control_BaseAddress = ConfigPtr->Control_BaseAddress;
    InstancePtr->IsReady = XIL_COMPONENT_IS_READY;

    return XST_SUCCESS;
}
#endif

void XCordic_Start(XCordic *InstancePtr) {
    u32 Data;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XCordic_ReadReg(InstancePtr->Control_BaseAddress, XCORDIC_CONTROL_ADDR_AP_CTRL) & 0x80;
    XCordic_WriteReg(InstancePtr->Control_BaseAddress, XCORDIC_CONTROL_ADDR_AP_CTRL, Data | 0x01);
}

u32 XCordic_IsDone(XCordic *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XCordic_ReadReg(InstancePtr->Control_BaseAddress, XCORDIC_CONTROL_ADDR_AP_CTRL);
    return (Data >> 1) & 0x1;
}

u32 XCordic_IsIdle(XCordic *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XCordic_ReadReg(InstancePtr->Control_BaseAddress, XCORDIC_CONTROL_ADDR_AP_CTRL);
    return (Data >> 2) & 0x1;
}

u32 XCordic_IsReady(XCordic *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XCordic_ReadReg(InstancePtr->Control_BaseAddress, XCORDIC_CONTROL_ADDR_AP_CTRL);
    // check ap_start to see if the pcore is ready for next input
    return !(Data & 0x1);
}

void XCordic_Continue(XCordic *InstancePtr) {
    u32 Data;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XCordic_ReadReg(InstancePtr->Control_BaseAddress, XCORDIC_CONTROL_ADDR_AP_CTRL) & 0x80;
    XCordic_WriteReg(InstancePtr->Control_BaseAddress, XCORDIC_CONTROL_ADDR_AP_CTRL, Data | 0x10);
}

void XCordic_EnableAutoRestart(XCordic *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XCordic_WriteReg(InstancePtr->Control_BaseAddress, XCORDIC_CONTROL_ADDR_AP_CTRL, 0x80);
}

void XCordic_DisableAutoRestart(XCordic *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XCordic_WriteReg(InstancePtr->Control_BaseAddress, XCORDIC_CONTROL_ADDR_AP_CTRL, 0);
}

void XCordic_Set_theta(XCordic *InstancePtr, u64 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XCordic_WriteReg(InstancePtr->Control_BaseAddress, XCORDIC_CONTROL_ADDR_THETA_DATA, (u32)(Data));
    XCordic_WriteReg(InstancePtr->Control_BaseAddress, XCORDIC_CONTROL_ADDR_THETA_DATA + 4, (u32)(Data >> 32));
}

u64 XCordic_Get_theta(XCordic *InstancePtr) {
    u64 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XCordic_ReadReg(InstancePtr->Control_BaseAddress, XCORDIC_CONTROL_ADDR_THETA_DATA);
    Data += (u64)XCordic_ReadReg(InstancePtr->Control_BaseAddress, XCORDIC_CONTROL_ADDR_THETA_DATA + 4) << 32;
    return Data;
}

void XCordic_Set_s(XCordic *InstancePtr, u64 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XCordic_WriteReg(InstancePtr->Control_BaseAddress, XCORDIC_CONTROL_ADDR_S_DATA, (u32)(Data));
    XCordic_WriteReg(InstancePtr->Control_BaseAddress, XCORDIC_CONTROL_ADDR_S_DATA + 4, (u32)(Data >> 32));
}

u64 XCordic_Get_s(XCordic *InstancePtr) {
    u64 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XCordic_ReadReg(InstancePtr->Control_BaseAddress, XCORDIC_CONTROL_ADDR_S_DATA);
    Data += (u64)XCordic_ReadReg(InstancePtr->Control_BaseAddress, XCORDIC_CONTROL_ADDR_S_DATA + 4) << 32;
    return Data;
}

void XCordic_Set_c(XCordic *InstancePtr, u64 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XCordic_WriteReg(InstancePtr->Control_BaseAddress, XCORDIC_CONTROL_ADDR_C_DATA, (u32)(Data));
    XCordic_WriteReg(InstancePtr->Control_BaseAddress, XCORDIC_CONTROL_ADDR_C_DATA + 4, (u32)(Data >> 32));
}

u64 XCordic_Get_c(XCordic *InstancePtr) {
    u64 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XCordic_ReadReg(InstancePtr->Control_BaseAddress, XCORDIC_CONTROL_ADDR_C_DATA);
    Data += (u64)XCordic_ReadReg(InstancePtr->Control_BaseAddress, XCORDIC_CONTROL_ADDR_C_DATA + 4) << 32;
    return Data;
}

void XCordic_InterruptGlobalEnable(XCordic *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XCordic_WriteReg(InstancePtr->Control_BaseAddress, XCORDIC_CONTROL_ADDR_GIE, 1);
}

void XCordic_InterruptGlobalDisable(XCordic *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XCordic_WriteReg(InstancePtr->Control_BaseAddress, XCORDIC_CONTROL_ADDR_GIE, 0);
}

void XCordic_InterruptEnable(XCordic *InstancePtr, u32 Mask) {
    u32 Register;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Register =  XCordic_ReadReg(InstancePtr->Control_BaseAddress, XCORDIC_CONTROL_ADDR_IER);
    XCordic_WriteReg(InstancePtr->Control_BaseAddress, XCORDIC_CONTROL_ADDR_IER, Register | Mask);
}

void XCordic_InterruptDisable(XCordic *InstancePtr, u32 Mask) {
    u32 Register;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Register =  XCordic_ReadReg(InstancePtr->Control_BaseAddress, XCORDIC_CONTROL_ADDR_IER);
    XCordic_WriteReg(InstancePtr->Control_BaseAddress, XCORDIC_CONTROL_ADDR_IER, Register & (~Mask));
}

void XCordic_InterruptClear(XCordic *InstancePtr, u32 Mask) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XCordic_WriteReg(InstancePtr->Control_BaseAddress, XCORDIC_CONTROL_ADDR_ISR, Mask);
}

u32 XCordic_InterruptGetEnabled(XCordic *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCordic_ReadReg(InstancePtr->Control_BaseAddress, XCORDIC_CONTROL_ADDR_IER);
}

u32 XCordic_InterruptGetStatus(XCordic *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XCordic_ReadReg(InstancePtr->Control_BaseAddress, XCORDIC_CONTROL_ADDR_ISR);
}

