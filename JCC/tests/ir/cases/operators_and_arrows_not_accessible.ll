target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?said@n0@@3IA" = internal global i32 0, align 4

@"?said@n1@@3IA" = internal global i32 0, align 4

@"?said@n2@@3IA" = internal global i32 0, align 4

@"?said@n3@@3IA" = internal global i32 0, align 4

@"?said@n4@@3IA" = internal global i32 0, align 4

@"?said@n5@@3IA" = internal global i32 0, align 4

define internal void @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v67 = alloca i32, align 4
  store i32 %a0, ptr %v67, align 4
  ret void
}

define dso_local i32 @"?run@n0@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v66 = alloca [1 x i8], align 1
  call void @"??$p@UA@n0@@@n0@@YAXXZ"()
  call void @"??$p@UB@n0@@@n0@@YAXXZ"()
  call void @"??$p@UD@n0@@@n0@@YAXXZ"()
  call void @"??$p@UE@n0@@@n0@@YAXXZ"()
  call void @"??$p@UF@n0@@@n0@@YAXXZ"()
  call void @"??$p@H@n0@@YAXXZ"()
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v66, ptr align 1 %m0, i64 1, i1 false)
  call void @"??$p@V<lambda_1>@?1??run@n0@@YAHXZ@@n0@@YAXXZ"()
  ret i32 0
}

define dso_local i32 @"?run@n1@@YAHXZ"() {
L0:
  call void @"??$p@UA@n1@@@n1@@YAXXZ"()
  call void @"??$p@UB@n1@@@n1@@YAXXZ"()
  call void @"??$p@UC@n1@@@n1@@YAXXZ"()
  call void @"??$p@UD@n1@@@n1@@YAXXZ"()
  call void @"??$p@$$CBUB@n1@@@n1@@YAXXZ"()
  call void @"??$p@$$CBUA@n1@@@n1@@YAXXZ"()
  ret i32 0
}

define dso_local i32 @"?run@n2@@YAHXZ"() {
L0:
  call void @"??$p@UC0@n2@@@n2@@YAXXZ"()
  call void @"??$p@$$CBUC0@n2@@@n2@@YAXXZ"()
  call void @"??$p@UC1@n2@@@n2@@YAXXZ"()
  call void @"??$p@AEBUC1@n2@@@n2@@YAXXZ"()
  call void @"??$p@AEAUC2@n2@@@n2@@YAXXZ"()
  call void @"??$p@$$CBUC2@n2@@@n2@@YAXXZ"()
  call void @"??$p@UC3@n2@@@n2@@YAXXZ"()
  call void @"??$p@UC4@n2@@@n2@@YAXXZ"()
  call void @"??$p@$$CBUC4@n2@@@n2@@YAXXZ"()
  call void @"??$p@UC5@n2@@@n2@@YAXXZ"()
  call void @"??$p@AEAUC5@n2@@@n2@@YAXXZ"()
  call void @"??$p@UC6@n2@@@n2@@YAXXZ"()
  call void @"??$p@$$CBUC6@n2@@@n2@@YAXXZ"()
  ret i32 0
}

define dso_local i32 @"?run@n3@@YAHXZ"() {
L0:
  call void @"??$p@AEAUA@n3@@PEBD@n3@@YAXXZ"()
  call void @"??$p@AEAUA@n3@@AEAU12@@n3@@YAXXZ"()
  call void @"??$p@$$A6AHXZAEAUA@n3@@@n3@@YAXXZ"()
  call void @"??$p@AEAUB@n3@@D@n3@@YAXXZ"()
  call void @"??$p@AEAUB@n3@@AEAU12@@n3@@YAXXZ"()
  call void @"??$p@AEAUC@n3@@D@n3@@YAXXZ"()
  call void @"??$p@UC@n3@@U12@@n3@@YAXXZ"()
  ret i32 0
}

