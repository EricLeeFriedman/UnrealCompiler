target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v78 = alloca i32, align 4
  %v79 = alloca [8 x i8], align 4
  store i32 %a0, ptr %v78, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v79, ptr align 4 @.const.13, i64 8, i1 false)
  %t0 = load i32, ptr %v79, align 4
  %t1 = load i32, ptr %v78, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [4 x i8], align 4
  %v55 = alloca [8 x i8], align 4
  %v56 = alloca [8 x i8], align 4
  %v57 = alloca [8 x i8], align 4
  %v58 = alloca [8 x i8], align 4
  %v59 = alloca [8 x i8], align 4
  %v60 = alloca [3 x i32], align 4
  %v61 = alloca [2 x i32], align 4
  %v62 = alloca [20 x i8], align 4
  %v63 = alloca [20 x i8], align 4
  %v64 = alloca ptr, align 8
  %v65 = alloca ptr, align 8
  %v66 = alloca ptr, align 8
  %v67 = alloca i32, align 4
  %v68 = alloca [2 x [8 x i8]], align 4
  %v71 = alloca [4 x i8], align 4
  %v72 = alloca ptr, align 8
  %v73 = alloca [2 x float], align 4
  %v74 = alloca i8, align 1
  %v75 = alloca ptr, align 8
  %v76 = alloca [2 x [2 x i32]], align 4
  %v77 = alloca [1 x i8], align 1
  %v80 = alloca i32, align 4
  %v81 = alloca [8 x i8], align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v55, ptr align 4 @.const.0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v56, ptr align 4 @.const.1, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v57, ptr align 4 @.const.2, i64 8, i1 false)
  %t0 = call ptr @"??0P@@QEAA@H@Z"(ptr %v58, i32 7)
  %t1 = call ptr @"??0P@@QEAA@H@Z"(ptr %v59, i32 8)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v60, ptr align 4 @.const.3, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v61, i8 0, i64 8, i1 false)
  %t2 = call i32 @"?f@@YAHH@Z"(i32 3)
  store i32 %t2, ptr %v61, align 4
  %t3 = getelementptr inbounds i8, ptr %v61, i64 4
  store i32 1, ptr %t3, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v62, ptr align 4 @.const.4, i64 20, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v63, ptr align 4 @.const.5, i64 20, i1 false)
  store ptr null, ptr %v64, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v65, ptr align 8 @.const.6, i64 8, i1 false)
  %t4 = call zeroext i1 @"?ce@@YA_NXZ"()
  br i1 %t4, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t5 = phi ptr [ @.str.1, %L1 ], [ @.str.2, %L2 ]
  store ptr %t5, ptr %v66, align 8
  store i32 1, ptr %v67, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v68, ptr align 4 @.const.7, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v71, ptr align 4 @.const.10, i64 4, i1 false)
  store ptr @"static.69.0", ptr %v72, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v73, ptr align 4 @.const.11, i64 8, i1 false)
  %t6 = zext i1 true to i8
  store i8 %t6, ptr %v74, align 1
  %t7 = call ptr @"??0P@@QEAA@H@Z"(ptr %m0, i32 3)
  store ptr %m0, ptr %v75, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v76, ptr align 4 @.const.12, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v77, ptr align 1 %m1, i64 1, i1 false)
  %t8 = getelementptr inbounds i8, ptr %v59, i64 4
  %t9 = load i8, ptr %t8, align 1
  %t10 = trunc i8 %t9 to i1
  %t11 = zext i1 %t10 to i32
  %t12 = load i32, ptr %v59, align 4
  %t13 = getelementptr inbounds i8, ptr %v58, i64 4
  %t14 = load i8, ptr %t13, align 1
  %t15 = trunc i8 %t14 to i1
  %t16 = zext i1 %t15 to i32
  %t17 = load i32, ptr %v58, align 4
  %t18 = getelementptr inbounds i8, ptr %v57, i64 4
  %t19 = load i8, ptr %t18, align 1
  %t20 = trunc i8 %t19 to i1
  %t21 = zext i1 %t20 to i32
  %t22 = load i32, ptr %v57, align 4
  %t23 = getelementptr inbounds i8, ptr %v56, i64 4
  %t24 = load i8, ptr %t23, align 1
  %t25 = trunc i8 %t24 to i1
  %t26 = zext i1 %t25 to i32
  %t27 = load i32, ptr %v56, align 4
  %t28 = getelementptr inbounds i8, ptr %v55, i64 4
  %t29 = load i8, ptr %t28, align 1
  %t30 = trunc i8 %t29 to i1
  %t31 = zext i1 %t30 to i32
  %t32 = load i32, ptr %v55, align 4
  %t33 = call i32 (ptr, ...) @"printf"(ptr @.str.3, i32 %t32, i32 %t31, i32 %t27, i32 %t26, i32 %t22, i32 %t21, i32 %t17, i32 %t16, i32 %t12, i32 %t11)
  %t34 = load i32, ptr %v63, align 4
  %t35 = getelementptr inbounds i8, ptr %v62, i64 8
  %t36 = load i32, ptr %t35, align 4
  %t37 = load i32, ptr %v62, align 4
  %t38 = sext i32 0 to i64
  %t39 = mul i64 %t38, 4
  %t40 = getelementptr inbounds i8, ptr %v61, i64 %t39
  %t41 = load i32, ptr %t40, align 4
  %t42 = sext i32 2 to i64
  %t43 = mul i64 %t42, 4
  %t44 = getelementptr inbounds i8, ptr %v60, i64 %t43
  %t45 = load i32, ptr %t44, align 4
  %t46 = sext i32 1 to i64
  %t47 = mul i64 %t46, 4
  %t48 = getelementptr inbounds i8, ptr %v60, i64 %t47
  %t49 = load i32, ptr %t48, align 4
  %t50 = sext i32 0 to i64
  %t51 = mul i64 %t50, 4
  %t52 = getelementptr inbounds i8, ptr %v60, i64 %t51
  %t53 = load i32, ptr %t52, align 4
  %t54 = call i32 (ptr, ...) @"printf"(ptr @.str.4, i32 %t53, i32 %t49, i32 %t45, i32 %t41, i32 %t37, i32 %t36, i32 %t34)
  %t55 = sext i32 1 to i64
  %t56 = mul i64 %t55, 8
  %t57 = getelementptr inbounds i8, ptr %v68, i64 %t56
  %t58 = load i32, ptr %t57, align 4
  %t59 = sext i32 0 to i64
  %t60 = mul i64 %t59, 8
  %t61 = getelementptr inbounds i8, ptr %v68, i64 %t60
  %t62 = load i32, ptr %t61, align 4
  %t63 = load i32, ptr %v67, align 4
  %t64 = load ptr, ptr %v66, align 8
  %t65 = load ptr, ptr %v65, align 8
  %t66 = load ptr, ptr %v64, align 8
  %t67 = icmp eq ptr %t66, null
  %t68 = zext i1 %t67 to i32
  %t69 = getelementptr inbounds i8, ptr %v63, i64 8
  %t70 = load i32, ptr %t69, align 4
  %t71 = call i32 (ptr, ...) @"printf"(ptr @.str.5, i32 %t70, i32 %t68, ptr %t65, ptr %t64, i32 %t63, i32 %t62, i32 %t58)
  %t72 = call ptr @"??0D@@QEAA@H@Z"(ptr %m2, i32 1)
  %t73 = load i32, ptr %m2, align 4
  %t74 = call i32 @"??$tm@UD@@@@YAHUD@@@Z"(i32 %t73)
  %t75 = call i32 @"lambda.0"(ptr %v77, i32 1)
  %t76 = sext i32 1 to i64
  %t77 = mul i64 %t76, 8
  %t78 = getelementptr inbounds i8, ptr %v76, i64 %t77
  %t79 = sext i32 0 to i64
  %t80 = mul i64 %t79, 4
  %t81 = getelementptr inbounds i8, ptr %t78, i64 %t80
  %t82 = load i32, ptr %t81, align 4
  %t83 = load ptr, ptr %v75, align 8
  %t84 = load i32, ptr %t83, align 4
  %t85 = load i8, ptr %v74, align 1
  %t86 = trunc i8 %t85 to i1
  %t87 = zext i1 %t86 to i32
  %t88 = sext i32 0 to i64
  %t89 = mul i64 %t88, 4
  %t90 = getelementptr inbounds i8, ptr %v73, i64 %t89
  %t91 = load float, ptr %t90, align 4
  %t92 = fpext float %t91 to double
  %t93 = load ptr, ptr %v72, align 8
  %t94 = load i32, ptr %t93, align 4
  %t95 = load i32, ptr %v71, align 4
  %t96 = load i32, ptr @"static.70.1", align 4
  %t97 = load i32, ptr @"static.69.0", align 4
  %t98 = call i32 (ptr, ...) @"printf"(ptr @.str.6, i32 %t97, i32 %t96, i32 %t95, i32 %t94, double %t92, i32 %t87, i32 %t84, i32 %t82, i32 %t75, i32 %t74)
  store i32 0, ptr %v80, align 4
  br label %L4
