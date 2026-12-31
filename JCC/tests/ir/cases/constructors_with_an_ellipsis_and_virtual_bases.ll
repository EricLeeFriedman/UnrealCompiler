target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?said@n0@@3IA" = internal global i32 0, align 4

@"?said@n1@@3IA" = internal global i32 0, align 4

define dso_local i32 @"?run@n0@@YAHXZ"() {
L0:
  %v33 = alloca [8 x i8], align 4
  %t0 = getelementptr inbounds i8, ptr %v33, i64 4
  %t1 = call ptr @"??0M@n0@@QEAA@XZ"(ptr %v33)
  %t2 = call ptr (ptr, ptr, ...) @"??0A@n0@@QEAA@PEBDZZ"(ptr %t0, ptr @.str.0, i32 3)
  %t3 = getelementptr inbounds i8, ptr %v33, i64 4
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define dso_local i32 @"?run@n1@@YAHXZ"() {
L0:
  %v55 = alloca [24 x i8], align 8
  %v56 = alloca [24 x i8], align 8
  %t0 = call ptr @"??0D@n1@@QEAA@XZ"(ptr %v55, i32 1)
  %t1 = call ptr (ptr, i32, ptr, ...) @"??0A@n1@@QEAA@PEBDZZ"(ptr %v56, i32 1, ptr @.str.1, i32 5)
  %t2 = getelementptr inbounds i8, ptr %v55, i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 3
  %t5 = load ptr, ptr %v55, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = getelementptr inbounds i8, ptr %v55, i64 %t8
  %t10 = call i32 @"?h@V3@n1@@UEAAHXZ"(ptr %t9)
  %t11 = add nsw i32 %t4, %t10
  %t12 = getelementptr inbounds i8, ptr %v56, i64 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t11, %t13
  ret i32 %t14
}

define dso_local i32 @"?run@n2@@YAHXZ"() {
L0:
  %v85 = alloca [32 x i8], align 8
  %v86 = alloca [32 x i8], align 8
  %v87 = alloca [32 x i8], align 8
  %v88 = alloca [32 x i8], align 8
  %v89 = alloca [32 x i8], align 8
  %v90 = alloca [32 x i8], align 8
  %v91 = alloca [32 x i8], align 8
  %v92 = alloca [32 x i8], align 8
  %v93 = alloca ptr, align 8
  %t0 = call ptr @"??0D@n2@@QEAA@XZ"(ptr %v85, i32 1)
  %t1 = call ptr (ptr, i32, ptr, i32, ...) @"??0A@n2@@QEAA@PEBDHZZ"(ptr %v86, i32 1, ptr @.str.1, i32 1, i32 5)
  %t2 = call ptr (ptr, i32, ...) @"??0A@n2@@QEAA@ZZ"(ptr %v87, i32 1)
  %t3 = call ptr @"??0D@n2@@QEAA@H@Z"(ptr %v88, i32 1, i32 1)
  %t4 = call ptr (ptr, i32, ptr, ...) @"??0A@n2@@QEAA@AEBU01@ZZ"(ptr %v89, i32 1, ptr %v86)
  %t5 = call ptr @"??0D@n2@@QEAA@AEBU01@@Z"(ptr %v90, ptr %v85, i32 1)
  %t6 = call ptr @"??0D@n2@@QEAA@D@Z"(ptr %v91, i8 2, i32 1)
  %t7 = call ptr (ptr, i32, i8, ...) @"??0A@n2@@QEAA@DZZ"(ptr %v92, i32 1, i8 3, double 0x3FF8000000000000)
  %t8 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 32)
  %t9 = call ptr (ptr, i32, ptr, i32, ...) @"??0A@n2@@QEAA@PEBDHZZ"(ptr %t8, i32 1, ptr @.str.2, i32 0)
  store ptr %t8, ptr %v93, align 8
  %t10 = getelementptr inbounds i8, ptr %v85, i64 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 %t11, 3
  %t13 = load ptr, ptr %v85, align 8
  %t14 = getelementptr inbounds i8, ptr %t13, i64 4
  %t15 = load i32, ptr %t14, align 4
  %t16 = sext i32 %t15 to i64
  %t17 = getelementptr inbounds i8, ptr %v85, i64 %t16
  %t18 = call i32 @"?h@V3@n2@@UEAAHXZ"(ptr %t17)
  %t19 = add nsw i32 %t12, %t18
  %t20 = getelementptr inbounds i8, ptr %v86, i64 8
  %t21 = load i32, ptr %t20, align 4
  %t22 = add nsw i32 %t19, %t21
  %t23 = load ptr, ptr %v86, align 8
  %t24 = getelementptr inbounds i8, ptr %t23, i64 4
  %t25 = load i32, ptr %t24, align 4
  %t26 = sext i32 %t25 to i64
  %t27 = getelementptr inbounds i8, ptr %v86, i64 %t26
  %t28 = call i32 @"?h@V3@n2@@UEAAHXZ"(ptr %t27)
  %t29 = mul nsw i32 %t28, 7
  %t30 = add nsw i32 %t22, %t29
  %t31 = getelementptr inbounds i8, ptr %v87, i64 8
  %t32 = load i32, ptr %t31, align 4
  %t33 = add nsw i32 %t30, %t32
  %t34 = load ptr, ptr %v87, align 8
  %t35 = getelementptr inbounds i8, ptr %t34, i64 4
  %t36 = load i32, ptr %t35, align 4
  %t37 = sext i32 %t36 to i64
  %t38 = getelementptr inbounds i8, ptr %v87, i64 %t37
  %t39 = call i32 @"?h@V3@n2@@UEAAHXZ"(ptr %t38)
  %t40 = mul nsw i32 %t39, 11
  %t41 = add nsw i32 %t33, %t40
  %t42 = getelementptr inbounds i8, ptr %v88, i64 8
  %t43 = load i32, ptr %t42, align 4
  %t44 = add nsw i32 %t41, %t43
  %t45 = load ptr, ptr %v88, align 8
  %t46 = getelementptr inbounds i8, ptr %t45, i64 4
  %t47 = load i32, ptr %t46, align 4
  %t48 = sext i32 %t47 to i64
  %t49 = getelementptr inbounds i8, ptr %v88, i64 %t48
  %t50 = call i32 @"?h@V3@n2@@UEAAHXZ"(ptr %t49)
  %t51 = mul nsw i32 %t50, 13
  %t52 = add nsw i32 %t44, %t51
  %t53 = getelementptr inbounds i8, ptr %v89, i64 8
  %t54 = load i32, ptr %t53, align 4
  %t55 = mul nsw i32 %t54, 5
  %t56 = add nsw i32 %t52, %t55
  %t57 = load ptr, ptr %v89, align 8
  %t58 = getelementptr inbounds i8, ptr %t57, i64 4
  %t59 = load i32, ptr %t58, align 4
  %t60 = sext i32 %t59 to i64
  %t61 = getelementptr inbounds i8, ptr %v89, i64 %t60
  %t62 = call i32 @"?h@V3@n2@@UEAAHXZ"(ptr %t61)
  %t63 = mul nsw i32 %t62, 17
  %t64 = add nsw i32 %t56, %t63
  %t65 = getelementptr inbounds i8, ptr %v90, i64 8
  %t66 = load i32, ptr %t65, align 4
  %t67 = mul nsw i32 %t66, 7
  %t68 = add nsw i32 %t64, %t67
  %t69 = load ptr, ptr %v90, align 8
  %t70 = getelementptr inbounds i8, ptr %t69, i64 4
  %t71 = load i32, ptr %t70, align 4
  %t72 = sext i32 %t71 to i64
  %t73 = getelementptr inbounds i8, ptr %v90, i64 %t72
  %t74 = call i32 @"?h@V3@n2@@UEAAHXZ"(ptr %t73)
  %t75 = mul nsw i32 %t74, 19
  %t76 = add nsw i32 %t68, %t75
  %t77 = load ptr, ptr %v91, align 8
  %t78 = getelementptr inbounds i8, ptr %t77, i64 4
  %t79 = load i32, ptr %t78, align 4
  %t80 = sext i32 %t79 to i64
  %t81 = getelementptr inbounds i8, ptr %v91, i64 %t80
  %t82 = call i32 @"?h@V3@n2@@UEAAHXZ"(ptr %t81)
  %t83 = mul nsw i32 %t82, 23
  %t84 = add nsw i32 %t76, %t83
  %t85 = load ptr, ptr %v92, align 8
  %t86 = getelementptr inbounds i8, ptr %t85, i64 4
  %t87 = load i32, ptr %t86, align 4
  %t88 = sext i32 %t87 to i64
  %t89 = getelementptr inbounds i8, ptr %v92, i64 %t88
  %t90 = call i32 @"?h@V3@n2@@UEAAHXZ"(ptr %t89)
  %t91 = mul nsw i32 %t90, 29
  %t92 = add nsw i32 %t84, %t91
  %t93 = load ptr, ptr %v93, align 8
  %t94 = getelementptr inbounds i8, ptr %t93, i64 8
  %t95 = load i32, ptr %t94, align 4
  %t96 = add nsw i32 %t92, %t95
  %t97 = load ptr, ptr %v93, align 8
  %t98 = load ptr, ptr %t97, align 8
  %t99 = getelementptr inbounds i8, ptr %t98, i64 4
  %t100 = load i32, ptr %t99, align 4
  %t101 = sext i32 %t100 to i64
  %t102 = getelementptr inbounds i8, ptr %t97, i64 %t101
  %t103 = load ptr, ptr %t102, align 8
  %t104 = getelementptr inbounds ptr, ptr %t103, i64 0
  %t105 = load ptr, ptr %t104, align 8
  %t106 = call i32 %t105(ptr %t102)
  %t107 = mul nsw i32 %t106, 31
  %t108 = add nsw i32 %t96, %t107
  ret i32 %t108
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v95 = alloca i32, align 4
  store i32 7, ptr %v95, align 4
  %t0 = load i32, ptr %v95, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?run@n0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v95, align 4
  %t4 = load i32, ptr %v95, align 4
  %t5 = mul i32 %t4, 31
  %t6 = load i32, ptr @"?said@n0@@3IA", align 4
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v95, align 4
  %t8 = load i32, ptr %v95, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?run@n1@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v95, align 4
  %t12 = load i32, ptr %v95, align 4
  %t13 = mul i32 %t12, 31
  %t14 = load i32, ptr @"?said@n1@@3IA", align 4
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v95, align 4
  %t16 = load i32, ptr %v95, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?run@n2@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v95, align 4
  %t20 = load i32, ptr %v95, align 4
  ret i32 %t20
}

