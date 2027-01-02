target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?log@@3HA" = dso_local global i32 0, align 4

define internal void @"global.init.0"() {
L0:
  %m0 = alloca [4 x i8], align 4
  store i32 1, ptr %m0, align 4
  %t0 = call ptr @"??$?0H@F6@@QEAA@$$QEAH@Z"(ptr @"?f6@Z@@2UF6@@A", ptr %m0)
  ret void
}

@"?f6@Z@@2UF6@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.1"() {
L0:
  %m0 = alloca [4 x i8], align 4
  store i32 1, ptr %m0, align 4
  %t0 = call ptr @"??$?0H@F7@@QEAA@$$QEAH@Z"(ptr @"?f7@Z@@2UF7@@A", ptr %m0)
  ret void
}

@"?f7@Z@@2UF7@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.2"() {
L0:
  %m0 = alloca [4 x i8], align 4
  store i32 1, ptr %m0, align 4
  %t0 = call ptr @"??$?0H@F8@@QEAA@$$QEAH@Z"(ptr @"?f8@Z@@2UF8@@A", ptr %m0)
  ret void
}

@"?f8@Z@@2UF8@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.3"() {
L0:
  %t0 = call ptr @"??0F9@@QEAA@XZ"(ptr @"?f9@Z@@2UF9@@A")
  ret void
}

