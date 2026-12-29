target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?x@@3HA" = dso_local global i32 7, align 4

@"?y@@3HA" = dso_local global i32 8, align 4

define dso_local ptr @"?bound@@YAAEAHAEAH@Z"(ptr %a0) {
L0:
  %v17 = alloca ptr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %v17, align 8
  ret ptr %t0
}

define dso_local i32 @"?by_call@@YAHXZ"() {
L0:
  %t0 = load atomic i32, ptr @"static.20.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"static.20.0.guard")
  %t4 = load atomic i32, ptr @"static.20.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v20 = getelementptr inbounds i8, ptr @"static.20.0", i64 0
  %t6 = call ptr @"?bound@@YAAEAHAEAH@Z"(ptr @"?x@@3HA")
  store ptr %t6, ptr %v20, align 8
  call void @_Init_thread_footer(ptr @"static.20.0.guard")
  br label %L3
L3:
  %t7 = load atomic i32, ptr @"static.21.1.guard" unordered, align 4
  %t8 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t9 = load i32, ptr %t8, align 4
  %t10 = icmp sgt i32 %t7, %t9
  br i1 %t10, label %L4, label %L6
L4:
  call void @_Init_thread_header(ptr @"static.21.1.guard")
  %t11 = load atomic i32, ptr @"static.21.1.guard" unordered, align 4
  %t12 = icmp eq i32 %t11, -1
  br i1 %t12, label %L5, label %L6
L5:
  %v21 = getelementptr inbounds i8, ptr @"static.21.1", i64 0
  %t13 = load ptr, ptr @"static.20.0", align 8
  store ptr %t13, ptr %v21, align 8
  call void @_Init_thread_footer(ptr @"static.21.1.guard")
  br label %L6
L6:
  %t14 = load atomic i32, ptr @"static.22.2.guard" unordered, align 4
  %t15 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t16 = load i32, ptr %t15, align 4
  %t17 = icmp sgt i32 %t14, %t16
  br i1 %t17, label %L7, label %L9
L7:
  call void @_Init_thread_header(ptr @"static.22.2.guard")
  %t18 = load atomic i32, ptr @"static.22.2.guard" unordered, align 4
  %t19 = icmp eq i32 %t18, -1
  br i1 %t19, label %L8, label %L9
L8:
  %v22 = getelementptr inbounds i8, ptr @"static.22.2", i64 0
  call void @llvm.memset.p0.i64(ptr align 8 %v22, i8 0, i64 16, i1 false)
  store i32 1, ptr %v22, align 4
  %t20 = getelementptr inbounds i8, ptr %v22, i64 8
  %t21 = load ptr, ptr @"static.20.0", align 8
  store ptr %t21, ptr %t20, align 8
  call void @_Init_thread_footer(ptr @"static.22.2.guard")
  br label %L9
L9:
  %t22 = load atomic i32, ptr @"static.23.3.guard" unordered, align 4
  %t23 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t24 = load i32, ptr %t23, align 4
  %t25 = icmp sgt i32 %t22, %t24
  br i1 %t25, label %L10, label %L12
L10:
  call void @_Init_thread_header(ptr @"static.23.3.guard")
  %t26 = load atomic i32, ptr @"static.23.3.guard" unordered, align 4
  %t27 = icmp eq i32 %t26, -1
  br i1 %t27, label %L11, label %L12
L11:
  %v23 = getelementptr inbounds i8, ptr @"static.23.3", i64 0
  call void @llvm.memset.p0.i64(ptr align 8 %v23, i8 0, i64 16, i1 false)
  store ptr null, ptr %v23, align 8
  %t28 = getelementptr inbounds i8, ptr %v23, i64 8
  %t29 = load ptr, ptr @"static.20.0", align 8
  store ptr %t29, ptr %t28, align 8
  call void @_Init_thread_footer(ptr @"static.23.3.guard")
  br label %L12
L12:
  %t30 = load ptr, ptr @"static.21.1", align 8
  %t31 = load i32, ptr %t30, align 4
  %t32 = getelementptr inbounds i8, ptr @"static.22.2", i64 8
  %t33 = load ptr, ptr %t32, align 8
  %t34 = load i32, ptr %t33, align 4
  %t35 = mul nsw i32 %t34, 10
  %t36 = add nsw i32 %t31, %t35
  %t37 = sext i32 1 to i64
  %t38 = mul i64 %t37, 8
  %t39 = getelementptr inbounds i8, ptr @"static.23.3", i64 %t38
  %t40 = load ptr, ptr %t39, align 8
  %t41 = load i32, ptr %t40, align 4
  %t42 = mul nsw i32 %t41, 100
  %t43 = add nsw i32 %t36, %t42
  ret i32 %t43
}

