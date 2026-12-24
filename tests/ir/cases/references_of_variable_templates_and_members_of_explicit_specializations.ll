target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?arr@@3PAHA" = dso_local global [3 x i32] [i32 1, i32 2, i32 3], align 4

@"??$sp@D@@3HA" = dso_local global [4 x i8] c"\03\00\00\00", align 4

@"?plain_member@@3AEBHEB" = dso_local constant ptr @"?value@Foo@@2HB", align 8

@"?plain_function@@3A6AHH@ZEA" = dso_local constant ptr @"?twice@@YAHH@Z", align 8

define internal void @"global.init.0"() {
L0:
  %t0 = load ptr, ptr @"??$member@H@@3AEBHEB", align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr @"?from_member@@3HA", align 4
  ret void
}

@"?from_member@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.1"() {
L0:
  %t0 = load ptr, ptr @"??$made@H@@3AEBHEB", align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr @"?from_made@@3HA", align 4
  ret void
}

@"?from_made@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

define dso_local i32 @"?twice@@YAHH@Z"(i32 %a0) {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr %v12, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v56 = alloca [4 x i8], align 4
  %v57 = alloca i32, align 4
  %t0 = load ptr, ptr @"??$elements@H@@3AEAY02HEA", align 8
  %t1 = sext i32 2 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 1000
  %t6 = load ptr, ptr @"??$called@H@@3A6AHH@ZEA", align 8
  %t7 = call i32 %t6(i32 4)
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t5, %t8
  %t10 = load ptr, ptr @"?plain_function@@3A6AHH@ZEA", align 8
  %t11 = call i32 %t10(i32 1)
  %t12 = mul nsw i32 %t11, 10
  %t13 = add nsw i32 %t9, %t12
  %t14 = load ptr, ptr @"?plain_member@@3AEBHEB", align 8
  %t15 = load i32, ptr %t14, align 4
  %t16 = add nsw i32 %t13, %t15
  store i32 %t16, ptr %v57, align 4
  %t17 = load i32, ptr %v57, align 4
  %t18 = mul nsw i32 %t17, 100
  %t19 = load i32, ptr @"?from_member@@3HA", align 4
  %t20 = mul nsw i32 %t19, 10
  %t21 = add nsw i32 %t18, %t20
  %t22 = load i32, ptr @"?from_made@@3HA", align 4
  %t23 = add nsw i32 %t21, %t22
  %t24 = load i32, ptr @"??$sp@D@@3HA", align 4
  %t25 = add nsw i32 %t23, %t24
  %t26 = load i32, ptr @"??$sp@H@@3HA", align 4
  %t27 = add nsw i32 %t25, %t26
  store i32 %t27, ptr %v57, align 4
  %t28 = load i32, ptr %v57, align 4
  %t29 = mul nsw i32 %t28, 100
  %t30 = call i32 @"?g@Q@@QEAAHXZ"(ptr %v56)
  %t31 = add nsw i32 %t29, %t30
  ret i32 %t31
}

define linkonce_odr dso_local i32 @"?g@Q@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v53 = alloca ptr, align 8
  %v54 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr @"?f@?$ms@D@@QEAAHHH@Z", ptr %v53, align 8
  store i32 0, ptr %v54, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v54, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  store i32 4, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load ptr, ptr %v53, align 8
  %t6 = call i32 %t5(ptr %t4, i32 1, i32 2)
  %t7 = mul nsw i32 %t6, 10
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

$"?g@Q@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$ms@D@@QEAAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v45 = alloca i32, align 4
  %v46 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v45, align 4
  store i32 %a1, ptr %v46, align 4
  %t0 = load i32, ptr %v45, align 4
  %t1 = load i32, ptr %v46, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

$"?f@?$ms@D@@QEAAHHH@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  ret void
}

@llvm.global_ctors = appending global [2 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__E?$made@H@@3AEBHEB@@YAXXZ", ptr @"??$made@H@@3AEBHEB" }, { i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

$"?value@Foo@@2HB" = comdat any

@"?value@Foo@@2HB" = linkonce_odr dso_local constant [4 x i8] c"\05\00\00\00", comdat, align 4

@"??$member@H@@3AEBHEB" = internal constant ptr @"?value@Foo@@2HB", align 8

define linkonce_odr dso_local void @"??__E?$made@H@@3AEBHEB@@YAXXZ"() comdat {
L0:
  store i32 2, ptr @"?$RT1@?$made@H@@3AEBHEB", align 4
  store ptr @"?$RT1@?$made@H@@3AEBHEB", ptr @"??$made@H@@3AEBHEB", align 8
  ret void
}

$"?$RT1@?$made@H@@3AEBHEB" = comdat any

@"?$RT1@?$made@H@@3AEBHEB" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"??__E?$made@H@@3AEBHEB@@YAXXZ" = comdat any

$"??$made@H@@3AEBHEB" = comdat any

@"??$made@H@@3AEBHEB" = linkonce_odr dso_local global [8 x i8] zeroinitializer, comdat, align 8

$"??$elements@H@@3AEAY02HEA" = comdat any

@"??$elements@H@@3AEAY02HEA" = linkonce_odr dso_local constant ptr @"?arr@@3PAHA", comdat, align 8

$"??$called@H@@3A6AHH@ZEA" = comdat any

@"??$called@H@@3A6AHH@ZEA" = linkonce_odr dso_local constant ptr @"?twice@@YAHH@Z", comdat, align 8

$"??$sp@H@@3HA" = comdat any

@"??$sp@H@@3HA" = linkonce_odr dso_local global [4 x i8] c"\01\00\00\00", comdat, align 4

