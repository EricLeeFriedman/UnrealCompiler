target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [4 x i8], align 4
  %v56 = alloca [4 x i8], align 4
  %v57 = alloca [4 x i8], align 4
  %v58 = alloca [4 x i8], align 4
  %v59 = alloca [2 x [4 x i8]], align 4
  %v60 = alloca [1 x i8], align 1
  %v61 = alloca [1 x i8], align 1
  %v62 = alloca [1 x i8], align 1
  %v63 = alloca [1 x i8], align 1
  %v64 = alloca [1 x i8], align 1
  %v65 = alloca [4 x i8], align 4
  %v66 = alloca [4 x i8], align 4
  %v67 = alloca [4 x i8], align 4
  %v68 = alloca ptr, align 8
  %t0 = call ptr @"??0B@@QEAA@XZ"(ptr %v56)
  %t1 = call ptr @"??0B@@QEAA@XZ"(ptr %v57)
  %t2 = call ptr @"??0B@@QEAA@XZ"(ptr %v58)
  %t3 = call ptr @"??0B@@QEAA@XZ"(ptr %v59)
  %t4 = getelementptr inbounds i8, ptr %v59, i64 4
  %t5 = call ptr @"??0B@@QEAA@XZ"(ptr %t4)
  %t6 = call ptr @"??BW@@QEBAAEAUD@@XZ"(ptr %v60)
  %t7 = load i32, ptr %t6, align 4
  store i32 %t7, ptr %v56, align 4
  call void @"??BX@@QEBA?AUD@@XZ"(ptr %v61, ptr sret([4 x i8]) align 4 %m0)
  %t8 = load i32, ptr %m0, align 4
  store i32 %t8, ptr %v57, align 4
  %t9 = call ptr @"??BZ@@QEBA$$QEAUD@@XZ"(ptr %v62)
  %t10 = load i32, ptr %t9, align 4
  store i32 %t10, ptr %v58, align 4
  %t11 = call ptr @"??BW@@QEBAAEAUD@@XZ"(ptr %v60)
  %t12 = sext i32 1 to i64
  %t13 = mul i64 %t12, 4
  %t14 = getelementptr inbounds i8, ptr %v59, i64 %t13
  %t15 = load i32, ptr %t11, align 4
  store i32 %t15, ptr %t14, align 4
  %t16 = call ptr @"??0N@@QEAA@XZ"(ptr %v65)
  %t17 = call ptr @"??0N@@QEAA@XZ"(ptr %v66)
  %t18 = call ptr @"??0N@@QEAA@XZ"(ptr %v67)
  %t19 = call ptr @"??BP@@QEBAAEAUM@@XZ"(ptr %v63)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v65, ptr align 4 %t19, i64 4, i1 false)
  call void @"??BQ@@QEBA?AUM@@XZ"(ptr %v64, ptr sret([4 x i8]) align 4 %m1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v66, ptr align 4 %m1, i64 4, i1 false)
  %t20 = call ptr @"??BP@@QEBAAEAUM@@XZ"(ptr %v63)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v65, ptr align 4 %t20, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v67, ptr align 4 %v65, i64 4, i1 false)
  %t21 = sext i32 0 to i64
  %t22 = mul i64 %t21, 4
  %t23 = getelementptr inbounds i8, ptr %v59, i64 %t22
  store ptr %t23, ptr %v68, align 8
  call void @"??BX@@QEBA?AUD@@XZ"(ptr %m2, ptr sret([4 x i8]) align 4 %m3)
  %t24 = load ptr, ptr %v68, align 8
  %t25 = load i32, ptr %m3, align 4
  store i32 %t25, ptr %t24, align 4
  %t26 = load i32, ptr %v56, align 4
  %t27 = load i32, ptr %v57, align 4
  %t28 = mul nsw i32 %t27, 2
  %t29 = add nsw i32 %t26, %t28
  %t30 = load i32, ptr %v58, align 4
  %t31 = mul nsw i32 %t30, 3
  %t32 = add nsw i32 %t29, %t31
  %t33 = sext i32 1 to i64
  %t34 = mul i64 %t33, 4
  %t35 = getelementptr inbounds i8, ptr %v59, i64 %t34
  %t36 = load i32, ptr %t35, align 4
  %t37 = mul nsw i32 %t36, 5
  %t38 = add nsw i32 %t32, %t37
  %t39 = sext i32 0 to i64
  %t40 = mul i64 %t39, 4
  %t41 = getelementptr inbounds i8, ptr %v59, i64 %t40
  %t42 = load i32, ptr %t41, align 4
  %t43 = mul nsw i32 %t42, 7
  %t44 = add nsw i32 %t38, %t43
  %t45 = mul nsw i32 %t44, 100
  %t46 = load i32, ptr %v65, align 4
  %t47 = add nsw i32 %t45, %t46
  %t48 = load i32, ptr %v66, align 4
  %t49 = mul nsw i32 %t48, 3
  %t50 = add nsw i32 %t47, %t49
  %t51 = load i32, ptr %v67, align 4
  %t52 = mul nsw i32 %t51, 5
  %t53 = add nsw i32 %t50, %t52
  ret i32 %t53
}

