target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?take5@@YAHUF5@@@Z"(ptr %a0) {
L0:
  %v87 = alloca ptr, align 8
  store ptr %a0, ptr %v87, align 8
  %t0 = load ptr, ptr %v87, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?take6@@YAHUF6@@@Z"(ptr %a0) {
L0:
  %v89 = alloca ptr, align 8
  store ptr %a0, ptr %v89, align 8
  %t0 = load ptr, ptr %v89, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?take8@@YAHUF8@@@Z"(ptr %a0) {
L0:
  %v91 = alloca ptr, align 8
  store ptr %a0, ptr %v91, align 8
  %t0 = load ptr, ptr %v91, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?take0@@YAHUF0@@@Z"(ptr %a0) {
L0:
  %v93 = alloca ptr, align 8
  store ptr %a0, ptr %v93, align 8
  %t0 = load ptr, ptr %v93, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?takeA@@YAHUFA@@@Z"(i32 %a0) {
L0:
  %v95 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v95, align 4
  %t0 = load i32, ptr %v95, align 4
  ret i32 %t0
}

define dso_local i32 @"?takeV@@YAHUFV@@@Z"(i32 %a0) {
L0:
  %v97 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v97, align 4
  %t0 = load i32, ptr %v97, align 4
  ret i32 %t0
}