@"?f9@Z@@2UF9@@A" = dso_local global [4 x i8] zeroinitializer, align 4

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
  %m15 = alloca [4 x i8], align 4
  %m16 = alloca [4 x i8], align 4
  %m17 = alloca [4 x i8], align 4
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
  %m29 = alloca [4 x i8], align 4
  %m30 = alloca [4 x i8], align 4
  %m31 = alloca [4 x i8], align 4
  %m32 = alloca [4 x i8], align 4
  call void @"??$dep@UZ@@UF6@@UF7@@UF8@@UF9@@@@YAXXZ"()
  %t0 = call i32 (ptr, ...) @"printf"(ptr @.str.0)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 @"?f6@Z@@2UF6@@A", i64 4, i1 false)
  %t1 = load i32, ptr @"?log@@3HA", align 4
  %t2 = call i32 (ptr, ...) @"printf"(ptr @.str.1, i32 %t1)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 @"?f6@Z@@2UF6@@A", i64 4, i1 false)
  %t3 = load i32, ptr @"?log@@3HA", align 4
  %t4 = call i32 (ptr, ...) @"printf"(ptr @.str.2, i32 %t3)
  store i32 0, ptr @"?log@@3HA", align 4
  %t5 = call ptr @"??$?0AEAUF6@@@F6@@QEAA@AEAU0@@Z"(ptr %m2, ptr @"?f6@Z@@2UF6@@A")
  %t6 = load i32, ptr %m2, align 4
  call void @"??$take@UF6@@@@YAXUF6@@@Z"(i32 %t6)
  %t7 = load i32, ptr @"?log@@3HA", align 4
  %t8 = call i32 (ptr, ...) @"printf"(ptr @.str.3, i32 %t7)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m3, ptr align 4 @"?f6@Z@@2UF6@@A", i64 4, i1 false)
  %t9 = load i32, ptr %m3, align 4
  call void @"??$take@UF6@@@@YAXUF6@@@Z"(i32 %t9)
  %t10 = load i32, ptr @"?log@@3HA", align 4
  %t11 = call i32 (ptr, ...) @"printf"(ptr @.str.4, i32 %t10)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @"??$tref@UF6@@@@YAXAEBUF6@@@Z"(ptr @"?f6@Z@@2UF6@@A")
  %t12 = load i32, ptr @"?log@@3HA", align 4
  %t13 = call i32 (ptr, ...) @"printf"(ptr @.str.5, i32 %t12)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m4, ptr align 4 @"?f6@Z@@2UF6@@A", i64 4, i1 false)
  call void @"??$tref@UF6@@@@YAXAEBUF6@@@Z"(ptr %m4)
  %t14 = load i32, ptr @"?log@@3HA", align 4
  %t15 = call i32 (ptr, ...) @"printf"(ptr @.str.6, i32 %t14)
  store i32 0, ptr @"?log@@3HA", align 4
  %t16 = call ptr @"??$?0AEAUF6@@@F6@@QEAA@AEAU0@@Z"(ptr %m5, ptr @"?f6@Z@@2UF6@@A")
  %t17 = load i32, ptr @"?log@@3HA", align 4
  %t18 = call i32 (ptr, ...) @"printf"(ptr @.str.7, i32 %t17)
  store i32 0, ptr @"?log@@3HA", align 4
  %t19 = call ptr @"??$?0AEAUF6@@@F6@@QEAA@AEAU0@@Z"(ptr %m6, ptr @"?f6@Z@@2UF6@@A")
  %t20 = load i32, ptr @"?log@@3HA", align 4
  %t21 = call i32 (ptr, ...) @"printf"(ptr @.str.8, i32 %t20)
  store i32 0, ptr @"?log@@3HA", align 4
  %t22 = call ptr @"??$?0AEAUF6@@@F6@@QEAA@AEAU0@@Z"(ptr %m7, ptr @"?f6@Z@@2UF6@@A")
  %t23 = load i32, ptr %m7, align 4
  call void @"??$take@UF6@@@@YAXUF6@@@Z"(i32 %t23)
  %t24 = load i32, ptr @"?log@@3HA", align 4
  %t25 = call i32 (ptr, ...) @"printf"(ptr @.str.9, i32 %t24)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m8, ptr align 4 @"?f6@Z@@2UF6@@A", i64 4, i1 false)
  %t26 = load i32, ptr @"?log@@3HA", align 4
  %t27 = call i32 (ptr, ...) @"printf"(ptr @.str.10, i32 %t26)
  store i32 0, ptr @"?log@@3HA", align 4
  %t28 = call ptr @"??0F7@@QEAA@AEBU0@@Z"(ptr %m9, ptr @"?f7@Z@@2UF7@@A")
  %t29 = load i32, ptr @"?log@@3HA", align 4
  %t30 = call i32 (ptr, ...) @"printf"(ptr @.str.11, i32 %t29)
  store i32 0, ptr @"?log@@3HA", align 4
  %t31 = call ptr @"??0F7@@QEAA@AEBU0@@Z"(ptr %m10, ptr @"?f7@Z@@2UF7@@A")
  %t32 = load i32, ptr @"?log@@3HA", align 4
  %t33 = call i32 (ptr, ...) @"printf"(ptr @.str.12, i32 %t32)
  store i32 0, ptr @"?log@@3HA", align 4
  %t34 = call ptr @"??$?0AEAUF7@@@F7@@QEAA@AEAU0@@Z"(ptr %m11, ptr @"?f7@Z@@2UF7@@A")
  call void @"??$take@UF7@@@@YAXUF7@@@Z"(ptr %m11)
  %t35 = load i32, ptr @"?log@@3HA", align 4
  %t36 = call i32 (ptr, ...) @"printf"(ptr @.str.13, i32 %t35)
  store i32 0, ptr @"?log@@3HA", align 4
  %t37 = call ptr @"??0F7@@QEAA@AEBU0@@Z"(ptr %m12, ptr @"?f7@Z@@2UF7@@A")
  call void @"??$take@UF7@@@@YAXUF7@@@Z"(ptr %m12)
  %t38 = load i32, ptr @"?log@@3HA", align 4
  %t39 = call i32 (ptr, ...) @"printf"(ptr @.str.14, i32 %t38)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @"??$tref@UF7@@@@YAXAEBUF7@@@Z"(ptr @"?f7@Z@@2UF7@@A")
  %t40 = load i32, ptr @"?log@@3HA", align 4
  %t41 = call i32 (ptr, ...) @"printf"(ptr @.str.15, i32 %t40)
  store i32 0, ptr @"?log@@3HA", align 4
  %t42 = call ptr @"??0F7@@QEAA@AEBU0@@Z"(ptr %m13, ptr @"?f7@Z@@2UF7@@A")
  call void @"??$tref@UF7@@@@YAXAEBUF7@@@Z"(ptr %m13)
  %t43 = load i32, ptr @"?log@@3HA", align 4
  %t44 = call i32 (ptr, ...) @"printf"(ptr @.str.16, i32 %t43)
  store i32 0, ptr @"?log@@3HA", align 4
  %t45 = call ptr @"??$?0AEAUF7@@@F7@@QEAA@AEAU0@@Z"(ptr %m14, ptr @"?f7@Z@@2UF7@@A")
  %t46 = load i32, ptr @"?log@@3HA", align 4
  %t47 = call i32 (ptr, ...) @"printf"(ptr @.str.17, i32 %t46)
  store i32 0, ptr @"?log@@3HA", align 4
  %t48 = call ptr @"??$?0AEAUF7@@@F7@@QEAA@AEAU0@@Z"(ptr %m15, ptr @"?f7@Z@@2UF7@@A")
  %t49 = load i32, ptr @"?log@@3HA", align 4
  %t50 = call i32 (ptr, ...) @"printf"(ptr @.str.18, i32 %t49)
  store i32 0, ptr @"?log@@3HA", align 4
  %t51 = call ptr @"??$?0AEAUF7@@@F7@@QEAA@AEAU0@@Z"(ptr %m16, ptr @"?f7@Z@@2UF7@@A")
  call void @"??$take@UF7@@@@YAXUF7@@@Z"(ptr %m16)
  %t52 = load i32, ptr @"?log@@3HA", align 4
  %t53 = call i32 (ptr, ...) @"printf"(ptr @.str.19, i32 %t52)
  store i32 0, ptr @"?log@@3HA", align 4
  %t54 = call ptr @"??0F7@@QEAA@AEBU0@@Z"(ptr %m17, ptr @"?f7@Z@@2UF7@@A")
  %t55 = load i32, ptr @"?log@@3HA", align 4
  %t56 = call i32 (ptr, ...) @"printf"(ptr @.str.20, i32 %t55)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m18, ptr align 4 @"?f8@Z@@2UF8@@A", i64 4, i1 false)
  %t57 = load i32, ptr @"?log@@3HA", align 4
  %t58 = call i32 (ptr, ...) @"printf"(ptr @.str.21, i32 %t57)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m19, ptr align 4 @"?f8@Z@@2UF8@@A", i64 4, i1 false)
  %t59 = load i32, ptr @"?log@@3HA", align 4
  %t60 = call i32 (ptr, ...) @"printf"(ptr @.str.22, i32 %t59)
  store i32 0, ptr @"?log@@3HA", align 4
  %t61 = call ptr @"??$?0AEAUF8@@@F8@@QEAA@AEAU0@@Z"(ptr %m20, ptr @"?f8@Z@@2UF8@@A")
  %t62 = load i32, ptr @"?log@@3HA", align 4
  %t63 = call i32 (ptr, ...) @"printf"(ptr @.str.23, i32 %t62)
  store i32 0, ptr @"?log@@3HA", align 4
  %t64 = call ptr @"??$?0AEAUF8@@@F8@@QEAA@AEAU0@@Z"(ptr %m21, ptr @"?f8@Z@@2UF8@@A")
  %t65 = load i32, ptr @"?log@@3HA", align 4
  %t66 = call i32 (ptr, ...) @"printf"(ptr @.str.24, i32 %t65)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m22, ptr align 4 @"?f8@Z@@2UF8@@A", i64 4, i1 false)
  %t67 = load i32, ptr %m22, align 4
  call void @"??$take@UF8@@@@YAXUF8@@@Z"(i32 %t67)
  %t68 = load i32, ptr @"?log@@3HA", align 4
  %t69 = call i32 (ptr, ...) @"printf"(ptr @.str.25, i32 %t68)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m23, ptr align 4 @"?f8@Z@@2UF8@@A", i64 4, i1 false)
  %t70 = load i32, ptr @"?log@@3HA", align 4
  %t71 = call i32 (ptr, ...) @"printf"(ptr @.str.26, i32 %t70)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m24, ptr align 4 @"?f9@Z@@2UF9@@A", i64 4, i1 false)
  %t72 = load i32, ptr @"?log@@3HA", align 4
  %t73 = call i32 (ptr, ...) @"printf"(ptr @.str.27, i32 %t72)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m25, ptr align 4 @"?f9@Z@@2UF9@@A", i64 4, i1 false)
  %t74 = load i32, ptr @"?log@@3HA", align 4
  %t75 = call i32 (ptr, ...) @"printf"(ptr @.str.28, i32 %t74)
  store i32 0, ptr @"?log@@3HA", align 4
  %t76 = call ptr @"??$?0UF9@@@F9@@QEAA@AEAU0@@Z"(ptr %m26, ptr @"?f9@Z@@2UF9@@A")
  %t77 = load i32, ptr %m26, align 4
  call void @"??$take@UF9@@@@YAXUF9@@@Z"(i32 %t77)
  %t78 = load i32, ptr @"?log@@3HA", align 4
  %t79 = call i32 (ptr, ...) @"printf"(ptr @.str.29, i32 %t78)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m27, ptr align 4 @"?f9@Z@@2UF9@@A", i64 4, i1 false)
  %t80 = load i32, ptr %m27, align 4
  call void @"??$take@UF9@@@@YAXUF9@@@Z"(i32 %t80)
  %t81 = load i32, ptr @"?log@@3HA", align 4
  %t82 = call i32 (ptr, ...) @"printf"(ptr @.str.30, i32 %t81)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @"??$tref@UF9@@@@YAXAEBUF9@@@Z"(ptr @"?f9@Z@@2UF9@@A")
  %t83 = load i32, ptr @"?log@@3HA", align 4
  %t84 = call i32 (ptr, ...) @"printf"(ptr @.str.31, i32 %t83)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m28, ptr align 4 @"?f9@Z@@2UF9@@A", i64 4, i1 false)
  call void @"??$tref@UF9@@@@YAXAEBUF9@@@Z"(ptr %m28)
  %t85 = load i32, ptr @"?log@@3HA", align 4
  %t86 = call i32 (ptr, ...) @"printf"(ptr @.str.32, i32 %t85)
  store i32 0, ptr @"?log@@3HA", align 4
  %t87 = call ptr @"??$?0UF9@@@F9@@QEAA@AEAU0@@Z"(ptr %m29, ptr @"?f9@Z@@2UF9@@A")
  %t88 = load i32, ptr @"?log@@3HA", align 4
  %t89 = call i32 (ptr, ...) @"printf"(ptr @.str.33, i32 %t88)
  store i32 0, ptr @"?log@@3HA", align 4
  %t90 = call ptr @"??$?0UF9@@@F9@@QEAA@AEAU0@@Z"(ptr %m30, ptr @"?f9@Z@@2UF9@@A")
  %t91 = load i32, ptr @"?log@@3HA", align 4
  %t92 = call i32 (ptr, ...) @"printf"(ptr @.str.34, i32 %t91)
  store i32 0, ptr @"?log@@3HA", align 4
  %t93 = call ptr @"??$?0UF9@@@F9@@QEAA@AEAU0@@Z"(ptr %m31, ptr @"?f9@Z@@2UF9@@A")
  %t94 = load i32, ptr %m31, align 4
  call void @"??$take@UF9@@@@YAXUF9@@@Z"(i32 %t94)
  %t95 = load i32, ptr @"?log@@3HA", align 4
  %t96 = call i32 (ptr, ...) @"printf"(ptr @.str.35, i32 %t95)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m32, ptr align 4 @"?f9@Z@@2UF9@@A", i64 4, i1 false)
  %t97 = load i32, ptr @"?log@@3HA", align 4
  %t98 = call i32 (ptr, ...) @"printf"(ptr @.str.36, i32 %t97)
  ret i32 0
}

