target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?copies@@3HA" = dso_local global i32 0, align 4

@"?forgotten@@3HA" = dso_local global i32 0, align 4

define dso_local void @"?forget@@YAXHAEBUType@@@Z"(i32 %a0, ptr %a1) {
L0:
  %v21 = alloca i32, align 4
  %v22 = alloca ptr, align 8
  store i32 %a0, ptr %v21, align 4
  store ptr %a1, ptr %v22, align 8
  %t0 = load i32, ptr %v21, align 4
  %t1 = load ptr, ptr %v22, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t0, %t2
  %t4 = load i32, ptr @"?forgotten@@3HA", align 4
  %t5 = add nsw i32 %t4, %t3
  store i32 %t5, ptr @"?forgotten@@3HA", align 4
  ret void
}

define internal void @"lambda.0"(ptr %closure) {
L0:
  %v37 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  ret void
}

define dso_local zeroext i1 @"?plain@@YA_NH@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v37 = alloca i32, align 4
  store i32 %a0, ptr %v37, align 4
  %t0 = load atomic i32, ptr @"static.39.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.39.0.guard")
  %t4 = load atomic i32, ptr @"static.39.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v39 = getelementptr inbounds i8, ptr @"static.39.0", i64 0
  %t6 = load i32, ptr %v37, align 4
  store i32 %t6, ptr %m0, align 4
  call void @"??$guard@V<lambda_1>@?1??plain@@YA_NH@Z@@@YA?AU?$Guard@V<lambda_1>@?1??plain@@YA_NH@Z@@@$$QEAV<lambda_1>@?1??plain@@YA_NH@Z@@Z"(ptr sret([8 x i8]) align 4 %v39, ptr %m0)
  %t7 = call i32 @atexit(ptr @"static.end.0")
  call void @_Init_thread_footer(ptr @"static.39.0.guard")
  br label %L3
L3:
  %t8 = getelementptr inbounds i8, ptr @"static.39.0", i64 4
  %t9 = load i8, ptr %t8, align 1
  %t10 = trunc i8 %t9 to i1
  ret i1 %t10
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v47 = alloca [4 x i8], align 4
  %v48 = alloca i32, align 4
  %v49 = alloca i32, align 4
  %t0 = call ptr @"??0Type@@QEAA@H@Z"(ptr %v47, i32 5)
  %t1 = call zeroext i1 @"?plain@@YA_NH@Z"(i32 1)
  %t2 = zext i1 %t1 to i32
  store i32 %t2, ptr %v48, align 4
  %t3 = call zeroext i1 @"??$kept@H@@YA_NHAEBUType@@@Z"(i32 2, ptr %v47)
  %t4 = load i32, ptr %v48, align 4
  %t5 = zext i1 %t3 to i32
  %t6 = add nsw i32 %t4, %t5
  store i32 %t6, ptr %v48, align 4
  %t7 = load i32, ptr @"?copies@@3HA", align 4
  store i32 %t7, ptr %v49, align 4
  %t8 = call zeroext i1 @"??$kept@H@@YA_NHAEBUType@@@Z"(i32 2, ptr %v47)
  %t9 = load i32, ptr %v48, align 4
  %t10 = zext i1 %t8 to i32
  %t11 = add nsw i32 %t9, %t10
  store i32 %t11, ptr %v48, align 4
  %t12 = call zeroext i1 @"??$kept@J@@YA_NJAEBUType@@@Z"(i32 3, ptr %v47)
  %t13 = load i32, ptr %v48, align 4
  %t14 = zext i1 %t12 to i32
  %t15 = add nsw i32 %t13, %t14
  store i32 %t15, ptr %v48, align 4
  %t16 = load i32, ptr %v48, align 4
  %t17 = load i32, ptr @"?copies@@3HA", align 4
  %t18 = load i32, ptr %v49, align 4
  %t19 = icmp sgt i32 %t17, %t18
  %t20 = zext i1 %t19 to i32
  %t21 = mul nsw i32 10, %t20
  %t22 = add nsw i32 %t16, %t21
  %t23 = load i32, ptr %v49, align 4
  %t24 = icmp ne i32 %t23, 0
  %t25 = zext i1 %t24 to i32
  %t26 = mul nsw i32 100, %t25
  %t27 = add nsw i32 %t22, %t26
  %t28 = load i32, ptr @"?forgotten@@3HA", align 4
  %t29 = mul nsw i32 1000, %t28
  %t30 = add nsw i32 %t27, %t29
  call void @"??1Type@@QEAA@XZ"(ptr %v47)
  ret i32 %t30
}

