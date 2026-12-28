target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?g@@YAHNH@Z"(double %a0, i32 %a1) {
L0:
  %v36 = alloca double, align 8
  %v37 = alloca i32, align 4
  store double %a0, ptr %v36, align 8
  store i32 %a1, ptr %v37, align 4
  ret i32 5
}

define dso_local i32 @"?references@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [4 x i8], align 4
  %v129 = alloca ptr, align 8
  %v133 = alloca ptr, align 8
  %v136 = alloca ptr, align 8
  %v139 = alloca ptr, align 8
  %v140 = alloca [8 x i8], align 8
  %v141 = alloca i8, align 1
  %v142 = alloca i32, align 4
  store ptr @"??$taken@H$$QEAHD@@YAH$$QEAH$$QEAD@Z", ptr %v129, align 8
  store ptr @"??$taken@HHAEADJ@@YAH$$QEAHAEAD$$QEAJ@Z", ptr %v133, align 8
  store ptr @"??$both@H$$QEAHD@@YAH$$QEAH$$QEAD@Z", ptr %v136, align 8
  store ptr @"??$both@HAEAHUS@@@@YAHAEAH$$QEAUS@@@Z", ptr %v139, align 8
  call void @"??$set@US@@@?$Holder@H$00$$QEAHAEADJ@@QEAAXXZ"(ptr %v140)
  %t0 = trunc i32 3 to i8
  store i8 %t0, ptr %v141, align 1
  store i32 0, ptr %v142, align 4
  %t1 = load ptr, ptr %v129, align 8
  store i8 97, ptr %m0, align 1
  store i32 1, ptr %m1, align 4
  %t2 = call i32 %t1(ptr %m1, ptr %m0)
  %t3 = load ptr, ptr %v133, align 8
  store i32 2, ptr %m2, align 4
  store i32 1, ptr %m3, align 4
  %t4 = call i32 %t3(ptr %m3, ptr %v141, ptr %m2)
  %t5 = mul nsw i32 %t4, 3
  %t6 = add nsw i32 %t2, %t5
  %t7 = load ptr, ptr %v136, align 8
  store i8 97, ptr %m4, align 1
  store i32 1, ptr %m5, align 4
  %t8 = call i32 %t7(ptr %m5, ptr %m4)
  %t9 = mul nsw i32 %t8, 7
  %t10 = add nsw i32 %t6, %t9
  %t11 = load ptr, ptr %v139, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m6, i8 0, i64 4, i1 false)
  %t12 = call i32 %t11(ptr %v142, ptr %m6)
  %t13 = mul nsw i32 %t12, 11
  %t14 = add nsw i32 %t10, %t13
  %t15 = load ptr, ptr %v140, align 8
  store i32 6, ptr %m7, align 4
  store i32 5, ptr %m8, align 4
  %t16 = call i32 %t15(ptr null, ptr %m8, ptr %v141, ptr %m7)
  %t17 = mul nsw i32 %t16, 13
  %t18 = add nsw i32 %t14, %t17
  ret i32 %t18
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v147 = alloca ptr, align 8
  %v149 = alloca ptr, align 8
  %v152 = alloca ptr, align 8
  %v153 = alloca i32, align 4
  %v154 = alloca [4 x i8], align 4
  %v155 = alloca [4 x i8], align 4
  %v156 = alloca [4 x i8], align 4
  %v157 = alloca [1 x i8], align 1
  %v159 = alloca ptr, align 8
  %v161 = alloca ptr, align 8
  %v164 = alloca ptr, align 8
  %v165 = alloca ptr, align 8
  store ptr @"??$count@HHD@@YAHHHD@Z", ptr %v147, align 8
  store ptr @"??$count@H@@YAHH@Z", ptr %v149, align 8
  store ptr @"??$g@DH@@YAHDH@Z", ptr %v152, align 8
  %t0 = load ptr, ptr %v147, align 8
  %t1 = call i32 %t0(i32 1, i32 2, i8 97)
  %t2 = mul nsw i32 %t1, 3
  %t3 = load ptr, ptr %v149, align 8
  %t4 = call i32 %t3(i32 1)
  %t5 = mul nsw i32 %t4, 5
  %t6 = add nsw i32 %t2, %t5
  %t7 = load ptr, ptr %v152, align 8
  %t8 = call i32 %t7(i8 97, i32 1)
  %t9 = mul nsw i32 %t8, 7
  %t10 = add nsw i32 %t6, %t9
  store i32 %t10, ptr %v153, align 4
  %t11 = call ptr @"??0Fn@@QEAA@P6AHH@Z@Z"(ptr %v154, ptr @"??$g@H@@YAHH@Z")
  %t12 = call ptr @"??0Fn@@QEAA@P6AHPEBUS@@@Z@Z"(ptr %v155, ptr @"??$g@PEBUS@@@@YAHPEBUS@@@Z")
  %t13 = call ptr @"??0Fn@@QEAA@P6AHPEAUS@@@Z@Z"(ptr %v156, ptr @"??$g@PEAUS@@@@YAHPEAUS@@@Z")
  %t14 = load i32, ptr %v153, align 4
  %t15 = mul nsw i32 %t14, 3
  %t16 = load i32, ptr %v154, align 4
  %t17 = add nsw i32 %t15, %t16
  %t18 = load i32, ptr %v155, align 4
  %t19 = mul nsw i32 %t18, 5
  %t20 = add nsw i32 %t17, %t19
  %t21 = load i32, ptr %v156, align 4
  %t22 = mul nsw i32 %t21, 11
  %t23 = add nsw i32 %t20, %t22
  store i32 %t23, ptr %v153, align 4
  store ptr @"??$m@HJ@?$Box@H$00@@QEAAHJ@Z", ptr %v159, align 8
  store ptr @"??$m@H@?$Box@H$00@@QEBAHH@Z", ptr %v161, align 8
  store ptr @"??$m@H@?$Box@H$00@@SAHHH@Z", ptr %v164, align 8
  %t24 = load i32, ptr %v153, align 4
  %t25 = mul nsw i32 %t24, 3
  %t26 = load ptr, ptr %v159, align 8
  %t27 = call i32 %t26(ptr %v157, i32 4)
  %t28 = add nsw i32 %t25, %t27
  %t29 = load ptr, ptr %v161, align 8
  %t30 = call i32 %t29(ptr %v157, i32 5)
  %t31 = mul nsw i32 %t30, 5
  %t32 = add nsw i32 %t28, %t31
  %t33 = load ptr, ptr %v164, align 8
  %t34 = call i32 %t33(i32 6, i32 7)
  %t35 = mul nsw i32 %t34, 11
  %t36 = add nsw i32 %t32, %t35
  store i32 %t36, ptr %v153, align 4
  %t37 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 8)
  store ptr @"??$g@US@@@@YAHPEAUS@@@Z", ptr %t37, align 8
  store ptr %t37, ptr %v165, align 8
  %t38 = load i32, ptr %v153, align 4
  %t39 = mul nsw i32 %t38, 3
  %t40 = load ptr, ptr %v165, align 8
  %t41 = load ptr, ptr %t40, align 8
  %t42 = call i32 %t41(ptr null)
  %t43 = add nsw i32 %t39, %t42
  %t44 = call i32 @"??$g@US@@@@YAHPEBUS@@@Z"(ptr null)
  %t45 = mul nsw i32 %t44, 5
  %t46 = add nsw i32 %t43, %t45
  %t47 = trunc i32 1 to i16
  %t48 = trunc i32 1 to i16
  %t49 = call i32 @"??$g@FF@@YAHFF@Z"(i16 %t48, i16 %t47)
  %t50 = mul nsw i32 %t49, 11
  %t51 = add nsw i32 %t46, %t50
  store i32 %t51, ptr %v153, align 4
  %t52 = load ptr, ptr %v165, align 8
  %t53 = icmp ne ptr %t52, null
  br i1 %t53, label %L1, label %L2
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %t52, i64 8)
  br label %L2
