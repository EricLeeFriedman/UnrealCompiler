target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?carr@@3QBHB" = internal constant [3 x i32] [i32 10, i32 20, i32 30], align 4

@"?g_v@@3HA" = dso_local global i32 3, align 4

@"?arr@@3PAHA" = dso_local global [3 x i32] [i32 1, i32 2, i32 3], align 4

@"?om@@3UM@@A" = dso_local global [24 x i8] c"\04\00\00\00\05\00\00\00\06\00\00\00\07\00\00\00\08\00\00\00\09\00\00\00", align 4

@"?oms@@3PAUM@@A" = dso_local global [48 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\04\00\00\00\05\00\00\00\06\00\00\00\07\00\00\00\00\00\00\00\00\00\00\00", align 4

@"?m2@@3PAY03HA" = dso_local global [48 x i8] c"\01\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\02\00\00\00\03\00\00\00\00\00\00\00\00\00\00\00\04\00\00\00\05\00\00\00\06\00\00\00\00\00\00\00", align 4

@"?s@S@@2PAHA" = dso_local global [3 x i32] [i32 9, i32 8, i32 7], align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %v80 = alloca i32, align 4
  %v81 = alloca [1 x i8], align 1
  %v82 = alloca [1 x i8], align 1
  store i32 0, ptr %v80, align 4
  %t0 = call i32 @"?get@?$U@$C1?arr@@3PAHA00@@@QEAAHXZ"(ptr %v81)
  %t1 = add nsw i32 %t0, 40
  call void @"?set@?$U@$C1?arr@@3PAHA00@@@QEAAXH@Z"(ptr %v81, i32 %t1)
  %t2 = load i32, ptr %v80, align 4
  %t3 = mul nsw i32 %t2, 31
  %t4 = sext i32 1 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr @"?arr@@3PAHA", i64 %t5
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t3, %t7
  store i32 %t8, ptr %v80, align 4
  %t9 = load i32, ptr %v80, align 4
  %t10 = mul nsw i32 %t9, 31
  %t11 = call i32 @"?get@?$U@$C1?arr@@3PAHA00@@@QEAAHXZ"(ptr %v81)
  %t12 = add nsw i32 %t10, %t11
  store i32 %t12, ptr %v80, align 4
  %t13 = load i32, ptr %v80, align 4
  %t14 = mul nsw i32 %t13, 31
  %t15 = call ptr @"?at@?$U@$C1?arr@@3PAHA00@@@QEAAPEAHXZ"(ptr %v81)
  %t16 = ptrtoint ptr %t15 to i64
  %t17 = ptrtoint ptr @"?arr@@3PAHA" to i64
  %t18 = sub i64 %t16, %t17
  %t19 = sdiv exact i64 %t18, 4
  %t20 = trunc i64 %t19 to i32
  %t21 = add nsw i32 %t14, %t20
  store i32 %t21, ptr %v80, align 4
  call void @"?set@?$U@$61?om@@3UM@@Ay@@@@QEAAXH@Z"(ptr %v82, i32 50)
  %t22 = load i32, ptr %v80, align 4
  %t23 = mul nsw i32 %t22, 31
  %t24 = getelementptr inbounds i8, ptr @"?om@@3UM@@A", i64 4
  %t25 = load i32, ptr %t24, align 4
  %t26 = add nsw i32 %t23, %t25
  store i32 %t26, ptr %v80, align 4
  %t27 = load i32, ptr %v80, align 4
  %t28 = mul nsw i32 %t27, 31
  %t29 = call i32 @"?get@?$U@$61?om@@3UM@@Ay@@@@QEAAHXZ"(ptr %v82)
  %t30 = add nsw i32 %t28, %t29
  store i32 %t30, ptr %v80, align 4
  %t31 = load i32, ptr %v80, align 4
  %t32 = mul nsw i32 %t31, 31
  %t33 = call i32 @"??$deref@$C1?arr@@3PAHA01@@@YAHXZ"()
  %t34 = add nsw i32 %t32, %t33
  store i32 %t34, ptr %v80, align 4
  %t35 = load i32, ptr %v80, align 4
  %t36 = mul nsw i32 %t35, 31
  %t37 = call i32 @"??$deref@$61?om@@3UM@@Ax@@@@YAHXZ"()
  %t38 = add nsw i32 %t36, %t37
  store i32 %t38, ptr %v80, align 4
  %t39 = load i32, ptr %v80, align 4
  %t40 = mul nsw i32 %t39, 31
  %t41 = call i32 @"??$deref@$1?arr@@3PAHA@@YAHXZ"()
  %t42 = add nsw i32 %t40, %t41
  store i32 %t42, ptr %v80, align 4
  %t43 = load i32, ptr %v80, align 4
  %t44 = mul nsw i32 %t43, 31
  %t45 = call i32 @"?get@?$C@$C1?carr@?A0x74C3D617@@3QBHB00@@@QEAAHXZ"(ptr %m0)
  %t46 = add nsw i32 %t44, %t45
  store i32 %t46, ptr %v80, align 4
  %t47 = load i32, ptr %v80, align 4
  %t48 = mul nsw i32 %t47, 31
  %t49 = add nsw i32 %t48, 30
  store i32 %t49, ptr %v80, align 4
  %t50 = load i32, ptr %v80, align 4
  %t51 = mul nsw i32 %t50, 31
  %t52 = add nsw i32 %t51, 20
  store i32 %t52, ptr %v80, align 4
  %t53 = load i32, ptr %v80, align 4
  %t54 = mul nsw i32 %t53, 31
  %t55 = call i32 @"??$deref@$C61?om@@3UM@@Az@@0A@@@@YAHXZ"()
  %t56 = add nsw i32 %t54, %t55
  store i32 %t56, ptr %v80, align 4
  %t57 = load i32, ptr %v80, align 4
  %t58 = mul nsw i32 %t57, 31
  %t59 = call i32 @"??$deref@$C61?om@@3UM@@Az@@01@@@YAHXZ"()
  %t60 = add nsw i32 %t58, %t59
  store i32 %t60, ptr %v80, align 4
  %t61 = load i32, ptr %v80, align 4
  %t62 = mul nsw i32 %t61, 31
  %t63 = call i32 @"??$deref@$C6C1?oms@@3PAUM@@A00@z@@00@@@YAHXZ"()
  %t64 = add nsw i32 %t62, %t63
  store i32 %t64, ptr %v80, align 4
  %t65 = load i32, ptr %v80, align 4
  %t66 = mul nsw i32 %t65, 31
  %t67 = call i32 @"??R?$Q@$CC1?m2@@3PAY03HA01@0A@@@@QEAAHXZ"(ptr %m1)
  %t68 = add nsw i32 %t66, %t67
  store i32 %t68, ptr %v80, align 4
  %t69 = load i32, ptr %v80, align 4
  %t70 = mul nsw i32 %t69, 31
  %t71 = call i32 @"??R?$Q@$CC1?m2@@3PAY03HA00@00@@@QEAAHXZ"(ptr %m2)
  %t72 = add nsw i32 %t70, %t71
  store i32 %t72, ptr %v80, align 4
  %t73 = load i32, ptr %v80, align 4
  %t74 = mul nsw i32 %t73, 31
  %t75 = call i32 @"??R?$Q@$C1?arr@@3PAHA01@@@QEAAHXZ"(ptr %m3)
  %t76 = add nsw i32 %t74, %t75
  store i32 %t76, ptr %v80, align 4
  %t77 = load i32, ptr %v80, align 4
  %t78 = mul nsw i32 %t77, 31
  %t79 = call i32 @"??$rd@$MAEAHC1?arr@@3PAHA00@@@YAHXZ"()
  %t80 = add nsw i32 %t78, %t79
  store i32 %t80, ptr %v80, align 4
  %t81 = load i32, ptr %v80, align 4
  %t82 = mul nsw i32 %t81, 31
  %t83 = call i32 @"??$rd@$MAEAH61?om@@3UM@@Ay@@@@YAHXZ"()
  %t84 = add nsw i32 %t82, %t83
  store i32 %t84, ptr %v80, align 4
  %t85 = load i32, ptr %v80, align 4
  %t86 = mul nsw i32 %t85, 31
  %t87 = call i32 @"??$rp@$MPEAHC61?om@@3UM@@Az@@02@@@YAHXZ"()
  %t88 = add nsw i32 %t86, %t87
  store i32 %t88, ptr %v80, align 4
  %t89 = load i32, ptr %v80, align 4
  %t90 = mul nsw i32 %t89, 31
  %t91 = call i32 @"??$sum@$61?om@@3UM@@Az@@@@YAHXZ"()
  %t92 = add nsw i32 %t90, %t91
  store i32 %t92, ptr %v80, align 4
  %t93 = load i32, ptr %v80, align 4
  %t94 = mul nsw i32 %t93, 31
  %t95 = call i32 @"??$sum@$6C1?oms@@3PAUM@@A00@z@@@@YAHXZ"()
  %t96 = add nsw i32 %t94, %t95
  store i32 %t96, ptr %v80, align 4
  %t97 = load i32, ptr %v80, align 4
  %t98 = mul nsw i32 %t97, 31
  %t99 = call i32 @"??$deref@$1?g_v@@3HA@@YAHXZ"()
  %t100 = add nsw i32 %t98, %t99
  store i32 %t100, ptr %v80, align 4
  %t101 = load i32, ptr %v80, align 4
  %t102 = mul nsw i32 %t101, 31
  %t103 = call i32 @"?f@?$Fw@$C1?arr@@3PAHA00@@@QEAAHXZ"(ptr %m4)
  %t104 = add nsw i32 %t102, %t103
  store i32 %t104, ptr %v80, align 4
  %t105 = load i32, ptr %v80, align 4
  %t106 = mul nsw i32 %t105, 31
  %t107 = call i32 @"?f@?$Fr@$6C1?oms@@3PAUM@@A00@y@@@@QEAAHXZ"(ptr %m5)
  %t108 = add nsw i32 %t106, %t107
  store i32 %t108, ptr %v80, align 4
  %t109 = load i32, ptr %v80, align 4
  %t110 = mul nsw i32 %t109, 31
  %t111 = call i32 @"??$at@$00@@YAHXZ"()
  %t112 = add nsw i32 %t110, %t111
  store i32 %t112, ptr %v80, align 4
  %t113 = load i32, ptr %v80, align 4
  %t114 = mul nsw i32 %t113, 31
  %t115 = call i32 @"??$at@$01@@YAHXZ"()
  %t116 = add nsw i32 %t114, %t115
  store i32 %t116, ptr %v80, align 4
  %t117 = load i32, ptr %v80, align 4
  %t118 = mul nsw i32 %t117, 31
  %t119 = call i32 @"??$deref@$C1?s@S@@2PAHA00@@@YAHXZ"()
  %t120 = add nsw i32 %t118, %t119
  store i32 %t120, ptr %v80, align 4
  %t121 = load i32, ptr %v80, align 4
  %t122 = mul nsw i32 %t121, 31
  %t123 = call i32 @"?get@?$U@$C1?s@S@@2PAHA01@@@QEAAHXZ"(ptr %m6)
  %t124 = add nsw i32 %t122, %t123
  store i32 %t124, ptr %v80, align 4
  %t125 = load i32, ptr %v80, align 4
  ret i32 %t125
}