define internal void @"static.end.0"() {
L0:
  call void @"??1?$Guard@V<lambda_1>@?1??plain@@YA_NH@Z@@@QEAA@XZ"(ptr @"static.39.0")
  ret void
}

define linkonce_odr dso_local void @"??$guard@V<lambda_1>@?1??plain@@YA_NH@Z@@@YA?AU?$Guard@V<lambda_1>@?1??plain@@YA_NH@Z@@@$$QEAV<lambda_1>@?1??plain@@YA_NH@Z@@Z"(ptr sret([8 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = call ptr @"??0?$Guard@V<lambda_1>@?1??plain@@YA_NH@Z@@@QEAA@$$QEAV<lambda_1>@?1??plain@@YA_NH@Z@@Z"(ptr %ret, ptr %t0)
  ret void
}

$"??$guard@V<lambda_1>@?1??plain@@YA_NH@Z@@@YA?AU?$Guard@V<lambda_1>@?1??plain@@YA_NH@Z@@@$$QEAV<lambda_1>@?1??plain@@YA_NH@Z@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Type@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v16, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Type@@QEAA@H@Z" = comdat any

define internal void @"lambda.1"(ptr %closure) {
L0:
  %v41 = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v41, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v42, align 8
  %t0 = load ptr, ptr %v42, align 8
  %t1 = load ptr, ptr %v41, align 8
  %t2 = load i32, ptr %t1, align 4
  call void @"?forget@@YAXHAEBUType@@@Z"(i32 %t2, ptr %t0)
  ret void
}

define linkonce_odr dso_local zeroext i1 @"??$kept@H@@YA_NHAEBUType@@@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v41 = alloca i32, align 4
  %v42 = alloca ptr, align 8
  store i32 %a0, ptr %v41, align 4
  store ptr %a1, ptr %v42, align 8
  %t0 = load i32, ptr %v41, align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load atomic i32, ptr @"?$TSS0@?4???$kept@H@@YA_NHAEBUType@@@Z@4HA" unordered, align 4
  %t3 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp sgt i32 %t2, %t4
  br i1 %t5, label %L3, label %L5, !prof !{!"branch_weights", i32 1, i32 2000}
L3:
  call void @_Init_thread_header(ptr @"?$TSS0@?4???$kept@H@@YA_NHAEBUType@@@Z@4HA")
  %t6 = load atomic i32, ptr @"?$TSS0@?4???$kept@H@@YA_NHAEBUType@@@Z@4HA" unordered, align 4
  %t7 = icmp eq i32 %t6, -1
  br i1 %t7, label %L4, label %L5
L4:
  %v45 = getelementptr inbounds i8, ptr @"?undo@?4???$kept@H@@YA_NHAEBUType@@@Z@4U?$Guard@V<lambda_1>@?4???$kept@H@@YA_NHAEBUType@@@Z@@@B", i64 0
  %t8 = load i32, ptr %v41, align 4
  store i32 %t8, ptr %m0, align 4
  %t9 = getelementptr inbounds i8, ptr %m0, i64 4
  %t10 = load ptr, ptr %v42, align 8
  %t11 = call ptr @"??0Type@@QEAA@AEBU0@@Z"(ptr %t9, ptr %t10)
  call void @"??$guard@V<lambda_1>@?4???$kept@H@@YA_NHAEBUType@@@Z@@@YA?AU?$Guard@V<lambda_1>@?4???$kept@H@@YA_NHAEBUType@@@Z@@@$$QEAV<lambda_1>@?4???$kept@H@@YA_NHAEBUType@@@Z@@Z"(ptr sret([12 x i8]) align 4 %v45, ptr %m0)
  %t12 = getelementptr inbounds i8, ptr %m0, i64 4
  call void @"??1Type@@QEAA@XZ"(ptr %t12)
  %t13 = call i32 @atexit(ptr @"static.end.1")
  call void @_Init_thread_footer(ptr @"?$TSS0@?4???$kept@H@@YA_NHAEBUType@@@Z@4HA")
  br label %L5
L5:
  %t14 = getelementptr inbounds i8, ptr @"?undo@?4???$kept@H@@YA_NHAEBUType@@@Z@4U?$Guard@V<lambda_1>@?4???$kept@H@@YA_NHAEBUType@@@Z@@@B", i64 8
  %t15 = load i8, ptr %t14, align 1
  %t16 = trunc i8 %t15 to i1
  ret i1 %t16
L2:
  ret i1 false
}

$"??$kept@H@@YA_NHAEBUType@@@Z" = comdat any

define internal void @"lambda.2"(ptr %closure) {
L0:
  %v41 = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v41, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v42, align 8
  %t0 = load ptr, ptr %v42, align 8
  %t1 = load ptr, ptr %v41, align 8
  %t2 = load i32, ptr %t1, align 4
  call void @"?forget@@YAXHAEBUType@@@Z"(i32 %t2, ptr %t0)
  ret void
}

define linkonce_odr dso_local zeroext i1 @"??$kept@J@@YA_NJAEBUType@@@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v41 = alloca i32, align 4
  %v42 = alloca ptr, align 8
  store i32 %a0, ptr %v41, align 4
  store ptr %a1, ptr %v42, align 8
  %t0 = load i32, ptr %v41, align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load atomic i32, ptr @"?$TSS0@?4???$kept@J@@YA_NJAEBUType@@@Z@4HA" unordered, align 4
  %t3 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp sgt i32 %t2, %t4
  br i1 %t5, label %L3, label %L5, !prof !{!"branch_weights", i32 1, i32 2000}
L3:
  call void @_Init_thread_header(ptr @"?$TSS0@?4???$kept@J@@YA_NJAEBUType@@@Z@4HA")
  %t6 = load atomic i32, ptr @"?$TSS0@?4???$kept@J@@YA_NJAEBUType@@@Z@4HA" unordered, align 4
  %t7 = icmp eq i32 %t6, -1
  br i1 %t7, label %L4, label %L5
L4:
  %v45 = getelementptr inbounds i8, ptr @"?undo@?4???$kept@J@@YA_NJAEBUType@@@Z@4U?$Guard@V<lambda_1>@?4???$kept@J@@YA_NJAEBUType@@@Z@@@B", i64 0
  %t8 = load i32, ptr %v41, align 4
  store i32 %t8, ptr %m0, align 4
  %t9 = getelementptr inbounds i8, ptr %m0, i64 4
  %t10 = load ptr, ptr %v42, align 8
  %t11 = call ptr @"??0Type@@QEAA@AEBU0@@Z"(ptr %t9, ptr %t10)
  call void @"??$guard@V<lambda_1>@?4???$kept@J@@YA_NJAEBUType@@@Z@@@YA?AU?$Guard@V<lambda_1>@?4???$kept@J@@YA_NJAEBUType@@@Z@@@$$QEAV<lambda_1>@?4???$kept@J@@YA_NJAEBUType@@@Z@@Z"(ptr sret([12 x i8]) align 4 %v45, ptr %m0)
  %t12 = getelementptr inbounds i8, ptr %m0, i64 4
  call void @"??1Type@@QEAA@XZ"(ptr %t12)
  %t13 = call i32 @atexit(ptr @"static.end.2")
  call void @_Init_thread_footer(ptr @"?$TSS0@?4???$kept@J@@YA_NJAEBUType@@@Z@4HA")
  br label %L5
L5:
  %t14 = getelementptr inbounds i8, ptr @"?undo@?4???$kept@J@@YA_NJAEBUType@@@Z@4U?$Guard@V<lambda_1>@?4???$kept@J@@YA_NJAEBUType@@@Z@@@B", i64 8
  %t15 = load i8, ptr %t14, align 1
  %t16 = trunc i8 %t15 to i1
  ret i1 %t16
L2:
  ret i1 false
}

