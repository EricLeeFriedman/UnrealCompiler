target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?r1@@YAHPEAUState@@PEAUActor@@@Z"(ptr %a0, ptr %a1) {
L0:
  %v25 = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  store ptr %a1, ptr %v26, align 8
  store ptr @"?on_spawned@State@@QEAAXPEAUActor@@@Z", ptr %v28, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = load ptr, ptr %v28, align 8
  %t2 = load ptr, ptr %v26, align 8
  call void %t1(ptr %t0, ptr %t2)
  %t3 = load ptr, ptr %v25, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load i32, ptr %t4, align 4
  ret i32 %t5
}

define dso_local i32 @"?r2@@YAHAEAUState@@@Z"(ptr %a0) {
L0:
  %v29 = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  store ptr @"?count@State@@QEBAHH@Z", ptr %v32, align 8
  %t0 = load ptr, ptr %v29, align 8
  %t1 = load ptr, ptr %v32, align 8
  %t2 = call i32 %t1(ptr %t0, i32 3)
  ret i32 %t2
}

define dso_local i32 @"?r3@@YAHPEAUState@@P81@EAAHH@Z@Z"(ptr %a0, ptr %a1) {
L0:
  %v33 = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  store ptr %a1, ptr %v35, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = load ptr, ptr %v35, align 8
  %t2 = call i32 %t1(ptr %t0, i32 4)
  ret i32 %t2
}

define dso_local i32 @"?r4@@YAHPEAUState@@@Z"(ptr %a0) {
L0:
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  %t1 = call i32 @"?r3@@YAHPEAUState@@P81@EAAHH@Z@Z"(ptr %t0, ptr @"??_9State@@$BA@AA")
  ret i32 %t1
}

define dso_local zeroext i1 @"?r5@@YA_NP8State@@EAAXPEAUActor@@@Z@Z"(ptr %a0) {
L0:
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = icmp ne ptr %t0, null
  ret i1 %t1
}

define dso_local zeroext i1 @"?r6@@YA_NP8State@@EAAXPEAUActor@@@Z@Z"(ptr %a0) {
L0:
  %v41 = alloca ptr, align 8
  store ptr %a0, ptr %v41, align 8
  %t0 = load ptr, ptr %v41, align 8
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i1 [ true, %L1 ], [ false, %L2 ]
  ret i1 %t2
}

define dso_local ptr @"?r7@@YAP8State@@EAAXPEAUActor@@@ZXZ"() {
L0:
  ret ptr null
}

define dso_local i32 @"?r8@@YAHXZ"() {
L0:
  %t0 = trunc i64 8 to i32
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v78 = alloca [16 x i8], align 8
  %v79 = alloca [4 x i8], align 4
  %v80 = alloca [24 x i8], align 8
  %v81 = alloca i32, align 4
  %v82 = alloca [16 x i8], align 8
  %v83 = alloca [16 x i8], align 8
  %v85 = alloca ptr, align 8
  %v87 = alloca ptr, align 8
  store ptr @"??_7State@@6B@", ptr %v78, align 8
  %t0 = getelementptr inbounds i8, ptr %v78, i64 8
  store i32 1, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v79, i8 0, i64 4, i1 false)
  store i32 5, ptr %v79, align 4
  store ptr @"??_7State@@6B@", ptr %v80, align 8
  store ptr @"??_7Loud@@6B@", ptr %v80, align 8
  %t1 = getelementptr inbounds i8, ptr %v80, i64 8
  store i32 2, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v80, i64 16
  store i32 7, ptr %t2, align 4
  %t3 = call i32 @"?r1@@YAHPEAUState@@PEAUActor@@@Z"(ptr %v78, ptr %v79)
  %t4 = call i32 @"?r2@@YAHAEAUState@@@Z"(ptr %v78)
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?r4@@YAHPEAUState@@@Z"(ptr %v78)
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?r4@@YAHPEAUState@@@Z"(ptr %v80)
  %t11 = mul nsw i32 %t10, 1000
  %t12 = add nsw i32 %t9, %t11
  store i32 %t12, ptr %v81, align 4
  call void @"??$make@UState@@@?$Del@UState@@@@SA?AU0@PEAUState@@P81@EAAXPEAUActor@@@Z@Z"(ptr sret([16 x i8]) align 8 %v82, ptr %v78, ptr @"?on_spawned@State@@QEAAXPEAUActor@@@Z")
  call void @"?fire@?$Del@UState@@@@QEBAXPEAUActor@@@Z"(ptr %v82, ptr %v79)
  call void @"?fire@?$Del@UState@@@@QEBAXPEAUActor@@@Z"(ptr %v82, ptr %v79)
  call void @llvm.memset.p0.i64(ptr align 8 %v83, i8 0, i64 16, i1 false)
  store ptr %v78, ptr %v83, align 8
  %t13 = getelementptr inbounds i8, ptr %v83, i64 8
  store ptr null, ptr %t13, align 8
  call void @"?fire@?$Del@UState@@@@QEBAXPEAUActor@@@Z"(ptr %v83, ptr %v79)
  store ptr @"??_9Loud@@$B7AA", ptr %v85, align 8
  store ptr @"??_9State@@$BA@AA", ptr %v87, align 8
  %t14 = load ptr, ptr %v85, align 8
  %t15 = call i32 %t14(ptr %v80, i32 3)
  %t16 = load ptr, ptr %v87, align 8
  %t17 = call i32 %t16(ptr %v80, i32 1)
  %t18 = add nsw i32 %t15, %t17
  %t19 = call i32 @"??$call@UState@@HH@@YAHPEAUState@@P80@EBAHH@ZH@Z"(ptr %v78, ptr @"?count@State@@QEBAHH@Z", i32 2)
  %t20 = add nsw i32 %t18, %t19
  %t21 = load i32, ptr %v81, align 4
  %t22 = add nsw i32 %t21, %t20
  store i32 %t22, ptr %v81, align 4
  %t23 = load i32, ptr %v81, align 4
  %t24 = getelementptr inbounds i8, ptr %v78, i64 8
  %t25 = load i32, ptr %t24, align 4
  %t26 = add nsw i32 %t23, %t25
  %t27 = call zeroext i1 @"?r5@@YA_NP8State@@EAAXPEAUActor@@@Z@Z"(ptr @"?on_spawned@State@@QEAAXPEAUActor@@@Z")
  br i1 %t27, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t28 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t29 = add nsw i32 %t26, %t28
  %t30 = call ptr @"?r7@@YAP8State@@EAAXPEAUActor@@@ZXZ"()
  %t31 = call zeroext i1 @"?r6@@YA_NP8State@@EAAXPEAUActor@@@Z@Z"(ptr %t30)
  br i1 %t31, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t32 = phi i32 [ 50000, %L4 ], [ 0, %L5 ]
  %t33 = add nsw i32 %t29, %t32
  %t34 = call i32 @"?r8@@YAHXZ"()
  %t35 = add nsw i32 %t33, %t34
  ret i32 %t35
}