define dso_local i32 @"?refV@@YAHAEBUFV@@@Z"(ptr %a0) {
L0:
  %v99 = alloca ptr, align 8
  store ptr %a0, ptr %v99, align 8
  %t0 = load ptr, ptr %v99, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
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
  %m12 = alloca [4 x i8], align 4
  %m13 = alloca [4 x i8], align 4
  %m14 = alloca [4 x i8], align 4
  %m15 = alloca [1 x i8], align 1
  %m16 = alloca [4 x i8], align 4
  %m17 = alloca [1 x i8], align 1
  %m18 = alloca [4 x i8], align 4
  %m19 = alloca [4 x i8], align 4
  %m20 = alloca [4 x i8], align 4
  %m21 = alloca [4 x i8], align 4
  %m22 = alloca [4 x i8], align 4
  %m23 = alloca [4 x i8], align 4
  %m24 = alloca [4 x i8], align 4
  %m25 = alloca [4 x i8], align 4
  %m26 = alloca [4 x i8], align 4
  %m27 = alloca [4 x i8], align 4
  %m28 = alloca [4 x i8], align 4
  %v104 = alloca [4 x i8], align 4
  %v105 = alloca [4 x i8], align 4
  %v106 = alloca [4 x i8], align 4
  %v107 = alloca [1 x i8], align 1
  %v108 = alloca [1 x i8], align 1
  %v109 = alloca [4 x i8], align 4
  %v110 = alloca ptr, align 8
  %v111 = alloca [64 x i8], align 8
  %v112 = alloca i32, align 4
  %v116 = alloca [1 x i8], align 1
  %v117 = alloca [1 x i8], align 1
  %t0 = call ptr @"??0F5@@QEAA@XZ"(ptr %v104)
  %t1 = call ptr @"??0F6@@QEAA@XZ"(ptr %v105)
  %t2 = call ptr @"??0F8@@QEAA@XZ"(ptr %v106)
  %t3 = call ptr @"??0F5@@QEAA@XZ"(ptr %v109)
  store ptr null, ptr %v110, align 8
  store i32 1, ptr %v112, align 4
  %t4 = call ptr @"??0F5@@QEAA@AEBU0@@Z"(ptr %m0, ptr %v104)
  %t5 = call i32 @"?take5@@YAHUF5@@@Z"(ptr %m0)
  %t6 = call i32 (ptr, ...) @"printf"(ptr @.str.0, i32 %t5)
  %t7 = call ptr @"??0F5@@QEAA@AEBU0@@Z"(ptr %m1, ptr %v109)
  %t8 = call i32 @"?take5@@YAHUF5@@@Z"(ptr %m1)
  %t9 = call i32 (ptr, ...) @"printf"(ptr @.str.1, i32 %t8)
  %t10 = call ptr @"??$?0AEAUF5@@@F5@@QEAA@AEAU0@@Z"(ptr %m2, ptr %v104)
  %t11 = load i32, ptr %m2, align 4
  %t12 = call i32 (ptr, ...) @"printf"(ptr @.str.2, i32 %t11)
  %t13 = call ptr @"??0F5@@QEAA@AEBU0@@Z"(ptr %m3, ptr %v104)
  %t14 = load i32, ptr %m3, align 4
  %t15 = call i32 (ptr, ...) @"printf"(ptr @.str.3, i32 %t14)
  %t16 = call ptr @"??$?0AEAUF5@@@F5@@QEAA@AEAU0@@Z"(ptr %m4, ptr %v104)
  %t17 = load i32, ptr %m4, align 4
  %t18 = call i32 (ptr, ...) @"printf"(ptr @.str.4, i32 %t17)
  %t19 = call ptr @"??$?0AEAUF6@@@F6@@QEAA@AEAU0@@Z"(ptr %m5, ptr %v105)
  %t20 = call i32 @"?take6@@YAHUF6@@@Z"(ptr %m5)
  %t21 = call i32 (ptr, ...) @"printf"(ptr @.str.5, i32 %t20)
  %t22 = call ptr @"??0F6@@QEAA@AEBU0@@Z"(ptr %m6, ptr %v105)
  %t23 = load i32, ptr %m6, align 4
  %t24 = call i32 (ptr, ...) @"printf"(ptr @.str.6, i32 %t23)
  %t25 = call ptr @"??0F6@@QEAA@XZ"(ptr %m8)
  %t26 = call ptr @"??0F6@@QEAA@AEBU0@@Z"(ptr %m7, ptr %m8)
  %t27 = load i32, ptr %m7, align 4
  %t28 = call i32 (ptr, ...) @"printf"(ptr @.str.7, i32 %t27)
  %t29 = call ptr @"??$?0AEAUF6@@@F6@@QEAA@AEAU0@@Z"(ptr %m9, ptr %v105)
  %t30 = load i32, ptr %m9, align 4
  %t31 = call i32 (ptr, ...) @"printf"(ptr @.str.8, i32 %t30)
  %t32 = call ptr @"??$?0AEAUF6@@@F6@@QEAA@AEAU0@@Z"(ptr %m10, ptr %v105)
  %t33 = call i32 @"?take6@@YAHUF6@@@Z"(ptr %m10)
  %t34 = call i32 (ptr, ...) @"printf"(ptr @.str.9, i32 %t33)
  %t35 = call ptr @"??0F6@@QEAA@AEBU0@@Z"(ptr %m11, ptr %v105)
  %t36 = load i32, ptr %m11, align 4
  %t37 = call i32 (ptr, ...) @"printf"(ptr @.str.10, i32 %t36)
  %t38 = call ptr @"??BHr@@QEBAAEAUF8@@XZ"(ptr %v108)
  %t39 = call ptr @"??0F8@@QEAA@AEBU0@@Z"(ptr %m12, ptr %t38)
  %t40 = call i32 @"?take8@@YAHUF8@@@Z"(ptr %m12)
  %t41 = call i32 (ptr, ...) @"printf"(ptr @.str.11, i32 %t40)
  %t42 = call ptr @"??BHr@@QEBAAEAUF8@@XZ"(ptr %v117)
  %t43 = call ptr @"??0F8@@QEAA@AEBU0@@Z"(ptr %m13, ptr %t42)
  %t44 = call i32 @"?take8@@YAHUF8@@@Z"(ptr %m13)
  %t45 = call i32 (ptr, ...) @"printf"(ptr @.str.12, i32 %t44)
  %t46 = load i8, ptr %m15, align 1
  %t47 = call ptr @"??$?0UHr@@@F8@@QEAA@UHr@@@Z"(ptr %m14, i8 %t46)
  %t48 = load i32, ptr %m14, align 4
  %t49 = call i32 (ptr, ...) @"printf"(ptr @.str.13, i32 %t48)
  %t50 = load i8, ptr %m17, align 1
  %t51 = call ptr @"??$?0UHr@@@F8@@QEAA@UHr@@@Z"(ptr %m16, i8 %t50)
  %t52 = load i32, ptr %m16, align 4
  %t53 = call i32 (ptr, ...) @"printf"(ptr @.str.14, i32 %t52)
  %t54 = call ptr @"??BH0@@QEBAAEAUF0@@XZ"(ptr %v107)
  %t55 = call ptr @"??0F0@@QEAA@AEBU0@@Z"(ptr %m18, ptr %t54)
  %t56 = call i32 @"?take0@@YAHUF0@@@Z"(ptr %m18)
  %t57 = call i32 (ptr, ...) @"printf"(ptr @.str.15, i32 %t56)
  %t58 = call ptr @"??BH0@@QEBAAEAUF0@@XZ"(ptr %v107)
  %t59 = call ptr @"??0F0@@QEAA@AEBU0@@Z"(ptr %m19, ptr %t58)
  %t60 = load i32, ptr %m19, align 4
  %t61 = call i32 (ptr, ...) @"printf"(ptr @.str.16, i32 %t60)
  %t62 = call ptr @"??BH0@@QEBAAEAUF0@@XZ"(ptr %v107)
  %t63 = call ptr @"??0F0@@QEAA@AEBU0@@Z"(ptr %m20, ptr %t62)
  %t64 = load i32, ptr %m20, align 4
  %t65 = call i32 (ptr, ...) @"printf"(ptr @.str.17, i32 %t64)
  %t66 = call ptr @"??BH0@@QEBAAEAUF0@@XZ"(ptr %v107)
  %t67 = call ptr @"??0F0@@QEAA@AEBU0@@Z"(ptr %m21, ptr %t66)
  %t68 = call i32 @"?take0@@YAHUF0@@@Z"(ptr %m21)
  %t69 = call i32 (ptr, ...) @"printf"(ptr @.str.18, i32 %t68)
  %t70 = call ptr @"??$?0AEAUF5@@@F5@@QEAA@AEAU0@@Z"(ptr %v111, ptr %v104)
  %t71 = load i32, ptr %v111, align 4
  %t72 = call i32 (ptr, ...) @"printf"(ptr @.str.19, i32 %t71)
  %t73 = call ptr @"??0F6@@QEAA@AEBU0@@Z"(ptr %v111, ptr %v105)
  %t74 = load i32, ptr %v111, align 4
  %t75 = call i32 (ptr, ...) @"printf"(ptr @.str.20, i32 %t74)
  %t76 = call ptr @"??$?0AEAUF6@@@F6@@QEAA@AEAU0@@Z"(ptr %v111, ptr %v105)
  %t77 = load i32, ptr %v111, align 4
  %t78 = call i32 (ptr, ...) @"printf"(ptr @.str.21, i32 %t77)
  %t79 = call ptr @"??$?0UTI@?1??run@@YAHXZ@@FA@@QEAA@AEBUTI@?1??run@@YAHXZ@@Z"(ptr %m22, ptr %v116)
  %t80 = load i32, ptr %m22, align 4
  %t81 = call i32 @"?takeA@@YAHUFA@@@Z"(i32 %t80)
  %t82 = call i32 (ptr, ...) @"printf"(ptr @.str.22, i32 %t81)
  %t83 = call ptr @"??$?0UTI@?1??run@@YAHXZ@@FA@@QEAA@AEBUTI@?1??run@@YAHXZ@@Z"(ptr %m23, ptr %v116)
  %t84 = load i32, ptr %m23, align 4
  %t85 = call i32 (ptr, ...) @"printf"(ptr @.str.23, i32 %t84)
  %t86 = load ptr, ptr %v110, align 8
  %t87 = call ptr @"??0FV@@QEAA@PEBX@Z"(ptr %m24, ptr %t86)
  %t88 = load i32, ptr %m24, align 4
  %t89 = call i32 @"?takeV@@YAHUFV@@@Z"(i32 %t88)
  %t90 = call i32 (ptr, ...) @"printf"(ptr @.str.24, i32 %t89)
  %t91 = call ptr @"??$?0PEAX@FV@@QEAA@AEBQEAX@Z"(ptr %m25, ptr %v110)
  %t92 = load i32, ptr %m25, align 4
  %t93 = call i32 (ptr, ...) @"printf"(ptr @.str.25, i32 %t92)
  %t94 = load ptr, ptr %v110, align 8
  %t95 = call ptr @"??0FV@@QEAA@PEBX@Z"(ptr %m26, ptr %t94)
  %t96 = call i32 @"?refV@@YAHAEBUFV@@@Z"(ptr %m26)
  %t97 = call i32 (ptr, ...) @"printf"(ptr @.str.26, i32 %t96)
  %t98 = load ptr, ptr %v110, align 8
  %t99 = call ptr @"??0FV@@QEAA@PEBX@Z"(ptr %m27, ptr %t98)
  %t100 = load i32, ptr %m27, align 4
  %t101 = call i32 (ptr, ...) @"printf"(ptr @.str.27, i32 %t100)
  %t102 = call ptr @"??$?0PEAX@FV@@QEAA@AEBQEAX@Z"(ptr %m28, ptr %v110)
  %t103 = load i32, ptr %m28, align 4
  %t104 = call i32 (ptr, ...) @"printf"(ptr @.str.28, i32 %t103)
  ret i32 0
}

