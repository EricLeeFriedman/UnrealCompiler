target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?said@n0@@3IA" = internal global i32 0, align 4

@"?said@n1@@3IA" = internal global i32 0, align 4

@"?said@n2@@3IA" = internal global i32 0, align 4

define dso_local i32 @"?run@n0@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v47 = alloca [4 x i8], align 4
  %v48 = alloca [4 x i8], align 4
  %v49 = alloca [4 x i8], align 4
  %v50 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v47, i8 0, i64 4, i1 false)
  store i32 1, ptr %v47, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v48, i8 0, i64 4, i1 false)
  store i32 2, ptr %v48, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v49, i8 0, i64 4, i1 false)
  store i32 3, ptr %v49, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v50, i8 0, i64 4, i1 false)
  store i32 4, ptr %v50, align 4
  %t0 = call i32 @"??$t@AEAUN@n0@@AEBUM@2@@n0@@YAHAEAUN@0@AEBUM@0@@Z"(ptr %v50, ptr %v48)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  %t1 = call i32 @"??$t@AEBUN@n0@@UM@2@@n0@@YAHAEBUN@0@$$QEAUM@0@@Z"(ptr %v49, ptr %m0)
  %t2 = call i32 @"??$t@AEBUM@n0@@AEBUN@2@@n0@@YAHAEBUM@0@AEBUN@0@@Z"(ptr %v48, ptr %v49)
  %t3 = call i32 @"??$t@AEBUN@n0@@AEBUM@2@@n0@@YAHAEBUN@0@AEBUM@0@@Z"(ptr %v49, ptr %v48)
  %t4 = call i32 @"??$t@AEAUM@n0@@AEBUN@2@@n0@@YAHAEAUM@0@AEBUN@0@@Z"(ptr %v47, ptr %v49)
  %t5 = call i32 @"??$t@AEBUN@n0@@AEAUM@2@@n0@@YAHAEBUN@0@AEAUM@0@@Z"(ptr %v49, ptr %v47)
  %t6 = call i32 @"??$printf@HHHHHH@n0@@YAHPEBDHHHHHH@Z"(ptr @.str.0, i32 %t5, i32 %t4, i32 %t3, i32 %t2, i32 %t1, i32 %t0)
  ret i32 0
}

define dso_local i32 @"?run@n1@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v99 = alloca [4 x i8], align 4
  %v100 = alloca [4 x i8], align 4
  %v101 = alloca i32, align 4
  %v102 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v99, i8 0, i64 4, i1 false)
  store i32 1, ptr %v99, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v100, i8 0, i64 4, i1 false)
  store i32 2, ptr %v100, align 4
  store i32 0, ptr %v101, align 4
  store i32 0, ptr %v102, align 4
  %t0 = call i32 @"??$n@AEBW4A@n1@@AEAUM@2@@n1@@YAHAEBW4A@0@AEAUM@0@@Z"(ptr %v102, ptr %v99)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  %t1 = call i32 @"??$t@AEAW4A@n1@@UM@2@@n1@@YAHAEAW4A@0@$$QEAUM@0@@Z"(ptr %v101, ptr %m0)
  %t2 = call i32 @"??$t@AEBUM@n1@@AEAW4A@2@@n1@@YAHAEBUM@0@AEAW4A@0@@Z"(ptr %v100, ptr %v101)
  %t3 = call i32 @"??$t@AEAW4A@n1@@AEBUM@2@@n1@@YAHAEAW4A@0@AEBUM@0@@Z"(ptr %v101, ptr %v100)
  %t4 = call i32 @"??$t@AEAUM@n1@@AEBW4A@2@@n1@@YAHAEAUM@0@AEBW4A@0@@Z"(ptr %v99, ptr %v102)
  %t5 = call i32 @"??$t@AEBW4A@n1@@AEAUM@2@@n1@@YAHAEBW4A@0@AEAUM@0@@Z"(ptr %v102, ptr %v99)
  %t6 = call i32 @"??$printf@HHHHHH@n1@@YAHPEBDHHHHHH@Z"(ptr @.str.0, i32 %t5, i32 %t4, i32 %t3, i32 %t2, i32 %t1, i32 %t0)
  ret i32 0
}