L4:
  %t99 = load i32, ptr %v80, align 4
  %t100 = icmp slt i32 %t99, 2
  br i1 %t100, label %L5, label %L7
L5:
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v81, ptr align 4 @.const.14, i64 8, i1 false)
  %t101 = load i32, ptr %v81, align 4
  %t102 = call i32 (ptr, ...) @"printf"(ptr @.str.7, i32 %t101)
  br label %L6
L6:
  %t103 = load i32, ptr %v80, align 4
  %t104 = add nsw i32 %t103, 1
  store i32 %t104, ptr %v80, align 4
  br label %L4
L7:
  ret i32 0
}

define linkonce_odr dso_local ptr @"??0P@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v19, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call zeroext i1 @"?ce@@YA_NXZ"()
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load i32, ptr %v19, align 4
  br label %L3
L2:
  %t4 = load i32, ptr %v19, align 4
  %t5 = sub nsw i32 0, %t4
  br label %L3
L3:
  %t6 = phi i32 [ %t3, %L1 ], [ %t5, %L2 ]
  store i32 %t6, ptr %t1, align 4
  %t7 = getelementptr inbounds i8, ptr %t1, i64 4
  %t8 = call zeroext i1 @"?ce@@YA_NXZ"()
  %t9 = zext i1 %t8 to i8
  store i8 %t9, ptr %t7, align 1
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??0P@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v41 = alloca i32, align 4
  store i32 %a0, ptr %v41, align 4
  %t0 = call zeroext i1 @"?ce@@YA_NXZ"()
  br i1 %t0, label %L1, label %L2