define linkonce_odr dso_local i32 @"?get@?$U@$C1?arr@@3PAHA00@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = getelementptr inbounds i8, ptr @"?arr@@3PAHA", i64 4
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?get@?$U@$C1?arr@@3PAHA00@@@QEAAHXZ" = comdat any

define linkonce_odr dso_local void @"?set@?$U@$C1?arr@@3PAHA00@@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v31, align 4
  %t0 = load i32, ptr %v31, align 4
  %t1 = getelementptr inbounds i8, ptr @"?arr@@3PAHA", i64 4
  store i32 %t0, ptr %t1, align 4
  ret void
}

$"?set@?$U@$C1?arr@@3PAHA00@@@QEAAXH@Z" = comdat any

define linkonce_odr dso_local ptr @"?at@?$U@$C1?arr@@3PAHA00@@@QEAAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = getelementptr inbounds i8, ptr @"?arr@@3PAHA", i64 4
  ret ptr %t0
}

$"?at@?$U@$C1?arr@@3PAHA00@@@QEAAPEAHXZ" = comdat any

define linkonce_odr dso_local void @"?set@?$U@$61?om@@3UM@@Ay@@@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v31, align 4
  %t0 = load i32, ptr %v31, align 4
  %t1 = getelementptr inbounds i8, ptr @"?om@@3UM@@A", i64 4
  store i32 %t0, ptr %t1, align 4
  ret void
}