define dso_local i32 @"?run@n2@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [1 x i8], align 1
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [1 x i8], align 1
  %m10 = alloca [4 x i8], align 4
  %m11 = alloca [1 x i8], align 1
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 1
  call void @"??$f@UD@n2@@@n2@@YAXAEBUD@0@AEBH@Z"(ptr %m1, ptr %m0)
  store i32 1, ptr %m2, align 4
  %t1 = getelementptr inbounds i8, ptr %m3, i64 1
  call void @"??$f@UD1@n2@@@n2@@YAXAEBUD1@0@AEBH@Z"(ptr %m3, ptr %m2)
  store i32 1, ptr %m4, align 4
  %t2 = getelementptr inbounds i8, ptr %m5, i64 1
  call void @"??$f@UD2@n2@@@n2@@YAXAEBUD2@0@AEBH@Z"(ptr %m5, ptr %m4)
  store i32 1, ptr %m6, align 4
  %t3 = getelementptr inbounds i8, ptr %m7, i64 1
  call void @"??$f@UD3@n2@@@n2@@YAXAEBUD3@0@AEBH@Z"(ptr %m7, ptr %m6)
  store i32 1, ptr %m8, align 4
  %t4 = getelementptr inbounds i8, ptr %m9, i64 1
  call void @"??$f@UD4@n2@@@n2@@YAXAEBUD4@0@AEBH@Z"(ptr %m9, ptr %m8)
  store i32 1, ptr %m10, align 4
  %t5 = getelementptr inbounds i8, ptr %m11, i64 1
  call void @"??$f@UD5@n2@@@n2@@YAXAEBUD5@0@AEBH@Z"(ptr %m11, ptr %m10)
  ret i32 0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v189 = alloca i32, align 4
  store i32 7, ptr %v189, align 4
  %t0 = load i32, ptr %v189, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?run@n0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v189, align 4
  %t4 = load i32, ptr %v189, align 4
  %t5 = mul i32 %t4, 31
  %t6 = load i32, ptr @"?said@n0@@3IA", align 4
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v189, align 4
  %t8 = load i32, ptr %v189, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?run@n1@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v189, align 4
  %t12 = load i32, ptr %v189, align 4
  %t13 = mul i32 %t12, 31
  %t14 = load i32, ptr @"?said@n1@@3IA", align 4
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v189, align 4
  %t16 = load i32, ptr %v189, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?run@n2@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v189, align 4
  %t20 = load i32, ptr %v189, align 4
  %t21 = mul i32 %t20, 31
  %t22 = load i32, ptr @"?said@n2@@3IA", align 4
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v189, align 4
  %t24 = load i32, ptr %v189, align 4
  ret i32 %t24
}

define linkonce_odr dso_local i32 @"??$t@AEAUN@n0@@AEBUM@2@@n0@@YAHAEAUN@0@AEBUM@0@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v42 = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  store ptr %a1, ptr %v43, align 8
  %t0 = sub nsw i32 0, 1
  ret i32 %t0
}

$"??$t@AEAUN@n0@@AEBUM@2@@n0@@YAHAEAUN@0@AEBUM@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$t@AEBUN@n0@@UM@2@@n0@@YAHAEBUN@0@$$QEAUM@0@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v42 = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  store ptr %a1, ptr %v43, align 8
  %t0 = load ptr, ptr %v43, align 8
  %t1 = load ptr, ptr %v42, align 8
  %t2 = call i32 @"??$?8UN@n0@@UM@1@@n0@@YA?AUR@0@AEBUN@0@$$QEAUM@0@@Z"(ptr %t1, ptr %t0)
  store i32 %t2, ptr %m0, align 4
  %t3 = load i32, ptr %m0, align 4
  ret i32 %t3
}

$"??$t@AEBUN@n0@@UM@2@@n0@@YAHAEBUN@0@$$QEAUM@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$t@AEBUM@n0@@AEBUN@2@@n0@@YAHAEBUM@0@AEBUN@0@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v42 = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  store ptr %a1, ptr %v43, align 8
  %t0 = load ptr, ptr %v43, align 8
  %t1 = load ptr, ptr %v42, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %t1, i64 4, i1 false)
  %t2 = load i32, ptr %m0, align 4
  %t3 = call i32 @"??$?8AEBUN@n0@@@n0@@YA?AUR@0@UM@0@AEBUN@0@@Z"(i32 %t2, ptr %t0)
  store i32 %t3, ptr %m1, align 4
  %t4 = load i32, ptr %m1, align 4
  ret i32 %t4
}

