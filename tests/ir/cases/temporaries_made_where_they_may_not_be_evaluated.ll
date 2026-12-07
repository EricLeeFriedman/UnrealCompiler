target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?both@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  store i8 0, ptr %m1, align 1
  %v22 = alloca i32, align 4
  store i32 %a0, ptr %v22, align 4
  %t0 = load i32, ptr %v22, align 4
  %t1 = icmp sgt i32 %t0, 2
  br i1 %t1, label %L1, label %L2
L1:
  store i8 1, ptr %m1, align 1
  %t2 = load i32, ptr %v22, align 4
  %t3 = call ptr @"??0Text@@QEAA@H@Z"(ptr %m0, i32 %t2)
  %t4 = call i32 @"?take@@YAHAEBUText@@@Z"(ptr %m0)
  %t5 = icmp sgt i32 %t4, 3
  br label %L2
L2:
  %t6 = phi i1 [ false, %L0 ], [ %t5, %L1 ]
  %t7 = zext i1 %t6 to i32
  %t8 = load i8, ptr %m1, align 1
  %t9 = icmp ne i8 %t8, 0
  br i1 %t9, label %L3, label %L4
L3:
  call void @"??1Text@@QEAA@XZ"(ptr %m0)
  store i8 0, ptr %m1, align 1
  br label %L4
L4:
  ret i32 %t7
}

define dso_local i32 @"?either@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  store i8 0, ptr %m1, align 1
  %v24 = alloca i32, align 4
  store i32 %a0, ptr %v24, align 4
  %t0 = load i32, ptr %v24, align 4
  %t1 = icmp sgt i32 %t0, 2
  br i1 %t1, label %L2, label %L1
L1:
  store i8 1, ptr %m1, align 1
  %t2 = load i32, ptr %v24, align 4
  %t3 = add nsw i32 %t2, 10
  %t4 = call ptr @"??0Text@@QEAA@H@Z"(ptr %m0, i32 %t3)
  %t5 = call i32 @"?size@Text@@QEBAHXZ"(ptr %m0)
  %t6 = icmp sgt i32 %t5, 11
  br label %L2
L2:
  %t7 = phi i1 [ true, %L0 ], [ %t6, %L1 ]
  %t8 = zext i1 %t7 to i32
  %t9 = load i8, ptr %m1, align 1
  %t10 = icmp ne i8 %t9, 0
  br i1 %t10, label %L3, label %L4
L3:
  call void @"??1Text@@QEAA@XZ"(ptr %m0)
  store i8 0, ptr %m1, align 1
  br label %L4
L4:
  ret i32 %t8
}

define dso_local i32 @"?pick@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  store i8 0, ptr %m1, align 1
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [1 x i8], align 1
  store i8 0, ptr %m3, align 1
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [1 x i8], align 1
  store i8 0, ptr %m5, align 1
  %v26 = alloca i32, align 4
  store i32 %a0, ptr %v26, align 4
  %t0 = load i32, ptr %v26, align 4
  %t1 = icmp sgt i32 %t0, 2
  br i1 %t1, label %L1, label %L2
L1:
  store i8 1, ptr %m1, align 1
  %t2 = load i32, ptr %v26, align 4
  %t3 = call ptr @"??0Text@@QEAA@H@Z"(ptr %m0, i32 %t2)
  %t4 = call i32 @"?take@@YAHAEBUText@@@Z"(ptr %m0)
  br label %L3
L2:
  store i8 1, ptr %m3, align 1
  %t5 = call ptr @"??0Text@@QEAA@H@Z"(ptr %m2, i32 100)
  %t6 = call i32 @"?size@Text@@QEBAHXZ"(ptr %m2)
  store i8 1, ptr %m5, align 1
  %t7 = load i32, ptr %v26, align 4
  %t8 = add nsw i32 %t7, 20
  %t9 = call ptr @"??0Text@@QEAA@H@Z"(ptr %m4, i32 %t8)
  %t10 = call i32 @"?take@@YAHAEBUText@@@Z"(ptr %m4)
  %t11 = add nsw i32 %t6, %t10
  br label %L3
L3:
  %t12 = phi i32 [ %t4, %L1 ], [ %t11, %L2 ]
  %t13 = load i8, ptr %m5, align 1
  %t14 = icmp ne i8 %t13, 0
  br i1 %t14, label %L4, label %L5
L4:
  call void @"??1Text@@QEAA@XZ"(ptr %m4)
  store i8 0, ptr %m5, align 1
  br label %L5
L5:
  %t15 = load i8, ptr %m3, align 1
  %t16 = icmp ne i8 %t15, 0
  br i1 %t16, label %L6, label %L7
L6:
  call void @"??1Text@@QEAA@XZ"(ptr %m2)
  store i8 0, ptr %m3, align 1
  br label %L7
L7:
  %t17 = load i8, ptr %m1, align 1
  %t18 = icmp ne i8 %t17, 0
  br i1 %t18, label %L8, label %L9
L8:
  call void @"??1Text@@QEAA@XZ"(ptr %m0)
  store i8 0, ptr %m1, align 1
  br label %L9
L9:
  ret i32 %t12
}