define dso_local i32 @"?run@n4@@YAHXZ"() {
L0:
  call void @"??$p@AEAUC1@n4@@@n4@@YAXXZ"()
  call void @"??$p@UC2@n4@@@n4@@YAXXZ"()
  call void @"??$p@AEBUC2@n4@@@n4@@YAXXZ"()
  call void @"??$p@US0@n4@@@n4@@YAXXZ"()
  call void @"??$p@H@n4@@YAXXZ"()
  ret i32 0
}

define dso_local i32 @"?run@n5@@YAHXZ"() {
L0:
  call void @"??$p@UC1@n5@@@n5@@YAXXZ"()
  call void @"??$p@UC2@n5@@@n5@@YAXXZ"()
  call void @"??$p@$$CBUC2@n5@@@n5@@YAXXZ"()
  call void @"??$p@UC3@n5@@@n5@@YAXXZ"()
  call void @"??$p@US0@n5@@@n5@@YAXXZ"()
  ret i32 0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v361 = alloca i32, align 4
  store i32 7, ptr %v361, align 4
  %t0 = load i32, ptr %v361, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?run@n0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v361, align 4
  %t4 = load i32, ptr %v361, align 4
  %t5 = mul i32 %t4, 31
  %t6 = load i32, ptr @"?said@n0@@3IA", align 4
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v361, align 4
  %t8 = load i32, ptr %v361, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?run@n1@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v361, align 4
  %t12 = load i32, ptr %v361, align 4
  %t13 = mul i32 %t12, 31
  %t14 = load i32, ptr @"?said@n1@@3IA", align 4
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v361, align 4
  %t16 = load i32, ptr %v361, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?run@n2@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v361, align 4
  %t20 = load i32, ptr %v361, align 4
  %t21 = mul i32 %t20, 31
  %t22 = load i32, ptr @"?said@n2@@3IA", align 4
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v361, align 4
  %t24 = load i32, ptr %v361, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?run@n3@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v361, align 4
  %t28 = load i32, ptr %v361, align 4
  %t29 = mul i32 %t28, 31
  %t30 = load i32, ptr @"?said@n3@@3IA", align 4
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v361, align 4
  %t32 = load i32, ptr %v361, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?run@n4@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v361, align 4
  %t36 = load i32, ptr %v361, align 4
  %t37 = mul i32 %t36, 31
  %t38 = load i32, ptr @"?said@n4@@3IA", align 4
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v361, align 4
  %t40 = load i32, ptr %v361, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?run@n5@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v361, align 4
  %t44 = load i32, ptr %v361, align 4
  %t45 = mul i32 %t44, 31
  %t46 = load i32, ptr @"?said@n5@@3IA", align 4
  %t47 = add i32 %t45, %t46
  store i32 %t47, ptr %v361, align 4
  %t48 = load i32, ptr %v361, align 4
  ret i32 %t48
}

define linkonce_odr dso_local void @"??$p@UA@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N@n0@@YAHPEBD_N1111@Z"(ptr @.str.0, i1 zeroext false, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext true)
  ret void
}

$"??$p@UA@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UB@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N@n0@@YAHPEBD_N1111@Z"(ptr @.str.0, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UB@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UD@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N@n0@@YAHPEBD_N1111@Z"(ptr @.str.0, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UD@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UE@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N@n0@@YAHPEBD_N1111@Z"(ptr @.str.0, i1 zeroext false, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext true)
  ret void
}

$"??$p@UE@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UF@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N@n0@@YAHPEBD_N1111@Z"(ptr @.str.0, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UF@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@H@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N@n0@@YAHPEBD_N1111@Z"(ptr @.str.0, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@H@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@V<lambda_1>@?1??run@n0@@YAHXZ@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N@n0@@YAHPEBD_N1111@Z"(ptr @.str.0, i1 zeroext false, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext true)
  ret void
}

