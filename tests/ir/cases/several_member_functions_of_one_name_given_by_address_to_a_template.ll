target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v78 = alloca [16 x i8], align 8
  store ptr @"??_7Base@@6B@", ptr %v78, align 8
  %t0 = getelementptr inbounds i8, ptr %v78, i64 8
  store i32 0, ptr %t0, align 4
  store ptr @"??_7Ed@@6B@", ptr %v78, align 8
  %t1 = call i32 @"?run1@Ed@@QEAAHXZ"(ptr %v78)
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"?run1@Ed@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v74 = alloca [16 x i8], align 8
  %v75 = alloca [16 x i8], align 8
  %v76 = alloca [16 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @"??$Create@UEd@@$$V@Del@@SA?AU0@PEAUEd@@P81@EAAXXZ@Z"(ptr sret([16 x i8]) align 8 %v74, ptr %t0, ptr @"??_9Base@@$B7AA")
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"??$Create@UEd@@$$V@Del@@SA?AU0@PEAUEd@@P81@EAAXXZ@Z"(ptr sret([16 x i8]) align 8 %v75, ptr %t1, ptr @"?Stay@Ed@@QEAAXXZ")
  %t2 = load ptr, ptr %this.addr, align 8
  call void @"??$Create@UEd@@H_N@Del@@SA?AU0@PEAUEd@@P81@EAAXH_N@ZH1@Z"(ptr sret([16 x i8]) align 8 %v76, ptr %t2, ptr @"?Lod@Ed@@QEAAXH_N@Z", i32 3, i1 zeroext true)
  %t3 = getelementptr inbounds i8, ptr %v74, i64 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %v75, i64 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 %t6, 100
  %t8 = add nsw i32 %t4, %t7
  %t9 = getelementptr inbounds i8, ptr %v76, i64 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = mul nsw i32 %t10, 10000
  %t12 = add nsw i32 %t8, %t11
  %t13 = load ptr, ptr %this.addr, align 8
  %t14 = getelementptr inbounds i8, ptr %t13, i64 8
  %t15 = load i32, ptr %t14, align 4
  %t16 = add nsw i32 %t12, %t15
  ret i32 %t16
}

$"?run1@Ed@@QEAAHXZ" = comdat any

define linkonce_odr dso_local void @"??$Create@UEd@@$$V@Del@@SA?AU0@PEAUEd@@P81@EAAXXZ@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %a0, ptr %a1) comdat {
L0:
  %v38 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  %v52 = alloca [16 x i8], align 8
  store ptr %a0, ptr %v38, align 8
  store ptr %a1, ptr %v40, align 8
  %t0 = load ptr, ptr %v38, align 8
  store ptr %t0, ptr %v52, align 8
  %t1 = trunc i64 0 to i32
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 1, %t2
  %t4 = getelementptr inbounds i8, ptr %v52, i64 8
  store i32 %t3, ptr %t4, align 4
  %t5 = load ptr, ptr %v38, align 8
  %t6 = load ptr, ptr %v40, align 8
  call void %t6(ptr %t5)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %v52, i64 16, i1 false)
  ret void
}

$"??$Create@UEd@@$$V@Del@@SA?AU0@PEAUEd@@P81@EAAXXZ@Z" = comdat any

define linkonce_odr dso_local void @"?Stay@Ed@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 100
  store i32 %t3, ptr %t1, align 4
  ret void
}

$"?Stay@Ed@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?Lod@Ed@@QEAAXH_N@Z"(ptr %this, i32 %a0, i1 zeroext %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v66 = alloca i32, align 4
  %v67 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v66, align 4
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v67, align 1
  %t1 = load i32, ptr %v66, align 4
  %t2 = load i8, ptr %v67, align 1
  %t3 = trunc i8 %t2 to i1
  br i1 %t3, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t4 = phi i32 [ 1000, %L1 ], [ 2000, %L2 ]
  %t5 = mul nsw i32 %t1, %t4
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t8, %t5
  store i32 %t9, ptr %t7, align 4
  ret void
}

$"?Lod@Ed@@QEAAXH_N@Z" = comdat any

define linkonce_odr dso_local void @"??$Create@UEd@@H_N@Del@@SA?AU0@PEAUEd@@P81@EAAXH_N@ZH1@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %a0, ptr %a1, i32 %a2, i1 zeroext %a3) comdat {
L0:
  %v38 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  %v80 = alloca i32, align 4
  %v81 = alloca i8, align 1
  %v52 = alloca [16 x i8], align 8
  store ptr %a0, ptr %v38, align 8
  store ptr %a1, ptr %v40, align 8
  store i32 %a2, ptr %v80, align 4
  %t0 = zext i1 %a3 to i8
  store i8 %t0, ptr %v81, align 1
  %t1 = load ptr, ptr %v38, align 8
  store ptr %t1, ptr %v52, align 8
  %t2 = trunc i64 2 to i32
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 1, %t3
  %t5 = getelementptr inbounds i8, ptr %v52, i64 8
  store i32 %t4, ptr %t5, align 4
  %t6 = load ptr, ptr %v38, align 8
  %t7 = load ptr, ptr %v40, align 8
  %t8 = load i32, ptr %v80, align 4
  %t9 = load i8, ptr %v81, align 1
  %t10 = trunc i8 %t9 to i1
  call void %t7(ptr %t6, i32 %t8, i1 zeroext %t10)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %v52, i64 16, i1 false)
  ret void
}

$"??$Create@UEd@@H_N@Del@@SA?AU0@PEAUEd@@P81@EAAXH_N@ZH1@Z" = comdat any

@"??_7Base@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?Go@Base@@UEAAXH@Z", ptr @"?Go@Base@@UEAAXXZ"], comdat, align 8

$"??_7Base@@6B@" = comdat any

@"??_7Ed@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?Go@Base@@UEAAXH@Z", ptr @"?Go@Base@@UEAAXXZ"], comdat, align 8

$"??_7Ed@@6B@" = comdat any

define linkonce_odr dso_local void @"?Go@Base@@UEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v58 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v58, align 4
  %t0 = load i32, ptr %v58, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, %t0
  store i32 %t4, ptr %t2, align 4
  ret void
}

$"?Go@Base@@UEAAXH@Z" = comdat any

define linkonce_odr dso_local void @"?Go@Base@@UEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %t1, align 4
  ret void
}

$"?Go@Base@@UEAAXXZ" = comdat any

$"??_9Base@@$B7AA" = comdat any

define linkonce_odr dso_local void @"??_9Base@@$B7AA"(ptr %this, ...) comdat {
L0:
  %table = load ptr, ptr %this, align 8
  %place = getelementptr inbounds ptr, ptr %table, i64 1
  %function = load ptr, ptr %place, align 8
  musttail call void (ptr, ...) %function(ptr %this, ...)
  ret void
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

