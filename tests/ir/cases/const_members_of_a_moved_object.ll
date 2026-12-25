target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v62 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v62, align 8
  %t0 = load ptr, ptr %v62, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v57 = alloca i32, align 4
  %v58 = alloca [60 x i8], align 4
  %v59 = alloca [60 x i8], align 4
  %v60 = alloca [60 x i8], align 4
  %v61 = alloca [60 x i8], align 4
  %v62 = alloca [4 x i8], align 4
  %v63 = alloca [4 x i8], align 4
  %v64 = alloca [4 x i8], align 4
  store i32 0, ptr %v57, align 4
  %t0 = call ptr @"??0Holder@@QEAA@XZ"(ptr %v58)
  %t1 = call ptr @"??$?0$$CBUAny@@@Any@@QEAA@$$QEBU0@@Z"(ptr %v59, ptr %v58)
  %t2 = getelementptr inbounds i8, ptr %v59, i64 4
  %t3 = getelementptr inbounds i8, ptr %v58, i64 4
  %t4 = call ptr @"??0Both@@QEAA@$$QEBU0@@Z"(ptr %t2, ptr %t3)
  %t5 = getelementptr inbounds i8, ptr %v59, i64 8
  %t6 = getelementptr inbounds i8, ptr %v58, i64 8
  %t7 = call ptr @"??0Both@@QEAA@$$QEAU0@@Z"(ptr %t5, ptr %t6)
  %t8 = getelementptr inbounds i8, ptr %v59, i64 12
  %t9 = getelementptr inbounds i8, ptr %v58, i64 12
  %t10 = call ptr @"??0Plain@@QEAA@AEBU0@@Z"(ptr %t8, ptr %t9)
  %t11 = getelementptr inbounds i8, ptr %v59, i64 16
  %t12 = getelementptr inbounds i8, ptr %v58, i64 16
  %t13 = call ptr @"??$?0$$CBUAny@@@Any@@QEAA@$$QEBU0@@Z"(ptr %t11, ptr %t12)
  %t14 = getelementptr inbounds i8, ptr %t11, i64 4
  %t15 = getelementptr inbounds i8, ptr %t12, i64 4
  %t16 = call ptr @"??$?0$$CBUAny@@@Any@@QEAA@$$QEBU0@@Z"(ptr %t14, ptr %t15)
  %t17 = getelementptr inbounds i8, ptr %v59, i64 24
  %t18 = getelementptr inbounds i8, ptr %v58, i64 24
  store i64 0, ptr %m0, align 8
  br label %L1
L1:
  %t19 = load i64, ptr %m0, align 8
  %t20 = icmp ult i64 %t19, 9
  br i1 %t20, label %L2, label %L3
L2:
  %t21 = mul i64 %t19, 4
  %t22 = getelementptr inbounds i8, ptr %t17, i64 %t21
  %t23 = getelementptr inbounds i8, ptr %t18, i64 %t21
  %t24 = call ptr @"??$?0$$CBUAny@@@Any@@QEAA@$$QEBU0@@Z"(ptr %t22, ptr %t23)
  %t26 = load i64, ptr %m0, align 8
  %t25 = add i64 %t26, 1
  store i64 %t25, ptr %m0, align 8
  br label %L1
L3:
  %t27 = load i32, ptr %v59, align 4
  %t28 = icmp ne i32 %t27, 51
  br i1 %t28, label %L5, label %L4
L4:
  %t29 = getelementptr inbounds i8, ptr %v59, i64 4
  %t30 = load i32, ptr %t29, align 4
  %t31 = icmp ne i32 %t30, 52
  br label %L5
L5:
  %t32 = phi i1 [ true, %L3 ], [ %t31, %L4 ]
  br i1 %t32, label %L7, label %L6
L6:
  %t33 = getelementptr inbounds i8, ptr %v59, i64 8
  %t34 = load i32, ptr %t33, align 4
  %t35 = icmp ne i32 %t34, 73
  br label %L7
L7:
  %t36 = phi i1 [ true, %L5 ], [ %t35, %L6 ]
  br i1 %t36, label %L9, label %L8
L8:
  %t37 = getelementptr inbounds i8, ptr %v59, i64 12
  %t38 = load i32, ptr %t37, align 4
  %t39 = icmp ne i32 %t38, 5
  br label %L9
L9:
  %t40 = phi i1 [ true, %L7 ], [ %t39, %L8 ]
  br i1 %t40, label %L10, label %L11
L10:
  %t41 = load i32, ptr %v57, align 4
  %t42 = or i32 %t41, 1
  store i32 %t42, ptr %v57, align 4
  br label %L11
