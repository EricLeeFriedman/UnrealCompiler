target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?same@@3V<lambda_1>@0@B" = linkonce_odr dso_local constant [1 x i8] zeroinitializer, comdat, align 1

$"?same@@3V<lambda_1>@0@B" = comdat any

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0Made@@QEAA@XZ"(ptr @"?kept@@3UMade@@B")
  ret void
}

@"?kept@@3UMade@@B" = internal global [1 x i8] zeroinitializer, align 1

@"?seven@@3HA" = dso_local global i32 3, align 4

define dso_local i32 @"?twice@@YAHH@Z"(i32 %a0) {
L0:
  %v40 = alloca i32, align 4
  store i32 %a0, ptr %v40, align 4
  %t0 = load i32, ptr %v40, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local ptr @"??BSource@@QEBAAEBUMade@@XZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?kept@@3UMade@@B"
}

define dso_local i32 @"??8@YAH$$QEAUMade@@AEBUSource@@@Z"(ptr %a0, ptr %a1) {
L0:
  %v60 = alloca ptr, align 8
  %v61 = alloca ptr, align 8
  store ptr %a0, ptr %v60, align 8
  store ptr %a1, ptr %v61, align 8
  ret i32 4
}

define dso_local i32 @"?take@@YAHP6AH_J@Z@Z"(ptr %a0) {
L0:
  %v91 = alloca ptr, align 8
  store ptr %a0, ptr %v91, align 8
  %t0 = load ptr, ptr %v91, align 8
  %t1 = sext i32 4 to i64
  %t2 = call i32 %t0(i64 %t1)
  ret i32 %t2
}

