target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?lam@@3V<lambda_1>@0@B" = linkonce_odr dso_local constant [1 x i8] zeroinitializer, comdat, align 1

$"?lam@@3V<lambda_1>@0@B" = comdat any

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v46 = alloca ptr, align 8
  %v47 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v46, align 8
  store i32 %a0, ptr %v47, align 4
  %t0 = load i32, ptr %v47, align 4
  %t1 = load ptr, ptr %v46, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define linkonce_odr dso_local void @"??__Ecap@@3V<lambda_1>@0@A@@YAXXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  store i32 1, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 @"?cap@@3V<lambda_1>@0@A", ptr align 1 %m0, i64 4, i1 false)
  ret void
}

$"??__Ecap@@3V<lambda_1>@0@A@@YAXXZ" = comdat any

$"?cap@@3V<lambda_1>@0@A" = comdat any

@"?cap@@3V<lambda_1>@0@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

define dso_local i32 @"?u_0@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k0@UAll@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_1@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k1@UAll@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_2@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k2@UAll@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_3@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k3@UAll@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_4@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k4@UAll@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_6@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k6@UAll@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_7@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k7@UAll@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_8@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k8@UAll@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_9@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k9@UAll@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_10@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k10@UAll@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_11@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k11@UAll@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_12@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k12@UAll@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_13@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k13@UAll@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_14@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k14@UAll@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_15@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k15@UAll@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_16@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k16@UAll@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_17@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k17@UAll@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_18@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k18@UAll@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_19@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k19@UAll@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_20@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k20@UAll@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_30@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k30@UAll@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_31@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k31@UAll@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_32@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k32@UAll@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_33@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k33@UAll@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_34@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k34@UAll@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_35@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k35@UAll@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_36@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k36@UAll@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_37@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k37@UAll@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_38@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k38@UAll@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_39@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k39@UAll@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_40@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k40@UAll@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_41@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k41@UAll@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_42@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k42@UAll@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_43@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k43@UAll@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_44@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k44@UAll@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_45@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k45@UAll@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_46@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k46@UAll@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_47@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k47@UAll@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_48@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k48@UAll@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_49@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k49@UAll@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_50@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k50@UAll@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_51@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k51@UAll@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_52@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k52@UAll@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_53@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k53@UAll@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_54@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k54@UAll@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_55@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k55@UAll@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_56@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k56@UAll@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_57@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k57@UAll@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_60@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k60@UAll@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v318 = alloca i32, align 4
  store i32 0, ptr %v318, align 4
  %t0 = load i32, ptr %v318, align 4
  %t1 = and i32 %t0, 2147483647
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$k0@UAll@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$k0@UAll@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k1@UAll@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$k1@UAll@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k2@UAll@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$k2@UAll@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k3@UAll@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$k3@UAll@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k4@UAll@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$k4@UAll@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k6@UAll@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$k6@UAll@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k7@UAll@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$k7@UAll@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k8@UAll@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$k8@UAll@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k9@UAll@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$k9@UAll@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k10@UAll@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$k10@UAll@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k11@UAll@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$k11@UAll@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k12@UAll@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$k12@UAll@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k13@UAll@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$k13@UAll@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k14@UAll@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$k14@UAll@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k15@UAll@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$k15@UAll@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k16@UAll@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$k16@UAll@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k17@UAll@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$k17@UAll@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k18@UAll@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$k18@UAll@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k19@UAll@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$k19@UAll@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k20@UAll@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$k20@UAll@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k30@UAll@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$k30@UAll@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k31@UAll@@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$k31@UAll@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k32@UAll@@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$k32@UAll@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k33@UAll@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$k33@UAll@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k34@UAll@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$k34@UAll@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k35@UAll@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$k35@UAll@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k36@UAll@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$k36@UAll@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k37@UAll@@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$k37@UAll@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k38@UAll@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$k38@UAll@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k39@UAll@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$k39@UAll@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k40@UAll@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$k40@UAll@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k41@UAll@@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$k41@UAll@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k42@UAll@@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$k42@UAll@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k43@UAll@@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$k43@UAll@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k44@UAll@@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$k44@UAll@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k45@UAll@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$k45@UAll@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k46@UAll@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$k46@UAll@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k47@UAll@@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$k47@UAll@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k48@UAll@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$k48@UAll@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k49@UAll@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$k49@UAll@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k50@UAll@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$k50@UAll@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k51@UAll@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$k51@UAll@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k52@UAll@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$k52@UAll@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k53@UAll@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$k53@UAll@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k54@UAll@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$k54@UAll@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k55@UAll@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$k55@UAll@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k56@UAll@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$k56@UAll@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k57@UAll@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$k57@UAll@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k60@UAll@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

$"??$k60@UAll@@@@YAHXZ" = comdat any

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__Ecap@@3V<lambda_1>@0@A@@YAXXZ", ptr @"?cap@@3V<lambda_1>@0@A" }]

@llvm.used = appending global [1 x ptr] [ptr @"?cap@@3V<lambda_1>@0@A"], section "llvm.metadata"

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

