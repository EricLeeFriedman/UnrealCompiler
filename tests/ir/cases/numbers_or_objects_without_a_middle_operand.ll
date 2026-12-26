target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?calls@@3HA" = dso_local global i32 0, align 4

define dso_local float @"?next@@YAMXZ"() {
L0:
  ret float 0x4004000000000000
}

define dso_local float @"?none@@YAMXZ"() {
L0:
  ret float 0x0000000000000000
}

define dso_local void @"?pick@@YA?AUWeight@@AEAU1@@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0) {
L0:
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = call float @"?next@@YAMXZ"()
  %t1 = fcmp une float %t0, 0.0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = call ptr @"??0Weight@@QEAA@M@Z"(ptr %ret, float %t0)
  br label %L3
L2:
  %t3 = load ptr, ptr %v28, align 8
  %t4 = call ptr @"??0Weight@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t3)
  br label %L3
L3:
  ret void
}

define dso_local void @"?other@@YA?AUWeight@@AEAU1@@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0) {
L0:
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = call float @"?none@@YAMXZ"()
  %t1 = fcmp une float %t0, 0.0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = call ptr @"??0Weight@@QEAA@M@Z"(ptr %ret, float %t0)
  br label %L3
L2:
  %t3 = load ptr, ptr %v30, align 8
  %t4 = call ptr @"??0Weight@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t3)
  br label %L3
L3:
  ret void
}

define dso_local void @"?named@@YA?AUNamed@@PEBDU1@@Z"(ptr sret([8 x i8]) align 8 %ret, ptr %a0, i64 %a1) {
L0:
  %v32 = alloca ptr, align 8
  %v33 = alloca [8 x i8], align 8
  store ptr %a0, ptr %v32, align 8
  store i64 %a1, ptr %v33, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = call ptr @"??0Named@@QEAA@PEBDH@Z"(ptr %ret, ptr %t0, i32 3)
  br label %L3
L2:
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %v33, i64 8, i1 false)
  br label %L3
L3:
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %m6 = alloca [8 x i8], align 8
  %v36 = alloca [4 x i8], align 4
  %v37 = alloca float, align 4
  %v38 = alloca i32, align 4
  %v39 = alloca float, align 4
  %v40 = alloca float, align 4
  %t0 = call ptr @"??0Weight@@QEAA@M@Z"(ptr %v36, float 0x401C000000000000)
  store i32 0, ptr @"?calls@@3HA", align 4
  call void @"?pick@@YA?AUWeight@@AEAU1@@Z"(ptr sret([4 x i8]) align 4 %m0, ptr %v36)
  %t1 = load float, ptr %m0, align 4
  store float %t1, ptr %v37, align 4
  call void @"??1Weight@@QEAA@XZ"(ptr %m0)
  %t2 = load i32, ptr @"?calls@@3HA", align 4
  store i32 %t2, ptr %v38, align 4
  call void @"?other@@YA?AUWeight@@AEAU1@@Z"(ptr sret([4 x i8]) align 4 %m1, ptr %v36)
  %t3 = load float, ptr %m1, align 4
  store float %t3, ptr %v39, align 4
  call void @"??1Weight@@QEAA@XZ"(ptr %m1)
  %t4 = call float @"?next@@YAMXZ"()
  %t5 = fcmp une float %t4, 0.0
  br i1 %t5, label %L1, label %L2
L1:
  %t6 = call ptr @"??0Weight@@QEAA@M@Z"(ptr %m2, float %t4)
  br label %L3
L2:
  %t7 = call ptr @"??0Weight@@QEAA@AEBU0@@Z"(ptr %m2, ptr %v36)
  br label %L3
L3:
  %t8 = load float, ptr %m2, align 4
  store float %t8, ptr %v40, align 4
  call void @"??1Weight@@QEAA@XZ"(ptr %m2)
  %t9 = load float, ptr %v37, align 4
  %t10 = fcmp oeq float %t9, 0x4004000000000000
  br i1 %t10, label %L4, label %L5