L2:
  %t54 = load i32, ptr %v153, align 4
  %t55 = mul nsw i32 %t54, 3
  %t56 = call i32 @"?references@@YAHXZ"()
  %t57 = add nsw i32 %t55, %t56
  store i32 %t57, ptr %v153, align 4
  %t58 = load i32, ptr %v153, align 4
  %t59 = mul nsw i32 %t58, 3
  %t60 = call i32 @"??$size_of_result@P6AJH@Z@@YAHP6AJH@Z@Z"(ptr @"??$twice@H@@YAJH@Z")
  %t61 = add nsw i32 %t59, %t60
  %t62 = call i32 @"??$size_of_result@P6AJ_J@Z@@YAHP6AJ_J@Z@Z"(ptr @"??$twice@_J@@YAJ_J@Z")
  %t63 = mul nsw i32 %t62, 5
  %t64 = add nsw i32 %t61, %t63
  %t65 = icmp eq ptr @"??$twice@H@@YAJH@Z", null
  br i1 %t65, label %L3, label %L4
L3:
  br label %L5
L4:
  br label %L5
L5:
  %t66 = phi ptr [ null, %L3 ], [ @"??$count@D@@YAHD@Z", %L4 ]
  %t67 = call i32 @"??$with@D@@YAHP6AHD@ZD@Z"(ptr %t66, i8 97)
  %t68 = add nsw i32 %t64, %t67
  %t69 = call i32 @"??$in_a_template@H@@YAHH@Z"(i32 6)
  %t70 = mul nsw i32 %t69, 11
  %t71 = add nsw i32 %t68, %t70
  ret i32 %t71
}

