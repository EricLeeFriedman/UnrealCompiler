target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?r1@@YAHPEAUW@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v63 = alloca ptr, align 8
  store ptr %a0, ptr %v63, align 8
  store i32 3, ptr %m0, align 4
  %t0 = call i32 @"??$Invoke@P8W@@EAAHH@ZAEAPEAU1@HU1@@@YAHP8W@@EAAHH@ZAEAPEAU0@$$QEAH@Z"(ptr @"?on@W@@QEAAHH@Z", ptr %v63, ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?r2@@YAHAEAUW@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v65 = alloca ptr, align 8
  store ptr %a0, ptr %v65, align 8
  %t0 = load ptr, ptr %v65, align 8
  store i32 4, ptr %m0, align 4
  %t1 = call i32 @"??$Invoke@P8W@@EAAHH@ZAEAU1@HU1@@@YAHP8W@@EAAHH@ZAEAU0@$$QEAH@Z"(ptr @"?on@W@@QEAAHH@Z", ptr %t0, ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?r3@@YAHAEBUW@@@Z"(ptr %a0) {
L0:
  %v67 = alloca ptr, align 8
  store ptr %a0, ptr %v67, align 8
  %t0 = load ptr, ptr %v67, align 8
  %t1 = call i32 @"??$Invoke@P8W@@EBAHXZAEBU1@$$VU1@@@YAHP8W@@EBAHXZAEBU0@@Z"(ptr @"?get@W@@QEBAHXZ", ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?r4@@YAHPEAUW@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v69 = alloca ptr, align 8
  %v72 = alloca ptr, align 8
  store ptr %a0, ptr %v69, align 8
  store ptr @"?on@W@@QEAAHH@Z", ptr %v72, align 8
  %t0 = load ptr, ptr %v72, align 8
  store i32 5, ptr %m0, align 4
  %t1 = call i32 @"??$Invoke@P8W@@EAAHH@ZAEAPEAU1@HU1@@@YAHP8W@@EAAHH@ZAEAPEAU0@$$QEAH@Z"(ptr %t0, ptr %v69, ptr %m0)
  ret i32 %t1
}

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v75 = alloca i32, align 4
  store i32 %a0, ptr %v75, align 4
  %t0 = load i32, ptr %v75, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?r5@@YAHPEAUW@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %v73 = alloca ptr, align 8
  store ptr %a0, ptr %v73, align 8
  store i32 6, ptr %m1, align 4
  %t0 = call i32 @"??$Invoke@V<lambda_1>@?0??r5@@YAHPEAUW@@@Z@H@@YAH$$QEAV<lambda_1>@?0??r5@@YAHPEAUW@@@Z@$$QEAH@Z"(ptr %m0, ptr %m1)
  %t1 = load ptr, ptr %v73, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v77 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v77, i8 0, i64 4, i1 false)
  store i32 1, ptr %v77, align 4
  %t0 = call i32 @"?r1@@YAHPEAUW@@@Z"(ptr %v77)
  %t1 = call i32 @"?r2@@YAHAEAUW@@@Z"(ptr %v77)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?r3@@YAHAEBUW@@@Z"(ptr %v77)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?r4@@YAHPEAUW@@@Z"(ptr %v77)
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?r5@@YAHPEAUW@@@Z"(ptr %v77)
  %t11 = mul nsw i32 %t10, 10000
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

define linkonce_odr dso_local i32 @"?on@W@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v60 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v60, align 4
  %t0 = load i32, ptr %v60, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, %t0
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load i32, ptr %t4, align 4
  ret i32 %t5
}

$"?on@W@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Invoke@P8W@@EAAHH@ZAEAPEAU1@HU1@@@YAHP8W@@EAAHH@ZAEAPEAU0@$$QEAH@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v52 = alloca ptr, align 8
  %v53 = alloca ptr, align 8
  %v79 = alloca ptr, align 8
  store ptr %a0, ptr %v52, align 8
  store ptr %a1, ptr %v53, align 8
  store ptr %a2, ptr %v79, align 8
  %t0 = load ptr, ptr %v53, align 8
  %t1 = load ptr, ptr %v53, align 8
  %t2 = call ptr (ptr, ...) @"??$Deref@UW@@AEAPEAU1@@P@@YAAEAUW@@AEAPEAU1@ZZ"(ptr %t0, ptr %t1)
  %t3 = load ptr, ptr %v52, align 8
  %t4 = load ptr, ptr %v79, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = call i32 %t3(ptr %t2, i32 %t5)
  ret i32 %t6
}