define linkonce_odr dso_local ptr @"??0A@n0@@QEAA@PEBDZZ"(ptr %this, ptr %a0, ...) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v27, align 8
  %t3 = sext i32 1 to i64
  %t4 = getelementptr inbounds i8, ptr %t2, i64 %t3
  %t5 = load i8, ptr %t4, align 1
  %t6 = sext i8 %t5 to i32
  store i32 %t6, ptr %t1, align 4
  %t7 = call i32 @"??$printf@$$V@n0@@YAHPEBD@Z"(ptr @.str.3)
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0A@n0@@QEAA@PEBDZZ" = comdat any

define linkonce_odr dso_local ptr @"??0M@n0@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 50, ptr %t1, align 4
  %t2 = call i32 @"??$printf@$$V@n0@@YAHPEBD@Z"(ptr @.str.4)
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0M@n0@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0D@n1@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  store ptr @"??_8D@n1@@7B@", ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t0, i64 16
  store ptr @"??_7V3@n1@@6B@", ptr %t2, align 8
  br label %L2
L2:
  %t3 = call ptr (ptr, i32, ptr, ...) @"??0A@n1@@QEAA@PEBDZZ"(ptr %t0, i32 0, ptr @.str.0, i32 3)
  %t4 = load ptr, ptr %t0, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = getelementptr inbounds i8, ptr %t0, i64 %t7
  store ptr @"??_7D@n1@@6B@", ptr %t8, align 8
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??0D@n1@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0A@n1@@QEAA@PEBDZZ"(ptr %this, i32 %is_most_derived, ptr %a0, ...) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v49 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v49, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  store ptr @"??_8A@n1@@7B@", ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t0, i64 16
  store ptr @"??_7V3@n1@@6B@", ptr %t2, align 8
  br label %L2