define linkonce_odr dso_local i32 @"??$taken@H$$QEAHD@@YAH$$QEAH$$QEAD@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v171 = alloca ptr, align 8
  %v172 = alloca ptr, align 8
  store ptr %a0, ptr %v171, align 8
  store ptr %a1, ptr %v172, align 8
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$taken@H$$QEAHD@@YAH$$QEAH$$QEAD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$taken@HHAEADJ@@YAH$$QEAHAEAD$$QEAJ@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v171 = alloca ptr, align 8
  %v172 = alloca ptr, align 8
  %v173 = alloca ptr, align 8
  store ptr %a0, ptr %v171, align 8
  store ptr %a1, ptr %v172, align 8
  store ptr %a2, ptr %v173, align 8
  %t0 = trunc i64 3 to i32
  ret i32 %t0
}

$"??$taken@HHAEADJ@@YAH$$QEAHAEAD$$QEAJ@Z" = comdat any

define linkonce_odr dso_local i32 @"??$both@H$$QEAHD@@YAH$$QEAH$$QEAD@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v102 = alloca ptr, align 8
  %v103 = alloca ptr, align 8
  store ptr %a0, ptr %v102, align 8
  store ptr %a1, ptr %v103, align 8
  %t0 = sext i32 10 to i64
  %t1 = mul i64 4, %t0
  %t2 = add i64 %t1, 1
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"??$both@H$$QEAHD@@YAH$$QEAH$$QEAD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$both@HAEAHUS@@@@YAHAEAH$$QEAUS@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v102 = alloca ptr, align 8
  %v103 = alloca ptr, align 8
  store ptr %a0, ptr %v102, align 8
  store ptr %a1, ptr %v103, align 8
  %t0 = sext i32 10 to i64
  %t1 = mul i64 4, %t0
  %t2 = add i64 %t1, 4
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"??$both@HAEAHUS@@@@YAHAEAH$$QEAUS@@@Z" = comdat any

define linkonce_odr dso_local void @"??$set@US@@@?$Holder@H$00$$QEAHAEADJ@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??$called@US@@H$00$$QEAHAEADJ@@YAHPEAX$$QEAHAEAD$$QEAJ@Z", ptr %t0, align 8
  ret void
}

$"??$set@US@@@?$Holder@H$00$$QEAHAEADJ@@QEAAXXZ" = comdat any

define linkonce_odr dso_local i32 @"??$count@HHD@@YAHHHD@Z"(i32 %a0, i32 %a1, i8 %a2) comdat {
L0:
  %v171 = alloca i32, align 4
  %v172 = alloca i32, align 4
  %v173 = alloca i8, align 1
  store i32 %a0, ptr %v171, align 4
  store i32 %a1, ptr %v172, align 4
  store i8 %a2, ptr %v173, align 1
  %t0 = sext i32 10 to i64
  %t1 = mul i64 3, %t0
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

$"??$count@HHD@@YAHHHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$count@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v171 = alloca i32, align 4
  store i32 %a0, ptr %v171, align 4
  %t0 = sext i32 10 to i64
  %t1 = mul i64 1, %t0
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

$"??$count@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@DH@@YAHDH@Z"(i8 %a0, i32 %a1) comdat {
L0:
  %v24 = alloca i8, align 1
  %v25 = alloca i32, align 4
  store i8 %a0, ptr %v24, align 1
  store i32 %a1, ptr %v25, align 4
  ret i32 2
}

$"??$g@DH@@YAHDH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v19 = alloca i32, align 4
  store i32 %a0, ptr %v19, align 4
  ret i32 1
}

