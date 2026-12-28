target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?log@@3HA" = internal global i32 0, align 4

define dso_local i32 @"?quiet@@YAHH@Z"(i32 %a0) {
L0:
  %v20 = alloca i32, align 4
  store i32 %a0, ptr %v20, align 4
  %t0 = load i32, ptr %v20, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?loud@@YAHH@Z"(i32 %a0) {
L0:
  %v22 = alloca i32, align 4
  store i32 %a0, ptr %v22, align 4
  %t0 = load i32, ptr %v22, align 4
  %t1 = add nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local i32 @"?told@@YAHH@Z"(i32 %a0) {
L0:
  %v24 = alloca i32, align 4
  store i32 %a0, ptr %v24, align 4
  %t0 = load i32, ptr %v24, align 4
  %t1 = add nsw i32 %t0, 3
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %v31 = alloca i32, align 4
  %v32 = alloca [4 x i8], align 4
  %v33 = alloca [4 x i8], align 4
  %v35 = alloca ptr, align 8
  store i32 0, ptr %v31, align 4
  %t0 = call ptr @"??0Guard@@QEAA@H@Z"(ptr %v32, i32 1)
  %t1 = call ptr @"??0Guard@@QEAA@H@Z"(ptr %v33, i32 2)
  %t2 = call i32 @"?get@Guard@@QEBAHXZ"(ptr %v32)
  %t3 = call i32 @"?quiet@@YAHH@Z"(i32 %t2)
  %t4 = invoke i32 @"?may@Guard@@QEBAHXZ"(ptr %v33)
          to label %L3 unwind label %L2
L3:
  %t5 = invoke i32 @"?loud@@YAHH@Z"(i32 %t4)
          to label %L4 unwind label %L2
L4:
  %t6 = add nsw i32 %t3, %t5
  %t7 = invoke i32 @"?told@@YAHH@Z"(i32 1)
          to label %L5 unwind label %L2
L5:
  %t8 = add nsw i32 %t6, %t7
  %t9 = load i32, ptr %v31, align 4
  %t10 = add nsw i32 %t9, %t8
  store i32 %t10, ptr %v31, align 4
  %t11 = call i32 @"??$by_size@H@@YAHH@Z"(i32 1)
  %t12 = mul nsw i32 %t11, 10
  %t13 = invoke i32 @"??$by_size@D@@YAHD@Z"(i8 97)
          to label %L6 unwind label %L2
L6:
  %t14 = mul nsw i32 %t13, 100
  %t15 = add nsw i32 %t12, %t14
  %t16 = load i32, ptr %v31, align 4
  %t17 = add nsw i32 %t16, %t15
  store i32 %t17, ptr %v31, align 4
  store ptr @"?quiet@@YAHH@Z", ptr %v35, align 8
  %t18 = load ptr, ptr %v35, align 8
  %t19 = invoke i32 %t18(i32 3)
          to label %L7 unwind label %L2
L7:
  %t20 = mul nsw i32 %t19, 1000
  %t21 = load i32, ptr %v31, align 4
  %t22 = add nsw i32 %t21, %t20
  store i32 %t22, ptr %v31, align 4
  call void @"??1Guard@@QEAA@XZ"(ptr %v33)
  call void @"??1Guard@@QEAA@XZ"(ptr %v32)
  %t23 = load i32, ptr %v31, align 4
  %t24 = mul nsw i32 %t23, 100
  %t25 = load i32, ptr @"?log@@3HA", align 4
  %t26 = add nsw i32 %t24, %t25
  ret i32 %t26
L1:
  %cl1 = cleanuppad within none []
  call void @"??1Guard@@QEAA@XZ"(ptr %v32) [ "funclet"(token %cl1) ]
  cleanupret from %cl1 unwind to caller
L2:
  %cl2 = cleanuppad within none []
  call void @"??1Guard@@QEAA@XZ"(ptr %v33) [ "funclet"(token %cl2) ]
  cleanupret from %cl2 unwind label %L1
}

define linkonce_odr dso_local ptr @"??0Guard@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v15, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Guard@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?get@Guard@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?get@Guard@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?may@Guard@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

$"?may@Guard@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$by_size@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v27 = alloca i32, align 4
  store i32 %a0, ptr %v27, align 4
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

$"??$by_size@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$by_size@D@@YAHD@Z"(i8 %a0) comdat {
L0:
  %v27 = alloca i8, align 1
  store i8 %a0, ptr %v27, align 1
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$by_size@D@@YAHD@Z" = comdat any

define linkonce_odr dso_local void @"??1Guard@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr @"?log@@3HA", align 4
  br label %L2
L2:
  %t5 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Guard@@QEAA@XZ" = comdat any

declare i32 @__CxxFrameHandler3(...)

