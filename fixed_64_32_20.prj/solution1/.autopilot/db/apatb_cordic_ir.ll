; ModuleID = '/home/ugrad/rohitm06/cs599n1/lab1/fixed_64_32_20.prj/solution1/.autopilot/db/a.g.ld.5.gdce.bc'
source_filename = "llvm-link"
target datalayout = "e-m:e-i64:64-i128:128-i256:256-i512:512-i1024:1024-i2048:2048-i4096:4096-n8:16:32:64-S128-v16:16-v24:32-v32:32-v48:64-v96:128-v192:256-v256:256-v512:512-v1024:1024"
target triple = "fpga64-xilinx-none"

%"struct.ap_fixed<64, 32, AP_TRN, AP_WRAP, 0>" = type { %"struct.ap_fixed_base<64, 32, true, AP_TRN, AP_WRAP, 0>" }
%"struct.ap_fixed_base<64, 32, true, AP_TRN, AP_WRAP, 0>" = type { %"struct.ssdm_int<64, true>" }
%"struct.ssdm_int<64, true>" = type { i64 }

; Function Attrs: argmemonly noinline willreturn
define void @apatb_cordic_ir(%"struct.ap_fixed<64, 32, AP_TRN, AP_WRAP, 0>"* nocapture readonly %theta, %"struct.ap_fixed<64, 32, AP_TRN, AP_WRAP, 0>"* noalias nocapture nonnull dereferenceable(8) %s, %"struct.ap_fixed<64, 32, AP_TRN, AP_WRAP, 0>"* noalias nocapture nonnull dereferenceable(8) %c) local_unnamed_addr #0 {
entry:
  %s_copy = alloca i64, align 512
  %c_copy = alloca i64, align 512
  call fastcc void @copy_in(%"struct.ap_fixed<64, 32, AP_TRN, AP_WRAP, 0>"* nonnull %s, i64* nonnull align 512 %s_copy, %"struct.ap_fixed<64, 32, AP_TRN, AP_WRAP, 0>"* nonnull %c, i64* nonnull align 512 %c_copy)
  call void @apatb_cordic_hw(%"struct.ap_fixed<64, 32, AP_TRN, AP_WRAP, 0>"* %theta, i64* %s_copy, i64* %c_copy)
  call void @copy_back(%"struct.ap_fixed<64, 32, AP_TRN, AP_WRAP, 0>"* %s, i64* %s_copy, %"struct.ap_fixed<64, 32, AP_TRN, AP_WRAP, 0>"* %c, i64* %c_copy)
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @copy_in(%"struct.ap_fixed<64, 32, AP_TRN, AP_WRAP, 0>"* noalias readonly "unpacked"="0", i64* noalias nocapture align 512 "unpacked"="1.0", %"struct.ap_fixed<64, 32, AP_TRN, AP_WRAP, 0>"* noalias readonly "unpacked"="2", i64* noalias nocapture align 512 "unpacked"="3.0") unnamed_addr #1 {
entry:
  call fastcc void @"onebyonecpy_hls.p0struct.ap_fixed<64, 32, AP_TRN, AP_WRAP, 0>.11"(i64* align 512 %1, %"struct.ap_fixed<64, 32, AP_TRN, AP_WRAP, 0>"* %0)
  call fastcc void @"onebyonecpy_hls.p0struct.ap_fixed<64, 32, AP_TRN, AP_WRAP, 0>.11"(i64* align 512 %3, %"struct.ap_fixed<64, 32, AP_TRN, AP_WRAP, 0>"* %2)
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @copy_out(%"struct.ap_fixed<64, 32, AP_TRN, AP_WRAP, 0>"* noalias "unpacked"="0", i64* noalias nocapture readonly align 512 "unpacked"="1.0", %"struct.ap_fixed<64, 32, AP_TRN, AP_WRAP, 0>"* noalias "unpacked"="2", i64* noalias nocapture readonly align 512 "unpacked"="3.0") unnamed_addr #2 {
entry:
  call fastcc void @"onebyonecpy_hls.p0struct.ap_fixed<64, 32, AP_TRN, AP_WRAP, 0>"(%"struct.ap_fixed<64, 32, AP_TRN, AP_WRAP, 0>"* %0, i64* align 512 %1)
  call fastcc void @"onebyonecpy_hls.p0struct.ap_fixed<64, 32, AP_TRN, AP_WRAP, 0>"(%"struct.ap_fixed<64, 32, AP_TRN, AP_WRAP, 0>"* %2, i64* align 512 %3)
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @"onebyonecpy_hls.p0struct.ap_fixed<64, 32, AP_TRN, AP_WRAP, 0>"(%"struct.ap_fixed<64, 32, AP_TRN, AP_WRAP, 0>"* noalias "unpacked"="0" %dst, i64* noalias nocapture readonly align 512 "unpacked"="1.0" %src) unnamed_addr #3 {
entry:
  %0 = icmp eq %"struct.ap_fixed<64, 32, AP_TRN, AP_WRAP, 0>"* %dst, null
  br i1 %0, label %ret, label %copy

