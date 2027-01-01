target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@n0@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$a@U?$Q@U?$C@$03@n0@@@n0@@U?$C@$02@2@@n0@@YAHU?$L@U?$Q@U?$C@$03@n0@@@n0@@U?$C@$02@2@@0@@Z"(i8 %t0)
  ret i32 %t1
}

define dso_local i32 @"?run@n1@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v71 = alloca i32, align 4
  %v72 = alloca i32, align 4
  %v73 = alloca i32, align 4
  %v75 = alloca [2 x i8], align 1
  store i32 2, ptr %v71, align 4
  store i32 3, ptr %v72, align 4
  store i32 0, ptr %v73, align 4
  store i32 1, ptr %v73, align 4
  %t0 = load i32, ptr %v73, align 4
  %t1 = add nsw i32 %t0, 2
  store i32 %t1, ptr %v73, align 4
  %t2 = load i32, ptr %v71, align 4
  %t3 = load i32, ptr %v72, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t2, %t4
  %t6 = load i32, ptr %v73, align 4
  %t7 = mul nsw i32 %t6, 100
  %t8 = add nsw i32 %t5, %t7
  %t9 = load i32, ptr @"static.74.0", align 4
  %t10 = mul nsw i32 %t9, 1000
  %t11 = add nsw i32 %t8, %t10
  %t12 = sext i32 10000 to i64
  %t13 = mul i64 2, %t12
  %t14 = sext i32 %t11 to i64
  %t15 = add i64 %t14, %t13
  %t16 = load i8, ptr %m0, align 1
  %t17 = call i32 @"??$f@U?$C@$00@n1@@@n1@@YAHU?$C@$00@0@@Z"(i8 %t16)
  %t18 = mul nsw i32 %t17, 100000
  %t19 = sext i32 %t18 to i64
  %t20 = add i64 %t15, %t19
  %t21 = load i8, ptr %m1, align 1
  %t22 = call i32 @"??$f@U?$Q@H@n1@@@n1@@YAHU?$Q@H@0@@Z"(i8 %t21)
  %t23 = mul nsw i32 %t22, 1000000
  %t24 = sext i32 %t23 to i64
  %t25 = add i64 %t20, %t24
  %t26 = trunc i64 %t25 to i32
  ret i32 %t26
}

define dso_local i32 @"?run@n2@@YAHXZ"() {
L0:
  %v97 = alloca [4 x i8], align 4
  %t0 = mul nsw i32 7, 100
  %t1 = add nsw i32 %t0, 12
  ret i32 %t1
}

define dso_local i32 @"?run@n3@@YAHXZ"() {
L0:
  ret i32 14
}

define dso_local i32 @"?run@n4@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 5, 10
  %t1 = call i32 @"??$f@W4E@n4@@@n4@@YAHW4E@0@@Z"(i32 0)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"??$f2@W4E@n4@@@n4@@YAHW4E@0@@Z"(i32 1)
  %t4 = mul nsw i32 %t3, 100
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local i32 @"?run@n5@@YAHXZ"() {
L0:
  %v147 = alloca i32, align 4
  store i32 0, ptr %v147, align 4
  store i32 1, ptr %v147, align 4
  %t0 = mul nsw i32 4, 10
  %t1 = load i32, ptr %v147, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?run@n6@@YAHXZ"() {
L0:
  %v160 = alloca i32, align 4
  store i32 0, ptr %v160, align 4
  store i32 1, ptr %v160, align 4
  %t0 = mul nsw i32 3, 10
  %t1 = load i32, ptr %v160, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?run@n7@@YAHXZ"() {
L0:
  %v177 = alloca i32, align 4
  %v178 = alloca [4 x i8], align 4
  store i32 0, ptr %v177, align 4
  store i32 1, ptr %v177, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v178, ptr align 4 @.const.1, i64 4, i1 false)
  %t0 = mul nsw i32 3, 10
  %t1 = load i32, ptr %v177, align 4
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"??$f@US@n7@@@n7@@YAHAEBUS@0@@Z"(ptr %v178)
  %t4 = mul nsw i32 %t3, 100
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v180 = alloca i32, align 4
  store i32 7, ptr %v180, align 4
  %t0 = load i32, ptr %v180, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?run@n0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v180, align 4
  %t4 = load i32, ptr %v180, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?run@n1@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v180, align 4
  %t8 = load i32, ptr %v180, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?run@n2@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v180, align 4
  %t12 = load i32, ptr %v180, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?run@n3@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v180, align 4
  %t16 = load i32, ptr %v180, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?run@n4@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v180, align 4
  %t20 = load i32, ptr %v180, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?run@n5@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v180, align 4
  %t24 = load i32, ptr %v180, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?run@n6@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v180, align 4
  %t28 = load i32, ptr %v180, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?run@n7@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v180, align 4
  %t32 = load i32, ptr %v180, align 4
  ret i32 %t32
}