$"??$t@AEBUM@n0@@AEBUN@2@@n0@@YAHAEBUM@0@AEBUN@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$t@AEBUN@n0@@AEBUM@2@@n0@@YAHAEBUN@0@AEBUM@0@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v42 = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  store ptr %a1, ptr %v43, align 8
  %t0 = load ptr, ptr %v43, align 8
  %t1 = load ptr, ptr %v42, align 8
  %t2 = call i32 @"??$?8UN@n0@@AEBUM@1@@n0@@YA?AUR@0@AEBUN@0@AEBUM@0@@Z"(ptr %t1, ptr %t0)
  store i32 %t2, ptr %m0, align 4
  %t3 = load i32, ptr %m0, align 4
  ret i32 %t3
}

$"??$t@AEBUN@n0@@AEBUM@2@@n0@@YAHAEBUN@0@AEBUM@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$t@AEAUM@n0@@AEBUN@2@@n0@@YAHAEAUM@0@AEBUN@0@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v42 = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  store ptr %a1, ptr %v43, align 8
  %t0 = load ptr, ptr %v43, align 8
  %t1 = load ptr, ptr %v42, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %t1, i64 4, i1 false)
  %t2 = load i32, ptr %m0, align 4
  %t3 = call i32 @"??$?8AEBUN@n0@@@n0@@YA?AUR@0@UM@0@AEBUN@0@@Z"(i32 %t2, ptr %t0)
  store i32 %t3, ptr %m1, align 4
  %t4 = load i32, ptr %m1, align 4
  ret i32 %t4
}

$"??$t@AEAUM@n0@@AEBUN@2@@n0@@YAHAEAUM@0@AEBUN@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$t@AEBUN@n0@@AEAUM@2@@n0@@YAHAEBUN@0@AEAUM@0@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v42 = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  store ptr %a1, ptr %v43, align 8
  %t0 = load ptr, ptr %v43, align 8
  %t1 = load ptr, ptr %v42, align 8
  %t2 = call i32 @"??$?8UN@n0@@AEAUM@1@@n0@@YA?AUR@0@AEBUN@0@AEAUM@0@@Z"(ptr %t1, ptr %t0)
  store i32 %t2, ptr %m0, align 4
  %t3 = load i32, ptr %m0, align 4
  ret i32 %t3
}

$"??$t@AEBUN@n0@@AEAUM@2@@n0@@YAHAEBUN@0@AEAUM@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@HHHHHH@n0@@YAHPEBDHHHHHH@Z"(ptr %a0, i32 %a1, i32 %a2, i32 %a3, i32 %a4, i32 %a5, i32 %a6) comdat {
L0:
  %v16 = alloca ptr, align 8
  %v191 = alloca i32, align 4
  %v192 = alloca i32, align 4
  %v193 = alloca i32, align 4
  %v194 = alloca i32, align 4
  %v195 = alloca i32, align 4
  %v196 = alloca i32, align 4
  store ptr %a0, ptr %v16, align 8
  store i32 %a1, ptr %v191, align 4
  store i32 %a2, ptr %v192, align 4
  store i32 %a3, ptr %v193, align 4
  store i32 %a4, ptr %v194, align 4
  store i32 %a5, ptr %v195, align 4
  store i32 %a6, ptr %v196, align 4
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
  %t8 = load i32, ptr %v191, align 4
  call void @"?say@n0@@YAXH@Z"(i32 %t8)
  %t9 = load i32, ptr %v192, align 4
  call void @"?say@n0@@YAXH@Z"(i32 %t9)
  %t10 = load i32, ptr %v193, align 4
  call void @"?say@n0@@YAXH@Z"(i32 %t10)
  %t11 = load i32, ptr %v194, align 4
  call void @"?say@n0@@YAXH@Z"(i32 %t11)
  %t12 = load i32, ptr %v195, align 4
  call void @"?say@n0@@YAXH@Z"(i32 %t12)
  %t13 = load i32, ptr %v196, align 4
  call void @"?say@n0@@YAXH@Z"(i32 %t13)
  ret i32 0
}

$"??$printf@HHHHHH@n0@@YAHPEBDHHHHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$n@AEBW4A@n1@@AEAUM@2@@n1@@YAHAEBW4A@0@AEAUM@0@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v94 = alloca ptr, align 8
  %v95 = alloca ptr, align 8
  store ptr %a0, ptr %v94, align 8
  store ptr %a1, ptr %v95, align 8
  %t0 = sub nsw i32 0, 1
  ret i32 %t0
}

