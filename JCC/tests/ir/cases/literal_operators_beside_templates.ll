target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?said@n0@@3IA" = internal global i32 0, align 4

@"?said@n1@@3IA" = internal global i32 0, align 4

@"?said@n2@@3IA" = internal global i32 0, align 4

@"?said@n3@@3IA" = internal global i32 0, align 4

@"?said@n4@@3IA" = internal global i32 0, align 4

@"?said@n5@@3IA" = internal global i32 0, align 4

@"?said@n6@@3IA" = internal global i32 0, align 4

@"?said@n7@@3IA" = internal global i32 0, align 4

@"?said@n8@@3IA" = internal global i32 0, align 4

define dso_local i32 @"?run@n0@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$?__K_a@$2U?$Str@$02@n0@@3D0GB@@0GC@@0A@@@@@n0@@YAHXZ"()
  %t1 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.0, i32 %t0)
  ret i32 0
}

define dso_local i32 @"?run@n1@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$?__K_a@$2U?$Str@$02@n1@@3D0GB@@0GC@@0A@@@@@n1@@YAHXZ"()
  %t1 = call i32 @"??$printf@H@n1@@YAHPEBDH@Z"(ptr @.str.0, i32 %t0)
  ret i32 0
}

define dso_local i32 @"?run@n2@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$?__K_a@$2U?$Str@$02@n2@@3D0GB@@0GC@@0A@@@@@n2@@YAHXZ"()
  %t1 = call i32 @"??$printf@H@n2@@YAHPEBDH@Z"(ptr @.str.0, i32 %t0)
  ret i32 0
}

define dso_local i32 @"?run@n3@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$?__K_a@$0DF@$0DD@@n3@@YAHXZ"()
  %t1 = call i32 @"??$printf@H@n3@@YAHPEBDH@Z"(ptr @.str.0, i32 %t0)
  ret i32 0
}

define dso_local i32 @"?run@n4@@YAHXZ"() {
L0:
  %t0 = call i32 @"??__K_a@n4@@YAHPEBD_K@Z"(ptr @.str.1, i64 2)
  %t1 = call i32 @"??$printf@H@n4@@YAHPEBDH@Z"(ptr @.str.0, i32 %t0)
  ret i32 0
}

define dso_local i32 @"?run@n5@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$?__K_a@$0DF@$0CO@$0DD@@n5@@YAHXZ"()
  %t1 = call i32 @"??$printf@H@n5@@YAHPEBDH@Z"(ptr @.str.0, i32 %t0)
  ret i32 0
}

define dso_local i32 @"?run@n6@@YAHXZ"() {
L0:
  %t0 = call i32 @"??__K_a@n6@@YAHPEB_W_K@Z"(ptr @.str.2, i64 2)
  %t1 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.0, i32 %t0)
  ret i32 0
}

define dso_local i32 @"?run@n7@@YAHXZ"() {
L0:
  %t0 = call i32 @"??__K_a@n7@@YAHPEB_Q_K@Z"(ptr @.str.1, i64 2)
  %t1 = call i32 @"??$printf@H@n7@@YAHPEBDH@Z"(ptr @.str.0, i32 %t0)
  ret i32 0
}

