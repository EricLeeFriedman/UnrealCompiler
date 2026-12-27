target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %v78 = alloca [8 x i8], align 4
  %v79 = alloca [8 x i8], align 4
  %v80 = alloca [8 x i8], align 4
  %v81 = alloca [8 x i8], align 4
  %v82 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0A6@@QEAA@XZ"(ptr %v78)
  %t1 = call ptr @"??4A6@@QEAAAEAU0@H@Z"(ptr %v78, i32 0)
  %t2 = getelementptr inbounds i8, ptr %v78, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp ne i32 %t3, 5
  br i1 %t4, label %L2, label %L1
L1:
  %t5 = load i32, ptr %v78, align 4
  %t6 = icmp ne i32 %t5, 1
  br label %L2
L2:
  %t7 = phi i1 [ true, %L0 ], [ %t6, %L1 ]
  br i1 %t7, label %L3, label %L4
L3:
  ret i32 1
L4:
  %t8 = call ptr @"??0A8@@QEAA@XZ"(ptr %v79)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v79, ptr align 4 %m0, i64 4, i1 false)
  %t9 = getelementptr inbounds i8, ptr %v79, i64 4
  %t10 = load i32, ptr %t9, align 4
  %t11 = icmp ne i32 %t10, 1
  br i1 %t11, label %L6, label %L5
L5:
  %t12 = load i32, ptr %v79, align 4
  %t13 = icmp ne i32 %t12, 0
  br label %L6
L6:
  %t14 = phi i1 [ true, %L4 ], [ %t13, %L5 ]
  br i1 %t14, label %L7, label %L8
L7:
  ret i32 2
L8:
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 7, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v79, ptr align 4 %m1, i64 4, i1 false)
  %t15 = getelementptr inbounds i8, ptr %v79, i64 4
  %t16 = load i32, ptr %t15, align 4
  %t17 = icmp ne i32 %t16, 1
  br i1 %t17, label %L10, label %L9
L9:
  %t18 = load i32, ptr %v79, align 4
  %t19 = icmp ne i32 %t18, 7
  br label %L10
L10:
  %t20 = phi i1 [ true, %L8 ], [ %t19, %L9 ]
  br i1 %t20, label %L11, label %L12
L11:
  ret i32 3
L12:
  %t21 = call ptr @"??0A9@@QEAA@XZ"(ptr %v80)
  %t22 = call ptr @"??4A9@@QEAAAEAU0@H@Z"(ptr %v80, i32 0)
  %t23 = getelementptr inbounds i8, ptr %v80, i64 4
  %t24 = load i32, ptr %t23, align 4
  %t25 = icmp ne i32 %t24, 6
  br i1 %t25, label %L14, label %L13
L13:
  %t26 = load i32, ptr %v80, align 4
  %t27 = icmp ne i32 %t26, 1
  br label %L14
L14:
  %t28 = phi i1 [ true, %L12 ], [ %t27, %L13 ]
  br i1 %t28, label %L15, label %L16
L15:
  ret i32 4
L16:
  %t29 = call ptr @"??0A3@@QEAA@XZ"(ptr %v81)
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 4, i1 false)
  store i32 8, ptr %m2, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v81, ptr align 4 %m2, i64 4, i1 false)
  %t30 = getelementptr inbounds i8, ptr %v81, i64 4
  %t31 = load i32, ptr %t30, align 4
  %t32 = icmp ne i32 %t31, 1
  br i1 %t32, label %L18, label %L17
L17:
  %t33 = load i32, ptr %v81, align 4
  %t34 = icmp ne i32 %t33, 8
  br label %L18
L18:
  %t35 = phi i1 [ true, %L16 ], [ %t34, %L17 ]
  br i1 %t35, label %L19, label %L20
L19:
  ret i32 5
L20:
  %t36 = call ptr @"??4A3@@QEAAAEAU0@AEAU0@@Z"(ptr %v81, ptr %v81)
  %t37 = getelementptr inbounds i8, ptr %v81, i64 4
  %t38 = load i32, ptr %t37, align 4
  %t39 = icmp ne i32 %t38, 4
  br i1 %t39, label %L22, label %L21
L21:
  %t40 = load i32, ptr %v81, align 4
  %t41 = icmp ne i32 %t40, 8
  br label %L22
L22:
  %t42 = phi i1 [ true, %L20 ], [ %t41, %L21 ]
  br i1 %t42, label %L23, label %L24
L23:
  ret i32 6
L24:
  %t43 = call ptr @"??0A10@@QEAA@XZ"(ptr %v82)
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v82, ptr align 4 %m3, i64 4, i1 false)
  %t44 = getelementptr inbounds i8, ptr %v82, i64 4
  %t45 = load i32, ptr %t44, align 4
  %t46 = icmp ne i32 %t45, 1
  br i1 %t46, label %L26, label %L25
L25:
  %t47 = load i32, ptr %v82, align 4
  %t48 = icmp ne i32 %t47, 0
  br label %L26
L26:
  %t49 = phi i1 [ true, %L24 ], [ %t48, %L25 ]
  br i1 %t49, label %L27, label %L28
L27:
  ret i32 7
L28:
  %t50 = call ptr @"??4A10@@QEAAAEAU0@AEAU0@@Z"(ptr %v82, ptr %v82)
  %t51 = getelementptr inbounds i8, ptr %v82, i64 4
  %t52 = load i32, ptr %t51, align 4
  %t53 = icmp ne i32 %t52, 9
  br i1 %t53, label %L30, label %L29
L29:
  %t54 = load i32, ptr %v82, align 4
  %t55 = icmp ne i32 %t54, 0
  br label %L30
L30:
  %t56 = phi i1 [ true, %L28 ], [ %t55, %L29 ]
  br i1 %t56, label %L31, label %L32
L31:
  ret i32 8
L32:
  ret i32 0
}

define linkonce_odr dso_local ptr @"??0A6@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 1, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0A6@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??4A6@@QEAAAEAU0@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v28, align 4
  %t0 = load i32, ptr %v28, align 4
  %t1 = add nsw i32 %t0, 5
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  store i32 %t1, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??4A6@@QEAAAEAU0@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0A8@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 1, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0A8@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0A9@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 1, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0A9@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??4A9@@QEAAAEAU0@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v46 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v46, align 4
  %t0 = load i32, ptr %v46, align 4
  %t1 = add nsw i32 %t0, 6
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  store i32 %t1, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??4A9@@QEAAAEAU0@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0A3@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 1, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0A3@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??4A3@@QEAAAEAU0@AEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v57, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  store i32 4, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??4A3@@QEAAAEAU0@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0A10@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 1, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0A10@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??4A10@@QEAAAEAU0@AEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v75 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v75, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  store i32 9, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??4A10@@QEAAAEAU0@AEAU0@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