define linkonce_odr dso_local ptr @"??0F5@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0F5@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0F6@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0F6@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0F8@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0F8@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0F5@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 9, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0F5@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEAUF5@@@F5@@QEAA@AEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 4, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0AEAUF5@@@F5@@QEAA@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEAUF6@@@F6@@QEAA@AEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 4, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0AEAUF6@@@F6@@QEAA@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0F6@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 9, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0F6@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??BHr@@QEBAAEAUF8@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load atomic i32, ptr @"?$TSS0@?1???BHr@@QEBAAEAUF8@@XZ@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1???BHr@@QEBAAEAUF8@@XZ@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1???BHr@@QEBAAEAUF8@@XZ@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v48 = getelementptr inbounds i8, ptr @"?f@?1???BHr@@QEBAAEAUF8@@XZ@4U2@A", i64 0
  %t6 = call ptr @"??0F8@@QEAA@XZ"(ptr %v48)
  call void @_Init_thread_footer(ptr @"?$TSS0@?1???BHr@@QEBAAEAUF8@@XZ@4HA")
  br label %L3
L3:
  store i32 1, ptr @"?f@?1???BHr@@QEBAAEAUF8@@XZ@4U2@A", align 4
  ret ptr @"?f@?1???BHr@@QEBAAEAUF8@@XZ@4U2@A"
}

