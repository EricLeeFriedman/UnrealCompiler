target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?gone@@3HA" = dso_local global i32 0, align 4

@"?c0@@3UC@@B" = internal constant [4 x i8] c"!\00\00\00", align 4

@"?c1@@3UC@@B" = internal constant [4 x i8] c"\07\00\00\00", align 4

@"?c2@@3UC@@A" = dso_local global [4 x i8] c"!\00\00\00", align 4

@"?c3@@3PAUC@@A" = dso_local global [8 x i8] c"!\00\00\00\03\00\00\00", align 4

@"?t0@@3U?$CT@J@@B" = internal constant [4 x i8] c"!\00\00\00", align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v116 = alloca i32, align 4
  %v117 = alloca [8 x i8], align 4
  %v118 = alloca [8 x i8], align 4
  %v119 = alloca [4 x i8], align 4
  %v120 = alloca [4 x i8], align 4
  %v121 = alloca [4 x i8], align 4
  %v122 = alloca [4 x i8], align 4
  %v123 = alloca [4 x i8], align 4
  %v124 = alloca [8 x i8], align 4
  %v125 = alloca [8 x i8], align 4
  %v126 = alloca [24 x i8], align 8
  %v127 = alloca [24 x i8], align 8
  store i32 0, ptr %v116, align 4
  %t0 = call ptr @"??0A@@QEAA@XZ"(ptr %v117)
  %t1 = call ptr @"??0A@@QEAA@M@Z"(ptr %v118, float 0x400C000000000000)
  %t2 = load i32, ptr %v117, align 4
  %t3 = mul nsw i32 %t2, 1000
  %t4 = getelementptr inbounds i8, ptr %v117, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t3, %t6
  %t8 = load i32, ptr %v118, align 4
  %t9 = mul nsw i32 %t8, 10
  %t10 = add nsw i32 %t7, %t9
  %t11 = getelementptr inbounds i8, ptr %v118, i64 4
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t10, %t12
  store i32 %t13, ptr %v116, align 4
  call void @"??1A@@QEAA@XZ"(ptr %v118)
  call void @"??1A@@QEAA@XZ"(ptr %v117)
  %t14 = call ptr @"??0B_@@QEAA@XZ"(ptr %v119)
  %t15 = call ptr @"??0B_@@QEAA@D@Z"(ptr %v120, i8 97)
  %t16 = call ptr @"??0?$W@H@@QEAA@H@Z"(ptr %v121, i32 1)
  %t17 = call ptr @"??0?$W@H@@QEAA@PEAD@Z"(ptr %v122, ptr null)
  %t18 = call ptr @"??0?$W@H@@QEAA@N@Z"(ptr %v123, double 0x4000000000000000)
  %t19 = call ptr @"??0?$D@UBs@@@@QEAA@XZ"(ptr %v124)
  %t20 = call ptr @"??0?$D@UBs@@@@QEAA@D@Z"(ptr %v125, i8 97)
  %t21 = call ptr @"??0Vd@@QEAA@XZ"(ptr %v126, i32 1)
  %t22 = call ptr @"??0Vi@@QEAA@XZ"(ptr %v127, i32 1)
  %t23 = load i32, ptr %v116, align 4
  %t24 = mul nsw i32 %t23, 3
  %t25 = load i32, ptr %v119, align 4
  %t26 = add nsw i32 %t24, %t25
  %t27 = load i32, ptr %v120, align 4
  %t28 = add nsw i32 %t26, %t27
  store i32 %t28, ptr %v116, align 4
  %t29 = load i32, ptr %v116, align 4
  %t30 = mul nsw i32 %t29, 3
  %t31 = load i32, ptr %v121, align 4
  %t32 = mul nsw i32 %t31, 100
  %t33 = add nsw i32 %t30, %t32
  %t34 = load i32, ptr %v122, align 4
  %t35 = mul nsw i32 %t34, 10
  %t36 = add nsw i32 %t33, %t35
  %t37 = load i32, ptr %v123, align 4
  %t38 = add nsw i32 %t36, %t37
  store i32 %t38, ptr %v116, align 4
  %t39 = load i32, ptr %v116, align 4
  %t40 = mul nsw i32 %t39, 3
  %t41 = load i32, ptr %v124, align 4
  %t42 = add nsw i32 %t40, %t41
  %t43 = getelementptr inbounds i8, ptr %v124, i64 4
  %t44 = load i32, ptr %t43, align 4
  %t45 = mul nsw i32 %t44, 10
  %t46 = add nsw i32 %t42, %t45
  %t47 = getelementptr inbounds i8, ptr %v125, i64 4
  %t48 = load i32, ptr %t47, align 4
  %t49 = mul nsw i32 %t48, 100
  %t50 = add nsw i32 %t46, %t49
  store i32 %t50, ptr %v116, align 4
  %t51 = load i32, ptr %v116, align 4
  %t52 = mul nsw i32 %t51, 3
  %t53 = load ptr, ptr %v126, align 8
  %t54 = getelementptr inbounds i8, ptr %t53, i64 4
  %t55 = load i32, ptr %t54, align 4
  %t56 = sext i32 %t55 to i64
  %t57 = getelementptr inbounds i8, ptr %v126, i64 %t56
  %t58 = load i32, ptr %t57, align 4
  %t59 = add nsw i32 %t52, %t58
  %t60 = getelementptr inbounds i8, ptr %v126, i64 8
  %t61 = load i32, ptr %t60, align 4
  %t62 = mul nsw i32 %t61, 10
  %t63 = add nsw i32 %t59, %t62
  %t64 = load ptr, ptr %v127, align 8
  %t65 = getelementptr inbounds i8, ptr %t64, i64 4
  %t66 = load i32, ptr %t65, align 4
  %t67 = sext i32 %t66 to i64
  %t68 = getelementptr inbounds i8, ptr %v127, i64 %t67
  %t69 = load i32, ptr %t68, align 4
  %t70 = mul nsw i32 %t69, 100
  %t71 = add nsw i32 %t63, %t70
  %t72 = getelementptr inbounds i8, ptr %v127, i64 8
  %t73 = load i32, ptr %t72, align 4
  %t74 = add nsw i32 %t71, %t73
  store i32 %t74, ptr %v116, align 4
  %t75 = load i32, ptr %v116, align 4
  %t76 = mul nsw i32 %t75, 3
  %t77 = load i32, ptr @"?c2@@3UC@@A", align 4
  %t78 = add nsw i32 %t76, %t77
  %t79 = sext i32 0 to i64
  %t80 = mul i64 %t79, 4
  %t81 = getelementptr inbounds i8, ptr @"?c3@@3PAUC@@A", i64 %t80
  %t82 = load i32, ptr %t81, align 4
  %t83 = add nsw i32 %t78, %t82
  %t84 = sext i32 1 to i64
  %t85 = mul i64 %t84, 4
  %t86 = getelementptr inbounds i8, ptr @"?c3@@3PAUC@@A", i64 %t85
  %t87 = load i32, ptr %t86, align 4
  %t88 = mul nsw i32 %t87, 10
  %t89 = add nsw i32 %t83, %t88
  %t90 = load i32, ptr @"?c1@@3UC@@B", align 4
  %t91 = add nsw i32 %t89, %t90
  store i32 %t91, ptr %v116, align 4
  %t92 = load i32, ptr %v116, align 4
  %t93 = mul nsw i32 %t92, 3
  %t94 = call ptr @"??0Ov@@QEAA@D@Z"(ptr %m0, i8 97)
  %t95 = load i32, ptr %m0, align 4
  %t96 = mul nsw i32 %t95, 100
  %t97 = add nsw i32 %t93, %t96
  %t98 = call ptr @"??0Ov@@QEAA@_N@Z"(ptr %m1, i1 zeroext true)
  %t99 = load i32, ptr %m1, align 4
  %t100 = mul nsw i32 %t99, 10
  %t101 = add nsw i32 %t97, %t100
  %t102 = call ptr @"??0Ov@@QEAA@XZ"(ptr %m2)
  %t103 = load i32, ptr %m2, align 4
  %t104 = add nsw i32 %t101, %t103
  %t105 = load i32, ptr @"?gone@@3HA", align 4
  %t106 = add nsw i32 %t104, %t105
  ret i32 %t106
}