define dso_local i32 @"?run@n8@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@H@n8@@YAHH@Z"(i32 1)
  %t1 = call i32 @"??$printf@H@n8@@YAHPEBDH@Z"(ptr @.str.0, i32 %t0)
  ret i32 0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v248 = alloca i32, align 4
  store i32 7, ptr %v248, align 4
  %t0 = load i32, ptr %v248, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?run@n0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v248, align 4
  %t4 = load i32, ptr %v248, align 4
  %t5 = mul i32 %t4, 31
  %t6 = load i32, ptr @"?said@n0@@3IA", align 4
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v248, align 4
  %t8 = load i32, ptr %v248, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?run@n1@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v248, align 4
  %t12 = load i32, ptr %v248, align 4
  %t13 = mul i32 %t12, 31
  %t14 = load i32, ptr @"?said@n1@@3IA", align 4
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v248, align 4
  %t16 = load i32, ptr %v248, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?run@n2@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v248, align 4
  %t20 = load i32, ptr %v248, align 4
  %t21 = mul i32 %t20, 31
  %t22 = load i32, ptr @"?said@n2@@3IA", align 4
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v248, align 4
  %t24 = load i32, ptr %v248, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?run@n3@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v248, align 4
  %t28 = load i32, ptr %v248, align 4
  %t29 = mul i32 %t28, 31
  %t30 = load i32, ptr @"?said@n3@@3IA", align 4
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v248, align 4
  %t32 = load i32, ptr %v248, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?run@n4@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v248, align 4
  %t36 = load i32, ptr %v248, align 4
  %t37 = mul i32 %t36, 31
  %t38 = load i32, ptr @"?said@n4@@3IA", align 4
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v248, align 4
  %t40 = load i32, ptr %v248, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?run@n5@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v248, align 4
  %t44 = load i32, ptr %v248, align 4
  %t45 = mul i32 %t44, 31
  %t46 = load i32, ptr @"?said@n5@@3IA", align 4
  %t47 = add i32 %t45, %t46
  store i32 %t47, ptr %v248, align 4
  %t48 = load i32, ptr %v248, align 4
  %t49 = mul i32 %t48, 31
  %t50 = call i32 @"?run@n6@@YAHXZ"()
  %t51 = add i32 %t49, %t50
  store i32 %t51, ptr %v248, align 4
  %t52 = load i32, ptr %v248, align 4
  %t53 = mul i32 %t52, 31
  %t54 = load i32, ptr @"?said@n6@@3IA", align 4
  %t55 = add i32 %t53, %t54
  store i32 %t55, ptr %v248, align 4
  %t56 = load i32, ptr %v248, align 4
  %t57 = mul i32 %t56, 31
  %t58 = call i32 @"?run@n7@@YAHXZ"()
  %t59 = add i32 %t57, %t58
  store i32 %t59, ptr %v248, align 4
  %t60 = load i32, ptr %v248, align 4
  %t61 = mul i32 %t60, 31
  %t62 = load i32, ptr @"?said@n7@@3IA", align 4
  %t63 = add i32 %t61, %t62
  store i32 %t63, ptr %v248, align 4
  %t64 = load i32, ptr %v248, align 4
  %t65 = mul i32 %t64, 31
  %t66 = call i32 @"?run@n8@@YAHXZ"()
  %t67 = add i32 %t65, %t66
  store i32 %t67, ptr %v248, align 4
  %t68 = load i32, ptr %v248, align 4
  %t69 = mul i32 %t68, 31
  %t70 = load i32, ptr @"?said@n8@@3IA", align 4
  %t71 = add i32 %t69, %t70
  store i32 %t71, ptr %v248, align 4
  %t72 = load i32, ptr %v248, align 4
  ret i32 %t72
}

define linkonce_odr dso_local i32 @"??$?__K_a@$2U?$Str@$02@n0@@3D0GB@@0GC@@0A@@@@@n0@@YAHXZ"() comdat {
L0:
  %t0 = mul nsw i32 3, 100
  %t1 = add nsw i32 2, %t0
  %t2 = sext i32 0 to i64
  %t3 = getelementptr inbounds i8, ptr @"??__N2U?$Str@$02@n0@@3D0GB@@0GC@@0A@@@@@", i64 %t2
  %t4 = load i8, ptr %t3, align 1
  %t5 = sext i8 %t4 to i32
  %t6 = add nsw i32 %t1, %t5
  ret i32 %t6
}