$"??$p@V<lambda_1>@?1??run@n0@@YAHXZ@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UA@n1@@@n1@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n1@@YAHPEBD_N111@Z"(ptr @.str.1, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UA@n1@@@n1@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UB@n1@@@n1@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n1@@YAHPEBD_N111@Z"(ptr @.str.1, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UB@n1@@@n1@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UC@n1@@@n1@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n1@@YAHPEBD_N111@Z"(ptr @.str.1, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UC@n1@@@n1@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UD@n1@@@n1@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n1@@YAHPEBD_N111@Z"(ptr @.str.1, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UD@n1@@@n1@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@$$CBUB@n1@@@n1@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n1@@YAHPEBD_N111@Z"(ptr @.str.1, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@$$CBUB@n1@@@n1@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@$$CBUA@n1@@@n1@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n1@@YAHPEBD_N111@Z"(ptr @.str.1, i1 zeroext true, i1 zeroext true, i1 zeroext false, i1 zeroext true)
  ret void
}

$"??$p@$$CBUA@n1@@@n1@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UC0@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n2@@YAHPEBD_N111@Z"(ptr @.str.1, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext false)
  ret void
}

$"??$p@UC0@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@$$CBUC0@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n2@@YAHPEBD_N111@Z"(ptr @.str.1, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@$$CBUC0@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UC1@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n2@@YAHPEBD_N111@Z"(ptr @.str.1, i1 zeroext false, i1 zeroext true, i1 zeroext false, i1 zeroext true)
  ret void
}

$"??$p@UC1@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@AEBUC1@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n2@@YAHPEBD_N111@Z"(ptr @.str.1, i1 zeroext false, i1 zeroext true, i1 zeroext false, i1 zeroext true)
  ret void
}

$"??$p@AEBUC1@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@AEAUC2@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n2@@YAHPEBD_N111@Z"(ptr @.str.1, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext false)
  ret void
}

$"??$p@AEAUC2@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@$$CBUC2@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n2@@YAHPEBD_N111@Z"(ptr @.str.1, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@$$CBUC2@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UC3@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n2@@YAHPEBD_N111@Z"(ptr @.str.1, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UC3@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UC4@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n2@@YAHPEBD_N111@Z"(ptr @.str.1, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext false)
  ret void
}

$"??$p@UC4@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@$$CBUC4@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n2@@YAHPEBD_N111@Z"(ptr @.str.1, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@$$CBUC4@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UC5@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n2@@YAHPEBD_N111@Z"(ptr @.str.1, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext false)
  ret void
}

$"??$p@UC5@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@AEAUC5@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n2@@YAHPEBD_N111@Z"(ptr @.str.1, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext false)
  ret void
}

$"??$p@AEAUC5@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UC6@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n2@@YAHPEBD_N111@Z"(ptr @.str.1, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UC6@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@$$CBUC6@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n2@@YAHPEBD_N111@Z"(ptr @.str.1, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext false)
  ret void
}

$"??$p@$$CBUC6@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@AEAUA@n3@@PEBD@n3@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N@n3@@YAHPEBD_N1111111@Z"(ptr @.str.2, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@AEAUA@n3@@PEBD@n3@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@AEAUA@n3@@AEAU12@@n3@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N@n3@@YAHPEBD_N1111111@Z"(ptr @.str.2, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext true)
  ret void
}

$"??$p@AEAUA@n3@@AEAU12@@n3@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@$$A6AHXZAEAUA@n3@@@n3@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N@n3@@YAHPEBD_N1111111@Z"(ptr @.str.2, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@$$A6AHXZAEAUA@n3@@@n3@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@AEAUB@n3@@D@n3@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N@n3@@YAHPEBD_N1111111@Z"(ptr @.str.2, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@AEAUB@n3@@D@n3@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@AEAUB@n3@@AEAU12@@n3@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N@n3@@YAHPEBD_N1111111@Z"(ptr @.str.2, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext false)
  ret void
}