L2:
  %t3 = load ptr, ptr %t0, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = getelementptr inbounds i8, ptr %t0, i64 %t6
  store ptr @"??_7A@n1@@6B@", ptr %t7, align 8
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 8
  %t10 = load ptr, ptr %v49, align 8
  %t11 = sext i32 1 to i64
  %t12 = getelementptr inbounds i8, ptr %t10, i64 %t11
  %t13 = load i8, ptr %t12, align 1
  %t14 = sext i8 %t13 to i32
  store i32 %t14, ptr %t9, align 4
  %t15 = load ptr, ptr %this.addr, align 8
  ret ptr %t15
}

$"??0A@n1@@QEAA@PEBDZZ" = comdat any

define linkonce_odr dso_local i32 @"?h@V3@n1@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

$"?h@V3@n1@@UEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0D@n2@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  store ptr @"??_8D@n2@@7B@", ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t0, i64 16
  %t3 = call ptr @"??0V3@n2@@QEAA@H@Z"(ptr %t2, i32 1)
  br label %L2
L2:
  %t4 = call ptr (ptr, i32, ptr, i32, ...) @"??0A@n2@@QEAA@PEBDHZZ"(ptr %t0, i32 0, ptr @.str.0, i32 2, i32 7, i32 8)
  %t5 = load ptr, ptr %t0, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = getelementptr inbounds i8, ptr %t0, i64 %t8
  store ptr @"??_7D@n2@@6B@", ptr %t9, align 8
  %t10 = load ptr, ptr %this.addr, align 8
  %t11 = load ptr, ptr %this.addr, align 8
  ret ptr %t11
}