$"??$n@AEBW4A@n1@@AEAUM@2@@n1@@YAHAEBW4A@0@AEAUM@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$t@AEAW4A@n1@@UM@2@@n1@@YAHAEAW4A@0@$$QEAUM@0@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v88 = alloca ptr, align 8
  %v89 = alloca ptr, align 8
  store ptr %a0, ptr %v88, align 8
  store ptr %a1, ptr %v89, align 8
  %t0 = load ptr, ptr %v89, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %t0, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  %t2 = load ptr, ptr %v88, align 8
  %t3 = call zeroext i1 @"??$?8AEAW4A@n1@@@n1@@YA_NAEAW4A@0@UM@0@@Z"(ptr %t2, i32 %t1)
  %t4 = zext i1 %t3 to i32
  ret i32 %t4
}

$"??$t@AEAW4A@n1@@UM@2@@n1@@YAHAEAW4A@0@$$QEAUM@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$t@AEBUM@n1@@AEAW4A@2@@n1@@YAHAEBUM@0@AEAW4A@0@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v88 = alloca ptr, align 8
  %v89 = alloca ptr, align 8
  store ptr %a0, ptr %v88, align 8
  store ptr %a1, ptr %v89, align 8
  %t0 = load ptr, ptr %v88, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %t0, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  %t2 = load ptr, ptr %v89, align 8
  %t3 = call zeroext i1 @"??$?8AEAW4A@n1@@@n1@@YA_NAEAW4A@0@UM@0@@Z"(ptr %t2, i32 %t1)
  %t4 = zext i1 %t3 to i32
  ret i32 %t4
}

$"??$t@AEBUM@n1@@AEAW4A@2@@n1@@YAHAEBUM@0@AEAW4A@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$t@AEAW4A@n1@@AEBUM@2@@n1@@YAHAEAW4A@0@AEBUM@0@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v88 = alloca ptr, align 8
  %v89 = alloca ptr, align 8
  store ptr %a0, ptr %v88, align 8
  store ptr %a1, ptr %v89, align 8
  %t0 = load ptr, ptr %v89, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %t0, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  %t2 = load ptr, ptr %v88, align 8
  %t3 = call zeroext i1 @"??$?8AEAW4A@n1@@@n1@@YA_NAEAW4A@0@UM@0@@Z"(ptr %t2, i32 %t1)
  %t4 = zext i1 %t3 to i32
  ret i32 %t4
}

$"??$t@AEAW4A@n1@@AEBUM@2@@n1@@YAHAEAW4A@0@AEBUM@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$t@AEAUM@n1@@AEBW4A@2@@n1@@YAHAEAUM@0@AEBW4A@0@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v88 = alloca ptr, align 8
  %v89 = alloca ptr, align 8
  store ptr %a0, ptr %v88, align 8
  store ptr %a1, ptr %v89, align 8
  %t0 = sub nsw i32 0, 1
  ret i32 %t0
}

$"??$t@AEAUM@n1@@AEBW4A@2@@n1@@YAHAEAUM@0@AEBW4A@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$t@AEBW4A@n1@@AEAUM@2@@n1@@YAHAEBW4A@0@AEAUM@0@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v88 = alloca ptr, align 8
  %v89 = alloca ptr, align 8
  store ptr %a0, ptr %v88, align 8
  store ptr %a1, ptr %v89, align 8
  %t0 = sub nsw i32 0, 1
  ret i32 %t0
}

$"??$t@AEBW4A@n1@@AEAUM@2@@n1@@YAHAEBW4A@0@AEAUM@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@HHHHHH@n1@@YAHPEBDHHHHHH@Z"(ptr %a0, i32 %a1, i32 %a2, i32 %a3, i32 %a4, i32 %a5, i32 %a6) comdat {
L0:
  %v56 = alloca ptr, align 8
  %v191 = alloca i32, align 4
  %v192 = alloca i32, align 4
  %v193 = alloca i32, align 4
  %v194 = alloca i32, align 4
  %v195 = alloca i32, align 4
  %v196 = alloca i32, align 4
  store ptr %a0, ptr %v56, align 8
  store i32 %a1, ptr %v191, align 4
  store i32 %a2, ptr %v192, align 4
  store i32 %a3, ptr %v193, align 4
  store i32 %a4, ptr %v194, align 4
  store i32 %a5, ptr %v195, align 4
  store i32 %a6, ptr %v196, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v56, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v56, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v56, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n1@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i32, ptr %v191, align 4
  call void @"?say@n1@@YAXH@Z"(i32 %t8)
  %t9 = load i32, ptr %v192, align 4
  call void @"?say@n1@@YAXH@Z"(i32 %t9)
  %t10 = load i32, ptr %v193, align 4
  call void @"?say@n1@@YAXH@Z"(i32 %t10)
  %t11 = load i32, ptr %v194, align 4
  call void @"?say@n1@@YAXH@Z"(i32 %t11)
  %t12 = load i32, ptr %v195, align 4
  call void @"?say@n1@@YAXH@Z"(i32 %t12)
  %t13 = load i32, ptr %v196, align 4
  call void @"?say@n1@@YAXH@Z"(i32 %t13)
  ret i32 0
}

