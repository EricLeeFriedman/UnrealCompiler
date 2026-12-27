target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?called@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?by@@YAHUB@@@Z"(ptr %a0) {
L0:
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v40, align 8
  %t0 = load ptr, ptr %v40, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?bp@@YAHUP@@@Z"(ptr %a0) {
L0:
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %v42, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?ref@@YAHAEBUB@@@Z"(ptr %a0) {
L0:
  %v44 = alloca ptr, align 8
  store ptr %a0, ptr %v44, align 8
  %t0 = load ptr, ptr %v44, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local void @"?give@@YA?AUB@@AEAUE@@@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0) {
L0:
  %v46 = alloca ptr, align 8
  store ptr %a0, ptr %v46, align 8
  %t0 = load ptr, ptr %v46, align 8
  %t1 = call ptr @"??$?0AEAUE@@@B@@QEAA@AEAUE@@@Z"(ptr %ret, ptr %t0)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [4 x i8], align 4
  %m10 = alloca [4 x i8], align 4
  %m11 = alloca [4 x i8], align 4
  %v49 = alloca [4 x i8], align 4
  %v50 = alloca [4 x i8], align 4
  %v51 = alloca [4 x i8], align 4
  %v52 = alloca [4 x i8], align 4
  %v53 = alloca [4 x i8], align 4
  %v54 = alloca [4 x i8], align 4
  %v55 = alloca [4 x i8], align 4
  %v56 = alloca [4 x i8], align 4
  %v57 = alloca [4 x i8], align 4
  %v58 = alloca [4 x i8], align 4
  %v59 = alloca [2 x [4 x i8]], align 4
  %t0 = call ptr @"??0B@@QEAA@XZ"(ptr %v49)
  %t1 = call ptr @"??0B@@QEAA@XZ"(ptr %v50)
  %t2 = call ptr @"??0B@@QEAA@XZ"(ptr %v51)
  %t3 = call ptr @"??0B@@QEAA@XZ"(ptr %v52)
  %t4 = call ptr @"??0P@@QEAA@XZ"(ptr %v53)
  %t5 = call ptr @"??0P@@QEAA@XZ"(ptr %v54)
  %t6 = call ptr @"??$?0AEAUE@@@B@@QEAA@AEAUE@@@Z"(ptr %v55, ptr %v49)
  %t7 = load i32, ptr %v55, align 4
  %t8 = icmp ne i32 %t7, 2
  br i1 %t8, label %L1, label %L2
L1:
  ret i32 1
L2:
  %t9 = call ptr @"??$?0AEAUE@@@B@@QEAA@AEAUE@@@Z"(ptr %m0, ptr %v49)
  %t10 = call i32 @"?by@@YAHUB@@@Z"(ptr %m0)
  %t11 = icmp ne i32 %t10, 2
  br i1 %t11, label %L3, label %L4
L3:
  ret i32 2
L4:
  %t12 = call ptr @"??$?0AEAUE@@@B@@QEAA@AEAUE@@@Z"(ptr %v56, ptr %v49)
  %t13 = load i32, ptr %v56, align 4
  %t14 = icmp ne i32 %t13, 2
  br i1 %t14, label %L5, label %L6
L5:
  ret i32 3
L6:
  %t15 = call ptr @"??$?0AEAUE@@@B@@QEAA@AEAUE@@@Z"(ptr %v57, ptr %v49)
  %t16 = load i32, ptr %v57, align 4
  %t17 = icmp ne i32 %t16, 2
  br i1 %t17, label %L7, label %L8
L7:
  ret i32 4
L8:
  %t18 = call ptr @"??$?0AEBUE@@@B@@QEAA@AEBUE@@@Z"(ptr %m1, ptr %v50)
  %t19 = call i32 @"?by@@YAHUB@@@Z"(ptr %m1)
  %t20 = icmp ne i32 %t19, 2
  br i1 %t20, label %L10, label %L9
L9:
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 4, i1 false)
  %t21 = call ptr @"??0B@@QEAA@XZ"(ptr %m3)
  %t22 = call ptr @"??$?0UE@@@B@@QEAA@$$QEAUE@@@Z"(ptr %m2, ptr %m3)
  %t23 = call i32 @"?by@@YAHUB@@@Z"(ptr %m2)
  %t24 = icmp ne i32 %t23, 2
  br label %L10
L10:
  %t25 = phi i1 [ true, %L8 ], [ %t24, %L9 ]
  br i1 %t25, label %L12, label %L11
L11:
  %t26 = call ptr @"??$?0AEAUC@@@B@@QEAA@AEAUC@@@Z"(ptr %m4, ptr %v51)
  %t27 = call i32 @"?by@@YAHUB@@@Z"(ptr %m4)
  %t28 = icmp ne i32 %t27, 2
  br label %L12
L12:
  %t29 = phi i1 [ true, %L10 ], [ %t28, %L11 ]
  br i1 %t29, label %L14, label %L13
L13:
  %t30 = call ptr @"??$?0AEBUC@@@B@@QEAA@AEBUC@@@Z"(ptr %m5, ptr %v52)
  %t31 = call i32 @"?by@@YAHUB@@@Z"(ptr %m5)
  %t32 = icmp ne i32 %t31, 2
  br label %L14
L14:
  %t33 = phi i1 [ true, %L12 ], [ %t32, %L13 ]
  br i1 %t33, label %L15, label %L16
