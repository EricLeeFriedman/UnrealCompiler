target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?counter@@3HA" = internal global i32 5, align 4

@"?shared_counter@@3HA" = dso_local global i32 6, align 4

define dso_local i32 @"?every@@YAHH@Z"(i32 %a0) {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr %v13, align 4
  %t1 = add nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v67 = alloca i32, align 4
  %t0 = call i32 @"??$through@$1?one@@YAHH@Z@@YAHH@Z"(i32 1)
  %t1 = call i32 @"??$through@$1?every@@YAHH@Z@@YAHH@Z"(i32 1)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"??$all@$1?one@@YAHH@Z@@YAHH@Z"(i32 2)
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"??$all@$1?every@@YAHH@Z$1?one@@YAHH@Z@@YAHH@Z"(i32 2)
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"??$all@$1?every@@YAHH@Z@@YAHH@Z"(i32 3)
  %t8 = add nsw i32 %t6, %t7
  %t9 = call i32 @"??$read@$1?counter@@3HA@@YAHXZ"()
  %t10 = add nsw i32 %t8, %t9
  %t11 = call i32 @"??$read@$1?shared_counter@@3HA@@YAHXZ"()
  %t12 = add nsw i32 %t10, %t11
  store i32 %t12, ptr %v67, align 4
  %t13 = call ptr @"??$table@$2UTable@@P6AHH@ZE?one@@YAHH@ZPEBH0A@@@@YAPEBUTable@@XZ"()
  %t14 = load ptr, ptr %t13, align 8
  %t15 = call i32 %t14(i32 4)
  %t16 = call ptr @"??$table@$2UTable@@P6AHH@ZE?every@@YAHH@ZPEBHE?counter@@3HA@@@YAPEBUTable@@XZ"()
  %t17 = load ptr, ptr %t16, align 8
  %t18 = call i32 %t17(i32 4)
  %t19 = add nsw i32 %t15, %t18
  %t20 = call ptr @"??$table@$2UTable@@P6AHH@ZE?every@@YAHH@ZPEBHE?shared_counter@@3HA@@@YAPEBUTable@@XZ"()
  %t21 = getelementptr inbounds i8, ptr %t20, i64 8
  %t22 = load ptr, ptr %t21, align 8
  %t23 = load i32, ptr %t22, align 4
  %t24 = add nsw i32 %t19, %t23
  %t25 = load i32, ptr %v67, align 4
  %t26 = add nsw i32 %t25, %t24
  store i32 %t26, ptr %v67, align 4
  %t27 = call i32 @"?go@?$Holder@$1?one@@YAHH@Z@@SAHXZ"()
  %t28 = mul nsw i32 %t27, 10
  %t29 = call i32 @"?go@?$Holder@$1?every@@YAHH@Z@@SAHXZ"()
  %t30 = mul nsw i32 %t29, 100
  %t31 = add nsw i32 %t28, %t30
  %t32 = load i32, ptr @"??$kept@$1?one@@YAHH@Z@@3HA", align 4
  %t33 = add nsw i32 %t31, %t32
  %t34 = load i32, ptr @"??$kept@$1?every@@YAHH@Z@@3HA", align 4
  %t35 = add nsw i32 %t33, %t34
  %t36 = load i32, ptr %v67, align 4
  %t37 = add nsw i32 %t36, %t35
  store i32 %t37, ptr %v67, align 4
  %t38 = load i32, ptr %v67, align 4
  %t39 = mul nsw i32 %t38, 100
  %t40 = call i32 @"??$size@U?$Holder@$1?one@@YAHH@Z@@@@YAHXZ"()
  %t41 = add nsw i32 %t39, %t40
  %t42 = call i32 @"??$size@U?$Holder@$1?one@@YAHH@Z@@@@YAHXZ"()
  %t43 = add nsw i32 %t41, %t42
  %t44 = call i32 @"?count@?$Signature@$$A6AHPEAU?$Holder@$1?one@@YAHH@Z@@@Z@@SAHXZ"()
  %t45 = add nsw i32 %t43, %t44
  ret i32 %t45
}

define internal i32 @"??$through@$1?one@@YAHH@Z@@YAHH@Z"(i32 %a0) {
L0:
  %v24 = alloca i32, align 4
  store i32 %a0, ptr %v24, align 4
  %t0 = load i32, ptr %v24, align 4
  %t1 = call i32 @"?one@@YAHH@Z"(i32 %t0)
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$through@$1?every@@YAHH@Z@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v24 = alloca i32, align 4
  store i32 %a0, ptr %v24, align 4
  %t0 = load i32, ptr %v24, align 4
  %t1 = call i32 @"?every@@YAHH@Z"(i32 %t0)
  ret i32 %t1
}

$"??$through@$1?every@@YAHH@Z@@YAHH@Z" = comdat any