$"??$?__K_a@$2U?$Str@$02@n0@@3D0GB@@0GC@@0A@@@@@n0@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v16 = alloca ptr, align 8
  %v250 = alloca i32, align 4
  store ptr %a0, ptr %v16, align 8
  store i32 %a1, ptr %v250, align 4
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
  %t8 = load i32, ptr %v250, align 4
  call void @"?say@n0@@YAXH@Z"(i32 %t8)
  ret i32 0
}

$"??$printf@H@n0@@YAHPEBDH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?__K_a@$2U?$Str@$02@n1@@3D0GB@@0GC@@0A@@@@@n1@@YAHXZ"() comdat {
L0:
  %t0 = mul nsw i32 3, 100
  %t1 = add nsw i32 2, %t0
  %t2 = sext i32 0 to i64
  %t3 = getelementptr inbounds i8, ptr @"??__N2U?$Str@$02@n1@@3D0GB@@0GC@@0A@@@@@", i64 %t2
  %t4 = load i8, ptr %t3, align 1
  %t5 = sext i8 %t4 to i32
  %t6 = add nsw i32 %t1, %t5
  ret i32 %t6
}

$"??$?__K_a@$2U?$Str@$02@n1@@3D0GB@@0GC@@0A@@@@@n1@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$printf@H@n1@@YAHPEBDH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v41 = alloca ptr, align 8
  %v250 = alloca i32, align 4
  store ptr %a0, ptr %v41, align 8
  store i32 %a1, ptr %v250, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v41, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v41, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v41, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n1@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i32, ptr %v250, align 4
  call void @"?say@n1@@YAXH@Z"(i32 %t8)
  ret i32 0
}

$"??$printf@H@n1@@YAHPEBDH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?__K_a@$2U?$Str@$02@n2@@3D0GB@@0GC@@0A@@@@@n2@@YAHXZ"() comdat {
L0:
  %t0 = mul nsw i32 3, 100
  %t1 = add nsw i32 2, %t0
  %t2 = sext i32 0 to i64
  %t3 = getelementptr inbounds i8, ptr @"??__N2U?$Str@$02@n2@@3D0GB@@0GC@@0A@@@@@", i64 %t2
  %t4 = load i8, ptr %t3, align 1
  %t5 = sext i8 %t4 to i32
  %t6 = add nsw i32 %t1, %t5
  ret i32 %t6
}

$"??$?__K_a@$2U?$Str@$02@n2@@3D0GB@@0GC@@0A@@@@@n2@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$printf@H@n2@@YAHPEBDH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v66 = alloca ptr, align 8
  %v250 = alloca i32, align 4
  store ptr %a0, ptr %v66, align 8
  store i32 %a1, ptr %v250, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v66, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v66, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v66, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n2@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i32, ptr %v250, align 4
  call void @"?say@n2@@YAXH@Z"(i32 %t8)
  ret i32 0
}

$"??$printf@H@n2@@YAHPEBDH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?__K_a@$0DF@$0DD@@n3@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$?__K_a@$0DF@$0DD@@n3@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$printf@H@n3@@YAHPEBDH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v92 = alloca ptr, align 8
  %v250 = alloca i32, align 4
  store ptr %a0, ptr %v92, align 8
  store i32 %a1, ptr %v250, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v92, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v92, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v92, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n3@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i32, ptr %v250, align 4
  call void @"?say@n3@@YAXH@Z"(i32 %t8)
  ret i32 0
}

$"??$printf@H@n3@@YAHPEBDH@Z" = comdat any

define linkonce_odr dso_local i32 @"??__K_a@n4@@YAHPEBD_K@Z"(ptr %a0, i64 %a1) comdat {
L0:
  %v135 = alloca ptr, align 8
  %v136 = alloca i64, align 8
  store ptr %a0, ptr %v135, align 8
  store i64 %a1, ptr %v136, align 8
  %t0 = load i64, ptr %v136, align 8
  %t1 = trunc i64 %t0 to i32
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 1, %t2
  %t4 = load ptr, ptr %v135, align 8
  %t5 = sext i32 0 to i64
  %t6 = getelementptr inbounds i8, ptr %t4, i64 %t5
  %t7 = load i8, ptr %t6, align 1
  %t8 = sext i8 %t7 to i32
  %t9 = add nsw i32 %t3, %t8
  ret i32 %t9
}