$"??$kept@J@@YA_NJAEBUType@@@Z" = comdat any

define linkonce_odr dso_local void @"??1Type@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Type@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1?$Guard@V<lambda_1>@?1??plain@@YA_NH@Z@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i8, ptr %t1, align 1
  %t3 = trunc i8 %t2 to i1
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %this.addr, align 8
  call void @"lambda.0"(ptr %t4)
  br label %L3
L3:
  br label %L1
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$Guard@V<lambda_1>@?1??plain@@YA_NH@Z@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Guard@V<lambda_1>@?1??plain@@YA_NH@Z@@@QEAA@$$QEAV<lambda_1>@?1??plain@@YA_NH@Z@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v30, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t1, ptr align 1 %t2, i64 4, i1 false)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = zext i1 true to i8
  store i8 %t4, ptr %t3, align 1
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$Guard@V<lambda_1>@?1??plain@@YA_NH@Z@@@QEAA@$$QEAV<lambda_1>@?1??plain@@YA_NH@Z@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Type@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v18, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr @"?copies@@3HA", align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr @"?copies@@3HA", align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Type@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??$guard@V<lambda_1>@?4???$kept@H@@YA_NHAEBUType@@@Z@@@YA?AU?$Guard@V<lambda_1>@?4???$kept@H@@YA_NHAEBUType@@@Z@@@$$QEAV<lambda_1>@?4???$kept@H@@YA_NHAEBUType@@@Z@@Z"(ptr sret([12 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = call ptr @"??0?$Guard@V<lambda_1>@?4???$kept@H@@YA_NHAEBUType@@@Z@@@QEAA@$$QEAV<lambda_1>@?4???$kept@H@@YA_NHAEBUType@@@Z@@Z"(ptr %ret, ptr %t0)
  ret void
}