define dso_local i32 @"?by_name@@YAHXZ"() {
L0:
  %t0 = load atomic i32, ptr @"static.25.4.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"static.25.4.guard")
  %t4 = load atomic i32, ptr @"static.25.4.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v25 = getelementptr inbounds i8, ptr @"static.25.4", i64 0
  store ptr @"?y@@3HA", ptr %v25, align 8
  call void @_Init_thread_footer(ptr @"static.25.4.guard")
  br label %L3
L3:
  %t6 = load atomic i32, ptr @"static.26.5.guard" unordered, align 4
  %t7 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t8 = load i32, ptr %t7, align 4
  %t9 = icmp sgt i32 %t6, %t8
  br i1 %t9, label %L4, label %L6
L4:
  call void @_Init_thread_header(ptr @"static.26.5.guard")
  %t10 = load atomic i32, ptr @"static.26.5.guard" unordered, align 4
  %t11 = icmp eq i32 %t10, -1
  br i1 %t11, label %L5, label %L6
L5:
  %v26 = getelementptr inbounds i8, ptr @"static.26.5", i64 0
  store ptr @"?y@@3HA", ptr %v26, align 8
  call void @_Init_thread_footer(ptr @"static.26.5.guard")
  br label %L6
L6:
  %t12 = load atomic i32, ptr @"static.27.6.guard" unordered, align 4
  %t13 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t14 = load i32, ptr %t13, align 4
  %t15 = icmp sgt i32 %t12, %t14
  br i1 %t15, label %L7, label %L9
L7:
  call void @_Init_thread_header(ptr @"static.27.6.guard")
  %t16 = load atomic i32, ptr @"static.27.6.guard" unordered, align 4
  %t17 = icmp eq i32 %t16, -1
  br i1 %t17, label %L8, label %L9
L8:
  %v27 = getelementptr inbounds i8, ptr @"static.27.6", i64 0
  %t18 = call ptr @"?bound@@YAAEAHAEAH@Z"(ptr @"?y@@3HA")
  store ptr %t18, ptr %v27, align 8
  call void @_Init_thread_footer(ptr @"static.27.6.guard")
  br label %L9
L9:
  %t19 = load atomic i32, ptr @"static.28.7.guard" unordered, align 4
  %t20 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t21 = load i32, ptr %t20, align 4
  %t22 = icmp sgt i32 %t19, %t21
  br i1 %t22, label %L10, label %L12
L10:
  call void @_Init_thread_header(ptr @"static.28.7.guard")
  %t23 = load atomic i32, ptr @"static.28.7.guard" unordered, align 4
  %t24 = icmp eq i32 %t23, -1
  br i1 %t24, label %L11, label %L12
L11:
  %v28 = getelementptr inbounds i8, ptr @"static.28.7", i64 0
  %t25 = load ptr, ptr @"static.25.4", align 8
  store ptr %t25, ptr %v28, align 8
  call void @_Init_thread_footer(ptr @"static.28.7.guard")
  br label %L12
L12:
  %t26 = load atomic i32, ptr @"static.29.8.guard" unordered, align 4
  %t27 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t28 = load i32, ptr %t27, align 4
  %t29 = icmp sgt i32 %t26, %t28
  br i1 %t29, label %L13, label %L15
L13:
  call void @_Init_thread_header(ptr @"static.29.8.guard")
  %t30 = load atomic i32, ptr @"static.29.8.guard" unordered, align 4
  %t31 = icmp eq i32 %t30, -1
  br i1 %t31, label %L14, label %L15
L14:
  %v29 = getelementptr inbounds i8, ptr @"static.29.8", i64 0
  %t32 = load ptr, ptr @"static.26.5", align 8
  store ptr %t32, ptr %v29, align 8
  call void @_Init_thread_footer(ptr @"static.29.8.guard")
  br label %L15
L15:
  %t33 = load atomic i32, ptr @"static.30.9.guard" unordered, align 4
  %t34 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t35 = load i32, ptr %t34, align 4
  %t36 = icmp sgt i32 %t33, %t35
  br i1 %t36, label %L16, label %L18
L16:
  call void @_Init_thread_header(ptr @"static.30.9.guard")
  %t37 = load atomic i32, ptr @"static.30.9.guard" unordered, align 4
  %t38 = icmp eq i32 %t37, -1
  br i1 %t38, label %L17, label %L18
L17:
  %v30 = getelementptr inbounds i8, ptr @"static.30.9", i64 0
  %t39 = load ptr, ptr @"static.27.6", align 8
  store ptr %t39, ptr %v30, align 8
  call void @_Init_thread_footer(ptr @"static.30.9.guard")
  br label %L18
L18:
  %t40 = load ptr, ptr @"static.28.7", align 8
  %t41 = load i32, ptr %t40, align 4
  %t42 = load ptr, ptr @"static.29.8", align 8
  %t43 = load i32, ptr %t42, align 4
  %t44 = add nsw i32 %t41, %t43
  %t45 = load ptr, ptr @"static.30.9", align 8
  %t46 = load i32, ptr %t45, align 4
  %t47 = add nsw i32 %t44, %t46
  ret i32 %t47
}