define linkonce_odr dso_local ptr @"??$?0H@F6@@QEAA@$$QEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 4, ptr %t1, align 4
  %t2 = load i32, ptr @"?log@@3HA", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 4
  store i32 %t4, ptr @"?log@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??$?0H@F6@@QEAA@$$QEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0H@F7@@QEAA@$$QEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 4, ptr %t1, align 4
  %t2 = load i32, ptr @"?log@@3HA", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 4
  store i32 %t4, ptr @"?log@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??$?0H@F7@@QEAA@$$QEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0H@F8@@QEAA@$$QEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 4, ptr %t1, align 4
  %t2 = load i32, ptr @"?log@@3HA", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 4
  store i32 %t4, ptr @"?log@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??$?0H@F8@@QEAA@$$QEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0F9@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0F9@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??$dep@UZ@@UF6@@UF7@@UF8@@UF9@@@@YAXXZ"() comdat {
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
  %m15 = alloca [4 x i8], align 4
  %m16 = alloca [4 x i8], align 4
  %m17 = alloca [4 x i8], align 4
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
  %m29 = alloca [4 x i8], align 4
  %m30 = alloca [4 x i8], align 4
  %m31 = alloca [4 x i8], align 4
  %m32 = alloca [4 x i8], align 4
  %m33 = alloca [4 x i8], align 4
  %m34 = alloca [4 x i8], align 4
  store i32 0, ptr @"?log@@3HA", align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 @"?f6@Z@@2UF6@@A", i64 4, i1 false)
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = call i32 (ptr, ...) @"printf"(ptr @.str.1, i32 %t0)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 @"?f6@Z@@2UF6@@A", i64 4, i1 false)
  %t2 = load i32, ptr @"?log@@3HA", align 4
  %t3 = call i32 (ptr, ...) @"printf"(ptr @.str.2, i32 %t2)
  store i32 0, ptr @"?log@@3HA", align 4
  %t4 = call ptr @"??$?0AEAUF6@@@F6@@QEAA@AEAU0@@Z"(ptr %m2, ptr @"?f6@Z@@2UF6@@A")
  %t5 = load i32, ptr %m2, align 4
  call void @"??$take@UF6@@@@YAXUF6@@@Z"(i32 %t5)
  %t6 = load i32, ptr @"?log@@3HA", align 4
  %t7 = call i32 (ptr, ...) @"printf"(ptr @.str.3, i32 %t6)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m3, ptr align 4 @"?f6@Z@@2UF6@@A", i64 4, i1 false)
  %t8 = load i32, ptr %m3, align 4
  call void @"??$take@UF6@@@@YAXUF6@@@Z"(i32 %t8)
  %t9 = load i32, ptr @"?log@@3HA", align 4
  %t10 = call i32 (ptr, ...) @"printf"(ptr @.str.4, i32 %t9)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @"??$tref@UF6@@@@YAXAEBUF6@@@Z"(ptr @"?f6@Z@@2UF6@@A")
  %t11 = load i32, ptr @"?log@@3HA", align 4
  %t12 = call i32 (ptr, ...) @"printf"(ptr @.str.5, i32 %t11)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m4, ptr align 4 @"?f6@Z@@2UF6@@A", i64 4, i1 false)
  call void @"??$tref@UF6@@@@YAXAEBUF6@@@Z"(ptr %m4)
  %t13 = load i32, ptr @"?log@@3HA", align 4
  %t14 = call i32 (ptr, ...) @"printf"(ptr @.str.6, i32 %t13)
  store i32 0, ptr @"?log@@3HA", align 4
  %t15 = call ptr @"??$?0AEAUF6@@@F6@@QEAA@AEAU0@@Z"(ptr %m5, ptr @"?f6@Z@@2UF6@@A")
  %t16 = load i32, ptr @"?log@@3HA", align 4
  %t17 = call i32 (ptr, ...) @"printf"(ptr @.str.7, i32 %t16)
  store i32 0, ptr @"?log@@3HA", align 4
  %t18 = call ptr @"??$?0AEAUF6@@@F6@@QEAA@AEAU0@@Z"(ptr %m6, ptr @"?f6@Z@@2UF6@@A")
  %t19 = load i32, ptr @"?log@@3HA", align 4
  %t20 = call i32 (ptr, ...) @"printf"(ptr @.str.8, i32 %t19)
  store i32 0, ptr @"?log@@3HA", align 4
  %t21 = call ptr @"??$?0AEAUF6@@@F6@@QEAA@AEAU0@@Z"(ptr %m7, ptr @"?f6@Z@@2UF6@@A")
  %t22 = load i32, ptr %m7, align 4
  call void @"??$take@UF6@@@@YAXUF6@@@Z"(i32 %t22)
  %t23 = load i32, ptr @"?log@@3HA", align 4
  %t24 = call i32 (ptr, ...) @"printf"(ptr @.str.9, i32 %t23)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m8, ptr align 4 @"?f6@Z@@2UF6@@A", i64 4, i1 false)
  %t25 = load i32, ptr @"?log@@3HA", align 4
  %t26 = call i32 (ptr, ...) @"printf"(ptr @.str.10, i32 %t25)
  store i32 0, ptr @"?log@@3HA", align 4
  %t27 = call ptr @"??0F7@@QEAA@AEBU0@@Z"(ptr %m9, ptr @"?f7@Z@@2UF7@@A")
  %t28 = load i32, ptr @"?log@@3HA", align 4
  %t29 = call i32 (ptr, ...) @"printf"(ptr @.str.11, i32 %t28)
  store i32 0, ptr @"?log@@3HA", align 4
  %t30 = call ptr @"??0F7@@QEAA@AEBU0@@Z"(ptr %m10, ptr @"?f7@Z@@2UF7@@A")
  %t31 = load i32, ptr @"?log@@3HA", align 4
  %t32 = call i32 (ptr, ...) @"printf"(ptr @.str.12, i32 %t31)
  store i32 0, ptr @"?log@@3HA", align 4
  %t33 = call ptr @"??$?0AEAUF7@@@F7@@QEAA@AEAU0@@Z"(ptr %m11, ptr @"?f7@Z@@2UF7@@A")
  call void @"??$take@UF7@@@@YAXUF7@@@Z"(ptr %m11)
  %t34 = load i32, ptr @"?log@@3HA", align 4
  %t35 = call i32 (ptr, ...) @"printf"(ptr @.str.13, i32 %t34)
  store i32 0, ptr @"?log@@3HA", align 4
  %t36 = call ptr @"??0F7@@QEAA@AEBU0@@Z"(ptr %m12, ptr @"?f7@Z@@2UF7@@A")
  call void @"??$take@UF7@@@@YAXUF7@@@Z"(ptr %m12)
  %t37 = load i32, ptr @"?log@@3HA", align 4
  %t38 = call i32 (ptr, ...) @"printf"(ptr @.str.14, i32 %t37)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @"??$tref@UF7@@@@YAXAEBUF7@@@Z"(ptr @"?f7@Z@@2UF7@@A")
  %t39 = load i32, ptr @"?log@@3HA", align 4
  %t40 = call i32 (ptr, ...) @"printf"(ptr @.str.15, i32 %t39)
  store i32 0, ptr @"?log@@3HA", align 4
  %t41 = call ptr @"??0F7@@QEAA@AEBU0@@Z"(ptr %m13, ptr @"?f7@Z@@2UF7@@A")
  call void @"??$tref@UF7@@@@YAXAEBUF7@@@Z"(ptr %m13)
  %t42 = load i32, ptr @"?log@@3HA", align 4
  %t43 = call i32 (ptr, ...) @"printf"(ptr @.str.16, i32 %t42)
  store i32 0, ptr @"?log@@3HA", align 4
  %t44 = call ptr @"??$?0AEAUF7@@@F7@@QEAA@AEAU0@@Z"(ptr %m14, ptr @"?f7@Z@@2UF7@@A")
  %t45 = load i32, ptr @"?log@@3HA", align 4
  %t46 = call i32 (ptr, ...) @"printf"(ptr @.str.17, i32 %t45)
  store i32 0, ptr @"?log@@3HA", align 4
  %t47 = call ptr @"??$?0AEAUF7@@@F7@@QEAA@AEAU0@@Z"(ptr %m15, ptr @"?f7@Z@@2UF7@@A")
  %t48 = load i32, ptr @"?log@@3HA", align 4
  %t49 = call i32 (ptr, ...) @"printf"(ptr @.str.18, i32 %t48)
  store i32 0, ptr @"?log@@3HA", align 4
  %t50 = call ptr @"??$?0AEAUF7@@@F7@@QEAA@AEAU0@@Z"(ptr %m16, ptr @"?f7@Z@@2UF7@@A")
  call void @"??$take@UF7@@@@YAXUF7@@@Z"(ptr %m16)
  %t51 = load i32, ptr @"?log@@3HA", align 4
  %t52 = call i32 (ptr, ...) @"printf"(ptr @.str.19, i32 %t51)
  store i32 0, ptr @"?log@@3HA", align 4
  %t53 = call ptr @"??0F7@@QEAA@AEBU0@@Z"(ptr %m17, ptr @"?f7@Z@@2UF7@@A")
  %t54 = load i32, ptr @"?log@@3HA", align 4
  %t55 = call i32 (ptr, ...) @"printf"(ptr @.str.20, i32 %t54)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m18, ptr align 4 @"?f8@Z@@2UF8@@A", i64 4, i1 false)
  %t56 = load i32, ptr @"?log@@3HA", align 4
  %t57 = call i32 (ptr, ...) @"printf"(ptr @.str.21, i32 %t56)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m19, ptr align 4 @"?f8@Z@@2UF8@@A", i64 4, i1 false)
  %t58 = load i32, ptr @"?log@@3HA", align 4
  %t59 = call i32 (ptr, ...) @"printf"(ptr @.str.22, i32 %t58)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m20, ptr align 4 @"?f8@Z@@2UF8@@A", i64 4, i1 false)
  %t60 = load i32, ptr %m20, align 4
  call void @"??$take@UF8@@@@YAXUF8@@@Z"(i32 %t60)
  %t61 = load i32, ptr @"?log@@3HA", align 4
  %t62 = call i32 (ptr, ...) @"printf"(ptr @.str.37, i32 %t61)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m21, ptr align 4 @"?f8@Z@@2UF8@@A", i64 4, i1 false)
  call void @"??$tref@UF8@@@@YAXAEBUF8@@@Z"(ptr %m21)
  %t63 = load i32, ptr @"?log@@3HA", align 4
  %t64 = call i32 (ptr, ...) @"printf"(ptr @.str.38, i32 %t63)
  store i32 0, ptr @"?log@@3HA", align 4
  %t65 = call ptr @"??$?0AEAUF8@@@F8@@QEAA@AEAU0@@Z"(ptr %m22, ptr @"?f8@Z@@2UF8@@A")
  %t66 = load i32, ptr @"?log@@3HA", align 4
  %t67 = call i32 (ptr, ...) @"printf"(ptr @.str.23, i32 %t66)
  store i32 0, ptr @"?log@@3HA", align 4
  %t68 = call ptr @"??$?0AEAUF8@@@F8@@QEAA@AEAU0@@Z"(ptr %m23, ptr @"?f8@Z@@2UF8@@A")
  %t69 = load i32, ptr @"?log@@3HA", align 4
  %t70 = call i32 (ptr, ...) @"printf"(ptr @.str.24, i32 %t69)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m24, ptr align 4 @"?f8@Z@@2UF8@@A", i64 4, i1 false)
  %t71 = load i32, ptr %m24, align 4
  call void @"??$take@UF8@@@@YAXUF8@@@Z"(i32 %t71)
  %t72 = load i32, ptr @"?log@@3HA", align 4
  %t73 = call i32 (ptr, ...) @"printf"(ptr @.str.25, i32 %t72)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m25, ptr align 4 @"?f8@Z@@2UF8@@A", i64 4, i1 false)
  %t74 = load i32, ptr @"?log@@3HA", align 4
  %t75 = call i32 (ptr, ...) @"printf"(ptr @.str.26, i32 %t74)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m26, ptr align 4 @"?f9@Z@@2UF9@@A", i64 4, i1 false)
  %t76 = load i32, ptr @"?log@@3HA", align 4
  %t77 = call i32 (ptr, ...) @"printf"(ptr @.str.27, i32 %t76)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m27, ptr align 4 @"?f9@Z@@2UF9@@A", i64 4, i1 false)
  %t78 = load i32, ptr @"?log@@3HA", align 4
  %t79 = call i32 (ptr, ...) @"printf"(ptr @.str.28, i32 %t78)
  store i32 0, ptr @"?log@@3HA", align 4
  %t80 = call ptr @"??$?0UF9@@@F9@@QEAA@AEAU0@@Z"(ptr %m28, ptr @"?f9@Z@@2UF9@@A")
  %t81 = load i32, ptr %m28, align 4
  call void @"??$take@UF9@@@@YAXUF9@@@Z"(i32 %t81)
  %t82 = load i32, ptr @"?log@@3HA", align 4
  %t83 = call i32 (ptr, ...) @"printf"(ptr @.str.29, i32 %t82)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m29, ptr align 4 @"?f9@Z@@2UF9@@A", i64 4, i1 false)
  %t84 = load i32, ptr %m29, align 4
  call void @"??$take@UF9@@@@YAXUF9@@@Z"(i32 %t84)
  %t85 = load i32, ptr @"?log@@3HA", align 4
  %t86 = call i32 (ptr, ...) @"printf"(ptr @.str.30, i32 %t85)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @"??$tref@UF9@@@@YAXAEBUF9@@@Z"(ptr @"?f9@Z@@2UF9@@A")
  %t87 = load i32, ptr @"?log@@3HA", align 4
  %t88 = call i32 (ptr, ...) @"printf"(ptr @.str.31, i32 %t87)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m30, ptr align 4 @"?f9@Z@@2UF9@@A", i64 4, i1 false)
  call void @"??$tref@UF9@@@@YAXAEBUF9@@@Z"(ptr %m30)
  %t89 = load i32, ptr @"?log@@3HA", align 4
  %t90 = call i32 (ptr, ...) @"printf"(ptr @.str.32, i32 %t89)
  store i32 0, ptr @"?log@@3HA", align 4
  %t91 = call ptr @"??$?0UF9@@@F9@@QEAA@AEAU0@@Z"(ptr %m31, ptr @"?f9@Z@@2UF9@@A")
  %t92 = load i32, ptr @"?log@@3HA", align 4
  %t93 = call i32 (ptr, ...) @"printf"(ptr @.str.33, i32 %t92)
  store i32 0, ptr @"?log@@3HA", align 4
  %t94 = call ptr @"??$?0UF9@@@F9@@QEAA@AEAU0@@Z"(ptr %m32, ptr @"?f9@Z@@2UF9@@A")
  %t95 = load i32, ptr @"?log@@3HA", align 4
  %t96 = call i32 (ptr, ...) @"printf"(ptr @.str.34, i32 %t95)
  store i32 0, ptr @"?log@@3HA", align 4
  %t97 = call ptr @"??$?0UF9@@@F9@@QEAA@AEAU0@@Z"(ptr %m33, ptr @"?f9@Z@@2UF9@@A")
  %t98 = load i32, ptr %m33, align 4
  call void @"??$take@UF9@@@@YAXUF9@@@Z"(i32 %t98)
  %t99 = load i32, ptr @"?log@@3HA", align 4
  %t100 = call i32 (ptr, ...) @"printf"(ptr @.str.35, i32 %t99)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m34, ptr align 4 @"?f9@Z@@2UF9@@A", i64 4, i1 false)
  %t101 = load i32, ptr @"?log@@3HA", align 4
  %t102 = call i32 (ptr, ...) @"printf"(ptr @.str.36, i32 %t101)
  ret void
}