$"?set@?$U@$61?om@@3UM@@Ay@@@@QEAAXH@Z" = comdat any

define linkonce_odr dso_local i32 @"?get@?$U@$61?om@@3UM@@Ay@@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = getelementptr inbounds i8, ptr @"?om@@3UM@@A", i64 4
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?get@?$U@$61?om@@3UM@@Ay@@@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$deref@$C1?arr@@3PAHA01@@@YAHXZ"() comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?arr@@3PAHA", i64 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$deref@$C1?arr@@3PAHA01@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$deref@$61?om@@3UM@@Ax@@@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?om@@3UM@@A", align 4
  ret i32 %t0
}

$"??$deref@$61?om@@3UM@@Ax@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$deref@$1?arr@@3PAHA@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?arr@@3PAHA", align 4
  ret i32 %t0
}

$"??$deref@$1?arr@@3PAHA@@YAHXZ" = comdat any

define internal i32 @"?get@?$C@$C1?carr@?A0x74C3D617@@3QBHB00@@@QEAAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = getelementptr inbounds i8, ptr @"?carr@@3QBHB", i64 4
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$deref@$C61?om@@3UM@@Az@@0A@@@@YAHXZ"() comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?om@@3UM@@A", i64 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$deref@$C61?om@@3UM@@Az@@0A@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$deref@$C61?om@@3UM@@Az@@01@@@YAHXZ"() comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?om@@3UM@@A", i64 16
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$deref@$C61?om@@3UM@@Az@@01@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$deref@$C6C1?oms@@3PAUM@@A00@z@@00@@@YAHXZ"() comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?oms@@3PAUM@@A", i64 36
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$deref@$C6C1?oms@@3PAUM@@A00@z@@00@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??R?$Q@$CC1?m2@@3PAY03HA01@0A@@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = getelementptr inbounds i8, ptr @"?m2@@3PAY03HA", i64 32
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, 100
  store i32 %t5, ptr %t3, align 4
  %t6 = getelementptr inbounds i8, ptr @"?m2@@3PAY03HA", i64 32
  %t7 = sext i32 0 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %t6, i64 %t8
  %t10 = load i32, ptr %t9, align 4
  ret i32 %t10
}

