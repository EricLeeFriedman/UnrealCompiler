target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?members@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v69 = alloca [16 x i8], align 8
  %v70 = alloca ptr, align 8
  store ptr @"??_7W@@6B@", ptr %v69, align 8
  %t0 = getelementptr inbounds i8, ptr %v69, i64 8
  store i32 4, ptr %t0, align 4
  store ptr %v69, ptr %v70, align 8
  call void @"??$Invoke@P8W@@EAAXXZAEAPEAU1@$$VU1@@@YAXP8W@@EAAXXZAEAPEAU0@@Z"(ptr @"?go@W@@QEAAXXZ", ptr %v70)
  call void @"??$Invoke@P8W@@EAAXXZAEAPEAU1@$$VU1@@@YAXP8W@@EAAXXZAEAPEAU0@@Z"(ptr @"??_9W@@$BA@AA", ptr %v70)
  call void @"??$Invoke@P8W@@EAAXXZAEAU1@$$VU1@@@YAXP8W@@EAAXXZAEAU0@@Z"(ptr @"?go@W@@QEAAXXZ", ptr %v69)
  %t1 = getelementptr inbounds i8, ptr %v69, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 100
  store i32 3, ptr %m0, align 4
  %t4 = call i32 @"??$Invoke@P8W@@EAAHH@ZAEAPEAU1@HU1@@@YAHP8W@@EAAHH@ZAEAPEAU0@$$QEAH@Z"(ptr @"?two@W@@QEAAHH@Z", ptr %v70, ptr %m0)
  %t5 = add nsw i32 %t3, %t4
  %t6 = call ptr @"??$Invoke@HUW@@AEAPEAU1@@@YAAEAHPEQW@@HAEAPEAU0@@Z"(i32 8, ptr %v70)
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

define dso_local i32 @"?given@@YAHH@Z"(i32 %a0) {
L0:
  %v90 = alloca i32, align 4
  %v92 = alloca i32, align 4
  %v93 = alloca [4 x i8], align 4
  %v94 = alloca [4 x i8], align 4
  %v95 = alloca i32, align 4
  %v96 = alloca i32, align 4
  store i32 %a0, ptr %v90, align 4
  store i32 1, ptr %v92, align 4
  %t0 = load i32, ptr %v90, align 4
  call void @"??$add@H@@YAXAEAHH@Z"(ptr %v92, i32 %t0)
  %t1 = load i32, ptr %v90, align 4
  call void @"??$add_more@H@@YAXAEAHH@Z"(ptr %v92, i32 %t1)
  call void @llvm.memset.p0.i64(ptr align 4 %v93, i8 0, i64 4, i1 false)
  %t2 = load i32, ptr %v90, align 4
  store i32 %t2, ptr %v93, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v94, i8 0, i64 4, i1 false)
  %t3 = load i32, ptr %v90, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %v94, align 4
  %t5 = call i32 @"??$?BH@Digit@@QEBAHXZ"(ptr %v93)
  store i32 %t5, ptr %v95, align 4
  %t6 = call i32 @"??$?BH@Digit@@QEBAHXZ"(ptr %v94)
  store i32 %t6, ptr %v96, align 4
  %t7 = load i32, ptr %v92, align 4
  %t8 = mul nsw i32 %t7, 100
  %t9 = load i32, ptr %v95, align 4
  %t10 = mul nsw i32 %t9, 10
  %t11 = add nsw i32 %t8, %t10
  %t12 = load i32, ptr %v96, align 4
  %t13 = add nsw i32 %t11, %t12
  ret i32 %t13
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?members@@YAHXZ"()
  %t1 = call i32 @"?given@@YAHH@Z"(i32 7)
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define linkonce_odr dso_local void @"?go@W@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 2
  store i32 %t3, ptr %t1, align 4
  ret void
}

$"?go@W@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"??$Invoke@P8W@@EAAXXZAEAPEAU1@$$VU1@@@YAXP8W@@EAAXXZAEAPEAU0@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v51 = alloca ptr, align 8
  %v52 = alloca ptr, align 8
  store ptr %a0, ptr %v51, align 8
  store ptr %a1, ptr %v52, align 8
  %t0 = load ptr, ptr %v52, align 8
  %t1 = load ptr, ptr %v52, align 8
  %t2 = call ptr (ptr, ...) @"??$Deref@UW@@AEAPEAU1@@P@@YAAEAUW@@AEAPEAU1@ZZ"(ptr %t1, ptr %t0)
  %t3 = load ptr, ptr %v51, align 8
  call void %t3(ptr %t2)
  ret void
}

$"??$Invoke@P8W@@EAAXXZAEAPEAU1@$$VU1@@@YAXP8W@@EAAXXZAEAPEAU0@@Z" = comdat any

define linkonce_odr dso_local void @"??$Invoke@P8W@@EAAXXZAEAU1@$$VU1@@@YAXP8W@@EAAXXZAEAU0@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v51 = alloca ptr, align 8
  %v52 = alloca ptr, align 8
  store ptr %a0, ptr %v51, align 8
  store ptr %a1, ptr %v52, align 8
  %t0 = load ptr, ptr %v52, align 8
  %t1 = load ptr, ptr %v52, align 8
  %t2 = call ptr @"??$Deref@UW@@AEAU1@@P@@YAAEAUW@@AEAU1@PEAU1@@Z"(ptr %t1, ptr %t0)
  %t3 = load ptr, ptr %v51, align 8
  call void %t3(ptr %t2)
  ret void
}