$"??$p@AEAUB@n3@@AEAU12@@n3@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@AEAUC@n3@@D@n3@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N@n3@@YAHPEBD_N1111111@Z"(ptr @.str.2, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@AEAUC@n3@@D@n3@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UC@n3@@U12@@n3@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N@n3@@YAHPEBD_N1111111@Z"(ptr @.str.2, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UC@n3@@U12@@n3@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@AEAUC1@n4@@@n4@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@HHHHHHH@n4@@YAHPEBDHHHHHHH@Z"(ptr @.str.3, i32 1, i32 0, i32 0, i32 1, i32 0, i32 0, i32 0)
  ret void
}

$"??$p@AEAUC1@n4@@@n4@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UC2@n4@@@n4@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@HHHHHHH@n4@@YAHPEBDHHHHHHH@Z"(ptr @.str.3, i32 1, i32 1, i32 0, i32 1, i32 1, i32 1, i32 1)
  ret void
}

$"??$p@UC2@n4@@@n4@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@AEBUC2@n4@@@n4@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@HHHHHHH@n4@@YAHPEBDHHHHHHH@Z"(ptr @.str.3, i32 1, i32 1, i32 0, i32 0, i32 1, i32 1, i32 0)
  ret void
}

$"??$p@AEBUC2@n4@@@n4@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@US0@n4@@@n4@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@HHHHHHH@n4@@YAHPEBDHHHHHHH@Z"(ptr @.str.3, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0)
  ret void
}

$"??$p@US0@n4@@@n4@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@H@n4@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@HHHHHHH@n4@@YAHPEBDHHHHHHH@Z"(ptr @.str.3, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0)
  ret void
}

$"??$p@H@n4@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UC1@n5@@@n5@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@HHHHHH@n5@@YAHPEBDHHHHHH@Z"(ptr @.str.4, i32 0, i32 0, i32 0, i32 0, i32 1, i32 1)
  ret void
}

$"??$p@UC1@n5@@@n5@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UC2@n5@@@n5@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@HHHHHH@n5@@YAHPEBDHHHHHH@Z"(ptr @.str.4, i32 0, i32 0, i32 0, i32 0, i32 1, i32 1)
  ret void
}

$"??$p@UC2@n5@@@n5@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@$$CBUC2@n5@@@n5@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@HHHHHH@n5@@YAHPEBDHHHHHH@Z"(ptr @.str.4, i32 0, i32 0, i32 0, i32 0, i32 1, i32 0)
  ret void
}

$"??$p@$$CBUC2@n5@@@n5@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UC3@n5@@@n5@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@HHHHHH@n5@@YAHPEBDHHHHHH@Z"(ptr @.str.4, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0)
  ret void
}

$"??$p@UC3@n5@@@n5@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@US0@n5@@@n5@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@HHHHHH@n5@@YAHPEBDHHHHHH@Z"(ptr @.str.4, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0)
  ret void
}

$"??$p@US0@n5@@@n5@@YAXXZ" = comdat any

