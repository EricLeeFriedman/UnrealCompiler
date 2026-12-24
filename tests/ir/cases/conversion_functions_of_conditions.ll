target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?used@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %v37 = alloca [1 x i8], align 1
  %v38 = alloca [8 x i8], align 4
  %v39 = alloca i32, align 4
  %v40 = alloca [8 x i8], align 4
  %v41 = alloca [8 x i8], align 4
  %v42 = alloca [1 x i8], align 1
  %v43 = alloca [1 x i8], align 1
  call void @"??BSource@@QEBA?AUPair@@XZ"(ptr %v37, ptr sret([8 x i8]) align 4 %v38)
  %t0 = load i32, ptr %v38, align 4
  %t1 = getelementptr inbounds i8, ptr %v38, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t0, %t3
  %t5 = load i32, ptr @"?used@@3HA", align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t4, %t6
  store i32 %t7, ptr %v39, align 4
  %t8 = call ptr @"??0Holder@@QEAA@AEBUSource@@@Z"(ptr %v40, ptr %v37)
  %t9 = getelementptr inbounds i8, ptr %v40, i64 4
  %t10 = load i32, ptr %t9, align 4
  %t11 = mul nsw i32 %t10, 1000
  %t12 = load i32, ptr %v39, align 4
  %t13 = add nsw i32 %t12, %t11
  store i32 %t13, ptr %v39, align 4
  call void @"??BSource@@QEBA?AUPair@@XZ"(ptr %v37, ptr sret([8 x i8]) align 4 %m0)
  %t14 = getelementptr inbounds i8, ptr %m0, i64 4
  %t15 = load i32, ptr %t14, align 4
  %t16 = mul nsw i32 %t15, 10000
  %t17 = load i32, ptr %v39, align 4
  %t18 = add nsw i32 %t17, %t16
  store i32 %t18, ptr %v39, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v41, i8 0, i64 8, i1 false)
  %t19 = call i32 @"??BSource@@QEBAHXZ"(ptr %v37)
  store i32 %t19, ptr %v41, align 4
  %t20 = load i32, ptr %v41, align 4
  %t21 = mul nsw i32 %t20, 100000
  %t22 = load i32, ptr %v39, align 4
  %t23 = add nsw i32 %t22, %t21
  store i32 %t23, ptr %v39, align 4
  %t24 = call i32 @"??BSeveral@@QEBAJXZ"(ptr %v42)
  switch i32 %t24, label %L3 [
    i32 2, label %L2
  ]
L2:
  %t25 = load i32, ptr %v39, align 4
  %t26 = add nsw i32 %t25, 1000000
  store i32 %t26, ptr %v39, align 4
  br label %L1
L3:
  br label %L1
L1:
  %t27 = call i32 @"??BFlagged@@QEBAHXZ"(ptr %v43)
  %t28 = icmp ne i32 %t27, 0
  br i1 %t28, label %L4, label %L5
L4:
  %t29 = load i32, ptr %v39, align 4
  %t30 = icmp ne i32 %t29, 0
  br label %L5
L5:
  %t31 = phi i1 [ false, %L1 ], [ %t30, %L4 ]
  br i1 %t31, label %L6, label %L7
L6:
  %t32 = load i32, ptr %v39, align 4
  %t33 = add nsw i32 %t32, 2000000
  store i32 %t33, ptr %v39, align 4
  br label %L7
L7:
  %t34 = load i32, ptr %v39, align 4
  ret i32 %t34
}

define linkonce_odr dso_local void @"??BSource@@QEBA?AUPair@@XZ"(ptr %this, ptr sret([8 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 2, ptr @"?used@@3HA", align 4
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 8, i1 false)
  store i32 5, ptr %ret, align 4
  %t0 = getelementptr inbounds i8, ptr %ret, i64 4
  store i32 6, ptr %t0, align 4
  ret void
}

$"??BSource@@QEBA?AUPair@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Holder@@QEAA@AEBUSource@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v23, align 8
  call void @"??BSource@@QEBA?AUPair@@XZ"(ptr %t2, ptr sret([8 x i8]) align 4 %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Holder@@QEAA@AEBUSource@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??BSource@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 1, ptr @"?used@@3HA", align 4
  ret i32 4
}

$"??BSource@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??BSeveral@@QEBAJXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"??BSeveral@@QEBAJXZ" = comdat any

define linkonce_odr dso_local i32 @"??BFlagged@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

$"??BFlagged@@QEBAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

