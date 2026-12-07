target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"lambda.1"(ptr %closure, ptr sret([32 x i8]) align 8 %ret, ptr %a0, ptr %a1) {
L0:
  %m0 = alloca [12 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %v73 = alloca ptr, align 8
  %v74 = alloca ptr, align 8
  store ptr %a0, ptr %v73, align 8
  store ptr %a1, ptr %v74, align 8
  %t0 = load atomic i32, ptr @"static.63.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"static.63.0.guard")
  %t4 = load atomic i32, ptr @"static.63.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v63 = getelementptr inbounds i8, ptr @"static.63.0", i64 0
  %t6 = call ptr @"??0?$Desc@$02UTag@@H@@QEAA@H@Z"(ptr %v63, i32 10)
  call void @_Init_thread_footer(ptr @"static.63.0.guard")
  br label %L3
L3:
  %t7 = load ptr, ptr %v73, align 8
  %t8 = call i8 @"??$Fwd@AEAUTag@@@?$Traits@UTag@@@@SA?AUTag@@AEAU1@@Z"(ptr %t7)
  store i8 %t8, ptr %m1, align 1
  %t9 = load i8, ptr %m1, align 1
  %t10 = load ptr, ptr %v74, align 8
  %t11 = call i32 @"??$Fwd@AEAH@?$Traits@H@@SAHAEAH@Z"(ptr %t10)
  %t12 = call ptr @"??0?$Tup@UTag@@H@@QEAA@UTag@@H@Z"(ptr %m0, i8 %t9, i32 %t11)
  %t13 = call ptr @"??0?$Tup@PEBU?$Desc@$02UTag@@H@@U?$Tup@UTag@@H@@H@@QEAA@PEBU?$Desc@$02UTag@@H@@U?$Tup@UTag@@H@@H@Z"(ptr %ret, ptr @"static.63.0", ptr %m0, i32 5)
  ret void
}

define dso_local i32 @"?run1@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [32 x i8], align 8
  %v60 = alloca i32, align 4
  store i32 %a0, ptr %v60, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %m1, i8 0, i64 1, i1 false)
  call void @"lambda.1"(ptr %m0, ptr sret([32 x i8]) align 8 %m2, ptr %m1, ptr %v60)
  %t0 = call i32 @"??$use@U?$Tup@PEBU?$Desc@$02UTag@@H@@U?$Tup@UTag@@H@@H@@@@YAH$$QEAU?$Tup@PEBU?$Desc@$02UTag@@H@@U?$Tup@UTag@@H@@H@@@Z"(ptr %m2)
  ret i32 %t0
}