$"??$guard@V<lambda_1>@?4???$kept@H@@YA_NHAEBUType@@@Z@@@YA?AU?$Guard@V<lambda_1>@?4???$kept@H@@YA_NHAEBUType@@@Z@@@$$QEAV<lambda_1>@?4???$kept@H@@YA_NHAEBUType@@@Z@@Z" = comdat any

define linkonce_odr dso_local void @"??$guard@V<lambda_1>@?4???$kept@J@@YA_NJAEBUType@@@Z@@@YA?AU?$Guard@V<lambda_1>@?4???$kept@J@@YA_NJAEBUType@@@Z@@@$$QEAV<lambda_1>@?4???$kept@J@@YA_NJAEBUType@@@Z@@Z"(ptr sret([12 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = call ptr @"??0?$Guard@V<lambda_1>@?4???$kept@J@@YA_NJAEBUType@@@Z@@@QEAA@$$QEAV<lambda_1>@?4???$kept@J@@YA_NJAEBUType@@@Z@@Z"(ptr %ret, ptr %t0)
  ret void
}

$"??$guard@V<lambda_1>@?4???$kept@J@@YA_NJAEBUType@@@Z@@@YA?AU?$Guard@V<lambda_1>@?4???$kept@J@@YA_NJAEBUType@@@Z@@@$$QEAV<lambda_1>@?4???$kept@J@@YA_NJAEBUType@@@Z@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Guard@V<lambda_1>@?4???$kept@H@@YA_NHAEBUType@@@Z@@@QEAA@$$QEAV<lambda_1>@?4???$kept@H@@YA_NHAEBUType@@@Z@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v30, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t1, ptr align 1 %t2, i64 4, i1 false)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = getelementptr inbounds i8, ptr %t2, i64 4
  %t5 = call ptr @"??0Type@@QEAA@AEBU0@@Z"(ptr %t3, ptr %t4)
  %t6 = getelementptr inbounds i8, ptr %t1, i64 8
  %t7 = zext i1 true to i8
  store i8 %t7, ptr %t6, align 1
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0?$Guard@V<lambda_1>@?4???$kept@H@@YA_NHAEBUType@@@Z@@@QEAA@$$QEAV<lambda_1>@?4???$kept@H@@YA_NHAEBUType@@@Z@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Guard@V<lambda_1>@?4???$kept@J@@YA_NJAEBUType@@@Z@@@QEAA@$$QEAV<lambda_1>@?4???$kept@J@@YA_NJAEBUType@@@Z@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v30, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t1, ptr align 1 %t2, i64 4, i1 false)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = getelementptr inbounds i8, ptr %t2, i64 4
  %t5 = call ptr @"??0Type@@QEAA@AEBU0@@Z"(ptr %t3, ptr %t4)
  %t6 = getelementptr inbounds i8, ptr %t1, i64 8
  %t7 = zext i1 true to i8
  store i8 %t7, ptr %t6, align 1
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0?$Guard@V<lambda_1>@?4???$kept@J@@YA_NJAEBUType@@@Z@@@QEAA@$$QEAV<lambda_1>@?4???$kept@J@@YA_NJAEBUType@@@Z@@Z" = comdat any

define internal void @"static.end.1"() {
L0:
  call void @"??1?$Guard@V<lambda_1>@?4???$kept@H@@YA_NHAEBUType@@@Z@@@QEAA@XZ"(ptr @"?undo@?4???$kept@H@@YA_NHAEBUType@@@Z@4U?$Guard@V<lambda_1>@?4???$kept@H@@YA_NHAEBUType@@@Z@@@B")
  ret void
}

define internal void @"static.end.2"() {
L0:
  call void @"??1?$Guard@V<lambda_1>@?4???$kept@J@@YA_NJAEBUType@@@Z@@@QEAA@XZ"(ptr @"?undo@?4???$kept@J@@YA_NJAEBUType@@@Z@4U?$Guard@V<lambda_1>@?4???$kept@J@@YA_NJAEBUType@@@Z@@@B")
  ret void
}

define linkonce_odr dso_local void @"??1?$Guard@V<lambda_1>@?4???$kept@H@@YA_NHAEBUType@@@Z@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i8, ptr %t1, align 1
  %t3 = trunc i8 %t2 to i1
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %this.addr, align 8
  call void @"lambda.1"(ptr %t4)
  br label %L3
L3:
  br label %L1
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  call void @"??1Type@@QEAA@XZ"(ptr %t6)
  ret void
}