$"??__K_a@n4@@YAHPEBD_K@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@H@n4@@YAHPEBDH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v118 = alloca ptr, align 8
  %v250 = alloca i32, align 4
  store ptr %a0, ptr %v118, align 8
  store i32 %a1, ptr %v250, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v118, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v118, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v118, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n4@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i32, ptr %v250, align 4
  call void @"?say@n4@@YAXH@Z"(i32 %t8)
  ret i32 0
}

$"??$printf@H@n4@@YAHPEBDH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?__K_a@$0DF@$0CO@$0DD@@n5@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 3 to i32
  ret i32 %t0
}

$"??$?__K_a@$0DF@$0CO@$0DD@@n5@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$printf@H@n5@@YAHPEBDH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v144 = alloca ptr, align 8
  %v250 = alloca i32, align 4
  store ptr %a0, ptr %v144, align 8
  store i32 %a1, ptr %v250, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v144, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v144, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v144, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n5@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i32, ptr %v250, align 4
  call void @"?say@n5@@YAXH@Z"(i32 %t8)
  ret i32 0
}

$"??$printf@H@n5@@YAHPEBDH@Z" = comdat any

define linkonce_odr dso_local i32 @"??__K_a@n6@@YAHPEB_W_K@Z"(ptr %a0, i64 %a1) comdat {
L0:
  %v184 = alloca ptr, align 8
  %v185 = alloca i64, align 8
  store ptr %a0, ptr %v184, align 8
  store i64 %a1, ptr %v185, align 8
  ret i32 5
}

$"??__K_a@n6@@YAHPEB_W_K@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v170 = alloca ptr, align 8
  %v250 = alloca i32, align 4
  store ptr %a0, ptr %v170, align 8
  store i32 %a1, ptr %v250, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v170, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v170, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v170, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n6@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i32, ptr %v250, align 4
  call void @"?say@n6@@YAXH@Z"(i32 %t8)
  ret i32 0
}

$"??$printf@H@n6@@YAHPEBDH@Z" = comdat any

define linkonce_odr dso_local i32 @"??__K_a@n7@@YAHPEB_Q_K@Z"(ptr %a0, i64 %a1) comdat {
L0:
  %v210 = alloca ptr, align 8
  %v211 = alloca i64, align 8
  store ptr %a0, ptr %v210, align 8
  store i64 %a1, ptr %v211, align 8
  ret i32 5
}

$"??__K_a@n7@@YAHPEB_Q_K@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@H@n7@@YAHPEBDH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v196 = alloca ptr, align 8
  %v250 = alloca i32, align 4
  store ptr %a0, ptr %v196, align 8
  store i32 %a1, ptr %v250, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v196, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v196, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v196, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n7@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i32, ptr %v250, align 4
  call void @"?say@n7@@YAXH@Z"(i32 %t8)
  ret i32 0
}

$"??$printf@H@n7@@YAHPEBDH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@H@n8@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v243 = alloca i32, align 4
  store i32 %a0, ptr %v243, align 4
  %t0 = call i32 @"??__K_a@n8@@YAHPEB_Q_K@Z"(ptr @.str.1, i64 2)
  %t1 = sext i32 %t0 to i64
  %t2 = add i64 %t1, 4
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"??$f@H@n8@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@H@n8@@YAHPEBDH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v222 = alloca ptr, align 8
  %v250 = alloca i32, align 4
  store ptr %a0, ptr %v222, align 8
  store i32 %a1, ptr %v250, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v222, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v222, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v222, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n8@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i32, ptr %v250, align 4
  call void @"?say@n8@@YAXH@Z"(i32 %t8)
  ret i32 0
}

$"??$printf@H@n8@@YAHPEBDH@Z" = comdat any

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

