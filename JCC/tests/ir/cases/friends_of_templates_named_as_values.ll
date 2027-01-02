target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?a@@3U?$L1@H@@A" = dso_local global [4 x i8] zeroinitializer, align 4

@"?b@@3U?$L1@J@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define dso_local i32 @"?f1@@YAHPEAH@Z"(ptr %a0) {
L0:
  %v49 = alloca ptr, align 8
  store ptr %a0, ptr %v49, align 8
  %t0 = load ptr, ptr %v49, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

define dso_local i32 @"?f2@@YAHHH@Z"(i32 %a0, i32 %a1) {
L0:
  %v51 = alloca i32, align 4
  %v52 = alloca i32, align 4
  store i32 %a0, ptr %v51, align 4
  store i32 %a1, ptr %v52, align 4
  %t0 = load i32, ptr %v51, align 4
  %t1 = load i32, ptr %v52, align 4
  %t2 = sub nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?f2@@YAHH@Z"(i32 %a0) {
L0:
  %v54 = alloca i32, align 4
  store i32 %a0, ptr %v54, align 4
  %t0 = load i32, ptr %v54, align 4
  %t1 = sub nsw i32 0, %t0
  ret i32 %t1
}

define dso_local i32 @"?f3@@YAHH@Z"(i32 %a0) {
L0:
  %v56 = alloca i32, align 4
  store i32 %a0, ptr %v56, align 4
  %t0 = load i32, ptr %v56, align 4
  ret i32 %t0
}

define dso_local i32 @"?f3@@YAJJ@Z"(i32 %a0) {
L0:
  %v58 = alloca i32, align 4
  store i32 %a0, ptr %v58, align 4
  %t0 = load i32, ptr %v58, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %v61 = alloca i32, align 4
  %v62 = alloca ptr, align 8
  %v64 = alloca ptr, align 8
  store i32 4, ptr %v61, align 4
  store ptr @"?f1@@YAHPEAH@Z", ptr %v62, align 8
  store ptr @"?f1@@YAHPEAH@Z", ptr %v64, align 8
  %t0 = load ptr, ptr %v62, align 8
  %t1 = call i32 %t0(ptr %v61)
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %v64, align 8
  %t4 = call i32 %t3(ptr %v61)
  %t5 = add nsw i32 %t2, %t4
  %t6 = call i32 @"?f1@@YAHPEAH@Z"(ptr %v61)
  %t7 = mul nsw i32 %t6, 100
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %v68 = alloca ptr, align 8
  %v70 = alloca ptr, align 8
  store ptr @"?f2@@YAHHH@Z", ptr %v68, align 8
  store ptr @"?f2@@YAHH@Z", ptr %v70, align 8
  %t0 = load ptr, ptr %v68, align 8
  %t1 = call i32 %t0(i32 9, i32 2)
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %v70, align 8
  %t4 = call i32 %t3(i32 3)
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %v73 = alloca ptr, align 8
  store ptr @"?f3@@YAJJ@Z", ptr %v73, align 8
  %t0 = load ptr, ptr %v73, align 8
  %t1 = call i32 %t0(i32 4)
  %t2 = call i32 @"?f3@@YAHH@Z"(i32 1)
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %v75 = alloca [4 x i8], align 4
  %v76 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v75, i8 0, i64 4, i1 false)
  store i32 1, ptr %v75, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v76, i8 0, i64 4, i1 false)
  store i32 2, ptr %v76, align 4
  call void @"?swap2@@YAXAEAU?$Own@H@@0@Z"(ptr %v75, ptr %v76)
  %t0 = load i32, ptr %v75, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v76, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$pass@P6AHPEAH@Z@@YAHP6AHPEAH@Z@Z"(ptr @"?f1@@YAHPEAH@Z")
  %t1 = call i32 @"??$pass@P6AHPEAH@Z@@YAHP6AHPEAH@Z@Z"(ptr @"?f1@@YAHPEAH@Z")
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?c_6@@YAHXZ"() {
L0:
  %t0 = icmp ne ptr @"?f1@@YAHPEAH@Z", null
  br i1 %t0, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ 3, %L1 ], [ 4, %L2 ]
  ret i32 %t1
}

define dso_local i32 @"?c_7@@YAHXZ"() {
L0:
  %v81 = alloca ptr, align 8
  %v82 = alloca i32, align 4
  store ptr @"?f1@@YAHPEAH@Z", ptr %v81, align 8
  store i32 8, ptr %v82, align 4
  %t0 = load ptr, ptr %v81, align 8
  %t1 = call i32 %t0(ptr %v82)
  ret i32 %t1
}