define linkonce_odr dso_local i32 @"??$a@U?$Q@U?$C@$03@n0@@@n0@@U?$C@$02@2@@n0@@YAHU?$L@U?$Q@U?$C@$03@n0@@@n0@@U?$C@$02@2@@0@@Z"(i8 %a0) comdat {
L0:
  %v43 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v43, align 1
  ret i32 1
}

$"??$a@U?$Q@U?$C@$03@n0@@@n0@@U?$C@$02@2@@n0@@YAHU?$L@U?$Q@U?$C@$03@n0@@@n0@@U?$C@$02@2@@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@U?$C@$00@n1@@@n1@@YAHU?$C@$00@0@@Z"(i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v61 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v61, align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$g@$00@n1@@YAHU?$C@$00@0@@Z"(i8 %t0)
  ret i32 %t1
}

$"??$f@U?$C@$00@n1@@@n1@@YAHU?$C@$00@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@U?$Q@H@n1@@@n1@@YAHU?$Q@H@0@@Z"(i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v61 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v61, align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"?g@n1@@YAHU?$Q@H@1@@Z"(i8 %t0)
  ret i32 %t1
}

$"??$f@U?$Q@H@n1@@@n1@@YAHU?$Q@H@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@W4E@n4@@@n4@@YAHW4E@0@@Z"(i32 %a0) comdat {
L0:
  %v122 = alloca i32, align 4
  store i32 %a0, ptr %v122, align 4
  %t0 = load i32, ptr %v122, align 4
  %t1 = call i32 @"?g@n4@@YAHW4E@1@@Z"(i32 %t0)
  ret i32 %t1
}

$"??$f@W4E@n4@@@n4@@YAHW4E@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f2@W4E@n4@@@n4@@YAHW4E@0@@Z"(i32 %a0) comdat {
L0:
  %v126 = alloca i32, align 4
  store i32 %a0, ptr %v126, align 4
  %t0 = load i32, ptr %v126, align 4
  %t1 = call i32 @"?g@n4@@YAHW4E@1@@Z"(i32 %t0)
  %t2 = call i32 (...) @"?g@n4@@YAHZZ"(i32 1)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$f2@W4E@n4@@@n4@@YAHW4E@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@US@n7@@@n7@@YAHAEBUS@0@@Z"(ptr %a0) comdat {
L0:
  %v170 = alloca ptr, align 8
  store ptr %a0, ptr %v170, align 8
  %t0 = load ptr, ptr %v170, align 8
  %t1 = call i32 @"?g@n7@@YAHAEBUS@1@@Z"(ptr %t0)
  ret i32 %t1
}

$"??$f@US@n7@@@n7@@YAHAEBUS@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@$00@n1@@YAHU?$C@$00@0@@Z"(i8 %a0) comdat {
L0:
  %v65 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v65, align 1
  ret i32 2
}

$"??$g@$00@n1@@YAHU?$C@$00@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"?g@n1@@YAHU?$Q@H@1@@Z"(i8 %a0) comdat {
L0:
  %v68 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v68, align 1
  ret i32 3
}

$"?g@n1@@YAHU?$Q@H@1@@Z" = comdat any

define linkonce_odr dso_local i32 @"?g@n4@@YAHW4E@1@@Z"(i32 %a0) comdat {
L0:
  %v129 = alloca i32, align 4
  store i32 %a0, ptr %v129, align 4
  %t0 = load i32, ptr %v129, align 4
  %t1 = icmp eq i32 %t0, 1
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 5, %L1 ], [ 6, %L2 ]
  ret i32 %t2
}

$"?g@n4@@YAHW4E@1@@Z" = comdat any

define linkonce_odr dso_local i32 @"?g@n4@@YAHZZ"(...) comdat {
L0:
  ret i32 1
}

$"?g@n4@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"?g@n7@@YAHAEBUS@1@@Z"(ptr %a0) comdat {
L0:
  %v173 = alloca ptr, align 8
  store ptr %a0, ptr %v173, align 8
  %t0 = load ptr, ptr %v173, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?g@n7@@YAHAEBUS@1@@Z" = comdat any

@"static.74.0" = internal global i32 2, align 4

@.const.1 = private unnamed_addr constant [4 x i8] c"\08\00\00\00", align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