define internal i32 @"??$all@$1?one@@YAHH@Z@@YAHH@Z"(i32 %a0) {
L0:
  %v29 = alloca i32, align 4
  store i32 %a0, ptr %v29, align 4
  %t0 = load i32, ptr %v29, align 4
  %t1 = call i32 @"?one@@YAHH@Z"(i32 %t0)
  %t2 = load i32, ptr @"static.32.0", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"static.32.0", align 4
  %t4 = load i32, ptr @"static.32.0", align 4
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

define internal i32 @"??$all@$1?every@@YAHH@Z$1?one@@YAHH@Z@@YAHH@Z"(i32 %a0) {
L0:
  %v29 = alloca i32, align 4
  store i32 %a0, ptr %v29, align 4
  %t0 = load i32, ptr %v29, align 4
  %t1 = call i32 @"?every@@YAHH@Z"(i32 %t0)
  %t2 = load i32, ptr %v29, align 4
  %t3 = call i32 @"?one@@YAHH@Z"(i32 %t2)
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr @"static.32.1", align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr @"static.32.1", align 4
  %t7 = load i32, ptr @"static.32.1", align 4
  %t8 = add nsw i32 %t4, %t7
  ret i32 %t8
}

define linkonce_odr dso_local i32 @"??$all@$1?every@@YAHH@Z@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v29 = alloca i32, align 4
  store i32 %a0, ptr %v29, align 4
  %t0 = load i32, ptr %v29, align 4
  %t1 = call i32 @"?every@@YAHH@Z"(i32 %t0)
  %t2 = load i32, ptr @"?times@?1???$all@$1?every@@YAHH@Z@@YAHH@Z@4HA", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?times@?1???$all@$1?every@@YAHH@Z@@YAHH@Z@4HA", align 4
  %t4 = load i32, ptr @"?times@?1???$all@$1?every@@YAHH@Z@@YAHH@Z@4HA", align 4
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

$"??$all@$1?every@@YAHH@Z@@YAHH@Z" = comdat any

define internal i32 @"??$read@$1?counter@@3HA@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?counter@@3HA", align 4
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??$read@$1?shared_counter@@3HA@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?shared_counter@@3HA", align 4
  ret i32 %t0
}

$"??$read@$1?shared_counter@@3HA@@YAHXZ" = comdat any

define internal ptr @"??$table@$2UTable@@P6AHH@ZE?one@@YAHH@ZPEBH0A@@@@YAPEBUTable@@XZ"() {
L0:
  ret ptr @"??__N2UTable@@P6AHH@ZE?one@@YAHH@ZPEBH0A@@@"
}

define internal ptr @"??$table@$2UTable@@P6AHH@ZE?every@@YAHH@ZPEBHE?counter@@3HA@@@YAPEBUTable@@XZ"() {
L0:
  ret ptr @"??__N2UTable@@P6AHH@ZE?every@@YAHH@ZPEBHE?counter@@3HA@@"
}

define linkonce_odr dso_local ptr @"??$table@$2UTable@@P6AHH@ZE?every@@YAHH@ZPEBHE?shared_counter@@3HA@@@YAPEBUTable@@XZ"() comdat {
L0:
  ret ptr @"??__N2UTable@@P6AHH@ZE?every@@YAHH@ZPEBHE?shared_counter@@3HA@@"
}

$"??$table@$2UTable@@P6AHH@ZE?every@@YAHH@ZPEBHE?shared_counter@@3HA@@@YAPEBUTable@@XZ" = comdat any

define internal i32 @"?go@?$Holder@$1?one@@YAHH@Z@@SAHXZ"() {
L0:
  %t0 = load i32, ptr @"?start@?$Holder@$1?one@@YAHH@Z@@2HA", align 4
  %t1 = call i32 @"?one@@YAHH@Z"(i32 %t0)
  %t2 = load i32, ptr @"?twice@?$Holder@$1?one@@YAHH@Z@@2HA", align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"?go@?$Holder@$1?every@@YAHH@Z@@SAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?start@?$Holder@$1?every@@YAHH@Z@@2HA", align 4
  %t1 = call i32 @"?every@@YAHH@Z"(i32 %t0)
  %t2 = load i32, ptr @"?twice@?$Holder@$1?every@@YAHH@Z@@2HA", align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"?go@?$Holder@$1?every@@YAHH@Z@@SAHXZ" = comdat any

define internal i32 @"?one@@YAHH@Z"(i32 %a0) {
L0:
  %v11 = alloca i32, align 4
  store i32 %a0, ptr %v11, align 4
  %t0 = load i32, ptr %v11, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define internal i32 @"??$size@U?$Holder@$1?one@@YAHH@Z@@@@YAHXZ"() {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

define internal i32 @"?count@?$Signature@$$A6AHPEAU?$Holder@$1?one@@YAHH@Z@@@Z@@SAHXZ"() {
L0:
  ret i32 1
}

@llvm.global_ctors = appending global [6 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__E?$kept@$1?one@@YAHH@Z@@3HA@@YAXXZ", ptr null }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?$kept@$1?every@@YAHH@Z@@3HA@@YAXXZ", ptr @"??$kept@$1?every@@YAHH@Z@@3HA" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?start@?$Holder@$1?one@@YAHH@Z@@2HA@@YAXXZ", ptr null }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?twice@?$Holder@$1?one@@YAHH@Z@@2HA@@YAXXZ", ptr null }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?start@?$Holder@$1?every@@YAHH@Z@@2HA@@YAXXZ", ptr @"?start@?$Holder@$1?every@@YAHH@Z@@2HA" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?twice@?$Holder@$1?every@@YAHH@Z@@2HA@@YAXXZ", ptr @"?twice@?$Holder@$1?every@@YAHH@Z@@2HA" }]

@llvm.used = appending global [3 x ptr] [ptr @"??$kept@$1?every@@YAHH@Z@@3HA", ptr @"?start@?$Holder@$1?every@@YAHH@Z@@2HA", ptr @"?twice@?$Holder@$1?every@@YAHH@Z@@2HA"], section "llvm.metadata"

define internal void @"??__E?$kept@$1?one@@YAHH@Z@@3HA@@YAXXZ"() {
L0:
  %t0 = call i32 @"?one@@YAHH@Z"(i32 3)
  store i32 %t0, ptr @"??$kept@$1?one@@YAHH@Z@@3HA", align 4
  ret void
}

@"??$kept@$1?one@@YAHH@Z@@3HA" = internal global [4 x i8] zeroinitializer, align 4

define linkonce_odr dso_local void @"??__E?$kept@$1?every@@YAHH@Z@@3HA@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"?every@@YAHH@Z"(i32 3)
  store i32 %t0, ptr @"??$kept@$1?every@@YAHH@Z@@3HA", align 4
  ret void
}