$"??0D@n2@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0A@n2@@QEAA@PEBDHZZ"(ptr %this, i32 %is_most_derived, ptr %a0, i32 %a1, ...) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v67 = alloca ptr, align 8
  %v68 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v67, align 8
  store i32 %a1, ptr %v68, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  store ptr @"??_8A@n2@@7B@", ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t0, i64 16
  %t3 = call ptr @"??0V3@n2@@QEAA@H@Z"(ptr %t2, i32 6)
  br label %L2
L2:
  %t4 = load ptr, ptr %t0, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = getelementptr inbounds i8, ptr %t0, i64 %t7
  store ptr @"??_7A@n2@@6B@", ptr %t8, align 8
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 8
  %t11 = load ptr, ptr %v67, align 8
  %t12 = sext i32 1 to i64
  %t13 = getelementptr inbounds i8, ptr %t11, i64 %t12
  %t14 = load i8, ptr %t13, align 1
  %t15 = sext i8 %t14 to i32
  store i32 %t15, ptr %t10, align 4
  %t16 = load ptr, ptr %this.addr, align 8
  %t17 = getelementptr inbounds i8, ptr %t16, i64 8
  %t18 = load i32, ptr %t17, align 4
  %t19 = mul nsw i32 %t18, 3
  %t20 = load i32, ptr %v68, align 4
  %t21 = add nsw i32 %t19, %t20
  %t22 = load ptr, ptr %this.addr, align 8
  %t23 = getelementptr inbounds i8, ptr %t22, i64 8
  store i32 %t21, ptr %t23, align 4
  %t24 = load ptr, ptr %this.addr, align 8
  ret ptr %t24
}