$"??$dep@UZ@@UF6@@UF7@@UF8@@UF9@@@@YAXXZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEAUF6@@@F6@@QEAA@AEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 4, ptr %t1, align 4
  %t2 = load i32, ptr @"?log@@3HA", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 4
  store i32 %t4, ptr @"?log@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??$?0AEAUF6@@@F6@@QEAA@AEAU0@@Z" = comdat any

define linkonce_odr dso_local void @"??$take@UF6@@@@YAXUF6@@@Z"(i32 %a0) comdat {
L0:
  %v58 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v58, align 4
  ret void
}

$"??$take@UF6@@@@YAXUF6@@@Z" = comdat any

define linkonce_odr dso_local void @"??$tref@UF6@@@@YAXAEBUF6@@@Z"(ptr %a0) comdat {
L0:
  %v62 = alloca ptr, align 8
  store ptr %a0, ptr %v62, align 8
  ret void
}

$"??$tref@UF6@@@@YAXAEBUF6@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0F7@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v28, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr @"?log@@3HA", align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t5, 5
  store i32 %t6, ptr @"?log@@3HA", align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0F7@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEAUF7@@@F7@@QEAA@AEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 4, ptr %t1, align 4
  %t2 = load i32, ptr @"?log@@3HA", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 4
  store i32 %t4, ptr @"?log@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??$?0AEAUF7@@@F7@@QEAA@AEAU0@@Z" = comdat any