$"??R?$Q@$CC1?m2@@3PAY03HA01@0A@@@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??R?$Q@$CC1?m2@@3PAY03HA00@00@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = getelementptr inbounds i8, ptr @"?m2@@3PAY03HA", i64 20
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, 100
  store i32 %t5, ptr %t3, align 4
  %t6 = getelementptr inbounds i8, ptr @"?m2@@3PAY03HA", i64 20
  %t7 = sext i32 0 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %t6, i64 %t8
  %t10 = load i32, ptr %t9, align 4
  ret i32 %t10
}

$"??R?$Q@$CC1?m2@@3PAY03HA00@00@@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??R?$Q@$C1?arr@@3PAHA01@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = getelementptr inbounds i8, ptr @"?arr@@3PAHA", i64 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, 100
  store i32 %t5, ptr %t3, align 4
  %t6 = getelementptr inbounds i8, ptr @"?arr@@3PAHA", i64 8
  %t7 = sext i32 0 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %t6, i64 %t8
  %t10 = load i32, ptr %t9, align 4
  ret i32 %t10
}

$"??R?$Q@$C1?arr@@3PAHA01@@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$rd@$MAEAHC1?arr@@3PAHA00@@@YAHXZ"() comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?arr@@3PAHA", i64 4
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$rd@$MAEAHC1?arr@@3PAHA00@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$rd@$MAEAH61?om@@3UM@@Ay@@@@YAHXZ"() comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?om@@3UM@@A", i64 4
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$rd@$MAEAH61?om@@3UM@@Ay@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$rp@$MPEAHC61?om@@3UM@@Az@@02@@@YAHXZ"() comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?om@@3UM@@A", i64 20
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$rp@$MPEAHC61?om@@3UM@@Az@@02@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$sum@$61?om@@3UM@@Az@@@@YAHXZ"() comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v63 = alloca i32, align 4
  %v64 = alloca i32, align 4
  store i32 0, ptr %v63, align 4
  %t0 = getelementptr inbounds i8, ptr @"?om@@3UM@@A", i64 8
  store ptr %t0, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  store ptr %t1, ptr %m1, align 8
  br label %L1
L1:
  %t2 = load ptr, ptr %m0, align 8
  %t3 = load ptr, ptr %m1, align 8
  %t4 = icmp ne ptr %t2, %t3
  br i1 %t4, label %L2, label %L4
L2:
  %t5 = load ptr, ptr %m0, align 8
  %t6 = load i32, ptr %t5, align 4
  store i32 %t6, ptr %v64, align 4
  %t7 = load i32, ptr %v64, align 4
  %t8 = load i32, ptr %v63, align 4
  %t9 = add nsw i32 %t8, %t7
  store i32 %t9, ptr %v63, align 4
  br label %L3
