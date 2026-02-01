// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2025.1 (64-bit)
// Tool Version Limit: 2025.05
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
#ifndef __linux__

#include "xstatus.h"
#ifdef SDT
#include "xparameters.h"
#endif
#include "xcordic.h"

extern XCordic_Config XCordic_ConfigTable[];

#ifdef SDT
XCordic_Config *XCordic_LookupConfig(UINTPTR BaseAddress) {
	XCordic_Config *ConfigPtr = NULL;

	int Index;

	for (Index = (u32)0x0; XCordic_ConfigTable[Index].Name != NULL; Index++) {
		if (!BaseAddress || XCordic_ConfigTable[Index].Control_BaseAddress == BaseAddress) {
			ConfigPtr = &XCordic_ConfigTable[Index];
			break;
		}
	}

	return ConfigPtr;
}

int XCordic_Initialize(XCordic *InstancePtr, UINTPTR BaseAddress) {
	XCordic_Config *ConfigPtr;

	Xil_AssertNonvoid(InstancePtr != NULL);

	ConfigPtr = XCordic_LookupConfig(BaseAddress);
	if (ConfigPtr == NULL) {
		InstancePtr->IsReady = 0;
		return (XST_DEVICE_NOT_FOUND);
	}

	return XCordic_CfgInitialize(InstancePtr, ConfigPtr);
}
#else
XCordic_Config *XCordic_LookupConfig(u16 DeviceId) {
	XCordic_Config *ConfigPtr = NULL;

	int Index;

	for (Index = 0; Index < XPAR_XCORDIC_NUM_INSTANCES; Index++) {
		if (XCordic_ConfigTable[Index].DeviceId == DeviceId) {
			ConfigPtr = &XCordic_ConfigTable[Index];
			break;
		}
	}

	return ConfigPtr;
}

int XCordic_Initialize(XCordic *InstancePtr, u16 DeviceId) {
	XCordic_Config *ConfigPtr;

	Xil_AssertNonvoid(InstancePtr != NULL);

	ConfigPtr = XCordic_LookupConfig(DeviceId);
	if (ConfigPtr == NULL) {
		InstancePtr->IsReady = 0;
		return (XST_DEVICE_NOT_FOUND);
	}

	return XCordic_CfgInitialize(InstancePtr, ConfigPtr);
}
#endif

#endif