define linkonce_odr dso_local void @"??$take@UF7@@@@YAXUF7@@@Z"(ptr %a0) comdat {
L0:
  %v58 = alloca ptr, align 8
  store ptr %a0, ptr %v58, align 8
  ret void
}

$"??$take@UF7@@@@YAXUF7@@@Z" = comdat any

define linkonce_odr dso_local void @"??$tref@UF7@@@@YAXAEBUF7@@@Z"(ptr %a0) comdat {
L0:
  %v62 = alloca ptr, align 8
  store ptr %a0, ptr %v62, align 8
  ret void
}

$"??$tref@UF7@@@@YAXAEBUF7@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEAUF8@@@F8@@QEAA@AEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 4, ptr %t1, align 4
  %t2 = load i32, ptr @"?log@@3HA", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 4
  store i32 %t4, ptr @"?log@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??$?0AEAUF8@@@F8@@QEAA@AEAU0@@Z" = comdat any

define linkonce_odr dso_local void @"??$take@UF8@@@@YAXUF8@@@Z"(i32 %a0) comdat {
L0:
  %v58 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v58, align 4
  ret void
}

$"??$take@UF8@@@@YAXUF8@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0UF9@@@F9@@QEAA@AEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v41, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 4, ptr %t1, align 4
  %t2 = load i32, ptr @"?log@@3HA", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 4
  store i32 %t4, ptr @"?log@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??$?0UF9@@@F9@@QEAA@AEAU0@@Z" = comdat any