define linkonce_odr dso_local i32 @"??$printf@_N_N_N_N_N@n0@@YAHPEBD_N1111@Z"(ptr %a0, i1 zeroext %a1, i1 zeroext %a2, i1 zeroext %a3, i1 zeroext %a4, i1 zeroext %a5) comdat {
L0:
  %v16 = alloca ptr, align 8
  %v363 = alloca i8, align 1
  %v364 = alloca i8, align 1
  %v365 = alloca i8, align 1
  %v366 = alloca i8, align 1
  %v367 = alloca i8, align 1
  store ptr %a0, ptr %v16, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v363, align 1
  %t1 = zext i1 %a2 to i8
  store i8 %t1, ptr %v364, align 1
  %t2 = zext i1 %a3 to i8
  store i8 %t2, ptr %v365, align 1
  %t3 = zext i1 %a4 to i8
  store i8 %t3, ptr %v366, align 1
  %t4 = zext i1 %a5 to i8
  store i8 %t4, ptr %v367, align 1
  br label %L1
L1:
  %t5 = load ptr, ptr %v16, align 8
  %t6 = load i8, ptr %t5, align 1
  %t7 = sext i8 %t6 to i32
  %t8 = icmp ne i32 %t7, 0
  br i1 %t8, label %L2, label %L3
L2:
  %t9 = load ptr, ptr %v16, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 1
  store ptr %t10, ptr %v16, align 8
  %t11 = load i8, ptr %t9, align 1
  %t12 = sext i8 %t11 to i32
  call void @"?say@n0@@YAXH@Z"(i32 %t12)
  br label %L1
L3:
  %t13 = load i8, ptr %v363, align 1
  %t14 = trunc i8 %t13 to i1
  %t15 = zext i1 %t14 to i32
  call void @"?say@n0@@YAXH@Z"(i32 %t15)
  %t16 = load i8, ptr %v364, align 1
  %t17 = trunc i8 %t16 to i1
  %t18 = zext i1 %t17 to i32
  call void @"?say@n0@@YAXH@Z"(i32 %t18)
  %t19 = load i8, ptr %v365, align 1
  %t20 = trunc i8 %t19 to i1
  %t21 = zext i1 %t20 to i32
  call void @"?say@n0@@YAXH@Z"(i32 %t21)
  %t22 = load i8, ptr %v366, align 1
  %t23 = trunc i8 %t22 to i1
  %t24 = zext i1 %t23 to i32
  call void @"?say@n0@@YAXH@Z"(i32 %t24)
  %t25 = load i8, ptr %v367, align 1
  %t26 = trunc i8 %t25 to i1
  %t27 = zext i1 %t26 to i32
  call void @"?say@n0@@YAXH@Z"(i32 %t27)
  ret i32 0
}

$"??$printf@_N_N_N_N_N@n0@@YAHPEBD_N1111@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@_N_N_N_N@n1@@YAHPEBD_N111@Z"(ptr %a0, i1 zeroext %a1, i1 zeroext %a2, i1 zeroext %a3, i1 zeroext %a4) comdat {
L0:
  %v73 = alloca ptr, align 8
  %v363 = alloca i8, align 1
  %v364 = alloca i8, align 1
  %v365 = alloca i8, align 1
  %v366 = alloca i8, align 1
  store ptr %a0, ptr %v73, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v363, align 1
  %t1 = zext i1 %a2 to i8
  store i8 %t1, ptr %v364, align 1
  %t2 = zext i1 %a3 to i8
  store i8 %t2, ptr %v365, align 1
  %t3 = zext i1 %a4 to i8
  store i8 %t3, ptr %v366, align 1
  br label %L1
L1:
  %t4 = load ptr, ptr %v73, align 8
  %t5 = load i8, ptr %t4, align 1
  %t6 = sext i8 %t5 to i32
  %t7 = icmp ne i32 %t6, 0
  br i1 %t7, label %L2, label %L3
L2:
  %t8 = load ptr, ptr %v73, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 1
  store ptr %t9, ptr %v73, align 8
  %t10 = load i8, ptr %t8, align 1
  %t11 = sext i8 %t10 to i32
  call void @"?say@n1@@YAXH@Z"(i32 %t11)
  br label %L1
L3:
  %t12 = load i8, ptr %v363, align 1
  %t13 = trunc i8 %t12 to i1
  %t14 = zext i1 %t13 to i32
  call void @"?say@n1@@YAXH@Z"(i32 %t14)
  %t15 = load i8, ptr %v364, align 1
  %t16 = trunc i8 %t15 to i1
  %t17 = zext i1 %t16 to i32
  call void @"?say@n1@@YAXH@Z"(i32 %t17)
  %t18 = load i8, ptr %v365, align 1
  %t19 = trunc i8 %t18 to i1
  %t20 = zext i1 %t19 to i32
  call void @"?say@n1@@YAXH@Z"(i32 %t20)
  %t21 = load i8, ptr %v366, align 1
  %t22 = trunc i8 %t21 to i1
  %t23 = zext i1 %t22 to i32
  call void @"?say@n1@@YAXH@Z"(i32 %t23)
  ret i32 0
}