define internal i32 @"lambda.4"(ptr %closure, i32 %a0) {
L0:
  %v66 = alloca i32, align 4
  %v67 = alloca i32, align 4
  %v68 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v66, align 4
  %t0 = load i32, ptr %v66, align 4
  store i32 %t0, ptr %v67, align 4
  %t1 = call ptr @"??0?$Desc@$00H@@QEAA@H@Z"(ptr %v68, i32 2)
  %t2 = load i32, ptr %v67, align 4
  %t3 = load i32, ptr %v68, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define internal i32 @"lambda.5"(ptr %closure, double %a0) {
L0:
  %v66 = alloca double, align 8
  %v67 = alloca double, align 8
  %v68 = alloca [4 x i8], align 4
  store double %a0, ptr %v66, align 8
  %t0 = load double, ptr %v66, align 8
  store double %t0, ptr %v67, align 8
  %t1 = call ptr @"??0?$Desc@$00N@@QEAA@H@Z"(ptr %v68, i32 2)
  %t2 = load double, ptr %v67, align 8
  %t3 = fptosi double %t2 to i32
  %t4 = load i32, ptr %v68, align 4
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define internal i32 @"lambda.6"(ptr %closure, ptr %a0, ptr %a1) {
L0:
  %v73 = alloca ptr, align 8
  %v74 = alloca ptr, align 8
  %v71 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v73, align 8
  store ptr %a1, ptr %v74, align 8
  %t0 = call ptr @"??0?$Desc@$00$$QEAH$$QEAH@@QEAA@H@Z"(ptr %v71, i32 2)
  %t1 = load i32, ptr %v71, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %v65 = alloca [1 x i8], align 1
  %v69 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v65, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v69, ptr align 1 %m1, i64 1, i1 false)
  %t0 = call i32 @"?run1@@YAHH@Z"(i32 7)
  %t1 = call i32 @"lambda.4"(ptr %v65, i32 3)
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"lambda.5"(ptr %v65, double 0x4004000000000000)
  %t5 = mul nsw i32 %t4, 1000
  %t6 = add nsw i32 %t3, %t5
  store i32 3, ptr %m2, align 4
  store i32 1, ptr %m3, align 4
  %t7 = call i32 @"lambda.6"(ptr %v69, ptr %m2, ptr %m3)
  %t8 = mul nsw i32 %t7, 10000
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define linkonce_odr dso_local ptr @"??0?$Desc@$02UTag@@H@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v50 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v50, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v50, align 4
  %t3 = add nsw i32 %t2, 3
  %t4 = trunc i64 2 to i32
  %t5 = add nsw i32 %t3, %t4
  store i32 %t5, ptr %t1, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0?$Desc@$02UTag@@H@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i8 @"??$Fwd@AEAUTag@@@?$Traits@UTag@@@@SA?AUTag@@AEAU1@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %t0, i64 1, i1 false)
  %t1 = load i8, ptr %m0, align 1
  ret i8 %t1
}

$"??$Fwd@AEAUTag@@@?$Traits@UTag@@@@SA?AUTag@@AEAU1@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Fwd@AEAH@?$Traits@H@@SAHAEAH@Z"(ptr %a0) comdat {
L0:
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$Fwd@AEAH@?$Traits@H@@SAHAEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Tup@UTag@@H@@QEAA@UTag@@H@Z"(ptr %this, i8 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca [1 x i8], align 1
  %v73 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v22, align 1
  store i32 %a1, ptr %v73, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t1, ptr align 1 %v22, i64 1, i1 false)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %v73, align 4
  %t4 = call ptr @"??0?$Tup@H@@QEAA@H@Z"(ptr %t2, i32 %t3)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$Tup@UTag@@H@@QEAA@UTag@@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Tup@PEBU?$Desc@$02UTag@@H@@U?$Tup@UTag@@H@@H@@QEAA@PEBU?$Desc@$02UTag@@H@@U?$Tup@UTag@@H@@H@Z"(ptr %this, ptr %a0, ptr %a1, i32 %a2) comdat {
L0:
  %m0 = alloca [12 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  %v73 = alloca ptr, align 8
  %v74 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v22, align 8
  store ptr %a1, ptr %v73, align 8
  store i32 %a2, ptr %v74, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v22, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load ptr, ptr %v73, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %t4, i64 12, i1 false)
  %t5 = load i32, ptr %v74, align 4
  %t6 = call ptr @"??0?$Tup@U?$Tup@UTag@@H@@H@@QEAA@U?$Tup@UTag@@H@@H@Z"(ptr %t3, ptr %m0, i32 %t5)
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0?$Tup@PEBU?$Desc@$02UTag@@H@@U?$Tup@UTag@@H@@H@@QEAA@PEBU?$Desc@$02UTag@@H@@U?$Tup@UTag@@H@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$use@U?$Tup@PEBU?$Desc@$02UTag@@H@@U?$Tup@UTag@@H@@H@@@@YAH$$QEAU?$Tup@PEBU?$Desc@$02UTag@@H@@U?$Tup@UTag@@H@@H@@@Z"(ptr %a0) comdat {
L0:
  %v57 = alloca ptr, align 8
  store ptr %a0, ptr %v57, align 8
  %t0 = load ptr, ptr %v57, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %v57, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t2, %t6
  ret i32 %t7
}

$"??$use@U?$Tup@PEBU?$Desc@$02UTag@@H@@U?$Tup@UTag@@H@@H@@@@YAH$$QEAU?$Tup@PEBU?$Desc@$02UTag@@H@@U?$Tup@UTag@@H@@H@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Desc@$00H@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v50 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v50, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v50, align 4
  %t3 = add nsw i32 %t2, 1
  %t4 = trunc i64 1 to i32
  %t5 = add nsw i32 %t3, %t4
  store i32 %t5, ptr %t1, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0?$Desc@$00H@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Desc@$00N@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v50 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v50, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v50, align 4
  %t3 = add nsw i32 %t2, 1
  %t4 = trunc i64 1 to i32
  %t5 = add nsw i32 %t3, %t4
  store i32 %t5, ptr %t1, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0?$Desc@$00N@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Desc@$00$$QEAH$$QEAH@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v50 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v50, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v50, align 4
  %t3 = add nsw i32 %t2, 1
  %t4 = trunc i64 2 to i32
  %t5 = add nsw i32 %t3, %t4
  store i32 %t5, ptr %t1, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0?$Desc@$00$$QEAH$$QEAH@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Tup@H@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v22, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v22, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  call void @llvm.memset.p0.i64(ptr align 1 %t3, i8 0, i64 1, i1 false)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$Tup@H@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Tup@U?$Tup@UTag@@H@@H@@QEAA@U?$Tup@UTag@@H@@H@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  %v73 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v22, align 8
  store i32 %a1, ptr %v73, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v22, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t1, ptr align 4 %t2, i64 12, i1 false)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 12
  %t4 = load i32, ptr %v73, align 4
  %t5 = call ptr @"??0?$Tup@H@@QEAA@H@Z"(ptr %t3, i32 %t4)
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0?$Tup@U?$Tup@UTag@@H@@H@@QEAA@U?$Tup@UTag@@H@@H@Z" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"static.63.0" = internal global [4 x i8] zeroinitializer, align 4

@"static.63.0.guard" = internal global i32 0, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