$"??$Invoke@P8W@@EAAXXZAEAU1@$$VU1@@@YAXP8W@@EAAXXZAEAU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"?two@W@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v65 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v65, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load i32, ptr %v65, align 4
  %t4 = mul nsw i32 %t2, %t3
  ret i32 %t4
}

$"?two@W@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Invoke@P8W@@EAAHH@ZAEAPEAU1@HU1@@@YAHP8W@@EAAHH@ZAEAPEAU0@$$QEAH@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v51 = alloca ptr, align 8
  %v52 = alloca ptr, align 8
  %v99 = alloca ptr, align 8
  store ptr %a0, ptr %v51, align 8
  store ptr %a1, ptr %v52, align 8
  store ptr %a2, ptr %v99, align 8
  %t0 = load ptr, ptr %v52, align 8
  %t1 = load ptr, ptr %v52, align 8
  %t2 = call ptr (ptr, ...) @"??$Deref@UW@@AEAPEAU1@@P@@YAAEAUW@@AEAPEAU1@ZZ"(ptr %t1, ptr %t0)
  %t3 = load ptr, ptr %v51, align 8
  %t4 = load ptr, ptr %v99, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = call i32 %t3(ptr %t2, i32 %t5)
  ret i32 %t6
}

$"??$Invoke@P8W@@EAAHH@ZAEAPEAU1@HU1@@@YAHP8W@@EAAHH@ZAEAPEAU0@$$QEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$Invoke@HUW@@AEAPEAU1@@@YAAEAHPEQW@@HAEAPEAU0@@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %v43 = alloca i32, align 4
  %v44 = alloca ptr, align 8
  store i32 %a0, ptr %v43, align 4
  store ptr %a1, ptr %v44, align 8
  %t0 = load ptr, ptr %v44, align 8
  %t1 = load ptr, ptr %v44, align 8
  %t2 = call ptr (ptr, ...) @"??$Deref@UW@@AEAPEAU1@@P@@YAAEAUW@@AEAPEAU1@ZZ"(ptr %t1, ptr %t0)
  %t3 = load i32, ptr %v43, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %t2, i64 %t4
  ret ptr %t5
}

$"??$Invoke@HUW@@AEAPEAU1@@@YAAEAHPEQW@@HAEAPEAU0@@Z" = comdat any

define linkonce_odr dso_local void @"??$add@H@@YAXAEAHH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v74 = alloca ptr, align 8
  %v75 = alloca i32, align 4
  %v78 = alloca i32, align 4
  store ptr %a0, ptr %v74, align 8
  store i32 %a1, ptr %v75, align 4
  store i32 5, ptr %v78, align 4
  %t0 = load ptr, ptr %v74, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 10
  store i32 %t2, ptr %t0, align 4
  %t3 = load i32, ptr %v75, align 4
  %t4 = load ptr, ptr %v74, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, %t3
  store i32 %t6, ptr %t4, align 4
  ret void
}

$"??$add@H@@YAXAEAHH@Z" = comdat any

define linkonce_odr dso_local void @"??$add_more@H@@YAXAEAHH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v80 = alloca ptr, align 8
  %v81 = alloca i32, align 4
  store ptr %a0, ptr %v80, align 8
  store i32 %a1, ptr %v81, align 4
  %t0 = load i32, ptr %v81, align 4
  %t1 = load ptr, ptr %v80, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, %t0
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr %v81, align 4
  %t5 = icmp sgt i32 %t4, 1000
  br i1 %t5, label %L1, label %L2
L1:
  %t6 = load ptr, ptr %v80, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t7, 8
  store i32 %t8, ptr %t6, align 4
  br label %L2
L2:
  ret void
}

$"??$add_more@H@@YAXAEAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?BH@Digit@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 6
  ret i32 %t2
}

$"??$?BH@Digit@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$Deref@UW@@AEAPEAU1@@P@@YAAEAUW@@AEAPEAU1@ZZ"(ptr %a0, ...) comdat {
L0:
  %v20 = alloca ptr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??$Deref@UW@@AEAPEAU1@@P@@YAAEAUW@@AEAPEAU1@ZZ" = comdat any

define linkonce_odr dso_local ptr @"??$Deref@UW@@AEAU1@@P@@YAAEAUW@@AEAU1@PEAU1@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v14 = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %a0, ptr %v14, align 8
  store ptr %a1, ptr %v15, align 8
  %t0 = load ptr, ptr %v14, align 8
  ret ptr %t0
}

$"??$Deref@UW@@AEAU1@@P@@YAAEAUW@@AEAU1@PEAU1@@Z" = comdat any

@"??_7W@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?vi@W@@UEAAXXZ"], comdat, align 8

$"??_7W@@6B@" = comdat any

define linkonce_odr dso_local void @"?vi@W@@UEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 3
  store i32 %t3, ptr %t1, align 4
  ret void
}

$"?vi@W@@UEAAXXZ" = comdat any

$"??_9W@@$BA@AA" = comdat any

define linkonce_odr dso_local void @"??_9W@@$BA@AA"(ptr %this, ...) "thunk" comdat {
L0:
  %table = load ptr, ptr %this, align 8
  %place = getelementptr inbounds ptr, ptr %table, i64 0
  %function = load ptr, ptr %place, align 8
  musttail call void (ptr, ...) %function(ptr %this, ...)
  ret void
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