$"??$printf@HHHHHH@n1@@YAHPEBDHHHHHH@Z" = comdat any

define linkonce_odr dso_local void @"??$f@UD@n2@@@n2@@YAXAEBUD@0@AEBH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v183 = alloca ptr, align 8
  %v184 = alloca ptr, align 8
  store ptr %a0, ptr %v183, align 8
  store ptr %a1, ptr %v184, align 8
  %t0 = load ptr, ptr %v183, align 8
  %t1 = load ptr, ptr %v184, align 8
  %t2 = call i32 @"??$g@AEBH@B0@n2@@QEBAHAEBH@Z"(ptr %t0, ptr %t1)
  %t3 = call i32 @"??$printf@H@n2@@YAHPEBDH@Z"(ptr @.str.1, i32 %t2)
  ret void
}

$"??$f@UD@n2@@@n2@@YAXAEBUD@0@AEBH@Z" = comdat any

define linkonce_odr dso_local void @"??$f@UD1@n2@@@n2@@YAXAEBUD1@0@AEBH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v183 = alloca ptr, align 8
  %v184 = alloca ptr, align 8
  store ptr %a0, ptr %v183, align 8
  store ptr %a1, ptr %v184, align 8
  %t0 = load ptr, ptr %v183, align 8
  %t1 = load ptr, ptr %v184, align 8
  %t2 = call i32 @"??$g@AEBH@B0@n2@@QEBAHAEBH@Z"(ptr %t0, ptr %t1)
  %t3 = call i32 @"??$printf@H@n2@@YAHPEBDH@Z"(ptr @.str.1, i32 %t2)
  ret void
}

$"??$f@UD1@n2@@@n2@@YAXAEBUD1@0@AEBH@Z" = comdat any

define linkonce_odr dso_local void @"??$f@UD2@n2@@@n2@@YAXAEBUD2@0@AEBH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v183 = alloca ptr, align 8
  %v184 = alloca ptr, align 8
  store ptr %a0, ptr %v183, align 8
  store ptr %a1, ptr %v184, align 8
  %t0 = load ptr, ptr %v183, align 8
  %t1 = load ptr, ptr %v184, align 8
  %t2 = call i32 @"??$g@AEBH@S@n2@@QEGBAHAEBH@Z"(ptr %t0, ptr %t1)
  %t3 = call i32 @"??$printf@H@n2@@YAHPEBDH@Z"(ptr @.str.1, i32 %t2)
  ret void
}

$"??$f@UD2@n2@@@n2@@YAXAEBUD2@0@AEBH@Z" = comdat any

define linkonce_odr dso_local void @"??$f@UD3@n2@@@n2@@YAXAEBUD3@0@AEBH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v183 = alloca ptr, align 8
  %v184 = alloca ptr, align 8
  store ptr %a0, ptr %v183, align 8
  store ptr %a1, ptr %v184, align 8
  %t0 = call i32 @"??$printf@$$V@n2@@YAHPEBD@Z"(ptr @.str.2)
  ret void
}

$"??$f@UD3@n2@@@n2@@YAXAEBUD3@0@AEBH@Z" = comdat any

define linkonce_odr dso_local void @"??$f@UD4@n2@@@n2@@YAXAEBUD4@0@AEBH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v183 = alloca ptr, align 8
  %v184 = alloca ptr, align 8
  store ptr %a0, ptr %v183, align 8
  store ptr %a1, ptr %v184, align 8
  %t0 = call i32 @"??$printf@$$V@n2@@YAHPEBD@Z"(ptr @.str.2)
  ret void
}

$"??$f@UD4@n2@@@n2@@YAXAEBUD4@0@AEBH@Z" = comdat any