define dso_local i32 @"?c_8@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$by@$1?f1@@YAHPEAH@Z@@YAHH@Z"(i32 5)
  %t1 = call i32 @"??$by@$1?f1@@YAHPEAH@Z@@YAHH@Z"(i32 6)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define dso_local i32 @"?nm@@YAHUQ@@@Z"(i32 %a0) {
L0:
  %v97 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v97, align 4
  %t0 = load i32, ptr %v97, align 4
  ret i32 %t0
}

define dso_local i32 @"?c_9@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v100 = alloca ptr, align 8
  store ptr @"?nm@@YAHUQ@@@Z", ptr %v100, align 8
  %t0 = load ptr, ptr %v100, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 6, ptr %m0, align 4
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 %t0(i32 %t1)
  %t3 = mul nsw i32 %t2, 10
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 3, ptr %m1, align 4
  %t4 = load i32, ptr %m1, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 4, i1 false)
  store i32 5, ptr %m2, align 4
  %t5 = load i32, ptr %m2, align 4
  %t6 = call i32 @"??G@YAHUQ@@0@Z"(i32 %t5, i32 %t4)
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

define dso_local i32 @"?t2@@YAHPEAU?$Two@H@@H@Z"(ptr %a0, i32 %a1) {
L0:
  %v109 = alloca ptr, align 8
  %v110 = alloca i32, align 4
  store ptr %a0, ptr %v109, align 8
  store i32 %a1, ptr %v110, align 4
  %t0 = load i32, ptr %v110, align 4
  ret i32 %t0
}

define dso_local i32 @"?c_10@@YAHXZ"() {
L0:
  %v113 = alloca ptr, align 8
  store ptr @"?t2@@YAHPEAU?$Two@H@@H@Z", ptr %v113, align 8
  %t0 = load ptr, ptr %v113, align 8
  %t1 = call i32 %t0(ptr null, i32 5)
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v115 = alloca i32, align 4
  store i32 0, ptr %v115, align 4
  %t0 = load i32, ptr %v115, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_1@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v115, align 4
  %t4 = load i32, ptr %v115, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_2@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v115, align 4
  %t8 = load i32, ptr %v115, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_3@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v115, align 4
  %t12 = load i32, ptr %v115, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_4@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v115, align 4
  %t16 = load i32, ptr %v115, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_5@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v115, align 4
  %t20 = load i32, ptr %v115, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_6@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v115, align 4
  %t24 = load i32, ptr %v115, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_7@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v115, align 4
  %t28 = load i32, ptr %v115, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_8@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v115, align 4
  %t32 = load i32, ptr %v115, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?c_9@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v115, align 4
  %t36 = load i32, ptr %v115, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?c_10@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v115, align 4
  %t40 = load i32, ptr %v115, align 4
  %t41 = and i32 %t40, 2147483647
  ret i32 %t41
}

define linkonce_odr dso_local void @"?swap2@@YAXAEAU?$Own@H@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v44 = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  %v48 = alloca i32, align 4
  store ptr %a0, ptr %v44, align 8
  store ptr %a1, ptr %v45, align 8
  %t0 = load ptr, ptr %v44, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %v48, align 4
  %t2 = load ptr, ptr %v45, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load ptr, ptr %v44, align 8
  store i32 %t3, ptr %t4, align 4
  %t5 = load i32, ptr %v48, align 4
  %t6 = load ptr, ptr %v45, align 8
  store i32 %t5, ptr %t6, align 4
  ret void
}

$"?swap2@@YAXAEAU?$Own@H@@0@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pass@P6AHPEAH@Z@@YAHP6AHPEAH@Z@Z"(ptr %a0) comdat {
L0:
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = trunc i64 8 to i32
  ret i32 %t0
}

$"??$pass@P6AHPEAH@Z@@YAHP6AHPEAH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$by@$1?f1@@YAHPEAH@Z@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v85 = alloca i32, align 4
  store i32 %a0, ptr %v85, align 4
  %t0 = call i32 @"?f1@@YAHPEAH@Z"(ptr %v85)
  ret i32 %t0
}

$"??$by@$1?f1@@YAHPEAH@Z@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??G@YAHUQ@@0@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v92 = alloca [4 x i8], align 4
  %v93 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v92, align 4
  store i32 %a1, ptr %v93, align 4
  %t0 = load i32, ptr %v92, align 4
  %t1 = load i32, ptr %v93, align 4
  %t2 = sub nsw i32 %t0, %t1
  ret i32 %t2
}

$"??G@YAHUQ@@0@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