$"??$printf@_N_N_N_N@n1@@YAHPEBD_N111@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@_N_N_N_N@n2@@YAHPEBD_N111@Z"(ptr %a0, i1 zeroext %a1, i1 zeroext %a2, i1 zeroext %a3, i1 zeroext %a4) comdat {
L0:
  %v129 = alloca ptr, align 8
  %v363 = alloca i8, align 1
  %v364 = alloca i8, align 1
  %v365 = alloca i8, align 1
  %v366 = alloca i8, align 1
  store ptr %a0, ptr %v129, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v363, align 1
  %t1 = zext i1 %a2 to i8
  store i8 %t1, ptr %v364, align 1
  %t2 = zext i1 %a3 to i8
  store i8 %t2, ptr %v365, align 1
  %t3 = zext i1 %a4 to i8
  store i8 %t3, ptr %v366, align 1
  br label %L1
L1:
  %t4 = load ptr, ptr %v129, align 8
  %t5 = load i8, ptr %t4, align 1
  %t6 = sext i8 %t5 to i32
  %t7 = icmp ne i32 %t6, 0
  br i1 %t7, label %L2, label %L3
L2:
  %t8 = load ptr, ptr %v129, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 1
  store ptr %t9, ptr %v129, align 8
  %t10 = load i8, ptr %t8, align 1
  %t11 = sext i8 %t10 to i32
  call void @"?say@n2@@YAXH@Z"(i32 %t11)
  br label %L1
L3:
  %t12 = load i8, ptr %v363, align 1
  %t13 = trunc i8 %t12 to i1
  %t14 = zext i1 %t13 to i32
  call void @"?say@n2@@YAXH@Z"(i32 %t14)
  %t15 = load i8, ptr %v364, align 1
  %t16 = trunc i8 %t15 to i1
  %t17 = zext i1 %t16 to i32
  call void @"?say@n2@@YAXH@Z"(i32 %t17)
  %t18 = load i8, ptr %v365, align 1
  %t19 = trunc i8 %t18 to i1
  %t20 = zext i1 %t19 to i32
  call void @"?say@n2@@YAXH@Z"(i32 %t20)
  %t21 = load i8, ptr %v366, align 1
  %t22 = trunc i8 %t21 to i1
  %t23 = zext i1 %t22 to i32
  call void @"?say@n2@@YAXH@Z"(i32 %t23)
  ret i32 0
}