define dso_local i64 @"?take_wide@@YA_JP6A_J_J@Z@Z"(ptr %a0) {
L0:
  %v94 = alloca ptr, align 8
  store ptr %a0, ptr %v94, align 8
  %t0 = load ptr, ptr %v94, align 8
  %t1 = sext i32 40 to i64
  %t2 = shl i64 1, %t1
  %t3 = call i64 %t0(i64 %t2)
  ret i64 %t3
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v48 = alloca i32, align 4
  store i32 %a0, ptr %v48, align 4
  %t0 = load i32, ptr %v48, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [4 x i8], align 4
  %v101 = alloca ptr, align 8
  %v102 = alloca ptr, align 8
  %v103 = alloca ptr, align 8
  %v104 = alloca i32, align 4
  %v105 = alloca [1 x i8], align 1
  %v106 = alloca [1 x i8], align 1
  %v107 = alloca [1 x i8], align 1
  %v108 = alloca [1 x i8], align 1
  %v109 = alloca [1 x i8], align 1
  %v110 = alloca [1 x i8], align 1
  %t0 = sext i32 16 to i64
  %t1 = call ptr @"??$get@_K@@YAPEAX_K@Z"(i64 %t0)
  store ptr %t1, ptr %v101, align 8
  %t2 = load ptr, ptr %v101, align 8
  call void @"??$put@PEAX@@YAXPEAX@Z"(ptr %t2)
  store ptr @.str.0, ptr %v102, align 8
  %t3 = sext i32 3 to i64
  %t4 = sext i8 98 to i32
  %t5 = load ptr, ptr %v102, align 8
  %t6 = call ptr @"?memchr@@YAPEBXPEBXH_K@Z"(ptr %t5, i32 %t4, i64 %t3)
  store ptr %t6, ptr %v103, align 8
  %t7 = load ptr, ptr %v103, align 8
  %t8 = load ptr, ptr %v102, align 8
  %t9 = ptrtoint ptr %t7 to i64
  %t10 = ptrtoint ptr %t8 to i64
  %t11 = sub i64 %t9, %t10
  %t12 = load ptr, ptr %v101, align 8
  %t13 = icmp ne ptr %t12, null
  %t14 = zext i1 %t13 to i32
  %t15 = mul nsw i32 %t14, 10
  %t16 = sext i32 %t15 to i64
  %t17 = add nsw i64 %t11, %t16
  %t18 = trunc i64 %t17 to i32
  store i32 %t18, ptr %v104, align 4
  %t19 = load i32, ptr %v104, align 4
  %t20 = mul nsw i32 %t19, 31
  %t21 = call i32 @"??$narrowed@_U@@YAH_U@Z"(i32 97)
  %t22 = add nsw i32 %t20, %t21
  %t23 = call i32 @"??$narrowed@_S@@YAH_S@Z"(i16 98)
  %t24 = add nsw i32 %t22, %t23
  %t25 = call i32 @"??$narrowed@_W@@YAH_W@Z"(i16 99)
  %t26 = add nsw i32 %t24, %t25
  %t27 = call i32 @"??$narrowed@_Q@@YAH_Q@Z"(i8 100)
  %t28 = add nsw i32 %t26, %t27
  store i32 %t28, ptr %v104, align 4
  %t29 = load i32, ptr %v104, align 4
  %t30 = mul nsw i32 %t29, 31
  %t31 = zext i1 true to i32
  %t32 = add nsw i32 %t30, %t31
  store i32 %t32, ptr %v104, align 4
  %t33 = load i8, ptr %m0, align 1
  %t34 = call i32 @"??4Assigns@@QEBAHU0@@Z"(ptr %v105, i8 %t33)
  %t35 = load i32, ptr %v104, align 4
  %t36 = mul nsw i32 %t35, 31
  %t37 = call ptr @"??BToFn@@QEBAP6AHH@ZXZ"(ptr %v107)
  %t38 = icmp ne ptr @"lambda.1.invoke", %t37
  %t39 = zext i1 %t38 to i32
  %t40 = mul nsw i32 %t39, 3
  %t41 = add nsw i32 %t36, %t40
  %t42 = call ptr @"??BToFn@@QEBAP6AHH@ZXZ"(ptr %v107)
  %t43 = icmp eq ptr %t42, @"lambda.1.invoke"
  %t44 = zext i1 %t43 to i32
  %t45 = mul nsw i32 %t44, 5
  %t46 = add nsw i32 %t41, %t45
  store i32 %t46, ptr %v104, align 4
  %t47 = load i32, ptr %v104, align 4
  %t48 = mul nsw i32 %t47, 31
  %t49 = call i32 @"??$chosen@USource@@@@YAHXZ"()
  %t50 = mul nsw i32 %t49, 7
  %t51 = add nsw i32 %t48, %t50
  %t52 = call ptr @"??0Made@@QEAA@AEBUSource@@@Z"(ptr %m1, ptr %v108)
  %t53 = call i32 @"??8@YAH$$QEAUMade@@AEBUSource@@@Z"(ptr %m1, ptr @"?kept@@3UMade@@B")
  %t54 = mul nsw i32 %t53, 0
  %t55 = add nsw i32 %t51, %t54
  store i32 %t55, ptr %v104, align 4
  %t56 = load i32, ptr %v104, align 4
  %t57 = mul nsw i32 %t56, 31
  %t58 = call i32 @"??$bound@UTwo@@@@YAHXZ"()
  %t59 = mul nsw i32 %t58, 11
  %t60 = add nsw i32 %t57, %t59
  %t61 = call i32 @"??BTwo@@QEAAHXZ"(ptr %v109)
  store i32 %t61, ptr %m2, align 4
  %t62 = call zeroext i1 @"??8Number@@QEBA_N$$QEAI@Z"(ptr %v110, ptr %m2)
  %t63 = zext i1 %t62 to i32
  %t64 = mul nsw i32 %t63, 13
  %t65 = add nsw i32 %t60, %t64
  store i32 %t65, ptr %v104, align 4
  %t66 = load i32, ptr %v104, align 4
  %t67 = mul nsw i32 %t66, 31
  %t68 = call i32 @"?take@@YAHP6AH_J@Z@Z"(ptr @"??$two_more@H_J@@YAH_J@Z")
  %t69 = add nsw i32 %t67, %t68
  %t70 = call i64 @"?take_wide@@YA_JP6A_J_J@Z@Z"(ptr @"??$one_more@_J@@YA_J_J@Z")
  %t71 = sext i32 38 to i64
  %t72 = ashr i64 %t70, %t71
  %t73 = trunc i64 %t72 to i32
  %t74 = add nsw i32 %t69, %t73
  %t75 = call i32 @"?take@@YAHP6AH_J@Z@Z"(ptr @"??$two_more@H_J@@YAH_J@Z")
  %t76 = mul nsw i32 %t75, 100
  %t77 = add nsw i32 %t74, %t76
  %t78 = call i32 @"??$any@P6AHH@Z@@YAHP6AHH@Z@Z"(ptr @"??$one_more@H@@YAHH@Z")
  %t79 = add nsw i32 %t77, %t78
  %t80 = call i32 @"??$any@P6AHH@Z@@YAHP6AHH@Z@Z"(ptr @"??$two_more@HH@@YAHH@Z")
  %t81 = add nsw i32 %t79, %t80
  ret i32 %t81
}

define linkonce_odr dso_local ptr @"??0Made@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Made@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$get@_K@@YAPEAX_K@Z"(i64 %a0) comdat {
L0:
  %v112 = alloca i64, align 8
  store i64 %a0, ptr %v112, align 8
  %t0 = load i64, ptr %v112, align 8
  %t1 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 %t0)
  ret ptr %t1
}

