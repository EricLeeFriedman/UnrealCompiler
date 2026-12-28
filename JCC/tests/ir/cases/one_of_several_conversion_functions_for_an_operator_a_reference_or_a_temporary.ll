target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?pool@@3PAHA" = internal global [100 x i32] zeroinitializer, align 16

@"?sum@@3HA" = internal global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %v87 = alloca [4 x i8], align 4
  %v88 = alloca [1 x i8], align 1
  %v89 = alloca [1 x i8], align 1
  %v90 = alloca [1 x i8], align 1
  %v91 = alloca [4 x i8], align 4
  %v92 = alloca [1 x i8], align 1
  %v93 = alloca [1 x i8], align 1
  %v94 = alloca [1 x i8], align 1
  %v95 = alloca [1 x i8], align 1
  %v96 = alloca [1 x i8], align 1
  store i32 3, ptr %v87, align 4
  store i32 10, ptr %v91, align 4
  %t0 = call ptr @"??$moved@UKept@@@@YA$$QEAUKept@@AEAU0@@Z"(ptr %v87)
  %t1 = call ptr @"??BKept@@QEGBAAEBHXZ"(ptr %t0)
  %t2 = load i32, ptr %t1, align 4
  %t3 = call i32 @"?number@@YAHH@Z"(i32 %t2)
  call void @"?add@@YAXH@Z"(i32 %t3)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 3, ptr %m0, align 4
  %t4 = call ptr @"??BKept@@QEGBAAEBHXZ"(ptr %m0)
  %t5 = load i32, ptr %t4, align 4
  %t6 = call i32 @"?number@@YAHH@Z"(i32 %t5)
  call void @"?add@@YAXH@Z"(i32 %t6)
  %t7 = call ptr @"??$moved@UPlace@@@@YA$$QEAUPlace@@AEAU0@@Z"(ptr %v88)
  %t8 = call ptr @"??BPlace@@QEGBAPEAHXZ"(ptr %t7)
  %t9 = call i32 @"?place@@YAHPEBX@Z"(ptr %t8)
  call void @"?add@@YAXH@Z"(i32 %t9)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 3, ptr %m1, align 4
  %t10 = call ptr @"??BKept@@QEGBAAEBHXZ"(ptr %m1)
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t11, 1
  call void @"?add@@YAXH@Z"(i32 %t12)
  %t13 = call ptr @"??$moved@UKept@@@@YA$$QEAUKept@@AEAU0@@Z"(ptr %v87)
  %t14 = call ptr @"??BKept@@QEGBAAEBHXZ"(ptr %t13)
  %t15 = load i32, ptr %t14, align 4
  call void @"?add@@YAXH@Z"(i32 %t15)
  %t16 = call i64 @"??BMixed@@QEBA_JXZ"(ptr %m2)
  %t17 = sext i32 6 to i64
  %t18 = icmp eq i64 %t16, %t17
  %t19 = zext i1 %t18 to i32
  call void @"?add@@YAXH@Z"(i32 %t19)
  %t20 = call i64 @"??BMixed@@QEBA_JXZ"(ptr %m3)
  %t21 = sext i32 1 to i64
  %t22 = add nsw i64 %t20, %t21
  %t23 = trunc i64 %t22 to i32
  call void @"?add@@YAXH@Z"(i32 %t23)
  %t24 = call ptr @"??$moved@UMixed@@@@YA$$QEAUMixed@@AEAU0@@Z"(ptr %v89)
  %t25 = call ptr @"??BMixed@@QEHAAPEBHXZ"(ptr %t24)
  %t26 = call i32 @"?at@@YAHPEBX@Z"(ptr %t25)
  call void @"?add@@YAXH@Z"(i32 %t26)
  %t27 = call i64 @"??BMixed@@QEBA_JXZ"(ptr %v89)
  %t28 = call i32 @"?longer@@YAH_J@Z"(i64 %t27)
  call void @"?add@@YAXH@Z"(i32 %t28)
  %t29 = call i32 @"??BBoth@@QEBAHXZ"(ptr %v90)
  %t30 = add nsw i32 %t29, 1
  call void @"?add@@YAXH@Z"(i32 %t30)
  %t31 = call ptr @"??BBoth@@QEBAPEAHXZ"(ptr %v90)
  %t32 = call i32 @"?at@@YAHPEBX@Z"(ptr %t31)
  call void @"?add@@YAXH@Z"(i32 %t32)
  %t33 = call ptr @"??BBoth@@QEBAPEAHXZ"(ptr %v90)
  %t34 = sext i32 2 to i64
  %t35 = mul i64 %t34, 4
  %t36 = getelementptr inbounds i8, ptr %t33, i64 %t35
  %t37 = call i32 @"?at@@YAHPEBX@Z"(ptr %t36)
  call void @"?add@@YAXH@Z"(i32 %t37)
  %t38 = call ptr @"??BBoth@@QEBAPEAHXZ"(ptr %v90)
  %t39 = sext i32 8 to i64
  %t40 = mul i64 %t39, 4
  %t41 = getelementptr inbounds i8, ptr @"?pool@@3PAHA", i64 %t40
  %t42 = icmp eq ptr %t38, %t41
  %t43 = zext i1 %t42 to i32
  call void @"?add@@YAXH@Z"(i32 %t43)
  %t44 = call i32 @"??BBoth@@QEBAHXZ"(ptr %v90)
  %t45 = icmp ne i32 %t44, 7
  %t46 = zext i1 %t45 to i32
  call void @"?add@@YAXH@Z"(i32 %t46)
  %t47 = call ptr @"??BBoth@@QEBAPEAHXZ"(ptr %v90)
  %t48 = ptrtoint ptr %t47 to i64
  %t49 = ptrtoint ptr @"?pool@@3PAHA" to i64
  %t50 = sub i64 %t48, %t49
  %t51 = sdiv exact i64 %t50, 4
  %t52 = trunc i64 %t51 to i32
  call void @"?add@@YAXH@Z"(i32 %t52)
  %t53 = call i32 @"??BBoth@@QEBAHXZ"(ptr %v90)
  %t54 = sub nsw i32 3, %t53
  call void @"?add@@YAXH@Z"(i32 %t54)
  %t55 = call ptr @"??BRefs@@QEBAAEBHXZ"(ptr %v91)
  %t56 = call i32 @"?bound@@YAHAEBH@Z"(ptr %t55)
  call void @"?add@@YAXH@Z"(i32 %t56)
  %t57 = call i32 @"??BRefs@@QEBAHXZ"(ptr %v91)
  store i32 %t57, ptr %m4, align 4
  %t58 = call i32 @"?moving@@YAH$$QEAH@Z"(ptr %m4)
  call void @"?add@@YAXH@Z"(i32 %t58)
  %t59 = call ptr @"??BRefs@@QEBAAEBHXZ"(ptr %v91)
  %t60 = icmp eq ptr %t59, %v91
  %t61 = zext i1 %t60 to i32
  call void @"?add@@YAXH@Z"(i32 %t61)
  %t62 = call ptr @"??$?B$$CBH@Pattern@@QEBAPEBHXZ"(ptr %v92)
  %t63 = call i32 @"?at@@YAHPEBX@Z"(ptr %t62)
  call void @"?add@@YAXH@Z"(i32 %t63)
  %t64 = call ptr @"??$?BH@Pattern@@QEBAPEAHXZ"(ptr %v92)
  %t65 = call i32 @"?at@@YAHPEBX@Z"(ptr %t64)
  call void @"?add@@YAXH@Z"(i32 %t65)
  %t66 = load i32, ptr @"?sum@@3HA", align 4
  %t67 = srem i32 %t66, 2
  %t68 = icmp ne i32 %t67, 0
  br i1 %t68, label %L1, label %L2