$"??$printf@_N_N_N_N@n2@@YAHPEBD_N111@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@_N_N_N_N_N_N_N_N@n3@@YAHPEBD_N1111111@Z"(ptr %a0, i1 zeroext %a1, i1 zeroext %a2, i1 zeroext %a3, i1 zeroext %a4, i1 zeroext %a5, i1 zeroext %a6, i1 zeroext %a7, i1 zeroext %a8) comdat {
L0:
  %v186 = alloca ptr, align 8
  %v363 = alloca i8, align 1
  %v364 = alloca i8, align 1
  %v365 = alloca i8, align 1
  %v366 = alloca i8, align 1
  %v367 = alloca i8, align 1
  %v368 = alloca i8, align 1
  %v369 = alloca i8, align 1
  %v370 = alloca i8, align 1
  store ptr %a0, ptr %v186, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v363, align 1
  %t1 = zext i1 %a2 to i8
  store i8 %t1, ptr %v364, align 1
  %t2 = zext i1 %a3 to i8
  store i8 %t2, ptr %v365, align 1
  %t3 = zext i1 %a4 to i8
  store i8 %t3, ptr %v366, align 1
  %t4 = zext i1 %a5 to i8
  store i8 %t4, ptr %v367, align 1
  %t5 = zext i1 %a6 to i8
  store i8 %t5, ptr %v368, align 1
  %t6 = zext i1 %a7 to i8
  store i8 %t6, ptr %v369, align 1
  %t7 = zext i1 %a8 to i8
  store i8 %t7, ptr %v370, align 1
  br label %L1
L1:
  %t8 = load ptr, ptr %v186, align 8
  %t9 = load i8, ptr %t8, align 1
  %t10 = sext i8 %t9 to i32
  %t11 = icmp ne i32 %t10, 0
  br i1 %t11, label %L2, label %L3
L2:
  %t12 = load ptr, ptr %v186, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 1
  store ptr %t13, ptr %v186, align 8
  %t14 = load i8, ptr %t12, align 1
  %t15 = sext i8 %t14 to i32
  call void @"?say@n3@@YAXH@Z"(i32 %t15)
  br label %L1
L3:
  %t16 = load i8, ptr %v363, align 1
  %t17 = trunc i8 %t16 to i1
  %t18 = zext i1 %t17 to i32
  call void @"?say@n3@@YAXH@Z"(i32 %t18)
  %t19 = load i8, ptr %v364, align 1
  %t20 = trunc i8 %t19 to i1
  %t21 = zext i1 %t20 to i32
  call void @"?say@n3@@YAXH@Z"(i32 %t21)
  %t22 = load i8, ptr %v365, align 1
  %t23 = trunc i8 %t22 to i1
  %t24 = zext i1 %t23 to i32
  call void @"?say@n3@@YAXH@Z"(i32 %t24)
  %t25 = load i8, ptr %v366, align 1
  %t26 = trunc i8 %t25 to i1
  %t27 = zext i1 %t26 to i32
  call void @"?say@n3@@YAXH@Z"(i32 %t27)
  %t28 = load i8, ptr %v367, align 1
  %t29 = trunc i8 %t28 to i1
  %t30 = zext i1 %t29 to i32
  call void @"?say@n3@@YAXH@Z"(i32 %t30)
  %t31 = load i8, ptr %v368, align 1
  %t32 = trunc i8 %t31 to i1
  %t33 = zext i1 %t32 to i32
  call void @"?say@n3@@YAXH@Z"(i32 %t33)
  %t34 = load i8, ptr %v369, align 1
  %t35 = trunc i8 %t34 to i1
  %t36 = zext i1 %t35 to i32
  call void @"?say@n3@@YAXH@Z"(i32 %t36)
  %t37 = load i8, ptr %v370, align 1
  %t38 = trunc i8 %t37 to i1
  %t39 = zext i1 %t38 to i32
  call void @"?say@n3@@YAXH@Z"(i32 %t39)
  ret i32 0
}

$"??$printf@_N_N_N_N_N_N_N_N@n3@@YAHPEBD_N1111111@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@HHHHHHH@n4@@YAHPEBDHHHHHHH@Z"(ptr %a0, i32 %a1, i32 %a2, i32 %a3, i32 %a4, i32 %a5, i32 %a6, i32 %a7) comdat {
L0:
  %v257 = alloca ptr, align 8
  %v363 = alloca i32, align 4
  %v364 = alloca i32, align 4
  %v365 = alloca i32, align 4
  %v366 = alloca i32, align 4
  %v367 = alloca i32, align 4
  %v368 = alloca i32, align 4
  %v369 = alloca i32, align 4
  store ptr %a0, ptr %v257, align 8
  store i32 %a1, ptr %v363, align 4
  store i32 %a2, ptr %v364, align 4
  store i32 %a3, ptr %v365, align 4
  store i32 %a4, ptr %v366, align 4
  store i32 %a5, ptr %v367, align 4
  store i32 %a6, ptr %v368, align 4
  store i32 %a7, ptr %v369, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v257, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v257, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v257, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n4@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i32, ptr %v363, align 4
  call void @"?say@n4@@YAXH@Z"(i32 %t8)
  %t9 = load i32, ptr %v364, align 4
  call void @"?say@n4@@YAXH@Z"(i32 %t9)
  %t10 = load i32, ptr %v365, align 4
  call void @"?say@n4@@YAXH@Z"(i32 %t10)
  %t11 = load i32, ptr %v366, align 4
  call void @"?say@n4@@YAXH@Z"(i32 %t11)
  %t12 = load i32, ptr %v367, align 4
  call void @"?say@n4@@YAXH@Z"(i32 %t12)
  %t13 = load i32, ptr %v368, align 4
  call void @"?say@n4@@YAXH@Z"(i32 %t13)
  %t14 = load i32, ptr %v369, align 4
  call void @"?say@n4@@YAXH@Z"(i32 %t14)
  ret i32 0
}