$"??$get@_K@@YAPEAX_K@Z" = comdat any

define linkonce_odr dso_local void @"??$put@PEAX@@YAXPEAX@Z"(ptr %a0) comdat {
L0:
  %v112 = alloca ptr, align 8
  store ptr %a0, ptr %v112, align 8
  %t0 = load ptr, ptr %v112, align 8
  call void @"??3@YAXPEAX@Z"(ptr %t0)
  ret void
}

$"??$put@PEAX@@YAXPEAX@Z" = comdat any

define linkonce_odr dso_local ptr @"?memchr@@YAPEBXPEBXH_K@Z"(ptr %a0, i32 %a1, i64 %a2) comdat {
L0:
  %v20 = alloca ptr, align 8
  %v21 = alloca i32, align 4
  %v22 = alloca i64, align 8
  store ptr %a0, ptr %v20, align 8
  store i32 %a1, ptr %v21, align 4
  store i64 %a2, ptr %v22, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = load i32, ptr %v21, align 4
  %t2 = load i64, ptr %v22, align 8
  %t3 = call ptr @memchr(ptr %t0, i32 %t1, i64 %t2)
  ret ptr %t3
}

$"?memchr@@YAPEBXPEBXH_K@Z" = comdat any

define linkonce_odr dso_local i32 @"??$narrowed@_U@@YAH_U@Z"(i32 %a0) comdat {
L0:
  %v29 = alloca i32, align 4
  %v32 = alloca i32, align 4
  %v33 = alloca i32, align 4
  store i32 %a0, ptr %v29, align 4
  %t0 = load i32, ptr %v29, align 4
  store i32 %t0, ptr %v32, align 4
  %t1 = load i32, ptr %v29, align 4
  store i32 %t1, ptr %v33, align 4
  %t2 = trunc i64 4 to i32
  %t3 = mul nsw i32 %t2, 1000
  %t4 = load i32, ptr %v32, align 4
  %t5 = icmp ugt i32 %t4, 0
  %t6 = zext i1 %t5 to i32
  %t7 = mul nsw i32 %t6, 100
  %t8 = add nsw i32 %t3, %t7
  %t9 = load i32, ptr %v33, align 4
  %t10 = icmp slt i32 %t9, 0
  %t11 = zext i1 %t10 to i32
  %t12 = add nsw i32 %t8, %t11
  ret i32 %t12
}

$"??$narrowed@_U@@YAH_U@Z" = comdat any

define linkonce_odr dso_local i32 @"??$narrowed@_S@@YAH_S@Z"(i16 %a0) comdat {
L0:
  %v29 = alloca i16, align 2
  %v32 = alloca i16, align 2
  %v33 = alloca i16, align 2
  store i16 %a0, ptr %v29, align 2
  %t0 = load i16, ptr %v29, align 2
  store i16 %t0, ptr %v32, align 2
  %t1 = load i16, ptr %v29, align 2
  store i16 %t1, ptr %v33, align 2
  %t2 = trunc i64 2 to i32
  %t3 = mul nsw i32 %t2, 1000
  %t4 = load i16, ptr %v32, align 2
  %t5 = zext i16 %t4 to i32
  %t6 = icmp sgt i32 %t5, 0
  %t7 = zext i1 %t6 to i32
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t3, %t8
  %t10 = load i16, ptr %v33, align 2
  %t11 = sext i16 %t10 to i32
  %t12 = icmp slt i32 %t11, 0
  %t13 = zext i1 %t12 to i32
  %t14 = add nsw i32 %t9, %t13
  ret i32 %t14
}

$"??$narrowed@_S@@YAH_S@Z" = comdat any

define linkonce_odr dso_local i32 @"??$narrowed@_W@@YAH_W@Z"(i16 %a0) comdat {
L0:
  %v29 = alloca i16, align 2
  %v32 = alloca i16, align 2
  %v33 = alloca i16, align 2
  store i16 %a0, ptr %v29, align 2
  %t0 = load i16, ptr %v29, align 2
  store i16 %t0, ptr %v32, align 2
  %t1 = load i16, ptr %v29, align 2
  store i16 %t1, ptr %v33, align 2
  %t2 = trunc i64 2 to i32
  %t3 = mul nsw i32 %t2, 1000
  %t4 = load i16, ptr %v32, align 2
  %t5 = zext i16 %t4 to i32
  %t6 = icmp sgt i32 %t5, 0
  %t7 = zext i1 %t6 to i32
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t3, %t8
  %t10 = load i16, ptr %v33, align 2
  %t11 = sext i16 %t10 to i32
  %t12 = icmp slt i32 %t11, 0
  %t13 = zext i1 %t12 to i32
  %t14 = add nsw i32 %t9, %t13
  ret i32 %t14
}