L3:
  %t10 = load ptr, ptr %m0, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 4
  store ptr %t11, ptr %m0, align 8
  br label %L1
L4:
  %t12 = load i32, ptr %v63, align 4
  %t13 = trunc i64 16 to i32
  %t14 = add nsw i32 %t12, %t13
  ret i32 %t14
}

$"??$sum@$61?om@@3UM@@Az@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$sum@$6C1?oms@@3PAUM@@A00@z@@@@YAHXZ"() comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v63 = alloca i32, align 4
  %v64 = alloca i32, align 4
  store i32 0, ptr %v63, align 4
  %t0 = getelementptr inbounds i8, ptr @"?oms@@3PAUM@@A", i64 32
  store ptr %t0, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  store ptr %t1, ptr %m1, align 8
  br label %L1
L1:
  %t2 = load ptr, ptr %m0, align 8
  %t3 = load ptr, ptr %m1, align 8
  %t4 = icmp ne ptr %t2, %t3
  br i1 %t4, label %L2, label %L4
L2:
  %t5 = load ptr, ptr %m0, align 8
  %t6 = load i32, ptr %t5, align 4
  store i32 %t6, ptr %v64, align 4
  %t7 = load i32, ptr %v64, align 4
  %t8 = load i32, ptr %v63, align 4
  %t9 = add nsw i32 %t8, %t7
  store i32 %t9, ptr %v63, align 4
  br label %L3
L3:
  %t10 = load ptr, ptr %m0, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 4
  store ptr %t11, ptr %m0, align 8
  br label %L1
L4:
  %t12 = load i32, ptr %v63, align 4
  %t13 = trunc i64 16 to i32
  %t14 = add nsw i32 %t12, %t13
  ret i32 %t14
}

$"??$sum@$6C1?oms@@3PAUM@@A00@z@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$deref@$1?g_v@@3HA@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?g_v@@3HA", align 4
  ret i32 %t0
}

$"??$deref@$1?g_v@@3HA@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$Fw@$C1?arr@@3PAHA00@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"??$deref@$C1?arr@@3PAHA00@@@YAHXZ"()
  ret i32 %t0
}

$"?f@?$Fw@$C1?arr@@3PAHA00@@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$Fr@$6C1?oms@@3PAUM@@A00@y@@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?get@?$U@$6C1?oms@@3PAUM@@A00@y@@@@QEAAHXZ"(ptr %m0)
  ret i32 %t0
}

$"?f@?$Fr@$6C1?oms@@3PAUM@@A00@y@@@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$at@$00@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$deref@$C1?arr@@3PAHA00@@@YAHXZ"()
  %t1 = call i32 @"?get@?$U@$CC1?m2@@3PAY03HA00@00@@@QEAAHXZ"(ptr %m0)
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

$"??$at@$00@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$at@$01@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$deref@$C1?arr@@3PAHA01@@@YAHXZ"()
  %t1 = call i32 @"?get@?$U@$CC1?m2@@3PAY03HA01@01@@@QEAAHXZ"(ptr %m0)
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

$"??$at@$01@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$deref@$C1?s@S@@2PAHA00@@@YAHXZ"() comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?s@S@@2PAHA", i64 4
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$deref@$C1?s@S@@2PAHA00@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@?$U@$C1?s@S@@2PAHA01@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = getelementptr inbounds i8, ptr @"?s@S@@2PAHA", i64 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?get@?$U@$C1?s@S@@2PAHA01@@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$deref@$C1?arr@@3PAHA00@@@YAHXZ"() comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?arr@@3PAHA", i64 4
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$deref@$C1?arr@@3PAHA00@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@?$U@$6C1?oms@@3PAUM@@A00@y@@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = getelementptr inbounds i8, ptr @"?oms@@3PAUM@@A", i64 28
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?get@?$U@$6C1?oms@@3PAUM@@A00@y@@@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@?$U@$CC1?m2@@3PAY03HA00@00@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = getelementptr inbounds i8, ptr @"?m2@@3PAY03HA", i64 20
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?get@?$U@$CC1?m2@@3PAY03HA00@00@@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@?$U@$CC1?m2@@3PAY03HA01@01@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = getelementptr inbounds i8, ptr @"?m2@@3PAY03HA", i64 40
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?get@?$U@$CC1?m2@@3PAY03HA01@01@@@QEAAHXZ" = comdat any

