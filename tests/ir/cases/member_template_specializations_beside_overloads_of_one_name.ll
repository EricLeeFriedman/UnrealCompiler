target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local dllexport float @"??$GetValue@MUV3@@@Facade@Chaos@@IEBAMHAEBU?$AView@$$CBUV3@@H@@@Z"(ptr %this, i32 %a0, ptr %a1) {
L0:
  %this.addr = alloca ptr, align 8
  %v69 = alloca i32, align 4
  %v70 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v69, align 4
  store ptr %a1, ptr %v70, align 8
  %t0 = load ptr, ptr %v70, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %v69, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = mul i64 %t3, 12
  %t5 = getelementptr inbounds i8, ptr %t1, i64 %t4
  %t6 = load float, ptr %t5, align 4
  ret float %t6
}

define dso_local dllexport i32 @"??$GetValue@HUV3@@@Facade@Chaos@@IEBAHHAEBU?$AView@$$CBUV3@@H@@@Z"(ptr %this, i32 %a0, ptr %a1) {
L0:
  %this.addr = alloca ptr, align 8
  %v72 = alloca i32, align 4
  %v73 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v72, align 4
  store ptr %a1, ptr %v73, align 8
  %t0 = load ptr, ptr %v73, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %v72, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = mul i64 %t3, 12
  %t5 = getelementptr inbounds i8, ptr %t1, i64 %t4
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load float, ptr %t6, align 4
  %t8 = fptosi float %t7 to i32
  ret i32 %t8
}

define dso_local float @"?Low@Facade@Chaos@@QEBAMHAEBU?$AView@$$CBUV3@@H@@@Z"(ptr %this, i32 %a0, ptr %a1) {
L0:
  %this.addr = alloca ptr, align 8
  %v75 = alloca i32, align 4
  %v76 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v75, align 4
  store ptr %a1, ptr %v76, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v75, align 4
  %t2 = load ptr, ptr %v76, align 8
  %t3 = call float @"??$GetValue@MUV3@@@Facade@Chaos@@IEBAMHAEBU?$AView@$$CBUV3@@H@@@Z"(ptr %t0, i32 %t1, ptr %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load i32, ptr %v75, align 4
  %t6 = load ptr, ptr %v76, align 8
  %t7 = call i32 @"??$GetValue@HUV3@@@Facade@Chaos@@IEBAHHAEBU?$AView@$$CBUV3@@H@@@Z"(ptr %t4, i32 %t5, ptr %t6)
  %t8 = sitofp i32 %t7 to float
  %t9 = fadd float %t3, %t8
  ret float %t9
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v79 = alloca [1 x [12 x i8]], align 4
  %v80 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v79, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v79, i8 0, i64 12, i1 false)
  store float 0x3FF0000000000000, ptr %v79, align 4
  %t0 = getelementptr inbounds i8, ptr %v79, i64 4
  store float 0x4000000000000000, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v79, i64 8
  store float 0x4008000000000000, ptr %t1, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  store ptr %v79, ptr %m0, align 8
  %t2 = call float @"?Low@Facade@Chaos@@QEBAMHAEBU?$AView@$$CBUV3@@H@@@Z"(ptr %v80, i32 0, ptr %m0)
  %t3 = fptosi float %t2 to i32
  ret i32 %t3
}

define weak_odr dso_local dllexport i32 @"??$GetValue@HH@Facade@Chaos@@IEBAHHAEBU?$AView@$$CBHH@@@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v63 = alloca i32, align 4
  %v64 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v63, align 4
  store ptr %a1, ptr %v64, align 8
  %t0 = load ptr, ptr %v64, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %v63, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %t1, i64 %t4
  %t6 = load i32, ptr %t5, align 4
  ret i32 %t6
}

$"??$GetValue@HH@Facade@Chaos@@IEBAHHAEBU?$AView@$$CBHH@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