$"??$narrowed@_W@@YAH_W@Z" = comdat any

define linkonce_odr dso_local i32 @"??$narrowed@_Q@@YAH_Q@Z"(i8 %a0) comdat {
L0:
  %v29 = alloca i8, align 1
  %v32 = alloca i8, align 1
  %v33 = alloca i8, align 1
  store i8 %a0, ptr %v29, align 1
  %t0 = load i8, ptr %v29, align 1
  store i8 %t0, ptr %v32, align 1
  %t1 = load i8, ptr %v29, align 1
  store i8 %t1, ptr %v33, align 1
  %t2 = trunc i64 1 to i32
  %t3 = mul nsw i32 %t2, 1000
  %t4 = load i8, ptr %v32, align 1
  %t5 = zext i8 %t4 to i32
  %t6 = icmp sgt i32 %t5, 0
  %t7 = zext i1 %t6 to i32
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t3, %t8
  %t10 = load i8, ptr %v33, align 1
  %t11 = sext i8 %t10 to i32
  %t12 = icmp slt i32 %t11, 0
  %t13 = zext i1 %t12 to i32
  %t14 = add nsw i32 %t9, %t13
  ret i32 %t14
}

$"??$narrowed@_Q@@YAH_Q@Z" = comdat any

define linkonce_odr dso_local i32 @"??4Assigns@@QEBAHU0@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v36, align 1
  ret i32 1
}

$"??4Assigns@@QEBAHU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??BToFn@@QEBAP6AHH@ZXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?twice@@YAHH@Z"
}

$"??BToFn@@QEBAP6AHH@ZXZ" = comdat any

define linkonce_odr dso_local i32 @"??$chosen@USource@@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$chosen@USource@@@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Made@@QEAA@AEBUSource@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v56, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Made@@QEAA@AEBUSource@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$bound@UTwo@@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$bound@UTwo@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??BTwo@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 7
}

$"??BTwo@@QEAAHXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8Number@@QEBA_N$$QEAI@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v72 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v72, align 8
  %t0 = load ptr, ptr %v72, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp eq i32 %t1, 7
  ret i1 %t2
}

$"??8Number@@QEBA_N$$QEAI@Z" = comdat any

define linkonce_odr dso_local i32 @"??$two_more@H_J@@YAH_J@Z"(i64 %a0) comdat {
L0:
  %v87 = alloca i64, align 8
  store i64 %a0, ptr %v87, align 8
  %t0 = load i64, ptr %v87, align 8
  %t1 = trunc i64 %t0 to i32
  %t2 = add nsw i32 %t1, 2
  ret i32 %t2
}

$"??$two_more@H_J@@YAH_J@Z" = comdat any

define linkonce_odr dso_local i64 @"??$one_more@_J@@YA_J_J@Z"(i64 %a0) comdat {
L0:
  %v82 = alloca i64, align 8
  store i64 %a0, ptr %v82, align 8
  %t0 = load i64, ptr %v82, align 8
  %t1 = sext i32 1 to i64
  %t2 = add nsw i64 %t0, %t1
  ret i64 %t2
}

$"??$one_more@_J@@YA_J_J@Z" = comdat any

define linkonce_odr dso_local i32 @"??$one_more@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v82 = alloca i32, align 4
  store i32 %a0, ptr %v82, align 4
  %t0 = load i32, ptr %v82, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"??$one_more@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$any@P6AHH@Z@@YAHP6AHH@Z@Z"(ptr %a0) comdat {
L0:
  %v97 = alloca ptr, align 8
  store ptr %a0, ptr %v97, align 8
  %t0 = load ptr, ptr %v97, align 8
  %t1 = call i32 %t0(i32 3)
  ret i32 %t1
}

$"??$any@P6AHH@Z@@YAHP6AHH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$two_more@HH@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v87 = alloca i32, align 4
  store i32 %a0, ptr %v87, align 4
  %t0 = load i32, ptr %v87, align 4
  %t1 = add nsw i32 %t0, 2
  ret i32 %t1
}

$"??$two_more@HH@@YAHH@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare ptr @memchr(ptr, i32, i64)

declare dso_local void @"??3@YAXPEAX@Z"(ptr)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

@.str.0 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

define internal i32 @"lambda.1.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.1"(ptr null, i32 %a0)
  ret i32 %r
}