$"??1?$Guard@V<lambda_1>@?4???$kept@H@@YA_NHAEBUType@@@Z@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1?$Guard@V<lambda_1>@?4???$kept@J@@YA_NJAEBUType@@@Z@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i8, ptr %t1, align 1
  %t3 = trunc i8 %t2 to i1
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %this.addr, align 8
  call void @"lambda.2"(ptr %t4)
  br label %L3
L3:
  br label %L1
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  call void @"??1Type@@QEAA@XZ"(ptr %t6)
  ret void
}

$"??1?$Guard@V<lambda_1>@?4???$kept@J@@YA_NJAEBUType@@@Z@@@QEAA@XZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare dso_local i32 @atexit(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"static.39.0" = internal global [8 x i8] zeroinitializer, align 4

@"static.39.0.guard" = internal global i32 0, align 4

$"?undo@?4???$kept@H@@YA_NHAEBUType@@@Z@4U?$Guard@V<lambda_1>@?4???$kept@H@@YA_NHAEBUType@@@Z@@@B" = comdat any

@"?undo@?4???$kept@H@@YA_NHAEBUType@@@Z@4U?$Guard@V<lambda_1>@?4???$kept@H@@YA_NHAEBUType@@@Z@@@B" = linkonce_odr dso_local global [12 x i8] zeroinitializer, comdat, align 4

$"?$TSS0@?4???$kept@H@@YA_NHAEBUType@@@Z@4HA" = comdat any

@"?$TSS0@?4???$kept@H@@YA_NHAEBUType@@@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?undo@?4???$kept@J@@YA_NJAEBUType@@@Z@4U?$Guard@V<lambda_1>@?4???$kept@J@@YA_NJAEBUType@@@Z@@@B" = comdat any

@"?undo@?4???$kept@J@@YA_NJAEBUType@@@Z@4U?$Guard@V<lambda_1>@?4???$kept@J@@YA_NJAEBUType@@@Z@@@B" = linkonce_odr dso_local global [12 x i8] zeroinitializer, comdat, align 4

$"?$TSS0@?4???$kept@J@@YA_NJAEBUType@@@Z@4HA" = comdat any

@"?$TSS0@?4???$kept@J@@YA_NJAEBUType@@@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