$"??0A@n2@@QEAA@PEBDHZZ" = comdat any

define linkonce_odr dso_local ptr @"??0A@n2@@QEAA@ZZ"(ptr %this, i32 %is_most_derived, ...) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  store ptr @"??_8A@n2@@7B@", ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t0, i64 16
  %t3 = call ptr @"??0V3@n2@@QEAA@H@Z"(ptr %t2, i32 1)
  br label %L2
L2:
  %t4 = load ptr, ptr %t0, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = getelementptr inbounds i8, ptr %t0, i64 %t7
  store ptr @"??_7A@n2@@6B@", ptr %t8, align 8
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 8
  store i32 4, ptr %t10, align 4
  %t11 = load ptr, ptr %this.addr, align 8
  ret ptr %t11
}

$"??0A@n2@@QEAA@ZZ" = comdat any

define linkonce_odr dso_local ptr @"??0D@n2@@QEAA@H@Z"(ptr %this, i32 %a0, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v78 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v78, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  store ptr @"??_8D@n2@@7B@", ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t0, i64 16
  %t3 = call ptr @"??0V3@n2@@QEAA@H@Z"(ptr %t2, i32 1)
  br label %L2
L2:
  %t4 = call ptr (ptr, i32, ...) @"??0A@n2@@QEAA@ZZ"(ptr %t0, i32 0)
  %t5 = load ptr, ptr %t0, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = getelementptr inbounds i8, ptr %t0, i64 %t8
  store ptr @"??_7D@n2@@6B@", ptr %t9, align 8
  %t10 = load ptr, ptr %this.addr, align 8
  %t11 = load ptr, ptr %this.addr, align 8
  ret ptr %t11
}

$"??0D@n2@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0A@n2@@QEAA@AEBU01@ZZ"(ptr %this, i32 %is_most_derived, ptr %a0, ...) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v71 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v71, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  store ptr @"??_8A@n2@@7B@", ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t0, i64 16
  %t3 = call ptr @"??0V3@n2@@QEAA@H@Z"(ptr %t2, i32 8)
  br label %L2
L2:
  %t4 = load ptr, ptr %t0, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = getelementptr inbounds i8, ptr %t0, i64 %t7
  store ptr @"??_7A@n2@@6B@", ptr %t8, align 8
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 8
  %t11 = load ptr, ptr %v71, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t13, 1
  store i32 %t14, ptr %t10, align 4
  %t15 = load ptr, ptr %this.addr, align 8
  ret ptr %t15
}

$"??0A@n2@@QEAA@AEBU01@ZZ" = comdat any

define linkonce_odr dso_local ptr @"??0D@n2@@QEAA@AEBU01@@Z"(ptr %this, ptr %a0, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v80 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v80, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  store ptr @"??_8D@n2@@7B@", ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t0, i64 16
  %t3 = call ptr @"??0V3@n2@@QEAA@H@Z"(ptr %t2, i32 1)
  br label %L2
L2:
  %t4 = load ptr, ptr %v80, align 8
  %t5 = call ptr (ptr, i32, ptr, ...) @"??0A@n2@@QEAA@AEBU01@ZZ"(ptr %t0, i32 0, ptr %t4)
  %t6 = load ptr, ptr %t0, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  %t8 = load i32, ptr %t7, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = getelementptr inbounds i8, ptr %t0, i64 %t9
  store ptr @"??_7D@n2@@6B@", ptr %t10, align 8
  %t11 = load ptr, ptr %this.addr, align 8
  %t12 = load ptr, ptr %this.addr, align 8
  ret ptr %t12
}