L15:
  ret i32 5
L16:
  %t34 = call ptr @"??0P@@QEAA@AEBU0@@Z"(ptr %m6, ptr %v53)
  %t35 = call i32 @"?bp@@YAHUP@@@Z"(ptr %m6)
  %t36 = icmp ne i32 %t35, 1
  br i1 %t36, label %L18, label %L17
L17:
  %t37 = call ptr @"??0P@@QEAA@AEBU0@@Z"(ptr %m7, ptr %v54)
  %t38 = call i32 @"?bp@@YAHUP@@@Z"(ptr %m7)
  %t39 = icmp ne i32 %t38, 1
  br label %L18
L18:
  %t40 = phi i1 [ true, %L16 ], [ %t39, %L17 ]
  br i1 %t40, label %L20, label %L19
L19:
  call void @llvm.memset.p0.i64(ptr align 4 %m9, i8 0, i64 4, i1 false)
  %t41 = call ptr @"??0P@@QEAA@XZ"(ptr %m9)
  %t42 = call ptr @"??0P@@QEAA@$$QEAU0@@Z"(ptr %m8, ptr %m9)
  %t43 = call i32 @"?bp@@YAHUP@@@Z"(ptr %m8)
  %t44 = icmp ne i32 %t43, 2
  br label %L20
L20:
  %t45 = phi i1 [ true, %L18 ], [ %t44, %L19 ]
  br i1 %t45, label %L21, label %L22
L21:
  ret i32 6
L22:
  %t46 = call i32 @"?ref@@YAHAEBUB@@@Z"(ptr %v49)
  %t47 = icmp ne i32 %t46, 0
  br i1 %t47, label %L24, label %L23
L23:
  %t48 = call i32 @"?ref@@YAHAEBUB@@@Z"(ptr %v50)
  %t49 = icmp ne i32 %t48, 0
  br label %L24
L24:
  %t50 = phi i1 [ true, %L22 ], [ %t49, %L23 ]
  br i1 %t50, label %L26, label %L25
L25:
  %t51 = call i32 @"?ref@@YAHAEBUB@@@Z"(ptr %v52)
  %t52 = icmp ne i32 %t51, 0
  br label %L26
L26:
  %t53 = phi i1 [ true, %L24 ], [ %t52, %L25 ]
  br i1 %t53, label %L27, label %L28
L27:
  ret i32 7
L28:
  call void @"?give@@YA?AUB@@AEAUE@@@Z"(ptr sret([4 x i8]) align 4 %m10, ptr %v49)
  %t54 = load i32, ptr %m10, align 4
  %t55 = icmp ne i32 %t54, 2
  br i1 %t55, label %L29, label %L30
L29:
  ret i32 8
L30:
  %t56 = call ptr @"??0P@@QEAA@$$QEAU0@@Z"(ptr %v58, ptr %v53)
  %t57 = load i32, ptr %v58, align 4
  %t58 = icmp ne i32 %t57, 2
  br i1 %t58, label %L31, label %L32
L31:
  ret i32 9
L32:
  call void @llvm.memset.p0.i64(ptr align 4 %v59, i8 0, i64 8, i1 false)
  %t59 = call ptr @"??0P@@QEAA@AEBU0@@Z"(ptr %v59, ptr %v53)
  %t60 = getelementptr inbounds i8, ptr %v59, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %m11, i8 0, i64 4, i1 false)
  %t61 = call ptr @"??0P@@QEAA@XZ"(ptr %m11)
  %t62 = call ptr @"??0P@@QEAA@$$QEAU0@@Z"(ptr %t60, ptr %m11)
  %t63 = sext i32 0 to i64
  %t64 = mul i64 %t63, 4
  %t65 = getelementptr inbounds i8, ptr %v59, i64 %t64
  %t66 = load i32, ptr %t65, align 4
  %t67 = icmp ne i32 %t66, 1
  br i1 %t67, label %L34, label %L33
L33:
  %t68 = sext i32 1 to i64
  %t69 = mul i64 %t68, 4
  %t70 = getelementptr inbounds i8, ptr %v59, i64 %t69
  %t71 = load i32, ptr %t70, align 4
  %t72 = icmp ne i32 %t71, 2
  br label %L34
L34:
  %t73 = phi i1 [ true, %L32 ], [ %t72, %L33 ]
  br i1 %t73, label %L35, label %L36
L35:
  ret i32 10
L36:
  %t74 = load i32, ptr @"?called@@3HA", align 4
  %t75 = icmp ne i32 %t74, 0
  br i1 %t75, label %L37, label %L38
L37:
  ret i32 11
L38:
  ret i32 0
}

define linkonce_odr dso_local ptr @"??$?0AEAUE@@@B@@QEAA@AEAUE@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0AEAUE@@@B@@QEAA@AEAUE@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0B@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0B@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0P@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0P@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEBUE@@@B@@QEAA@AEBUE@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0AEBUE@@@B@@QEAA@AEBUE@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0UE@@@B@@QEAA@$$QEAUE@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0UE@@@B@@QEAA@$$QEAUE@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEAUC@@@B@@QEAA@AEAUC@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0AEAUC@@@B@@QEAA@AEAUC@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEBUC@@@B@@QEAA@AEBUC@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0AEBUC@@@B@@QEAA@AEBUC@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0P@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0P@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0P@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0P@@QEAA@$$QEAU0@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

