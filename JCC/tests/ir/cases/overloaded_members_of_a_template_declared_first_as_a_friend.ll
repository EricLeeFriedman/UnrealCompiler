target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v43 = alloca [8 x i8], align 8
  %v44 = alloca [4 x i8], align 4
  store ptr @"??_7?$Row@H@@6B@", ptr %v43, align 8
  store i32 5, ptr %v44, align 4
  %t0 = call i32 @"?Go@?$Row@H@@QEAAHXZ"(ptr %v43)
  %t1 = call i32 @"?Peek@?$Row@H@@QEAAHAEAUEntry@@@Z"(ptr %v43, ptr %v44)
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"?Go@?$Row@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v41 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"??$Create@V?$Row@H@@@?$Del@H@@SA?AU0@PEAV?$Row@H@@P81@EAAHNM@Z@Z"(ptr %t0, ptr @"?Det@?$Row@H@@QEAAHNM@Z")
  store i32 %t1, ptr %v41, align 4
  %t2 = load i32, ptr %v41, align 4
  ret i32 %t2
}

$"?Go@?$Row@H@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Peek@?$Row@H@@QEAAHAEAUEntry@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %v38, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?Peek@?$Row@H@@QEAAHAEAUEntry@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?Det@?$Row@H@@QEAAHNM@Z"(ptr %this, double %a0, float %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca double, align 8
  %v36 = alloca float, align 4
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v35, align 8
  store float %a1, ptr %v36, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds ptr, ptr %t1, i64 0
  %t3 = load ptr, ptr %t2, align 8
  call void %t3(ptr %t0)
  ret i32 3
}

$"?Det@?$Row@H@@QEAAHNM@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Create@V?$Row@H@@@?$Del@H@@SA?AU0@PEAV?$Row@H@@P81@EAAHNM@Z@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v22 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  %v29 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v22, align 8
  store ptr %a1, ptr %v25, align 8
  %t0 = load ptr, ptr %v22, align 8
  %t1 = load ptr, ptr %v25, align 8
  %t2 = call i32 %t1(ptr %t0, double 0x3FF0000000000000, float 0x4000000000000000)
  store i32 %t2, ptr %v29, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v29, i64 4, i1 false)
  %t3 = load i32, ptr %m0, align 4
  ret i32 %t3
}

$"??$Create@V?$Row@H@@@?$Del@H@@SA?AU0@PEAV?$Row@H@@P81@EAAHNM@Z@Z" = comdat any

@"??_7?$Row@H@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?Det@?$Row@H@@MEAAXXZ"], comdat, align 8

$"??_7?$Row@H@@6B@" = comdat any

define linkonce_odr dso_local void @"?Det@?$Row@H@@MEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?Det@?$Row@H@@MEAAXXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