L1:
  %t69 = call i32 @"??BTwo@@QEBAHXZ"(ptr %v93)
  br label %L3
L2:
  br label %L3
L3:
  %t70 = phi i32 [ %t69, %L1 ], [ 3, %L2 ]
  call void @"?add@@YAXH@Z"(i32 %t70)
  %t71 = load i32, ptr @"?sum@@3HA", align 4
  %t72 = srem i32 %t71, 2
  %t73 = icmp ne i32 %t72, 0
  br i1 %t73, label %L4, label %L5
L4:
  br label %L6
L5:
  %t74 = call i32 @"??BTwo@@QEBAHXZ"(ptr %v93)
  br label %L6
L6:
  %t75 = phi i32 [ 3, %L4 ], [ %t74, %L5 ]
  call void @"?add@@YAXH@Z"(i32 %t75)
  %t76 = load i32, ptr @"?sum@@3HA", align 4
  %t77 = srem i32 %t76, 2
  %t78 = icmp ne i32 %t77, 0
  br i1 %t78, label %L7, label %L8
L7:
  %t79 = call ptr @"??BBoth@@QEBAPEAHXZ"(ptr %v90)
  br label %L9
L8:
  %t80 = sext i32 1 to i64
  %t81 = mul i64 %t80, 4
  %t82 = getelementptr inbounds i8, ptr @"?pool@@3PAHA", i64 %t81
  br label %L9