L4:
  %t11 = load i32, ptr %v38, align 4
  %t12 = icmp eq i32 %t11, 11
  br label %L5
L5:
  %t13 = phi i1 [ false, %L3 ], [ %t12, %L4 ]
  br i1 %t13, label %L6, label %L7
L6:
  %t14 = load float, ptr %v39, align 4
  %t15 = fcmp oeq float %t14, 0x401C000000000000
  br label %L7
L7:
  %t16 = phi i1 [ false, %L5 ], [ %t15, %L6 ]
  br i1 %t16, label %L8, label %L9
L8:
  %t17 = load float, ptr %v40, align 4
  %t18 = fcmp oeq float %t17, 0x4004000000000000
  br label %L9
L9:
  %t19 = phi i1 [ false, %L7 ], [ %t18, %L8 ]
  br i1 %t19, label %L10, label %L11
L10:
  %t20 = load i32, ptr @"?calls@@3HA", align 4
  %t21 = icmp eq i32 %t20, 32
  br label %L11
L11:
  %t22 = phi i1 [ false, %L9 ], [ %t21, %L10 ]
  br i1 %t22, label %L12, label %L13
L12:
  %t23 = call ptr @"??0Named@@QEAA@PEBDH@Z"(ptr %m3, ptr @.str.0, i32 3)
  %t24 = load i64, ptr %m3, align 8
  call void @"?named@@YA?AUNamed@@PEBDU1@@Z"(ptr sret([8 x i8]) align 8 %m4, ptr @.str.1, i64 %t24)
  %t25 = load ptr, ptr %m4, align 8
  %t26 = load i8, ptr %t25, align 1
  %t27 = sext i8 %t26 to i32
  %t28 = sext i8 120 to i32
  %t29 = icmp eq i32 %t27, %t28
  br label %L13
L13:
  %t30 = phi i1 [ false, %L11 ], [ %t29, %L12 ]
  br i1 %t30, label %L14, label %L15
L14:
  %t31 = call ptr @"??0Named@@QEAA@PEBDH@Z"(ptr %m5, ptr @.str.2, i32 3)
  %t32 = load i64, ptr %m5, align 8
  call void @"?named@@YA?AUNamed@@PEBDU1@@Z"(ptr sret([8 x i8]) align 8 %m6, ptr null, i64 %t32)
  %t33 = load ptr, ptr %m6, align 8
  %t34 = load i8, ptr %t33, align 1
  %t35 = sext i8 %t34 to i32
  %t36 = sext i8 121 to i32
  %t37 = icmp eq i32 %t35, %t36
  br label %L15
L15:
  %t38 = phi i1 [ false, %L13 ], [ %t37, %L14 ]
  br i1 %t38, label %L16, label %L17
L16:
  br label %L18
L17:
  br label %L18
L18:
  %t39 = phi i32 [ 0, %L16 ], [ 1, %L17 ]
  call void @"??1Weight@@QEAA@XZ"(ptr %v36)
  ret i32 %t39
}

define linkonce_odr dso_local ptr @"??0Weight@@QEAA@M@Z"(ptr %this, float %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca float, align 4
  store ptr %this, ptr %this.addr, align 8
  store float %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load float, ptr %v15, align 4
  store float %t2, ptr %t1, align 4
  %t3 = load i32, ptr @"?calls@@3HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?calls@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Weight@@QEAA@M@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Weight@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v17, align 8
  %t3 = load float, ptr %t2, align 4
  store float %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Weight@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Named@@QEAA@PEBDH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  %v24 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  store i32 %a1, ptr %v24, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v23, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Named@@QEAA@PEBDH@Z" = comdat any

define linkonce_odr dso_local void @"??1Weight@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?calls@@3HA", align 4
  %t1 = add nsw i32 %t0, 10
  store i32 %t1, ptr @"?calls@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Weight@@QEAA@XZ" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"y\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.2 = private unnamed_addr constant [2 x i8] c"y\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

