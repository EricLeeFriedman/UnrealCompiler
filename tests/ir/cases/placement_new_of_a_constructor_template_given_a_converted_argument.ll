target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v170 = alloca [24 x i8], align 8
  %v172 = alloca [64 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 8 %v170, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v170, i8 0, i64 16, i1 false)
  store ptr %v170, ptr %v170, align 8
  %t0 = getelementptr inbounds i8, ptr %v170, i64 16
  store i32 40, ptr %t0, align 4
  call void @"??$CreateSP@USPick@@$$V@?$TDelegate@$$A6AHH@ZUFPolicy@@@@SA?AU0@PEAUSPick@@P81@EAAHH@Z@Z"(ptr sret([64 x i8]) align 1 %v172, ptr %v170, ptr @"?on@SPick@@QEAAHH@Z")
  %t1 = call i32 @"??$exec@USPick@@@?$TDelegate@$$A6AHH@ZUFPolicy@@@@QEAAHH@Z"(ptr %v172, i32 2)
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"?on@SPick@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v167 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v167, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  %t2 = load i32, ptr %t1, align 4
  %t3 = load i32, ptr %v167, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

$"?on@SPick@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local void @"??$CreateSP@USPick@@$$V@?$TDelegate@$$A6AHH@ZUFPolicy@@@@SA?AU0@PEAUSPick@@P81@EAAHH@Z@Z"(ptr sret([64 x i8]) align 1 %ret, ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %v149 = alloca ptr, align 8
  %v152 = alloca ptr, align 8
  %v160 = alloca [64 x i8], align 1
  store ptr %a0, ptr %v149, align 8
  store ptr %a1, ptr %v152, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  store ptr %v160, ptr %m0, align 8
  %t0 = call ptr @"??2@YAPEAX_KAEBUFPriv@@@Z"(i64 24, ptr %m0)
  %t1 = load ptr, ptr %v149, align 8
  call void @"?AsShared@?$TSharedFromThis@USWidget@@@@QEAA?AU?$TSharedRef@USWidget@@$00@@XZ"(ptr %t1, ptr sret([8 x i8]) align 8 %m2)
  %t2 = call i64 @"??$StaticCastSharedRef@USPick@@USWidget@@$00@@YA?AU?$TSharedRef@USPick@@$00@@AEBU?$TSharedRef@USWidget@@$00@@@Z"(ptr %m2)
  store i64 %t2, ptr %m3, align 8
  %t3 = call ptr @"??$?0USPick@@@?$TSharedPtr@USPick@@$00@@QEAA@AEBU?$TSharedRef@USPick@@$00@@@Z"(ptr %m1, ptr %m3)
  %t4 = load ptr, ptr %v152, align 8
  %t5 = call ptr @"??$?0$$V@?$TInst@$0A@USPick@@$00$$A6AHH@ZUFPolicy@@$$V@@QEAA@AEBU?$TSharedPtr@USPick@@$00@@P8SPick@@EAAHH@Z@Z"(ptr %t0, ptr %m1, ptr %t4)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %v160, i64 64, i1 false)
  ret void
}

$"??$CreateSP@USPick@@$$V@?$TDelegate@$$A6AHH@ZUFPolicy@@@@SA?AU0@PEAUSPick@@P81@EAAHH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$exec@USPick@@@?$TDelegate@$$A6AHH@ZUFPolicy@@@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v175 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v175, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v175, align 4
  %t2 = call i32 @"?call@?$TInst@$0A@USPick@@$00$$A6AHH@ZUFPolicy@@$$V@@QEAAHH@Z"(ptr %t0, i32 %t1)
  ret i32 %t2
}

$"??$exec@USPick@@@?$TDelegate@$$A6AHH@ZUFPolicy@@@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??2@YAPEAX_KAEBUFPriv@@@Z"(i64 %a0, ptr %a1) comdat {
L0:
  %v87 = alloca i64, align 8
  %v88 = alloca ptr, align 8
  store i64 %a0, ptr %v87, align 8
  store ptr %a1, ptr %v88, align 8
  %t0 = load ptr, ptr %v88, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??2@YAPEAX_KAEBUFPriv@@@Z" = comdat any

define linkonce_odr dso_local void @"?AsShared@?$TSharedFromThis@USWidget@@@@QEAA?AU?$TSharedRef@USWidget@@$00@@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v76 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  store ptr %t1, ptr %v76, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %v76, i64 8, i1 false)
  ret void
}

$"?AsShared@?$TSharedFromThis@USWidget@@@@QEAA?AU?$TSharedRef@USWidget@@$00@@XZ" = comdat any

define linkonce_odr dso_local i64 @"??$StaticCastSharedRef@USPick@@USWidget@@$00@@YA?AU?$TSharedRef@USPick@@$00@@AEBU?$TSharedRef@USWidget@@$00@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v80 = alloca ptr, align 8
  %v83 = alloca [8 x i8], align 8
  store ptr %a0, ptr %v80, align 8
  %t0 = load ptr, ptr %v80, align 8
  %t1 = load ptr, ptr %t0, align 8
  store ptr %t1, ptr %v83, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v83, i64 8, i1 false)
  %t2 = load i64, ptr %m0, align 8
  ret i64 %t2
}

$"??$StaticCastSharedRef@USPick@@USWidget@@$00@@YA?AU?$TSharedRef@USPick@@$00@@AEBU?$TSharedRef@USWidget@@$00@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0USPick@@@?$TSharedPtr@USPick@@$00@@QEAA@AEBU?$TSharedRef@USPick@@$00@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v60 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v60, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v60, align 8
  %t3 = load ptr, ptr %t2, align 8
  store ptr %t3, ptr %t1, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0USPick@@@?$TSharedPtr@USPick@@$00@@QEAA@AEBU?$TSharedRef@USPick@@$00@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0$$V@?$TInst@$0A@USPick@@$00$$A6AHH@ZUFPolicy@@$$V@@QEAA@AEBU?$TSharedPtr@USPick@@$00@@P8SPick@@EAAHH@Z@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v123 = alloca ptr, align 8
  %v124 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v123, align 8
  store ptr %a1, ptr %v124, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0?$TCommon@$$A6AHH@ZUFPolicy@@$$V@@QEAA@XZ"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load ptr, ptr %v123, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t3, ptr align 8 %t4, i64 8, i1 false)
  %t5 = getelementptr inbounds i8, ptr %t2, i64 16
  %t6 = load ptr, ptr %v124, align 8
  store ptr %t6, ptr %t5, align 8
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??$?0$$V@?$TInst@$0A@USPick@@$00$$A6AHH@ZUFPolicy@@$$V@@QEAA@AEBU?$TSharedPtr@USPick@@$00@@P8SPick@@EAAHH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"?call@?$TInst@$0A@USPick@@$00$$A6AHH@ZUFPolicy@@$$V@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v175 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v175, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 16
  %t5 = load ptr, ptr %t4, align 8
  %t6 = load i32, ptr %v175, align 4
  %t7 = call i32 %t5(ptr %t2, i32 %t6)
  ret i32 %t7
}

$"?call@?$TInst@$0A@USPick@@$00$$A6AHH@ZUFPolicy@@$$V@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$TCommon@$$A6AHH@ZUFPolicy@@$$V@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 5, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$TCommon@$$A6AHH@ZUFPolicy@@$$V@@QEAA@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