L9:
  %t83 = phi ptr [ %t79, %L7 ], [ %t82, %L8 ]
  %t84 = call i32 @"?at@@YAHPEBX@Z"(ptr %t83)
  call void @"?add@@YAXH@Z"(i32 %t84)
  %t85 = call i32 @"??BAny@@QEBAHXZ"(ptr %v94)
  %t86 = mul nsw i32 %t85, 2
  call void @"?add@@YAXH@Z"(i32 %t86)
  %t87 = call ptr @"??$?BH@Any@@QEBAPEAHXZ"(ptr %v94)
  %t88 = sext i32 17 to i64
  %t89 = mul i64 %t88, 4
  %t90 = getelementptr inbounds i8, ptr @"?pool@@3PAHA", i64 %t89
  %t91 = icmp eq ptr %t87, %t90
  %t92 = zext i1 %t91 to i32
  call void @"?add@@YAXH@Z"(i32 %t92)
  %t93 = call i8 @"??BQuals@@QEGAAEXZ"(ptr %v95)
  %t94 = zext i8 %t93 to i32
  %t95 = add nsw i32 %t94, 0
  call void @"?add@@YAXH@Z"(i32 %t95)
  %t96 = call ptr @"??$moved@UQuals@@@@YA$$QEAUQuals@@AEAU0@@Z"(ptr %v95)
  %t97 = call i32 @"??BQuals@@QEHAAHXZ"(ptr %t96)
  %t98 = add nsw i32 %t97, 0
  call void @"?add@@YAXH@Z"(i32 %t98)
  %t99 = call i8 @"??BQuals@@QEGAAEXZ"(ptr %v95)
  %t100 = zext i8 %t99 to i32
  store i32 %t100, ptr %m5, align 4
  %t101 = call i32 @"?bound@@YAHAEBH@Z"(ptr %m5)
  call void @"?add@@YAXH@Z"(i32 %t101)
  %t102 = call ptr @"??$moved@UQuals@@@@YA$$QEAUQuals@@AEAU0@@Z"(ptr %v95)
  %t103 = call i32 @"??BQuals@@QEHAAHXZ"(ptr %t102)
  store i32 %t103, ptr %m6, align 4
  %t104 = call i32 @"?moving@@YAH$$QEAH@Z"(ptr %m6)
  call void @"?add@@YAXH@Z"(i32 %t104)
  %t105 = call i8 @"??BQuals@@QEGAAEXZ"(ptr %v95)
  %t106 = icmp ne i8 %t105, 0
  br i1 %t106, label %L10, label %L11
L10:
  br label %L12
L11:
  br label %L12
L12:
  %t107 = phi i32 [ 5, %L10 ], [ 6, %L11 ]
  call void @"?add@@YAXH@Z"(i32 %t107)
  %t108 = call i32 @"??BEnums@@QEBA?AW4Scope@@XZ"(ptr %v96)
  %t109 = icmp eq i32 %t108, 23
  %t110 = zext i1 %t109 to i32
  call void @"?add@@YAXH@Z"(i32 %t110)
  %t111 = call i32 @"??BEnums@@QEBA?AW4Plain@@XZ"(ptr %v96)
  %t112 = icmp eq i32 %t111, 24
  %t113 = zext i1 %t112 to i32
  call void @"?add@@YAXH@Z"(i32 %t113)
  %t114 = call i32 @"??BEnums@@QEBA?AW4Plain@@XZ"(ptr %v96)
  %t115 = icmp ne i32 24, %t114
  %t116 = zext i1 %t115 to i32
  call void @"?add@@YAXH@Z"(i32 %t116)
  %t117 = call i32 @"??BEnums@@QEBA?AW4Scope@@XZ"(ptr %v96)
  %t118 = icmp slt i32 %t117, 23
  %t119 = zext i1 %t118 to i32
  call void @"?add@@YAXH@Z"(i32 %t119)
  %t120 = load i32, ptr @"?sum@@3HA", align 4
  ret i32 %t120
}

define internal ptr @"??$moved@UKept@@@@YA$$QEAUKept@@AEAU0@@Z"(ptr %a0) {
L0:
  %v15 = alloca ptr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %v15, align 8
  ret ptr %t0
}

define linkonce_odr dso_local ptr @"??BKept@@QEGBAAEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BKept@@QEGBAAEBHXZ" = comdat any

define internal i32 @"?number@@YAHH@Z"(i32 %a0) {
L0:
  %v73 = alloca i32, align 4
  store i32 %a0, ptr %v73, align 4
  %t0 = load i32, ptr %v73, align 4
  ret i32 %t0
}

define internal void @"?add@@YAXH@Z"(i32 %a0) {
L0:
  %v84 = alloca i32, align 4
  store i32 %a0, ptr %v84, align 4
  %t0 = load i32, ptr @"?sum@@3HA", align 4
  %t1 = mul nsw i32 %t0, 31
  %t2 = load i32, ptr %v84, align 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = srem i32 %t3, 1000003
  store i32 %t4, ptr @"?sum@@3HA", align 4
  ret void
}