$"??$printf@HHHHHHH@n4@@YAHPEBDHHHHHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@HHHHHH@n5@@YAHPEBDHHHHHH@Z"(ptr %a0, i32 %a1, i32 %a2, i32 %a3, i32 %a4, i32 %a5, i32 %a6) comdat {
L0:
  %v313 = alloca ptr, align 8
  %v363 = alloca i32, align 4
  %v364 = alloca i32, align 4
  %v365 = alloca i32, align 4
  %v366 = alloca i32, align 4
  %v367 = alloca i32, align 4
  %v368 = alloca i32, align 4
  store ptr %a0, ptr %v313, align 8
  store i32 %a1, ptr %v363, align 4
  store i32 %a2, ptr %v364, align 4
  store i32 %a3, ptr %v365, align 4
  store i32 %a4, ptr %v366, align 4
  store i32 %a5, ptr %v367, align 4
  store i32 %a6, ptr %v368, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v313, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v313, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v313, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n5@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i32, ptr %v363, align 4
  call void @"?say@n5@@YAXH@Z"(i32 %t8)
  %t9 = load i32, ptr %v364, align 4
  call void @"?say@n5@@YAXH@Z"(i32 %t9)
  %t10 = load i32, ptr %v365, align 4
  call void @"?say@n5@@YAXH@Z"(i32 %t10)
  %t11 = load i32, ptr %v366, align 4
  call void @"?say@n5@@YAXH@Z"(i32 %t11)
  %t12 = load i32, ptr %v367, align 4
  call void @"?say@n5@@YAXH@Z"(i32 %t12)
  %t13 = load i32, ptr %v368, align 4
  call void @"?say@n5@@YAXH@Z"(i32 %t13)
  ret i32 0
}

$"??$printf@HHHHHH@n5@@YAHPEBDHHHHHH@Z" = comdat any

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
  %v70 = alloca i32, align 4
  store i32 %a0, ptr %v70, align 4
  %t0 = load i32, ptr @"?said@n1@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v70, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n1@@3IA", align 4
  ret void
}

define internal void @"?say@n2@@YAXH@Z"(i32 %a0) {
L0:
  %v126 = alloca i32, align 4
  store i32 %a0, ptr %v126, align 4
  %t0 = load i32, ptr @"?said@n2@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v126, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n2@@3IA", align 4
  ret void
}

define internal void @"?say@n3@@YAXH@Z"(i32 %a0) {
L0:
  %v183 = alloca i32, align 4
  store i32 %a0, ptr %v183, align 4
  %t0 = load i32, ptr @"?said@n3@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v183, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n3@@3IA", align 4
  ret void
}

define internal void @"?say@n4@@YAXH@Z"(i32 %a0) {
L0:
  %v254 = alloca i32, align 4
  store i32 %a0, ptr %v254, align 4
  %t0 = load i32, ptr @"?said@n4@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v254, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n4@@3IA", align 4
  ret void
}

define internal void @"?say@n5@@YAXH@Z"(i32 %a0) {
L0:
  %v310 = alloca i32, align 4
  store i32 %a0, ptr %v310, align 4
  %t0 = load i32, ptr @"?said@n5@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v310, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n5@@3IA", align 4
  ret void
}

@.str.0 = private unnamed_addr constant [12 x i8] c"%d%d%d%d%d \00", align 1

@.str.1 = private unnamed_addr constant [10 x i8] c"%d%d%d%d \00", align 1

@.str.2 = private unnamed_addr constant [18 x i8] c"%d%d%d%d%d%d%d%d \00", align 1

@.str.3 = private unnamed_addr constant [16 x i8] c"%d%d%d%d%d%d%d \00", align 1

@.str.4 = private unnamed_addr constant [14 x i8] c"%d%d%d%d%d%d \00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

