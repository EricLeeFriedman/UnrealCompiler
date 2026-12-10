target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v43 = alloca [4 x i8], align 4
  %v44 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v43, i8 0, i64 4, i1 false)
  store i32 7, ptr %v43, align 4
  store i32 3, ptr %v44, align 4
  %t0 = call i32 @"??$Append@AEAH@?$Builder@U?$Seq@$$V@@$$V@@QEAAHAEAH@Z"(ptr %v43, ptr %v44)
  %t1 = sitofp i32 1 to float
  %t2 = fcmp ogt float 0x4004000000000000, %t1
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 10, %L1 ], [ 0, %L2 ]
  store i32 %t3, ptr %m0, align 4
  %t4 = call i32 @"??$Append@H@?$Builder@U?$Seq@$$V@@$$V@@QEAAH$$QEAH@Z"(ptr %v43, ptr %m0)
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t0, %t5
  %t7 = call i32 @"??$Add@HN@?$Builder@U?$Seq@$$V@@$$V@@QEAAHHN@Z"(ptr %v43, i32 1, double 0x4000000000000000)
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"??$Append@AEAH@?$Builder@U?$Seq@$$V@@$$V@@QEAAHAEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v33, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$Append@AEAH@?$Builder@U?$Seq@$$V@@$$V@@QEAAHAEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Append@H@?$Builder@U?$Seq@$$V@@$$V@@QEAAH$$QEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v33, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$Append@H@?$Builder@U?$Seq@$$V@@$$V@@QEAAH$$QEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Add@HN@?$Builder@U?$Seq@$$V@@$$V@@QEAAHHN@Z"(ptr %this, i32 %a0, double %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca i32, align 4
  %v39 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v38, align 4
  store double %a1, ptr %v39, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 100
  %t3 = load i32, ptr %v38, align 4
  %t4 = add nsw i32 %t2, %t3
  %t5 = load double, ptr %v39, align 8
  %t6 = fptosi double %t5 to i32
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

$"??$Add@HN@?$Builder@U?$Seq@$$V@@$$V@@QEAAHHN@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