define linkonce_odr dso_local void @"??$take@UF9@@@@YAXUF9@@@Z"(i32 %a0) comdat {
L0:
  %v58 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v58, align 4
  ret void
}

$"??$take@UF9@@@@YAXUF9@@@Z" = comdat any

define linkonce_odr dso_local void @"??$tref@UF9@@@@YAXAEBUF9@@@Z"(ptr %a0) comdat {
L0:
  %v62 = alloca ptr, align 8
  store ptr %a0, ptr %v62, align 8
  ret void
}

$"??$tref@UF9@@@@YAXAEBUF9@@@Z" = comdat any

define linkonce_odr dso_local void @"??$tref@UF8@@@@YAXAEBUF8@@@Z"(ptr %a0) comdat {
L0:
  %v62 = alloca ptr, align 8
  store ptr %a0, ptr %v62, align 8
  ret void
}

$"??$tref@UF8@@@@YAXAEBUF8@@@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  call void @"global.init.3"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@.str.0 = private unnamed_addr constant [4 x i8] c"--\0A\00", align 1

@.str.1 = private unnamed_addr constant [22 x i8] c"%d (void)F6({Z::f6})\0A\00", align 1

@.str.2 = private unnamed_addr constant [22 x i8] c"%d (void)F6{{Z::f6}}\0A\00", align 1