define dso_local i32 @"?nested@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  store i8 0, ptr %m1, align 1
  %v28 = alloca i32, align 4
  store i32 %a0, ptr %v28, align 4
  %t0 = load i32, ptr %v28, align 4
  %t1 = icmp sgt i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v28, align 4
  %t3 = icmp sgt i32 %t2, 5
  br i1 %t3, label %L4, label %L3
L3:
  store i8 1, ptr %m1, align 1
  %t4 = call ptr @"??0Text@@QEAA@H@Z"(ptr %m0, i32 1000)
  %t5 = call i32 @"?take@@YAHAEBUText@@@Z"(ptr %m0)
  %t6 = icmp sgt i32 %t5, 0
  br label %L4
L4:
  %t7 = phi i1 [ true, %L1 ], [ %t6, %L3 ]
  br label %L2
L2:
  %t8 = phi i1 [ false, %L0 ], [ %t7, %L4 ]
  br i1 %t8, label %L5, label %L6
L5:
  br label %L7
L6:
  br label %L7
L7:
  %t9 = phi i32 [ 1, %L5 ], [ 0, %L6 ]
  %t10 = load i8, ptr %m1, align 1
  %t11 = icmp ne i8 %t10, 0
  br i1 %t11, label %L8, label %L9
L8:
  call void @"??1Text@@QEAA@XZ"(ptr %m0)
  store i8 0, ptr %m1, align 1
  br label %L9
L9:
  ret i32 %t9
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v31 = alloca i32, align 4
  %v32 = alloca i32, align 4
  %t0 = call i32 @"?both@@YAHH@Z"(i32 1)
  %t1 = call i32 @"?both@@YAHH@Z"(i32 3)
  %t2 = mul nsw i32 %t1, 2
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?both@@YAHH@Z"(i32 4)
  %t5 = mul nsw i32 %t4, 4
  %t6 = add nsw i32 %t3, %t5
  store i32 %t6, ptr %v31, align 4
  %t7 = call i32 @"?either@@YAHH@Z"(i32 1)
  %t8 = mul nsw i32 %t7, 8
  %t9 = call i32 @"?either@@YAHH@Z"(i32 0)
  %t10 = mul nsw i32 %t9, 16
  %t11 = add nsw i32 %t8, %t10
  %t12 = call i32 @"?either@@YAHH@Z"(i32 5)
  %t13 = mul nsw i32 %t12, 32
  %t14 = add nsw i32 %t11, %t13
  %t15 = load i32, ptr %v31, align 4
  %t16 = add nsw i32 %t15, %t14
  store i32 %t16, ptr %v31, align 4
  %t17 = call i32 @"?pick@@YAHH@Z"(i32 1)
  %t18 = call i32 @"?pick@@YAHH@Z"(i32 7)
  %t19 = add nsw i32 %t17, %t18
  %t20 = load i32, ptr %v31, align 4
  %t21 = add nsw i32 %t20, %t19
  store i32 %t21, ptr %v31, align 4
  %t22 = call i32 @"?nested@@YAHH@Z"(i32 0)
  %t23 = call i32 @"?nested@@YAHH@Z"(i32 3)
  %t24 = add nsw i32 %t22, %t23
  %t25 = call i32 @"?nested@@YAHH@Z"(i32 9)
  %t26 = add nsw i32 %t24, %t25
  %t27 = load i32, ptr %v31, align 4
  %t28 = add nsw i32 %t27, %t26
  store i32 %t28, ptr %v31, align 4
  store i32 0, ptr %v32, align 4
  br label %L1
L1:
  %t29 = load i32, ptr %v32, align 4
  %t30 = icmp slt i32 %t29, 4
  br i1 %t30, label %L2, label %L4
L2:
  %t31 = load i32, ptr %v32, align 4
  %t32 = add nsw i32 %t31, 1
  %t33 = call i32 @"?both@@YAHH@Z"(i32 %t32)
  %t34 = load i32, ptr %v31, align 4
  %t35 = add nsw i32 %t34, %t33
  store i32 %t35, ptr %v31, align 4
  br label %L3
L3:
  %t36 = load i32, ptr %v32, align 4
  %t37 = add nsw i32 %t36, 1
  store i32 %t37, ptr %v32, align 4
  br label %L1
L4:
  %t38 = load i32, ptr %v31, align 4
  %t39 = mul nsw i32 %t38, 7
  %t40 = call ptr @"?gone@@YAAEAHXZ"()
  %t41 = load i32, ptr %t40, align 4
  %t42 = add nsw i32 %t39, %t41
  ret i32 %t42
}

define linkonce_odr dso_local ptr @"??0Text@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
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

$"??0Text@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?take@@YAHAEBUText@@@Z"(ptr %a0) comdat {
L0:
  %v20 = alloca ptr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?take@@YAHAEBUText@@@Z" = comdat any

define linkonce_odr dso_local void @"??1Text@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call ptr @"?gone@@YAAEAHXZ"()
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, %t1
  store i32 %t4, ptr %t2, align 4
  br label %L1
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Text@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?size@Text@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?size@Text@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?gone@@YAAEAHXZ"() comdat {
L0:
  ret ptr @"?n@?1??gone@@YAAEAHXZ@4HA"
}

$"?gone@@YAAEAHXZ" = comdat any

$"?n@?1??gone@@YAAEAHXZ@4HA" = comdat any

@"?n@?1??gone@@YAAEAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