define linkonce_odr dso_local void @"?on_spawned@State@@QEAAXPEAUActor@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %v17, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, %t1
  store i32 %t5, ptr %t3, align 4
  ret void
}

$"?on_spawned@State@@QEAAXPEAUActor@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?count@State@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v19, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load i32, ptr %v19, align 4
  %t4 = mul nsw i32 %t2, %t3
  ret i32 %t4
}

$"?count@State@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local void @"??$make@UState@@@?$Del@UState@@@@SA?AU0@PEAUState@@P81@EAAXPEAUActor@@@Z@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %a0, ptr %a1) comdat {
L0:
  %v60 = alloca ptr, align 8
  %v62 = alloca ptr, align 8
  %v67 = alloca [16 x i8], align 8
  store ptr %a0, ptr %v60, align 8
  store ptr %a1, ptr %v62, align 8
  %t0 = load ptr, ptr %v60, align 8
  store ptr %t0, ptr %v67, align 8
  %t1 = load ptr, ptr %v62, align 8
  %t2 = getelementptr inbounds i8, ptr %v67, i64 8
  store ptr %t1, ptr %t2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %v67, i64 16, i1 false)
  ret void
}

$"??$make@UState@@@?$Del@UState@@@@SA?AU0@PEAUState@@P81@EAAXPEAUActor@@@Z@Z" = comdat any

define linkonce_odr dso_local void @"?fire@?$Del@UState@@@@QEBAXPEAUActor@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v65 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v65, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = icmp ne ptr %t2, null
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load ptr, ptr %t4, align 8
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 8
  %t8 = load ptr, ptr %t7, align 8
  %t9 = load ptr, ptr %v65, align 8
  call void %t8(ptr %t5, ptr %t9)
  br label %L2
L2:
  ret void
}

$"?fire@?$Del@UState@@@@QEBAXPEAUActor@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@UState@@HH@@YAHPEAUState@@P80@EBAHH@ZH@Z"(ptr %a0, ptr %a1, i32 %a2) comdat {
L0:
  %v71 = alloca ptr, align 8
  %v73 = alloca ptr, align 8
  %v89 = alloca i32, align 4
  store ptr %a0, ptr %v71, align 8
  store ptr %a1, ptr %v73, align 8
  store i32 %a2, ptr %v89, align 4
  %t0 = load ptr, ptr %v71, align 8
  %t1 = load ptr, ptr %v73, align 8
  %t2 = load i32, ptr %v89, align 4
  %t3 = call i32 %t1(ptr %t0, i32 %t2)
  ret i32 %t3
}

$"??$call@UState@@HH@@YAHPEAUState@@P80@EBAHH@ZH@Z" = comdat any

@"??_7State@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?virt@State@@UEAAHH@Z"], comdat, align 8

$"??_7State@@6B@" = comdat any

@"??_7Loud@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?virt@Loud@@UEAAHH@Z", ptr @"?second@Loud@@UEAAHH@Z"], comdat, align 8

$"??_7Loud@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?virt@State@@UEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v21, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load i32, ptr %v21, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

$"?virt@State@@UEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?virt@Loud@@UEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v48 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v48, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load i32, ptr %v48, align 4
  %t4 = add nsw i32 %t2, %t3
  %t5 = add nsw i32 %t4, 1000
  ret i32 %t5
}

$"?virt@Loud@@UEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?second@Loud@@UEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v50 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v50, align 4
  %t0 = load i32, ptr %v50, align 4
  %t1 = mul nsw i32 %t0, 2
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 16
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

$"?second@Loud@@UEAAHH@Z" = comdat any

$"??_9State@@$BA@AA" = comdat any

define linkonce_odr dso_local void @"??_9State@@$BA@AA"(ptr %this, ...) comdat {
L0:
  %table = load ptr, ptr %this, align 8
  %place = getelementptr inbounds ptr, ptr %table, i64 0
  %function = load ptr, ptr %place, align 8
  musttail call void (ptr, ...) %function(ptr %this, ...)
  ret void
}

$"??_9Loud@@$B7AA" = comdat any

define linkonce_odr dso_local void @"??_9Loud@@$B7AA"(ptr %this, ...) comdat {
L0:
  %table = load ptr, ptr %this, align 8
  %place = getelementptr inbounds ptr, ptr %table, i64 1
  %function = load ptr, ptr %place, align 8
  musttail call void (ptr, ...) %function(ptr %this, ...)
  ret void
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

