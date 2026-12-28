target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?copies@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [24 x i8], align 8
  %v46 = alloca [24 x i8], align 8
  %t0 = call ptr @"??0?$Arr@UOwn@@@@QEAA@XZ"(ptr %v46)
  %t1 = getelementptr inbounds i8, ptr %v46, i64 16
  %t2 = zext i1 false to i8
  store i8 %t2, ptr %t1, align 1
  %t3 = getelementptr inbounds i8, ptr %v46, i64 8
  store i32 3, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %v46, i64 16
  %t5 = zext i1 true to i8
  store i8 %t5, ptr %t4, align 1
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 24, i1 false)
  %t6 = call ptr @"??0?$Arr@UOwn@@@@QEAA@XZ"(ptr %m0)
  %t7 = getelementptr inbounds i8, ptr %m0, i64 16
  %t8 = zext i1 false to i8
  store i8 %t8, ptr %t7, align 1
  %t9 = call ptr @"??4?$Arr@UOwn@@@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v46, ptr %m0)
  %t10 = getelementptr inbounds i8, ptr %v46, i64 16
  %t11 = getelementptr inbounds i8, ptr %m0, i64 16
  %t12 = load i8, ptr %t11, align 1
  %t13 = trunc i8 %t12 to i1
  %t14 = zext i1 %t13 to i8
  store i8 %t14, ptr %t10, align 1
  call void @"??1?$Arr@UOwn@@@@QEAA@XZ"(ptr %m0)
  %t15 = getelementptr inbounds i8, ptr %v46, i64 8
  %t16 = load i32, ptr %t15, align 4
  %t17 = mul nsw i32 %t16, 10
  %t18 = getelementptr inbounds i8, ptr %v46, i64 16
  %t19 = load i8, ptr %t18, align 1
  %t20 = trunc i8 %t19 to i1
  br i1 %t20, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t21 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t22 = add nsw i32 %t17, %t21
  %t23 = load i32, ptr @"?copies@@3HA", align 4
  %t24 = mul nsw i32 %t23, 100
  %t25 = add nsw i32 %t22, %t24
  call void @"??1?$Arr@UOwn@@@@QEAA@XZ"(ptr %v46)
  ret i32 %t25
}

define linkonce_odr dso_local ptr @"??0?$Arr@UOwn@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Arr@UOwn@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??4?$Arr@UOwn@@@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  store ptr %t1, ptr %t2, align 8
  %t3 = load ptr, ptr %v34, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 8
  store i32 %t5, ptr %t7, align 4
  %t8 = load ptr, ptr %v34, align 8
  store ptr null, ptr %t8, align 8
  %t9 = load ptr, ptr %v34, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 8
  store i32 0, ptr %t10, align 4
  %t11 = load ptr, ptr %this.addr, align 8
  ret ptr %t11
}

$"??4?$Arr@UOwn@@@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local void @"??1?$Arr@UOwn@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$Arr@UOwn@@@@QEAA@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