$"??0D@n2@@QEAA@AEBU01@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0D@n2@@QEAA@D@Z"(ptr %this, i8 %a0, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v82 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v82, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  store ptr @"??_8D@n2@@7B@", ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t0, i64 16
  %t3 = call ptr @"??0V3@n2@@QEAA@H@Z"(ptr %t2, i32 1)
  br label %L2
L2:
  %t4 = load i8, ptr %v82, align 1
  %t5 = call ptr (ptr, i32, i8, ...) @"??0A@n2@@QEAA@DZZ"(ptr %t0, i32 0, i8 %t4, i32 5)
  %t6 = load ptr, ptr %t0, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  %t8 = load i32, ptr %t7, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = getelementptr inbounds i8, ptr %t0, i64 %t9
  store ptr @"??_7D@n2@@6B@", ptr %t10, align 8
  %t11 = load ptr, ptr %this.addr, align 8
  %t12 = load ptr, ptr %this.addr, align 8
  ret ptr %t12
}

$"??0D@n2@@QEAA@D@Z" = comdat any

define linkonce_odr dso_local ptr @"??0A@n2@@QEAA@DZZ"(ptr %this, i32 %is_most_derived, i8 %a0, ...) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v73 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v73, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i8, ptr %v73, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = call ptr (ptr, i32, ptr, i32, ...) @"??0A@n2@@QEAA@PEBDHZZ"(ptr %t0, i32 %is_most_derived, ptr @.str.5, i32 %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0A@n2@@QEAA@DZZ" = comdat any

define linkonce_odr dso_local i32 @"?h@V3@n2@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?h@V3@n2@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$printf@$$V@n0@@YAHPEBD@Z"(ptr %a0) comdat {
L0:
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %v16, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v16, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v16, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n0@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  ret i32 0
}

$"??$printf@$$V@n0@@YAHPEBD@Z" = comdat any

define linkonce_odr dso_local ptr @"??0V3@n2@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v61 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v61, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7V3@n2@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %v61, align 4
  store i32 %t3, ptr %t2, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0V3@n2@@QEAA@H@Z" = comdat any

define internal void @"?say@n0@@YAXH@Z"(i32 %a0) {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr @"?said@n0@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v13, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n0@@3IA", align 4
  ret void
}

@"??_7V3@n1@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?h@V3@n1@@UEAAHXZ"], comdat, align 8

$"??_7V3@n1@@6B@" = comdat any

@"??_7D@n1@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?h@V3@n1@@UEAAHXZ"], comdat, align 8

$"??_7D@n1@@6B@" = comdat any

@"??_7A@n1@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?h@V3@n1@@UEAAHXZ"], comdat, align 8

$"??_7A@n1@@6B@" = comdat any

@"??_7D@n2@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?h@V3@n2@@UEAAHXZ"], comdat, align 8

$"??_7D@n2@@6B@" = comdat any

@"??_7A@n2@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?h@V3@n2@@UEAAHXZ"], comdat, align 8

$"??_7A@n2@@6B@" = comdat any

@"??_7V3@n2@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?h@V3@n2@@UEAAHXZ"], comdat, align 8

$"??_7V3@n2@@6B@" = comdat any

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

@.str.0 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"cd\00", align 1

@.str.2 = private unnamed_addr constant [3 x i8] c"xy\00", align 1

@.str.3 = private unnamed_addr constant [6 x i8] c"A... \00", align 1

@.str.4 = private unnamed_addr constant [2 x i8] c"M\00", align 1

@.str.5 = private unnamed_addr constant [3 x i8] c"de\00", align 1

$"??_8D@n1@@7B@" = comdat any

@"??_8D@n1@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 16], comdat, align 4

$"??_8A@n1@@7B@" = comdat any

@"??_8A@n1@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 16], comdat, align 4

$"??_8D@n2@@7B@" = comdat any

@"??_8D@n2@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 16], comdat, align 4

$"??_8A@n2@@7B@" = comdat any

@"??_8A@n2@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 16], comdat, align 4