L1:
  %t1 = load i32, ptr %v41, align 4
  %t2 = mul nsw i32 %t1, 2
  br label %L3
L2:
  %t3 = load i32, ptr %v41, align 4
  br label %L3
L3:
  %t4 = phi i32 [ %t2, %L1 ], [ %t3, %L2 ]
  ret i32 %t4
}

$"?f@@YAHH@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?ce@@YA_NXZ"() comdat {
L0:
  ret i1 false
}

$"?ce@@YA_NXZ" = comdat any

define linkonce_odr dso_local ptr @"??0D@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v32, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call zeroext i1 @"?ce@@YA_NXZ"()
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load i32, ptr %v32, align 4
  br label %L3
L2:
  br label %L3
L3:
  %t4 = phi i32 [ %t3, %L1 ], [ 0, %L2 ]
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0D@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$tm@UD@@@@YAHUD@@@Z"(i32 %a0) comdat {
L0:
  %v44 = alloca [4 x i8], align 4
  %v47 = alloca [4 x i8], align 4
  %v48 = alloca [2 x [4 x i8]], align 4
  %v50 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v44, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v47, ptr align 4 @.const.15, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v48, ptr align 4 @.const.16, i64 8, i1 false)
  %t0 = call ptr @"??0D@@QEAA@H@Z"(ptr %v50, i32 5)
  %t1 = load i32, ptr %v47, align 4
  %t2 = mul nsw i32 %t1, 100
  %t3 = sext i32 1 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %v48, i64 %t4
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t2, %t7
  %t9 = load i32, ptr @"?z@?1???$tm@UD@@@@YAHUD@@@Z@4U1@B", align 4
  %t10 = add nsw i32 %t8, %t9
  %t11 = load i32, ptr %v50, align 4
  %t12 = mul nsw i32 %t11, 1000
  %t13 = add nsw i32 %t10, %t12
  ret i32 %t13
}