$"??__E?$kept@$1?every@@YAHH@Z@@3HA@@YAXXZ" = comdat any

$"??$kept@$1?every@@YAHH@Z@@3HA" = comdat any

@"??$kept@$1?every@@YAHH@Z@@3HA" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

@"static.32.0" = internal global i32 0, align 4

@"static.32.1" = internal global i32 0, align 4

$"?times@?1???$all@$1?every@@YAHH@Z@@YAHH@Z@4HA" = comdat any

@"?times@?1???$all@$1?every@@YAHH@Z@@YAHH@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

@"??__N2UTable@@P6AHH@ZE?one@@YAHH@ZPEBH0A@@@" = internal constant <{ ptr, [8 x i8] }> <{ ptr @"?one@@YAHH@Z", [8 x i8] c"\00\00\00\00\00\00\00\00" }>, align 8

@"??__N2UTable@@P6AHH@ZE?every@@YAHH@ZPEBHE?counter@@3HA@@" = internal constant <{ ptr, ptr }> <{ ptr @"?every@@YAHH@Z", ptr @"?counter@@3HA" }>, align 8

$"??__N2UTable@@P6AHH@ZE?every@@YAHH@ZPEBHE?shared_counter@@3HA@@" = comdat any

@"??__N2UTable@@P6AHH@ZE?every@@YAHH@ZPEBHE?shared_counter@@3HA@@" = linkonce_odr dso_local constant <{ ptr, ptr }> <{ ptr @"?every@@YAHH@Z", ptr @"?shared_counter@@3HA" }>, comdat, align 8

define internal void @"??__E?start@?$Holder@$1?one@@YAHH@Z@@2HA@@YAXXZ"() {
L0:
  %t0 = call i32 @"?one@@YAHH@Z"(i32 1)
  store i32 %t0, ptr @"?start@?$Holder@$1?one@@YAHH@Z@@2HA", align 4
  ret void
}

@"?start@?$Holder@$1?one@@YAHH@Z@@2HA" = internal global [4 x i8] zeroinitializer, align 4

define internal void @"??__E?twice@?$Holder@$1?one@@YAHH@Z@@2HA@@YAXXZ"() {
L0:
  %t0 = call i32 @"?one@@YAHH@Z"(i32 2)
  store i32 %t0, ptr @"?twice@?$Holder@$1?one@@YAHH@Z@@2HA", align 4
  ret void
}

@"?twice@?$Holder@$1?one@@YAHH@Z@@2HA" = internal global [4 x i8] zeroinitializer, align 4

define linkonce_odr dso_local void @"??__E?start@?$Holder@$1?every@@YAHH@Z@@2HA@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"?every@@YAHH@Z"(i32 1)
  store i32 %t0, ptr @"?start@?$Holder@$1?every@@YAHH@Z@@2HA", align 4
  ret void
}

$"??__E?start@?$Holder@$1?every@@YAHH@Z@@2HA@@YAXXZ" = comdat any

$"?start@?$Holder@$1?every@@YAHH@Z@@2HA" = comdat any

@"?start@?$Holder@$1?every@@YAHH@Z@@2HA" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

define linkonce_odr dso_local void @"??__E?twice@?$Holder@$1?every@@YAHH@Z@@2HA@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"?every@@YAHH@Z"(i32 2)
  store i32 %t0, ptr @"?twice@?$Holder@$1?every@@YAHH@Z@@2HA", align 4
  ret void
}

$"??__E?twice@?$Holder@$1?every@@YAHH@Z@@2HA@@YAXXZ" = comdat any

$"?twice@?$Holder@$1?every@@YAHH@Z@@2HA" = comdat any

@"?twice@?$Holder@$1?every@@YAHH@Z@@2HA" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