define dso_local i32 @"?of_objects@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"static.34.12", align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr @"static.35.13", align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?by_call@@YAHXZ"()
  %t1 = call i32 @"?by_name@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 1000
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?of_objects@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 100000
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$in_template@H@@YAHAEAH@Z"(ptr @"?y@@3HA")
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define linkonce_odr dso_local i32 @"??$in_template@H@@YAHAEAH@Z"(ptr %a0) comdat {
L0:
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load atomic i32, ptr @"?$TSS0@?1???$in_template@H@@YAHAEAH@Z@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1???$in_template@H@@YAHAEAH@Z@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1???$in_template@H@@YAHAEAH@Z@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v40 = getelementptr inbounds i8, ptr @"?r@?1???$in_template@H@@YAHAEAH@Z@4AEAHEA", i64 0
  %t6 = load ptr, ptr %v37, align 8
  %t7 = call ptr @"?bound@@YAAEAHAEAH@Z"(ptr %t6)
  store ptr %t7, ptr %v40, align 8
  call void @_Init_thread_footer(ptr @"?$TSS0@?1???$in_template@H@@YAHAEAH@Z@4HA")
  br label %L3
L3:
  %t8 = load atomic i32, ptr @"?$TSS1@?1???$in_template@H@@YAHAEAH@Z@4HA" unordered, align 4
  %t9 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t10 = load i32, ptr %t9, align 4
  %t11 = icmp sgt i32 %t8, %t10
  br i1 %t11, label %L4, label %L6
L4:
  call void @_Init_thread_header(ptr @"?$TSS1@?1???$in_template@H@@YAHAEAH@Z@4HA")
  %t12 = load atomic i32, ptr @"?$TSS1@?1???$in_template@H@@YAHAEAH@Z@4HA" unordered, align 4
  %t13 = icmp eq i32 %t12, -1
  br i1 %t13, label %L5, label %L6
L5:
  %v41 = getelementptr inbounds i8, ptr @"?p@?1???$in_template@H@@YAHAEAH@Z@4PEAHEA", i64 0
  %t14 = load ptr, ptr @"?r@?1???$in_template@H@@YAHAEAH@Z@4AEAHEA", align 8
  store ptr %t14, ptr %v41, align 8
  call void @_Init_thread_footer(ptr @"?$TSS1@?1???$in_template@H@@YAHAEAH@Z@4HA")
  br label %L6
L6:
  %t15 = load atomic i32, ptr @"?$TSS2@?1???$in_template@H@@YAHAEAH@Z@4HA" unordered, align 4
  %t16 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t17 = load i32, ptr %t16, align 4
  %t18 = icmp sgt i32 %t15, %t17
  br i1 %t18, label %L7, label %L9
L7:
  call void @_Init_thread_header(ptr @"?$TSS2@?1???$in_template@H@@YAHAEAH@Z@4HA")
  %t19 = load atomic i32, ptr @"?$TSS2@?1???$in_template@H@@YAHAEAH@Z@4HA" unordered, align 4
  %t20 = icmp eq i32 %t19, -1
  br i1 %t20, label %L8, label %L9
L8:
  %v42 = getelementptr inbounds i8, ptr @"?value@?1???$in_template@H@@YAHAEAH@Z@4HA", i64 0
  %t21 = load ptr, ptr @"?r@?1???$in_template@H@@YAHAEAH@Z@4AEAHEA", align 8
  %t22 = load i32, ptr %t21, align 4
  store i32 %t22, ptr %v42, align 4
  call void @_Init_thread_footer(ptr @"?$TSS2@?1???$in_template@H@@YAHAEAH@Z@4HA")
  br label %L9
L9:
  %t23 = load ptr, ptr @"?p@?1???$in_template@H@@YAHAEAH@Z@4PEAHEA", align 8
  %t24 = load i32, ptr %t23, align 4
  %t25 = mul nsw i32 %t24, 10
  %t26 = load ptr, ptr @"?q@?1???$in_template@H@@YAHAEAH@Z@4PEAHEA", align 8
  %t27 = load i32, ptr %t26, align 4
  %t28 = add nsw i32 %t25, %t27
  ret i32 %t28
}