$"??BHr@@QEBAAEAUF8@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0F8@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 9, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0F8@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0UHr@@@F8@@QEAA@UHr@@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v39 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v39, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 4, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0UHr@@@F8@@QEAA@UHr@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??BH0@@QEBAAEAUF0@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load atomic i32, ptr @"?$TSS0@?1???BH0@@QEBAAEAUF0@@XZ@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1???BH0@@QEBAAEAUF0@@XZ@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1???BH0@@QEBAAEAUF0@@XZ@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v65 = getelementptr inbounds i8, ptr @"?f@?1???BH0@@QEBAAEAUF0@@XZ@4U2@A", i64 0
  %t6 = call ptr @"??0F0@@QEAA@XZ"(ptr %v65)
  call void @_Init_thread_footer(ptr @"?$TSS0@?1???BH0@@QEBAAEAUF0@@XZ@4HA")
  br label %L3
L3:
  ret ptr @"?f@?1???BH0@@QEBAAEAUF0@@XZ@4U2@A"
}

$"??BH0@@QEBAAEAUF0@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0F0@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v58 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v58, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v58, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t4, 9
  store i32 %t5, ptr %t1, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0F0@@QEAA@AEBU0@@Z" = comdat any

define internal ptr @"??$?0UTI@?1??run@@YAHXZ@@FA@@QEAA@AEBUTI@?1??run@@YAHXZ@@Z"(ptr %this, ptr %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v69 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v69, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

define linkonce_odr dso_local ptr @"??0FV@@QEAA@PEBX@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v81 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v81, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 5, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0FV@@QEAA@PEBX@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0PEAX@FV@@QEAA@AEBQEAX@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v83 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v83, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 6, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0PEAX@FV@@QEAA@AEBQEAX@Z" = comdat any

define linkonce_odr dso_local ptr @"??0F0@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0F0@@QEAA@XZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@.str.0 = private unnamed_addr constant [14 x i8] c"%d take5(f5)\0A\00", align 1

@.str.1 = private unnamed_addr constant [14 x i8] c"%d take5(c5)\0A\00", align 1

@.str.2 = private unnamed_addr constant [13 x i8] c"%d F5{f5}.n\0A\00", align 1

@.str.3 = private unnamed_addr constant [15 x i8] c"%d F5{{f5}}.n\0A\00", align 1

@.str.4 = private unnamed_addr constant [13 x i8] c"%d F5(f5).n\0A\00", align 1

@.str.5 = private unnamed_addr constant [14 x i8] c"%d take6(f6)\0A\00", align 1

@.str.6 = private unnamed_addr constant [15 x i8] c"%d F6({f6}).n\0A\00", align 1

@.str.7 = private unnamed_addr constant [17 x i8] c"%d F6({F6()}).n\0A\00", align 1

@.str.8 = private unnamed_addr constant [13 x i8] c"%d F6{f6}.n\0A\00", align 1

@.str.9 = private unnamed_addr constant [16 x i8] c"%d take6({f6})\0A\00", align 1

@.str.10 = private unnamed_addr constant [15 x i8] c"%d F6{{f6}}.n\0A\00", align 1

@.str.11 = private unnamed_addr constant [14 x i8] c"%d take8(hr)\0A\00", align 1

@.str.12 = private unnamed_addr constant [15 x i8] c"%d take8(chr)\0A\00", align 1

@.str.13 = private unnamed_addr constant [13 x i8] c"%d F8(hr).n\0A\00", align 1

@.str.14 = private unnamed_addr constant [13 x i8] c"%d F8{hr}.n\0A\00", align 1

@.str.15 = private unnamed_addr constant [14 x i8] c"%d take0(h0)\0A\00", align 1

@.str.16 = private unnamed_addr constant [13 x i8] c"%d F0{h0}.n\0A\00", align 1

@.str.17 = private unnamed_addr constant [13 x i8] c"%d F0(h0).n\0A\00", align 1

@.str.18 = private unnamed_addr constant [16 x i8] c"%d take0({h0})\0A\00", align 1

@.str.19 = private unnamed_addr constant [26 x i8] c"%d (new (mem) F5(f5))->n\0A\00", align 1

@.str.20 = private unnamed_addr constant [28 x i8] c"%d (new (mem) F6({f6}))->n\0A\00", align 1

@.str.21 = private unnamed_addr constant [26 x i8] c"%d (new (mem) F6(f6))->n\0A\00", align 1

@.str.22 = private unnamed_addr constant [14 x i8] c"%d takeA(ti)\0A\00", align 1

@.str.23 = private unnamed_addr constant [13 x i8] c"%d FA(ti).n\0A\00", align 1

@.str.24 = private unnamed_addr constant [14 x i8] c"%d takeV(pv)\0A\00", align 1

@.str.25 = private unnamed_addr constant [13 x i8] c"%d FV(pv).n\0A\00", align 1

@.str.26 = private unnamed_addr constant [13 x i8] c"%d refV(pv)\0A\00", align 1

@.str.27 = private unnamed_addr constant [33 x i8] c"%d static_cast<const FV&>(pv).n\0A\00", align 1

@.str.28 = private unnamed_addr constant [13 x i8] c"%d FV{pv}.n\0A\00", align 1

$"?f@?1???BHr@@QEBAAEAUF8@@XZ@4U2@A" = comdat any

@"?f@?1???BHr@@QEBAAEAUF8@@XZ@4U2@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"?$TSS0@?1???BHr@@QEBAAEAUF8@@XZ@4HA" = comdat any

@"?$TSS0@?1???BHr@@QEBAAEAUF8@@XZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?f@?1???BH0@@QEBAAEAUF0@@XZ@4U2@A" = comdat any

@"?f@?1???BH0@@QEBAAEAUF0@@XZ@4U2@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"?$TSS0@?1???BH0@@QEBAAEAUF0@@XZ@4HA" = comdat any

@"?$TSS0@?1???BH0@@QEBAAEAUF0@@XZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

declare dso_local i32 @"printf"(ptr, ...)