copy:                                             ; preds = %entry
  %dst.0.0.04 = getelementptr %"struct.ap_fixed<64, 32, AP_TRN, AP_WRAP, 0>", %"struct.ap_fixed<64, 32, AP_TRN, AP_WRAP, 0>"* %dst, i64 0, i32 0, i32 0, i32 0
  %1 = load i64, i64* %src, align 512
  store i64 %1, i64* %dst.0.0.04, align 8
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @"onebyonecpy_hls.p0struct.ap_fixed<64, 32, AP_TRN, AP_WRAP, 0>.11"(i64* noalias nocapture align 512 "unpacked"="0.0" %dst, %"struct.ap_fixed<64, 32, AP_TRN, AP_WRAP, 0>"* noalias readonly "unpacked"="1" %src) unnamed_addr #3 {
entry:
  %0 = icmp eq %"struct.ap_fixed<64, 32, AP_TRN, AP_WRAP, 0>"* %src, null
  br i1 %0, label %ret, label %copy

copy:                                             ; preds = %entry
  %src.0.0.03 = getelementptr %"struct.ap_fixed<64, 32, AP_TRN, AP_WRAP, 0>", %"struct.ap_fixed<64, 32, AP_TRN, AP_WRAP, 0>"* %src, i64 0, i32 0, i32 0, i32 0
  %1 = load i64, i64* %src.0.0.03, align 8
  store i64 %1, i64* %dst, align 512
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

declare i8* @malloc(i64)

declare void @free(i8*)

declare void @apatb_cordic_hw(%"struct.ap_fixed<64, 32, AP_TRN, AP_WRAP, 0>"*, i64*, i64*)

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @copy_back(%"struct.ap_fixed<64, 32, AP_TRN, AP_WRAP, 0>"* noalias "unpacked"="0", i64* noalias nocapture readonly align 512 "unpacked"="1.0", %"struct.ap_fixed<64, 32, AP_TRN, AP_WRAP, 0>"* noalias "unpacked"="2", i64* noalias nocapture readonly align 512 "unpacked"="3.0") unnamed_addr #2 {
entry:
  call fastcc void @"onebyonecpy_hls.p0struct.ap_fixed<64, 32, AP_TRN, AP_WRAP, 0>"(%"struct.ap_fixed<64, 32, AP_TRN, AP_WRAP, 0>"* %0, i64* align 512 %1)
  call fastcc void @"onebyonecpy_hls.p0struct.ap_fixed<64, 32, AP_TRN, AP_WRAP, 0>"(%"struct.ap_fixed<64, 32, AP_TRN, AP_WRAP, 0>"* %2, i64* align 512 %3)
  ret void
}

declare void @cordic_hw_stub(%"struct.ap_fixed<64, 32, AP_TRN, AP_WRAP, 0>"* nocapture readonly, %"struct.ap_fixed<64, 32, AP_TRN, AP_WRAP, 0>"* noalias nocapture nonnull, %"struct.ap_fixed<64, 32, AP_TRN, AP_WRAP, 0>"* noalias nocapture nonnull)

define void @cordic_hw_stub_wrapper(%"struct.ap_fixed<64, 32, AP_TRN, AP_WRAP, 0>"*, i64*, i64*) #4 {
entry:
  %3 = call i8* @malloc(i64 8)
  %4 = bitcast i8* %3 to %"struct.ap_fixed<64, 32, AP_TRN, AP_WRAP, 0>"*
  %5 = call i8* @malloc(i64 8)
  %6 = bitcast i8* %5 to %"struct.ap_fixed<64, 32, AP_TRN, AP_WRAP, 0>"*
  call void @copy_out(%"struct.ap_fixed<64, 32, AP_TRN, AP_WRAP, 0>"* %4, i64* %1, %"struct.ap_fixed<64, 32, AP_TRN, AP_WRAP, 0>"* %6, i64* %2)
  call void @cordic_hw_stub(%"struct.ap_fixed<64, 32, AP_TRN, AP_WRAP, 0>"* %0, %"struct.ap_fixed<64, 32, AP_TRN, AP_WRAP, 0>"* %4, %"struct.ap_fixed<64, 32, AP_TRN, AP_WRAP, 0>"* %6)
  call void @copy_in(%"struct.ap_fixed<64, 32, AP_TRN, AP_WRAP, 0>"* %4, i64* %1, %"struct.ap_fixed<64, 32, AP_TRN, AP_WRAP, 0>"* %6, i64* %2)
  call void @free(i8* %3)
  call void @free(i8* %5)
  ret void
}

attributes #0 = { argmemonly noinline willreturn "fpga.wrapper.func"="wrapper" }
attributes #1 = { argmemonly noinline norecurse willreturn "fpga.wrapper.func"="copyin" }
attributes #2 = { argmemonly noinline norecurse willreturn "fpga.wrapper.func"="copyout" }
attributes #3 = { argmemonly noinline norecurse willreturn "fpga.wrapper.func"="onebyonecpy_hls" }
attributes #4 = { "fpga.wrapper.func"="stub" }

!llvm.dbg.cu = !{}
!llvm.ident = !{!0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0}
!llvm.module.flags = !{!1, !2, !3}
!blackbox_cfg = !{!4}

!0 = !{!"clang version 7.0.0 "}
!1 = !{i32 2, !"Dwarf Version", i32 4}
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{}