$"??$Invoke@P8W@@EAAHH@ZAEAPEAU1@HU1@@@YAHP8W@@EAAHH@ZAEAPEAU0@$$QEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Invoke@P8W@@EAAHH@ZAEAU1@HU1@@@YAHP8W@@EAAHH@ZAEAU0@$$QEAH@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v52 = alloca ptr, align 8
  %v53 = alloca ptr, align 8
  %v79 = alloca ptr, align 8
  store ptr %a0, ptr %v52, align 8
  store ptr %a1, ptr %v53, align 8
  store ptr %a2, ptr %v79, align 8
  %t0 = load ptr, ptr %v53, align 8
  %t1 = load ptr, ptr %v53, align 8
  %t2 = call ptr @"??$Deref@UW@@AEAU1@@P@@YAAEAUW@@AEAU1@PEDU1@@Z"(ptr %t0, ptr %t1)
  %t3 = load ptr, ptr %v52, align 8
  %t4 = load ptr, ptr %v79, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = call i32 %t3(ptr %t2, i32 %t5)
  ret i32 %t6
}

$"??$Invoke@P8W@@EAAHH@ZAEAU1@HU1@@@YAHP8W@@EAAHH@ZAEAU0@$$QEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"?get@W@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

$"?get@W@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$Invoke@P8W@@EBAHXZAEBU1@$$VU1@@@YAHP8W@@EBAHXZAEBU0@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v52 = alloca ptr, align 8
  %v53 = alloca ptr, align 8
  store ptr %a0, ptr %v52, align 8
  store ptr %a1, ptr %v53, align 8
  %t0 = load ptr, ptr %v53, align 8
  %t1 = load ptr, ptr %v53, align 8
  %t2 = call ptr @"??$Deref@UW@@AEBU1@@P@@YAAEBUW@@AEBU1@PEDU1@@Z"(ptr %t0, ptr %t1)
  %t3 = load ptr, ptr %v52, align 8
  %t4 = call i32 %t3(ptr %t2)
  ret i32 %t4
}

$"??$Invoke@P8W@@EBAHXZAEBU1@$$VU1@@@YAHP8W@@EBAHXZAEBU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Invoke@V<lambda_1>@?0??r5@@YAHPEAUW@@@Z@H@@YAH$$QEAV<lambda_1>@?0??r5@@YAHPEAUW@@@Z@$$QEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v37 = alloca ptr, align 8
  %v79 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  store ptr %a1, ptr %v79, align 8
  %t0 = load ptr, ptr %v37, align 8
  %t1 = load ptr, ptr %v79, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = call i32 @"lambda.0"(ptr %t0, i32 %t2)
  ret i32 %t3
}

$"??$Invoke@V<lambda_1>@?0??r5@@YAHPEAUW@@@Z@H@@YAH$$QEAV<lambda_1>@?0??r5@@YAHPEAUW@@@Z@$$QEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$Deref@UW@@AEAPEAU1@@P@@YAAEAUW@@AEAPEAU1@ZZ"(ptr %a0, ...) comdat {
L0:
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??$Deref@UW@@AEAPEAU1@@P@@YAAEAUW@@AEAPEAU1@ZZ" = comdat any

define linkonce_odr dso_local ptr @"??$Deref@UW@@AEAU1@@P@@YAAEAUW@@AEAU1@PEDU1@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v26 = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v26, align 8
  store ptr %a1, ptr %v27, align 8
  %t0 = load ptr, ptr %v26, align 8
  ret ptr %t0
}

$"??$Deref@UW@@AEAU1@@P@@YAAEAUW@@AEAU1@PEDU1@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$Deref@UW@@AEBU1@@P@@YAAEBUW@@AEBU1@PEDU1@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v26 = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v26, align 8
  store ptr %a1, ptr %v27, align 8
  %t0 = load ptr, ptr %v26, align 8
  ret ptr %t0
}

$"??$Deref@UW@@AEBU1@@P@@YAAEBUW@@AEBU1@PEDU1@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