L11:
  %t43 = getelementptr inbounds i8, ptr %v59, i64 16
  %t44 = sext i32 1 to i64
  %t45 = mul i64 %t44, 4
  %t46 = getelementptr inbounds i8, ptr %t43, i64 %t45
  %t47 = load i32, ptr %t46, align 4
  %t48 = icmp ne i32 %t47, 56
  br i1 %t48, label %L13, label %L12
L12:
  %t49 = getelementptr inbounds i8, ptr %v59, i64 24
  %t50 = sext i32 8 to i64
  %t51 = mul i64 %t50, 4
  %t52 = getelementptr inbounds i8, ptr %t49, i64 %t51
  %t53 = load i32, ptr %t52, align 4
  %t54 = icmp ne i32 %t53, 59
  br label %L13
L13:
  %t55 = phi i1 [ true, %L11 ], [ %t54, %L12 ]
  br i1 %t55, label %L14, label %L15
L14:
  %t56 = load i32, ptr %v57, align 4
  %t57 = or i32 %t56, 2
  store i32 %t57, ptr %v57, align 4
  br label %L15
L15:
  %t58 = call ptr @"??0Holder@@QEAA@XZ"(ptr %v60)
  %t59 = call ptr @"??0Any@@QEAA@AEBU0@@Z"(ptr %v61, ptr %v60)
  %t60 = getelementptr inbounds i8, ptr %v61, i64 4
  %t61 = getelementptr inbounds i8, ptr %v60, i64 4
  %t62 = call ptr @"??0Both@@QEAA@AEBU0@@Z"(ptr %t60, ptr %t61)
  %t63 = getelementptr inbounds i8, ptr %v61, i64 8
  %t64 = getelementptr inbounds i8, ptr %v60, i64 8
  %t65 = call ptr @"??0Both@@QEAA@AEBU0@@Z"(ptr %t63, ptr %t64)
  %t66 = getelementptr inbounds i8, ptr %v61, i64 12
  %t67 = getelementptr inbounds i8, ptr %v60, i64 12
  %t68 = call ptr @"??0Plain@@QEAA@AEBU0@@Z"(ptr %t66, ptr %t67)
  %t69 = getelementptr inbounds i8, ptr %v61, i64 16
  %t70 = getelementptr inbounds i8, ptr %v60, i64 16
  %t71 = call ptr @"??0Any@@QEAA@AEBU0@@Z"(ptr %t69, ptr %t70)
  %t72 = getelementptr inbounds i8, ptr %t69, i64 4
  %t73 = getelementptr inbounds i8, ptr %t70, i64 4
  %t74 = call ptr @"??0Any@@QEAA@AEBU0@@Z"(ptr %t72, ptr %t73)
  %t75 = getelementptr inbounds i8, ptr %v61, i64 24
  %t76 = getelementptr inbounds i8, ptr %v60, i64 24
  store i64 0, ptr %m1, align 8
  br label %L16
L16:
  %t77 = load i64, ptr %m1, align 8
  %t78 = icmp ult i64 %t77, 9
  br i1 %t78, label %L17, label %L18
L17:
  %t79 = mul i64 %t77, 4
  %t80 = getelementptr inbounds i8, ptr %t75, i64 %t79
  %t81 = getelementptr inbounds i8, ptr %t76, i64 %t79
  %t82 = call ptr @"??0Any@@QEAA@AEBU0@@Z"(ptr %t80, ptr %t81)
  %t84 = load i64, ptr %m1, align 8
  %t83 = add i64 %t84, 1
  store i64 %t83, ptr %m1, align 8
  br label %L16
L18:
  %t85 = load i32, ptr %v61, align 4
  %t86 = icmp ne i32 %t85, 2
  br i1 %t86, label %L20, label %L19
L19:
  %t87 = getelementptr inbounds i8, ptr %v61, i64 4
  %t88 = load i32, ptr %t87, align 4
  %t89 = icmp ne i32 %t88, 3
  br label %L20
L20:
  %t90 = phi i1 [ true, %L18 ], [ %t89, %L19 ]
  br i1 %t90, label %L22, label %L21
L21:
  %t91 = getelementptr inbounds i8, ptr %v61, i64 12
  %t92 = load i32, ptr %t91, align 4
  %t93 = icmp ne i32 %t92, 5
  br label %L22
L22:
  %t94 = phi i1 [ true, %L20 ], [ %t93, %L21 ]
  br i1 %t94, label %L23, label %L24