@.str.3 = private unnamed_addr constant [22 x i8] c"%d take<F6>({Z::f6})\0A\00", align 1

@.str.4 = private unnamed_addr constant [24 x i8] c"%d take<F6>({{Z::f6}})\0A\00", align 1

@.str.5 = private unnamed_addr constant [22 x i8] c"%d tref<F6>({Z::f6})\0A\00", align 1

@.str.6 = private unnamed_addr constant [24 x i8] c"%d tref<F6>({{Z::f6}})\0A\00", align 1

@.str.7 = private unnamed_addr constant [20 x i8] c"%d (void)F6(Z::f6)\0A\00", align 1

@.str.8 = private unnamed_addr constant [20 x i8] c"%d (void)F6{Z::f6}\0A\00", align 1

@.str.9 = private unnamed_addr constant [20 x i8] c"%d take<F6>(Z::f6)\0A\00", align 1

@.str.10 = private unnamed_addr constant [24 x i8] c"%d (void)F6({{Z::f6}})\0A\00", align 1

@.str.11 = private unnamed_addr constant [22 x i8] c"%d (void)F7({Z::f7})\0A\00", align 1

@.str.12 = private unnamed_addr constant [22 x i8] c"%d (void)F7{{Z::f7}}\0A\00", align 1

@.str.13 = private unnamed_addr constant [22 x i8] c"%d take<F7>({Z::f7})\0A\00", align 1