$"??$g@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Fn@@QEAA@P6AHH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v43, align 8
  %t3 = call i32 %t2(i32 1)
  %t4 = add nsw i32 %t3, 100
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Fn@@QEAA@P6AHH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@PEBUS@@@@YAHPEBUS@@@Z"(ptr %a0) comdat {
L0:
  %v19 = alloca ptr, align 8
  store ptr %a0, ptr %v19, align 8
  ret i32 1
}

$"??$g@PEBUS@@@@YAHPEBUS@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Fn@@QEAA@P6AHPEBUS@@@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v49 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v49, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v49, align 8
  %t3 = call i32 %t2(ptr null)
  %t4 = add nsw i32 %t3, 300
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Fn@@QEAA@P6AHPEBUS@@@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@PEAUS@@@@YAHPEAUS@@@Z"(ptr %a0) comdat {
L0:
  %v19 = alloca ptr, align 8
  store ptr %a0, ptr %v19, align 8
  ret i32 1
}

$"??$g@PEAUS@@@@YAHPEAUS@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Fn@@QEAA@P6AHPEAUS@@@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v46, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v46, align 8
  %t3 = call i32 %t2(ptr null)
  %t4 = add nsw i32 %t3, 200
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Fn@@QEAA@P6AHPEAUS@@@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$m@HJ@?$Box@H$00@@QEAAHJ@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v58 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v58, align 4
  %t0 = load i32, ptr %v58, align 4
  %t1 = add nsw i32 %t0, 1000
  ret i32 %t1
}

$"??$m@HJ@?$Box@H$00@@QEAAHJ@Z" = comdat any

define linkonce_odr dso_local i32 @"??$m@H@?$Box@H$00@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v62 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v62, align 4
  %t0 = load i32, ptr %v62, align 4
  %t1 = add nsw i32 %t0, 2000
  ret i32 %t1
}

$"??$m@H@?$Box@H$00@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$m@H@?$Box@H$00@@SAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v66 = alloca i32, align 4
  %v67 = alloca i32, align 4
  store i32 %a0, ptr %v66, align 4
  store i32 %a1, ptr %v67, align 4
  %t0 = load i32, ptr %v66, align 4
  %t1 = load i32, ptr %v67, align 4
  %t2 = add nsw i32 %t0, %t1
  %t3 = add nsw i32 %t2, 3000
  ret i32 %t3
}

$"??$m@H@?$Box@H$00@@SAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@US@@@@YAHPEAUS@@@Z"(ptr %a0) comdat {
L0:
  %v33 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  ret i32 4
}

$"??$g@US@@@@YAHPEAUS@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@US@@@@YAHPEBUS@@@Z"(ptr %a0) comdat {
L0:
  %v29 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  ret i32 3
}

$"??$g@US@@@@YAHPEBUS@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@FF@@YAHFF@Z"(i16 %a0, i16 %a1) comdat {
L0:
  %v24 = alloca i16, align 2
  %v25 = alloca i16, align 2
  store i16 %a0, ptr %v24, align 2
  store i16 %a1, ptr %v25, align 2
  ret i32 2
}

$"??$g@FF@@YAHFF@Z" = comdat any