L23:
  %t95 = load i32, ptr %v57, align 4
  %t96 = or i32 %t95, 4
  store i32 %t96, ptr %v57, align 4
  br label %L24
L24:
  %t97 = call ptr @"??0Any@@QEAA@H@Z"(ptr %v62, i32 1)
  %t98 = call ptr @"??0Any@@QEAA@AEBU0@@Z"(ptr %v63, ptr %v62)
  %t99 = call ptr @"??$?0$$CBUAny@@@Any@@QEAA@$$QEBU0@@Z"(ptr %v64, ptr %v63)
  %t100 = call i32 @"lambda.0"(ptr %v64)
  %t101 = call i32 @"lambda.0"(ptr %v63)
  %t102 = add nsw i32 %t101, 50
  %t103 = icmp ne i32 %t100, %t102
  br i1 %t103, label %L25, label %L26
L25:
  %t104 = load i32, ptr %v57, align 4
  %t105 = or i32 %t104, 8
  store i32 %t105, ptr %v57, align 4
  br label %L26
L26:
  %t106 = load i32, ptr %v57, align 4
  ret i32 %t106
}

define linkonce_odr dso_local ptr @"??0Holder@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0Any@@QEAA@H@Z"(ptr %t1, i32 1)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = call ptr @"??0Both@@QEAA@H@Z"(ptr %t3, i32 2)
  %t5 = getelementptr inbounds i8, ptr %t1, i64 8
  %t6 = call ptr @"??0Both@@QEAA@H@Z"(ptr %t5, i32 3)
  %t7 = getelementptr inbounds i8, ptr %t1, i64 12
  %t8 = call ptr @"??0Plain@@QEAA@H@Z"(ptr %t7, i32 4)
  %t9 = getelementptr inbounds i8, ptr %t1, i64 16
  call void @llvm.memset.p0.i64(ptr align 4 %t9, i8 0, i64 8, i1 false)
  %t10 = call ptr @"??0Any@@QEAA@H@Z"(ptr %t9, i32 5)
  %t11 = getelementptr inbounds i8, ptr %t9, i64 4
  %t12 = call ptr @"??0Any@@QEAA@H@Z"(ptr %t11, i32 6)
  %t13 = getelementptr inbounds i8, ptr %t1, i64 24
  call void @llvm.memset.p0.i64(ptr align 4 %t13, i8 0, i64 36, i1 false)
  %t14 = call ptr @"??0Any@@QEAA@H@Z"(ptr %t13, i32 1)
  %t15 = getelementptr inbounds i8, ptr %t13, i64 4
  %t16 = call ptr @"??0Any@@QEAA@H@Z"(ptr %t15, i32 2)
  %t17 = getelementptr inbounds i8, ptr %t13, i64 8
  %t18 = call ptr @"??0Any@@QEAA@H@Z"(ptr %t17, i32 3)
  %t19 = getelementptr inbounds i8, ptr %t13, i64 12
  %t20 = call ptr @"??0Any@@QEAA@H@Z"(ptr %t19, i32 4)
  %t21 = getelementptr inbounds i8, ptr %t13, i64 16
  %t22 = call ptr @"??0Any@@QEAA@H@Z"(ptr %t21, i32 5)
  %t23 = getelementptr inbounds i8, ptr %t13, i64 20
  %t24 = call ptr @"??0Any@@QEAA@H@Z"(ptr %t23, i32 6)
  %t25 = getelementptr inbounds i8, ptr %t13, i64 24
  %t26 = call ptr @"??0Any@@QEAA@H@Z"(ptr %t25, i32 7)
  %t27 = getelementptr inbounds i8, ptr %t13, i64 28
  %t28 = call ptr @"??0Any@@QEAA@H@Z"(ptr %t27, i32 8)
  %t29 = getelementptr inbounds i8, ptr %t13, i64 32
  %t30 = call ptr @"??0Any@@QEAA@H@Z"(ptr %t29, i32 9)
  %t31 = load ptr, ptr %this.addr, align 8
  ret ptr %t31
}

$"??0Holder@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0$$CBUAny@@@Any@@QEAA@$$QEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v21, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 50
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??$?0$$CBUAny@@@Any@@QEAA@$$QEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Both@@QEAA@$$QEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v31, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 50
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Both@@QEAA@$$QEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Both@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v33, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 70
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Both@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Plain@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v40, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v40, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Plain@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Any@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v16, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Any@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Both@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v29, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Both@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Any@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v14, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Any@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Both@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v27, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v27, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Both@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Plain@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v38, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v38, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Plain@@QEAA@H@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