@.str.14 = private unnamed_addr constant [24 x i8] c"%d take<F7>({{Z::f7}})\0A\00", align 1

@.str.15 = private unnamed_addr constant [22 x i8] c"%d tref<F7>({Z::f7})\0A\00", align 1

@.str.16 = private unnamed_addr constant [24 x i8] c"%d tref<F7>({{Z::f7}})\0A\00", align 1

@.str.17 = private unnamed_addr constant [20 x i8] c"%d (void)F7(Z::f7)\0A\00", align 1

@.str.18 = private unnamed_addr constant [20 x i8] c"%d (void)F7{Z::f7}\0A\00", align 1

@.str.19 = private unnamed_addr constant [20 x i8] c"%d take<F7>(Z::f7)\0A\00", align 1

@.str.20 = private unnamed_addr constant [24 x i8] c"%d (void)F7({{Z::f7}})\0A\00", align 1

@.str.21 = private unnamed_addr constant [22 x i8] c"%d (void)F8({Z::f8})\0A\00", align 1

@.str.22 = private unnamed_addr constant [22 x i8] c"%d (void)F8{{Z::f8}}\0A\00", align 1

@.str.23 = private unnamed_addr constant [20 x i8] c"%d (void)F8(Z::f8)\0A\00", align 1

@.str.24 = private unnamed_addr constant [20 x i8] c"%d (void)F8{Z::f8}\0A\00", align 1

@.str.25 = private unnamed_addr constant [20 x i8] c"%d take<F8>(Z::f8)\0A\00", align 1

@.str.26 = private unnamed_addr constant [24 x i8] c"%d (void)F8({{Z::f8}})\0A\00", align 1

@.str.27 = private unnamed_addr constant [22 x i8] c"%d (void)F9({Z::f9})\0A\00", align 1

@.str.28 = private unnamed_addr constant [22 x i8] c"%d (void)F9{{Z::f9}}\0A\00", align 1

@.str.29 = private unnamed_addr constant [22 x i8] c"%d take<F9>({Z::f9})\0A\00", align 1

@.str.30 = private unnamed_addr constant [24 x i8] c"%d take<F9>({{Z::f9}})\0A\00", align 1

@.str.31 = private unnamed_addr constant [22 x i8] c"%d tref<F9>({Z::f9})\0A\00", align 1

@.str.32 = private unnamed_addr constant [24 x i8] c"%d tref<F9>({{Z::f9}})\0A\00", align 1

@.str.33 = private unnamed_addr constant [20 x i8] c"%d (void)F9(Z::f9)\0A\00", align 1

@.str.34 = private unnamed_addr constant [20 x i8] c"%d (void)F9{Z::f9}\0A\00", align 1

@.str.35 = private unnamed_addr constant [20 x i8] c"%d take<F9>(Z::f9)\0A\00", align 1

@.str.36 = private unnamed_addr constant [24 x i8] c"%d (void)F9({{Z::f9}})\0A\00", align 1

@.str.37 = private unnamed_addr constant [24 x i8] c"%d take<F8>({{Z::f8}})\0A\00", align 1

@.str.38 = private unnamed_addr constant [24 x i8] c"%d tref<F8>({{Z::f8}})\0A\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare dso_local i32 @"printf"(ptr, ...)

