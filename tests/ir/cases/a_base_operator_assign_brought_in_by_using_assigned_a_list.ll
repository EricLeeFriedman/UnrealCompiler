target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 4
  %m1 = alloca [16 x i8], align 4
  %v45 = alloca [24 x i8], align 8
  %v46 = alloca float, align 4
  %t0 = sitofp i32 0 to float
  %t1 = sitofp i32 0 to float
  %t2 = sitofp i32 0 to float
  %t3 = sitofp i32 0 to float
  %t4 = call ptr @"??0V4@@QEAA@MMMM@Z"(ptr %m0, float %t0, float %t1, float %t2, float %t3)
  %t5 = call ptr @"??0?$JV@UV4@@@@QEAA@AEBUV4@@@Z"(ptr %v45, ptr %m0)
  store ptr @"??_7JV4@@6B@", ptr %v45, align 8
  %t6 = sitofp i32 1 to float
  store float %t6, ptr %v46, align 4
  %t7 = load float, ptr %v46, align 4
  %t8 = call ptr @"??0V4@@QEAA@MMMM@Z"(ptr %m1, float %t7, float 0x4000000000000000, float 0x4008000000000000, float 0x4010000000000000)
  %t9 = call ptr @"??4?$JV@UV4@@@@QEAAAEAU0@AEBUV4@@@Z"(ptr %v45, ptr %m1)
  %t10 = getelementptr inbounds i8, ptr %v45, i64 8
  %t11 = load float, ptr %t10, align 4
  %t12 = getelementptr inbounds i8, ptr %v45, i64 20
  %t13 = load float, ptr %t12, align 4
  %t14 = fadd float %t11, %t13
  %t15 = fptosi float %t14 to i32
  ret i32 %t15
}

define linkonce_odr dso_local ptr @"??0V4@@QEAA@MMMM@Z"(ptr %this, float %a0, float %a1, float %a2, float %a3) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca float, align 4
  %v24 = alloca float, align 4
  %v25 = alloca float, align 4
  %v26 = alloca float, align 4
  store ptr %this, ptr %this.addr, align 8
  store float %a0, ptr %v23, align 4
  store float %a1, ptr %v24, align 4
  store float %a2, ptr %v25, align 4
  store float %a3, ptr %v26, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load float, ptr %v23, align 4
  store float %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %t3, i64 4
  %t6 = load float, ptr %v24, align 4
  store float %t6, ptr %t5, align 4
  %t7 = getelementptr inbounds i8, ptr %t3, i64 8
  %t8 = load float, ptr %v25, align 4
  store float %t8, ptr %t7, align 4
  %t9 = getelementptr inbounds i8, ptr %t3, i64 12
  %t10 = load float, ptr %v26, align 4
  store float %t10, ptr %t9, align 4
  %t11 = load ptr, ptr %this.addr, align 8
  ret ptr %t11
}

$"??0V4@@QEAA@MMMM@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$JV@UV4@@@@QEAA@AEBUV4@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %v32, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t1, ptr align 4 %t2, i64 16, i1 false)
  store ptr @"??_7IArr@@6B@", ptr %t0, align 8
  store ptr @"??_7?$JV@UV4@@@@6B@", ptr %t0, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$JV@UV4@@@@QEAA@AEBUV4@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4?$JV@UV4@@@@QEAAAEAU0@AEBUV4@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = icmp eq ptr %t1, null
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = select i1 %t2, ptr null, ptr %t3
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t4, ptr align 4 %t0, i64 16, i1 false)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??4?$JV@UV4@@@@QEAAAEAU0@AEBUV4@@@Z" = comdat any

@"??_7JV4@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?w@?$JV@UV4@@@@UEBAXXZ"], comdat, align 8

$"??_7JV4@@6B@" = comdat any

@"??_7IArr@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?w@IArr@@UEBAXXZ"], comdat, align 8

$"??_7IArr@@6B@" = comdat any

@"??_7?$JV@UV4@@@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?w@?$JV@UV4@@@@UEBAXXZ"], comdat, align 8

$"??_7?$JV@UV4@@@@6B@" = comdat any

define linkonce_odr dso_local void @"?w@?$JV@UV4@@@@UEBAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?w@?$JV@UV4@@@@UEBAXXZ" = comdat any

define linkonce_odr dso_local void @"?w@IArr@@UEBAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?w@IArr@@UEBAXXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