define linkonce_odr dso_local ptr @"??0A@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0A@@QEAA@HH@Z"(ptr %t0, i32 1, i32 2)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t2, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0A@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0A@@QEAA@M@Z"(ptr %this, float %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca float, align 4
  store ptr %this, ptr %this.addr, align 8
  store float %a0, ptr %v21, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load float, ptr %v21, align 4
  %t2 = fptosi float %t1 to i32
  %t3 = call ptr @"??0A@@QEAA@HH@Z"(ptr %t0, i32 %t2, i32 7)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0A@@QEAA@M@Z" = comdat any

define linkonce_odr dso_local void @"??1A@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?gone@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr @"?gone@@3HA", align 4
  br label %L1
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1A@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0B_@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0B_@@QEAA@H@Z"(ptr %t0, i32 5)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 2
  store i32 %t4, ptr %t2, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0B_@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0B_@@QEAA@D@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v32, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0B_@@QEAA@H@Z"(ptr %t0, i32 6)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0B_@@QEAA@D@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$W@H@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v41 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v41, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0?$W@H@@QEAA@M@Z"(ptr %t0, float 0x3FF0000000000000)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t2, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$W@H@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$W@H@@QEAA@PEAD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0?$W@H@@QEAA@H@Z"(ptr %t0, i32 3)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$W@H@@QEAA@PEAD@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$W@H@@QEAA@N@Z"(ptr %this, double %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v47 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v47, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0?$W@H@@QEAA@H@Z"(ptr %t0, i32 4)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$W@H@@QEAA@N@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$D@UBs@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0?$D@UBs@@@@QEAA@H@Z"(ptr %t0, i32 12)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr %t3, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0?$D@UBs@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$D@UBs@@@@QEAA@D@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v64 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v64, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0?$D@UBs@@@@QEAA@H@Z"(ptr %t0, i32 3)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$D@UBs@@@@QEAA@D@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Vd@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  store ptr @"??_8Vd@@7B@", ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t0, i64 16
  %t3 = call ptr @"??0Bs@@QEAA@H@Z"(ptr %t2, i32 50)
  br label %L2
L2:
  %t4 = call ptr @"??0Vi@@QEAA@XZ"(ptr %t0, i32 0)
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Vd@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Vi@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0Vi@@QEAA@H@Z"(ptr %t0, i32 7, i32 %is_most_derived)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Vi@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Ov@@QEAA@D@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v110 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v110, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0Ov@@QEAA@J@Z"(ptr %t0, i32 1)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Ov@@QEAA@D@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Ov@@QEAA@_N@Z"(ptr %this, i1 zeroext %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v112 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v112, align 1
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0Ov@@QEAA@PEBD@Z"(ptr %t1, ptr @.str.0)
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Ov@@QEAA@_N@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Ov@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0Ov@@QEAA@H@Z"(ptr %t0, i32 0)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Ov@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0A@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  %v18 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  store i32 %a1, ptr %v18, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v17, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 8, ptr %t3, align 4
  %t4 = load i32, ptr %v18, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  store i32 %t4, ptr %t6, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0A@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0B_@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v29, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v29, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0B_@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$W@H@@QEAA@M@Z"(ptr %this, float %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v43 = alloca float, align 4
  store ptr %this, ptr %this.addr, align 8
  store float %a0, ptr %v43, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load float, ptr %v43, align 4
  %t3 = sitofp i32 2 to float
  %t4 = fmul float %t2, %t3
  %t5 = fptosi float %t4 to i32
  store i32 %t5, ptr %t1, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0?$W@H@@QEAA@M@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$D@UBs@@@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v61 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v61, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v61, align 4
  %t2 = call ptr @"??0Bs@@QEAA@H@Z"(ptr %t0, i32 %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %v61, align 4
  store i32 %t5, ptr %t4, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0?$D@UBs@@@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Bs@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v52 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v52, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v52, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Bs@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Vi@@QEAA@H@Z"(ptr %this, i32 %a0, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v70 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v70, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  store ptr @"??_8Vi@@7B@", ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t0, i64 16
  %t3 = load i32, ptr %v70, align 4
  %t4 = call ptr @"??0Bs@@QEAA@H@Z"(ptr %t2, i32 %t3)
  br label %L2
L2:
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  store i32 1, ptr %t6, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0Vi@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Ov@@QEAA@J@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v106 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v106, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Ov@@QEAA@J@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Ov@@QEAA@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v108 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v108, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Ov@@QEAA@PEBD@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Ov@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v104 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v104, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Ov@@QEAA@H@Z" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"x\00", align 1

$"??_8Vd@@7B@" = comdat any

@"??_8Vd@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 16], comdat, align 4

$"??_8Vi@@7B@" = comdat any

@"??_8Vi@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 16], comdat, align 4