define internal ptr @"??$moved@UPlace@@@@YA$$QEAUPlace@@AEAU0@@Z"(ptr %a0) {
L0:
  %v15 = alloca ptr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %v15, align 8
  ret ptr %t0
}

define linkonce_odr dso_local ptr @"??BPlace@@QEGBAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sext i32 4 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?pool@@3PAHA", i64 %t1
  ret ptr %t2
}

$"??BPlace@@QEGBAPEAHXZ" = comdat any

define internal i32 @"?place@@YAHPEBX@Z"(ptr %a0) {
L0:
  %v77 = alloca ptr, align 8
  store ptr %a0, ptr %v77, align 8
  %t0 = load ptr, ptr %v77, align 8
  %t1 = call i32 @"?at@@YAHPEBX@Z"(ptr %t0)
  ret i32 %t1
}

define linkonce_odr dso_local i64 @"??BMixed@@QEBA_JXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sext i32 6 to i64
  ret i64 %t0
}

$"??BMixed@@QEBA_JXZ" = comdat any

define internal ptr @"??$moved@UMixed@@@@YA$$QEAUMixed@@AEAU0@@Z"(ptr %a0) {
L0:
  %v15 = alloca ptr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %v15, align 8
  ret ptr %t0
}

define linkonce_odr dso_local ptr @"??BMixed@@QEHAAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sext i32 5 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?pool@@3PAHA", i64 %t1
  ret ptr %t2
}

$"??BMixed@@QEHAAPEBHXZ" = comdat any

define internal i32 @"?at@@YAHPEBX@Z"(ptr %a0) {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  %t1 = ptrtoint ptr %t0 to i64
  %t2 = ptrtoint ptr @"?pool@@3PAHA" to i64
  %t3 = sub i64 %t1, %t2
  %t4 = sdiv exact i64 %t3, 4
  %t5 = trunc i64 %t4 to i32
  ret i32 %t5
}

define internal i32 @"?longer@@YAH_J@Z"(i64 %a0) {
L0:
  %v75 = alloca i64, align 8
  store i64 %a0, ptr %v75, align 8
  %t0 = load i64, ptr %v75, align 8
  %t1 = trunc i64 %t0 to i32
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??BBoth@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 7
}

$"??BBoth@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??BBoth@@QEBAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sext i32 8 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?pool@@3PAHA", i64 %t1
  ret ptr %t2
}

$"??BBoth@@QEBAPEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??BRefs@@QEBAAEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BRefs@@QEBAAEBHXZ" = comdat any

define internal i32 @"?bound@@YAHAEBH@Z"(ptr %a0) {
L0:
  %v79 = alloca ptr, align 8
  store ptr %a0, ptr %v79, align 8
  %t0 = load ptr, ptr %v79, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??BRefs@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 11
}

$"??BRefs@@QEBAHXZ" = comdat any

define internal i32 @"?moving@@YAH$$QEAH@Z"(ptr %a0) {
L0:
  %v81 = alloca ptr, align 8
  store ptr %a0, ptr %v81, align 8
  %t0 = load ptr, ptr %v81, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define linkonce_odr dso_local ptr @"??$?B$$CBH@Pattern@@QEBAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sext i32 13 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?pool@@3PAHA", i64 %t1
  ret ptr %t2
}

$"??$?B$$CBH@Pattern@@QEBAPEBHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$?BH@Pattern@@QEBAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sext i32 13 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?pool@@3PAHA", i64 %t1
  ret ptr %t2
}

$"??$?BH@Pattern@@QEBAPEAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??BTwo@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 14
}

$"??BTwo@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??BAny@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 16
}

$"??BAny@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$?BH@Any@@QEBAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sext i32 17 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?pool@@3PAHA", i64 %t1
  ret ptr %t2
}

$"??$?BH@Any@@QEBAPEAHXZ" = comdat any

define linkonce_odr dso_local i8 @"??BQuals@@QEGAAEXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = trunc i32 18 to i8
  ret i8 %t0
}

$"??BQuals@@QEGAAEXZ" = comdat any

define internal ptr @"??$moved@UQuals@@@@YA$$QEAUQuals@@AEAU0@@Z"(ptr %a0) {
L0:
  %v15 = alloca ptr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %v15, align 8
  ret ptr %t0
}

define linkonce_odr dso_local i32 @"??BQuals@@QEHAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 20
}

$"??BQuals@@QEHAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??BEnums@@QEBA?AW4Scope@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 23
}

$"??BEnums@@QEBA?AW4Scope@@XZ" = comdat any

define linkonce_odr dso_local i32 @"??BEnums@@QEBA?AW4Plain@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 24
}

$"??BEnums@@QEBA?AW4Plain@@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