define linkonce_odr dso_local ptr @"??0B@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0B@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BW@@QEBAAEAUD@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load atomic i32, ptr @"?$TSS0@?1???BW@@QEBAAEAUD@@XZ@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1???BW@@QEBAAEAUD@@XZ@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1???BW@@QEBAAEAUD@@XZ@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v40 = getelementptr inbounds i8, ptr @"?d@?1???BW@@QEBAAEAUD@@XZ@4U2@A", i64 0
  %t6 = call ptr @"??0D@@QEAA@XZ"(ptr %v40)
  call void @_Init_thread_footer(ptr @"?$TSS0@?1???BW@@QEBAAEAUD@@XZ@4HA")
  br label %L3
L3:
  ret ptr @"?d@?1???BW@@QEBAAEAUD@@XZ@4U2@A"
}

$"??BW@@QEBAAEAUD@@XZ" = comdat any

define linkonce_odr dso_local void @"??BX@@QEBA?AUD@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0D@@QEAA@XZ"(ptr %ret)
  ret void
}

$"??BX@@QEBA?AUD@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BZ@@QEBA$$QEAUD@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load atomic i32, ptr @"?$TSS0@?1???BZ@@QEBA$$QEAUD@@XZ@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1???BZ@@QEBA$$QEAUD@@XZ@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1???BZ@@QEBA$$QEAUD@@XZ@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v47 = getelementptr inbounds i8, ptr @"?d@?1???BZ@@QEBA$$QEAUD@@XZ@4U2@A", i64 0
  %t6 = call ptr @"??0D@@QEAA@XZ"(ptr %v47)
  call void @_Init_thread_footer(ptr @"?$TSS0@?1???BZ@@QEBA$$QEAUD@@XZ@4HA")
  br label %L3
L3:
  ret ptr @"?d@?1???BZ@@QEBA$$QEAUD@@XZ@4U2@A"
}

$"??BZ@@QEBA$$QEAUD@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0N@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0N@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BP@@QEBAAEAUM@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load atomic i32, ptr @"?$TSS0@?1???BP@@QEBAAEAUM@@XZ@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1???BP@@QEBAAEAUM@@XZ@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1???BP@@QEBAAEAUM@@XZ@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v51 = getelementptr inbounds i8, ptr @"?m@?1???BP@@QEBAAEAUM@@XZ@4U2@A", i64 0
  %t6 = call ptr @"??0M@@QEAA@XZ"(ptr %v51)
  call void @_Init_thread_footer(ptr @"?$TSS0@?1???BP@@QEBAAEAUM@@XZ@4HA")
  br label %L3
L3:
  ret ptr @"?m@?1???BP@@QEBAAEAUM@@XZ@4U2@A"
}

$"??BP@@QEBAAEAUM@@XZ" = comdat any

define linkonce_odr dso_local void @"??BQ@@QEBA?AUM@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0M@@QEAA@XZ"(ptr %ret)
  ret void
}

$"??BQ@@QEBA?AUM@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0D@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0B@@QEAA@H@Z"(ptr %t0, i32 5)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0D@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0M@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0N@@QEAA@H@Z"(ptr %t0, i32 6)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0M@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0B@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v15, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0B@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0N@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v32, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v32, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0N@@QEAA@H@Z" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

$"?d@?1???BW@@QEBAAEAUD@@XZ@4U2@A" = comdat any

@"?d@?1???BW@@QEBAAEAUD@@XZ@4U2@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"?$TSS0@?1???BW@@QEBAAEAUD@@XZ@4HA" = comdat any

@"?$TSS0@?1???BW@@QEBAAEAUD@@XZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?d@?1???BZ@@QEBA$$QEAUD@@XZ@4U2@A" = comdat any

@"?d@?1???BZ@@QEBA$$QEAUD@@XZ@4U2@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"?$TSS0@?1???BZ@@QEBA$$QEAUD@@XZ@4HA" = comdat any

@"?$TSS0@?1???BZ@@QEBA$$QEAUD@@XZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?m@?1???BP@@QEBAAEAUM@@XZ@4U2@A" = comdat any

@"?m@?1???BP@@QEBAAEAUM@@XZ@4U2@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"?$TSS0@?1???BP@@QEBAAEAUM@@XZ@4HA" = comdat any

@"?$TSS0@?1???BP@@QEBAAEAUM@@XZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