define linkonce_odr dso_local i32 @"??$twice@H@@YAJH@Z"(i32 %a0) comdat {
L0:
  %v81 = alloca i32, align 4
  store i32 %a0, ptr %v81, align 4
  %t0 = load i32, ptr %v81, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

$"??$twice@H@@YAJH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$size_of_result@P6AJH@Z@@YAHP6AJH@Z@Z"(ptr %a0) comdat {
L0:
  %v71 = alloca ptr, align 8
  store ptr %a0, ptr %v71, align 8
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

$"??$size_of_result@P6AJH@Z@@YAHP6AJH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$twice@_J@@YAJ_J@Z"(i64 %a0) comdat {
L0:
  %v81 = alloca i64, align 8
  store i64 %a0, ptr %v81, align 8
  %t0 = load i64, ptr %v81, align 8
  %t1 = sext i32 2 to i64
  %t2 = mul nsw i64 %t0, %t1
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"??$twice@_J@@YAJ_J@Z" = comdat any

define linkonce_odr dso_local i32 @"??$size_of_result@P6AJ_J@Z@@YAHP6AJ_J@Z@Z"(ptr %a0) comdat {
L0:
  %v71 = alloca ptr, align 8
  store ptr %a0, ptr %v71, align 8
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

$"??$size_of_result@P6AJ_J@Z@@YAHP6AJ_J@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$count@D@@YAHD@Z"(i8 %a0) comdat {
L0:
  %v171 = alloca i8, align 1
  store i8 %a0, ptr %v171, align 1
  %t0 = sext i32 10 to i64
  %t1 = mul i64 1, %t0
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

$"??$count@D@@YAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$with@D@@YAHP6AHD@ZD@Z"(ptr %a0, i8 %a1) comdat {
L0:
  %v76 = alloca ptr, align 8
  %v77 = alloca i8, align 1
  store ptr %a0, ptr %v76, align 8
  store i8 %a1, ptr %v77, align 1
  %t0 = load ptr, ptr %v76, align 8
  %t1 = load i8, ptr %v77, align 1
  %t2 = call i32 %t0(i8 %t1)
  %t3 = add nsw i32 %t2, 7
  ret i32 %t3
}

$"??$with@D@@YAHP6AHD@ZD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$in_a_template@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v85 = alloca i32, align 4
  %v90 = alloca ptr, align 8
  %v92 = alloca ptr, align 8
  %v93 = alloca ptr, align 8
  store i32 %a0, ptr %v85, align 4
  store ptr @"??$count@HH@@YAHHH@Z", ptr %v90, align 8
  store ptr @"??$g@H@@YAHPEAH@Z", ptr %v92, align 8
  store ptr @"??$twice@H@@YAJH@Z", ptr %v93, align 8
  %t0 = load ptr, ptr %v90, align 8
  %t1 = load i32, ptr %v85, align 4
  %t2 = call i32 %t0(i32 %t1, i32 1)
  %t3 = load ptr, ptr %v92, align 8
  %t4 = call i32 %t3(ptr %v85)
  %t5 = add nsw i32 %t2, %t4
  %t6 = load ptr, ptr %v93, align 8
  %t7 = load i32, ptr %v85, align 4
  %t8 = call i32 %t6(i32 %t7)
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t5, %t9
  ret i32 %t10
}

$"??$in_a_template@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$called@US@@H$00$$QEAHAEADJ@@YAHPEAX$$QEAHAEAD$$QEAJ@Z"(ptr %a0, ptr %a1, ptr %a2, ptr %a3) comdat {
L0:
  %v110 = alloca ptr, align 8
  %v171 = alloca ptr, align 8
  %v172 = alloca ptr, align 8
  %v173 = alloca ptr, align 8
  store ptr %a0, ptr %v110, align 8
  store ptr %a1, ptr %v171, align 8
  store ptr %a2, ptr %v172, align 8
  store ptr %a3, ptr %v173, align 8
  %t0 = load ptr, ptr %v171, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 0, %t1
  %t3 = load ptr, ptr %v172, align 8
  %t4 = load i8, ptr %t3, align 1
  %t5 = sext i8 %t4 to i32
  %t6 = add nsw i32 %t2, %t5
  %t7 = load ptr, ptr %v173, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t6, %t8
  %t10 = sext i32 %t9 to i64
  %t11 = add i64 4, %t10
  %t12 = trunc i64 %t11 to i32
  ret i32 %t12
}

$"??$called@US@@H$00$$QEAHAEADJ@@YAHPEAX$$QEAHAEAD$$QEAJ@Z" = comdat any

define linkonce_odr dso_local i32 @"??$count@HH@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v171 = alloca i32, align 4
  %v172 = alloca i32, align 4
  store i32 %a0, ptr %v171, align 4
  store i32 %a1, ptr %v172, align 4
  %t0 = sext i32 10 to i64
  %t1 = mul i64 2, %t0
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

$"??$count@HH@@YAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@H@@YAHPEAH@Z"(ptr %a0) comdat {
L0:
  %v33 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  ret i32 4
}

$"??$g@H@@YAHPEAH@Z" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

