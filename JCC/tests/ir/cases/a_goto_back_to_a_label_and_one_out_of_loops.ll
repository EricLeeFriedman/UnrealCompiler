target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f1@@YAHH@Z"(i32 %a0) {
L0:
  %v19 = alloca i32, align 4
  %v21 = alloca i32, align 4
  %v22 = alloca i32, align 4
  %v23 = alloca i32, align 4
  %v24 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v19, align 4
  store i32 0, ptr %v21, align 4
  store i32 0, ptr %v22, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v22, align 4
  %t1 = icmp slt i32 %t0, 3
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load i32, ptr %v19, align 4
  store i32 %t2, ptr %v23, align 4
  br label %L5
L5:
  %t3 = load i32, ptr %v23, align 4
  %t4 = load i32, ptr %v21, align 4
  %t5 = add nsw i32 %t4, %t3
  store i32 %t5, ptr %v21, align 4
  %t6 = load i32, ptr %v23, align 4
  %t7 = icmp sgt i32 %t6, 0
  br i1 %t7, label %L6, label %L7
L6:
  %t8 = call ptr @"??0Obj@@QEAA@H@Z"(ptr %v24, i32 1)
  %t9 = load i32, ptr %v23, align 4
  %t10 = srem i32 %t9, 2
  %t11 = icmp ne i32 %t10, 0
  br i1 %t11, label %L8, label %L9
L8:
  %t12 = load i32, ptr %v23, align 4
  %t13 = add nsw i32 %t12, -1
  store i32 %t13, ptr %v23, align 4
  call void @"??1Obj@@QEAA@XZ"(ptr %v24)
  br label %L5
L9:
  %t14 = load i32, ptr %v23, align 4
  %t15 = sub nsw i32 %t14, 2
  store i32 %t15, ptr %v23, align 4
  call void @"??1Obj@@QEAA@XZ"(ptr %v24)
  br label %L5
L7:
  br label %L3
L3:
  %t16 = load i32, ptr %v22, align 4
  %t17 = add nsw i32 %t16, 1
  store i32 %t17, ptr %v22, align 4
  br label %L1
L4:
  %t18 = load i32, ptr %v21, align 4
  ret i32 %t18
}

define dso_local i32 @"?f2@@YAHH@Z"(i32 %a0) {
L0:
  %v25 = alloca i32, align 4
  %v27 = alloca i32, align 4
  %v28 = alloca [4 x i8], align 4
  %v29 = alloca i32, align 4
  %v30 = alloca i32, align 4
  store i32 %a0, ptr %v25, align 4
  store i32 0, ptr %v27, align 4
  %t0 = call ptr @"??0Obj@@QEAA@H@Z"(ptr %v28, i32 100)
  %t1 = load i32, ptr %v25, align 4
  %t2 = icmp slt i32 %t1, 0
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  store i32 0, ptr %v29, align 4
  br label %L4
L4:
  %t3 = load i32, ptr %v29, align 4
  %t4 = load i32, ptr %v25, align 4
  %t5 = icmp slt i32 %t3, %t4
  br i1 %t5, label %L5, label %L7
L5:
  store i32 0, ptr %v30, align 4
  br label %L8
L8:
  %t6 = load i32, ptr %v30, align 4
  %t7 = load i32, ptr %v25, align 4
  %t8 = icmp slt i32 %t6, %t7
  br i1 %t8, label %L9, label %L11
L9:
  %t9 = load i32, ptr %v29, align 4
  %t10 = load i32, ptr %v30, align 4
  %t11 = mul nsw i32 %t9, %t10
  %t12 = icmp sgt i32 %t11, 6
  br i1 %t12, label %L12, label %L13
L12:
  br label %L3
L13:
  %t13 = load i32, ptr %v29, align 4
  %t14 = load i32, ptr %v30, align 4
  %t15 = mul nsw i32 %t13, %t14
  %t16 = load i32, ptr %v27, align 4
  %t17 = add nsw i32 %t16, %t15
  store i32 %t17, ptr %v27, align 4
  br label %L10
L10:
  %t18 = load i32, ptr %v30, align 4
  %t19 = add nsw i32 %t18, 1
  store i32 %t19, ptr %v30, align 4
  br label %L8
L11:
  br label %L6
L6:
  %t20 = load i32, ptr %v29, align 4
  %t21 = add nsw i32 %t20, 1
  store i32 %t21, ptr %v29, align 4
  br label %L4
L7:
  %t22 = load i32, ptr %v27, align 4
  %t23 = add nsw i32 %t22, 1000
  store i32 %t23, ptr %v27, align 4
  br label %L3
L3:
  %t24 = load i32, ptr %v27, align 4
  call void @"??1Obj@@QEAA@XZ"(ptr %v28)
  ret i32 %t24
}

define dso_local i32 @"?f3@@YAHH@Z"(i32 %a0) {
L0:
  %v31 = alloca i32, align 4
  %v33 = alloca i32, align 4
  store i32 %a0, ptr %v31, align 4
  store i32 0, ptr %v33, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v31, align 4
  switch i32 %t0, label %L5 [
    i32 0, label %L3
    i32 1, label %L4
  ]
L3:
  br label %L2
L4:
  %t1 = load i32, ptr %v33, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %v33, align 4
  store i32 0, ptr %v31, align 4
  br label %L1
L5:
  %t3 = load i32, ptr %v33, align 4
  %t4 = add nsw i32 %t3, 10
  store i32 %t4, ptr %v33, align 4
  %t5 = load i32, ptr %v31, align 4
  %t6 = add nsw i32 %t5, -1
  store i32 %t6, ptr %v31, align 4
  br label %L1
L2:
  %t7 = load i32, ptr %v33, align 4
  ret i32 %t7
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v35 = alloca i32, align 4
  %t0 = call i32 @"?f1@@YAHH@Z"(i32 5)
  %t1 = call i32 @"?f2@@YAHH@Z"(i32 2)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?f2@@YAHH@Z"(i32 5)
  %t4 = mul nsw i32 %t3, 3
  %t5 = add nsw i32 %t2, %t4
  %t6 = sub nsw i32 0, 1
  %t7 = call i32 @"?f2@@YAHH@Z"(i32 %t6)
  %t8 = add nsw i32 %t5, %t7
  %t9 = call i32 @"?f3@@YAHH@Z"(i32 4)
  %t10 = add nsw i32 %t8, %t9
  store i32 %t10, ptr %v35, align 4
  %t11 = load i32, ptr %v35, align 4
  %t12 = mul nsw i32 %t11, 1000
  %t13 = call ptr @"?ended@@YAAEAHXZ"()
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

define linkonce_odr dso_local ptr @"??0Obj@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v16, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Obj@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1Obj@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call ptr @"?ended@@YAAEAHXZ"()
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, %t1
  store i32 %t4, ptr %t2, align 4
  br label %L1
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Obj@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"?ended@@YAAEAHXZ"() comdat {
L0:
  ret ptr @"?n@?1??ended@@YAAEAHXZ@4HA"
}

$"?ended@@YAAEAHXZ" = comdat any

$"?n@?1??ended@@YAAEAHXZ@4HA" = comdat any

@"?n@?1??ended@@YAAEAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