$"??$in_template@H@@YAHAEAH@Z" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"static.20.0" = internal global ptr null, align 8

@"static.20.0.guard" = internal global i32 0, align 4

@"static.21.1" = internal global ptr null, align 8

@"static.21.1.guard" = internal global i32 0, align 4

@"static.22.2" = internal global [16 x i8] zeroinitializer, align 8

@"static.22.2.guard" = internal global i32 0, align 4

@"static.23.3" = internal global [16 x i8] zeroinitializer, align 16

@"static.23.3.guard" = internal global i32 0, align 4

@"static.25.4" = internal global ptr null, align 8

@"static.25.4.guard" = internal global i32 0, align 4

@"static.26.5" = internal global ptr null, align 8

@"static.26.5.guard" = internal global i32 0, align 4

@"static.27.6" = internal global ptr null, align 8

@"static.27.6.guard" = internal global i32 0, align 4

@"static.28.7" = internal global ptr null, align 8

@"static.28.7.guard" = internal global i32 0, align 4

@"static.29.8" = internal global ptr null, align 8

@"static.29.8.guard" = internal global i32 0, align 4

@"static.30.9" = internal global ptr null, align 8

@"static.30.9.guard" = internal global i32 0, align 4

@"static.32.10" = internal global i32 5, align 4

@"static.33.11" = internal global <{ ptr }> <{ ptr @"static.32.10" }>, align 8

@"static.34.12" = internal global <{ ptr }> <{ ptr @"static.32.10" }>, align 8

@"static.35.13" = internal global <{ ptr }> <{ ptr @"static.33.11" }>, align 8

$"?r@?1???$in_template@H@@YAHAEAH@Z@4AEAHEA" = comdat any

@"?r@?1???$in_template@H@@YAHAEAH@Z@4AEAHEA" = linkonce_odr dso_local global ptr null, comdat, align 8

$"?$TSS0@?1???$in_template@H@@YAHAEAH@Z@4HA" = comdat any

@"?$TSS0@?1???$in_template@H@@YAHAEAH@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?p@?1???$in_template@H@@YAHAEAH@Z@4PEAHEA" = comdat any

@"?p@?1???$in_template@H@@YAHAEAH@Z@4PEAHEA" = linkonce_odr dso_local global ptr null, comdat, align 8

$"?$TSS1@?1???$in_template@H@@YAHAEAH@Z@4HA" = comdat any

@"?$TSS1@?1???$in_template@H@@YAHAEAH@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?value@?1???$in_template@H@@YAHAEAH@Z@4HA" = comdat any

@"?value@?1???$in_template@H@@YAHAEAH@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?$TSS2@?1???$in_template@H@@YAHAEAH@Z@4HA" = comdat any

@"?$TSS2@?1???$in_template@H@@YAHAEAH@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?q@?1???$in_template@H@@YAHAEAH@Z@4PEAHEA" = comdat any

@"?q@?1???$in_template@H@@YAHAEAH@Z@4PEAHEA" = linkonce_odr dso_local global <{ ptr }> <{ ptr @"?value@?1???$in_template@H@@YAHAEAH@Z@4HA" }>, comdat, align 8

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