define linkonce_odr dso_local void @"??$f@UD5@n2@@@n2@@YAXAEBUD5@0@AEBH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v183 = alloca ptr, align 8
  %v184 = alloca ptr, align 8
  store ptr %a0, ptr %v183, align 8
  store ptr %a1, ptr %v184, align 8
  %t0 = call i32 @"??$printf@$$V@n2@@YAHPEBD@Z"(ptr @.str.2)
  ret void
}

$"??$f@UD5@n2@@@n2@@YAXAEBUD5@0@AEBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?8UN@n0@@UM@1@@n0@@YA?AUR@0@AEBUN@0@$$QEAUM@0@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v31 = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  store ptr %a1, ptr %v32, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 18, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

$"??$?8UN@n0@@UM@1@@n0@@YA?AUR@0@AEBUN@0@$$QEAUM@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?8AEBUN@n0@@@n0@@YA?AUR@0@UM@0@AEBUN@0@@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v36 = alloca [4 x i8], align 4
  %v37 = alloca ptr, align 8
  store i32 %a0, ptr %v36, align 4
  store ptr %a1, ptr %v37, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 19, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

$"??$?8AEBUN@n0@@@n0@@YA?AUR@0@UM@0@AEBUN@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?8UN@n0@@AEBUM@1@@n0@@YA?AUR@0@AEBUN@0@AEBUM@0@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v31 = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  store ptr %a1, ptr %v32, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 18, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

$"??$?8UN@n0@@AEBUM@1@@n0@@YA?AUR@0@AEBUN@0@AEBUM@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?8UN@n0@@AEAUM@1@@n0@@YA?AUR@0@AEBUN@0@AEAUM@0@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v31 = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  store ptr %a1, ptr %v32, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 18, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

$"??$?8UN@n0@@AEAUM@1@@n0@@YA?AUR@0@AEBUN@0@AEAUM@0@@Z" = comdat any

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

define linkonce_odr dso_local zeroext i1 @"??$?8AEAW4A@n1@@@n1@@YA_NAEAW4A@0@UM@0@@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v82 = alloca ptr, align 8
  %v83 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v82, align 8
  store i32 %a1, ptr %v83, align 4
  ret i1 false
}

$"??$?8AEAW4A@n1@@@n1@@YA_NAEAW4A@0@UM@0@@Z" = comdat any

define internal void @"?say@n1@@YAXH@Z"(i32 %a0) {
L0:
  %v53 = alloca i32, align 4
  store i32 %a0, ptr %v53, align 4
  %t0 = load i32, ptr @"?said@n1@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v53, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n1@@3IA", align 4
  ret void
}

define linkonce_odr dso_local i32 @"??$g@AEBH@B0@n2@@QEBAHAEBH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v121 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v121, align 8
  ret i32 5
}

$"??$g@AEBH@B0@n2@@QEBAHAEBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@H@n2@@YAHPEBDH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v108 = alloca ptr, align 8
  %v191 = alloca i32, align 4
  store ptr %a0, ptr %v108, align 8
  store i32 %a1, ptr %v191, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v108, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v108, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v108, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n2@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i32, ptr %v191, align 4
  call void @"?say@n2@@YAXH@Z"(i32 %t8)
  ret i32 0
}

$"??$printf@H@n2@@YAHPEBDH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@AEBH@S@n2@@QEGBAHAEBH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v147 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v147, align 8
  ret i32 5
}

$"??$g@AEBH@S@n2@@QEGBAHAEBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@$$V@n2@@YAHPEBD@Z"(ptr %a0) comdat {
L0:
  %v108 = alloca ptr, align 8
  store ptr %a0, ptr %v108, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %v108, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v108, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v108, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n2@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  ret i32 0
}

$"??$printf@$$V@n2@@YAHPEBD@Z" = comdat any

define internal void @"?say@n2@@YAXH@Z"(i32 %a0) {
L0:
  %v105 = alloca i32, align 4
  store i32 %a0, ptr %v105, align 4
  %t0 = load i32, ptr @"?said@n2@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v105, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n2@@3IA", align 4
  ret void
}

@.str.0 = private unnamed_addr constant [18 x i8] c"%d %d %d %d %d %d\00", align 1

@.str.1 = private unnamed_addr constant [4 x i8] c"%d \00", align 1

@.str.2 = private unnamed_addr constant [3 x i8] c"- \00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