define internal void @"?say@n1@@YAXH@Z"(i32 %a0) {
L0:
  %v38 = alloca i32, align 4
  store i32 %a0, ptr %v38, align 4
  %t0 = load i32, ptr @"?said@n1@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v38, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n1@@3IA", align 4
  ret void
}

define internal void @"?say@n2@@YAXH@Z"(i32 %a0) {
L0:
  %v63 = alloca i32, align 4
  store i32 %a0, ptr %v63, align 4
  %t0 = load i32, ptr @"?said@n2@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v63, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n2@@3IA", align 4
  ret void
}

define internal void @"?say@n3@@YAXH@Z"(i32 %a0) {
L0:
  %v89 = alloca i32, align 4
  store i32 %a0, ptr %v89, align 4
  %t0 = load i32, ptr @"?said@n3@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v89, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n3@@3IA", align 4
  ret void
}

define internal void @"?say@n4@@YAXH@Z"(i32 %a0) {
L0:
  %v115 = alloca i32, align 4
  store i32 %a0, ptr %v115, align 4
  %t0 = load i32, ptr @"?said@n4@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v115, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n4@@3IA", align 4
  ret void
}

define internal void @"?say@n5@@YAXH@Z"(i32 %a0) {
L0:
  %v141 = alloca i32, align 4
  store i32 %a0, ptr %v141, align 4
  %t0 = load i32, ptr @"?said@n5@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v141, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n5@@3IA", align 4
  ret void
}

define internal void @"?say@n6@@YAXH@Z"(i32 %a0) {
L0:
  %v167 = alloca i32, align 4
  store i32 %a0, ptr %v167, align 4
  %t0 = load i32, ptr @"?said@n6@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v167, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n6@@3IA", align 4
  ret void
}

define internal void @"?say@n7@@YAXH@Z"(i32 %a0) {
L0:
  %v193 = alloca i32, align 4
  store i32 %a0, ptr %v193, align 4
  %t0 = load i32, ptr @"?said@n7@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v193, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n7@@3IA", align 4
  ret void
}

define linkonce_odr dso_local i32 @"??__K_a@n8@@YAHPEB_Q_K@Z"(ptr %a0, i64 %a1) comdat {
L0:
  %v236 = alloca ptr, align 8
  %v237 = alloca i64, align 8
  store ptr %a0, ptr %v236, align 8
  store i64 %a1, ptr %v237, align 8
  ret i32 5
}

$"??__K_a@n8@@YAHPEB_Q_K@Z" = comdat any

define internal void @"?say@n8@@YAXH@Z"(i32 %a0) {
L0:
  %v219 = alloca i32, align 4
  store i32 %a0, ptr %v219, align 4
  %t0 = load i32, ptr @"?said@n8@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v219, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n8@@3IA", align 4
  ret void
}

@.str.0 = private unnamed_addr constant [3 x i8] c"%d\00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.2 = private unnamed_addr constant [3 x i16] [i16 97, i16 98, i16 0], align 2

$"??__N2U?$Str@$02@n0@@3D0GB@@0GC@@0A@@@@@" = comdat any

@"??__N2U?$Str@$02@n0@@3D0GB@@0GC@@0A@@@@@" = linkonce_odr dso_local constant [3 x i8] c"ab\00", comdat, align 1

$"??__N2U?$Str@$02@n1@@3D0GB@@0GC@@0A@@@@@" = comdat any

@"??__N2U?$Str@$02@n1@@3D0GB@@0GC@@0A@@@@@" = linkonce_odr dso_local constant [3 x i8] c"ab\00", comdat, align 1

$"??__N2U?$Str@$02@n2@@3D0GB@@0GC@@0A@@@@@" = comdat any

@"??__N2U?$Str@$02@n2@@3D0GB@@0GC@@0A@@@@@" = linkonce_odr dso_local constant [3 x i8] c"ab\00", comdat, align 1