$"??$tm@UD@@@@YAHUD@@@Z" = comdat any

@.str.0 = private unnamed_addr constant [4 x i8] c"yes\00", align 1

@.str.1 = private unnamed_addr constant [4 x i8] c"yes\00", align 1

@.str.2 = private unnamed_addr constant [3 x i8] c"no\00", align 1

@.str.3 = private unnamed_addr constant [26 x i8] c"%d%d %d%d %d%d %d%d %d%d \00", align 1

@.str.4 = private unnamed_addr constant [22 x i8] c"%d %d %d %d %d %d %d \00", align 1

@.str.5 = private unnamed_addr constant [22 x i8] c"%d %d %s %s %d %d %d \00", align 1

@.str.6 = private unnamed_addr constant [31 x i8] c"%d %d %d %d %f %d %d %d %d %d \00", align 1

@.str.7 = private unnamed_addr constant [4 x i8] c"%d \00", align 1

@.const.0 = private unnamed_addr constant [8 x i8] c"\03\00\00\00\01\00\00\00", align 4

@.const.1 = private unnamed_addr constant [8 x i8] c"\05\00\00\00\01\00\00\00", align 4

@.const.2 = private unnamed_addr constant [8 x i8] c"\06\00\00\00\01\00\00\00", align 4

@.const.3 = private unnamed_addr constant [12 x i8] c"\02\00\00\00\04\00\00\00\00\00\00\00", align 4

@.const.4 = private unnamed_addr constant [20 x i8] c"\08\00\00\00\05\00\00\00\06\00\00\00\01\00\00\00\00\00\C0?", align 4

@.const.5 = private unnamed_addr constant [20 x i8] c"\02\00\00\00\00\00\00\00\02\00\00\00\01\00\00\00\00\00\00\00", align 4

@.const.6 = private unnamed_addr constant <{ ptr }> <{ ptr @.str.0 }>, align 8

@.const.7 = private unnamed_addr constant [16 x i8] c"\01\00\00\00\01\00\00\00\03\00\00\00\01\00\00\00", align 4

@"static.69.0" = internal constant [8 x i8] c"\04\00\00\00\01\00\00\00", align 4

@"static.70.1" = internal constant [8 x i8] c"\05\00\00\00\01\00\00\00", align 4

@.const.10 = private unnamed_addr constant [4 x i8] c"\06\00\00\00", align 4

@.const.11 = private unnamed_addr constant [8 x i8] c"\00\00\80?\00\00\00\00", align 4

@.const.12 = private unnamed_addr constant [16 x i8] c"\02\00\00\00\02\00\00\00\06\00\00\00\00\00\00\00", align 4

@.const.13 = private unnamed_addr constant [8 x i8] c"\0B\00\00\00\01\00\00\00", align 4

@.const.14 = private unnamed_addr constant [8 x i8] c"\04\00\00\00\01\00\00\00", align 4

@.const.15 = private unnamed_addr constant [4 x i8] c"\07\00\00\00", align 4

@.const.16 = private unnamed_addr constant [8 x i8] c"\01\00\00\00\02\00\00\00", align 4

$"?z@?1???$tm@UD@@@@YAHUD@@@Z@4U1@B" = comdat any

@"?z@?1???$tm@UD@@@@YAHUD@@@Z@4U1@B" = linkonce_odr dso_local constant [4 x i8] c"\09\00\00\00", comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

declare dso_local i32 @"printf"(ptr, ...)

