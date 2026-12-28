target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?made@@3HA" = dso_local global i32 0, align 4

define dso_local void @"?make@@YA?AUP@@XZ"(ptr sret([12 x i8]) align 4 %ret) {
L0:
  %t0 = load i32, ptr @"?made@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?made@@3HA", align 4
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 12, i1 false)
  store i32 1, ptr %ret, align 4
  %t2 = getelementptr inbounds i8, ptr %ret, i64 4
  store i32 2, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %ret, i64 8
  store i32 3, ptr %t3, align 4
  ret void
}

define dso_local i32 @"?f@@YAHH@Z"(i32 %a0) {
L0:
  %v48 = alloca i32, align 4
  %v51 = alloca ptr, align 8
  %v52 = alloca ptr, align 8
  %v53 = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  store i32 %a0, ptr %v48, align 4
  %t0 = load atomic i32, ptr @"static.50.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"static.50.0.guard")
  %t4 = load atomic i32, ptr @"static.50.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v50 = getelementptr inbounds i8, ptr @"static.50.0", i64 0
  call void @"?make@@YA?AUP@@XZ"(ptr sret([12 x i8]) align 4 %v50)
  call void @_Init_thread_footer(ptr @"static.50.0.guard")
  br label %L3
L3:
  %t6 = load atomic i32, ptr @"static.50.0.guard0" unordered, align 4
  %t7 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t8 = load i32, ptr %t7, align 4
  %t9 = icmp sgt i32 %t6, %t8
  br i1 %t9, label %L4, label %L6
L4:
  call void @_Init_thread_header(ptr @"static.50.0.guard0")
  %t10 = load atomic i32, ptr @"static.50.0.guard0" unordered, align 4
  %t11 = icmp eq i32 %t10, -1
  br i1 %t11, label %L5, label %L6
L5:
  %t12 = call i32 @"??$get@$0A@@P@@QEBAHXZ"(ptr @"static.50.0")
  store i32 %t12, ptr @"static.50.0.got0", align 4
  store ptr @"static.50.0.got0", ptr @"static.50.0.ptr0", align 8
  %t13 = call i32 @"??$get@$00@P@@QEBAHXZ"(ptr @"static.50.0")
  store i32 %t13, ptr @"static.50.0.got1", align 4
  store ptr @"static.50.0.got1", ptr @"static.50.0.ptr1", align 8
  %t14 = call i32 @"??$get@$01@P@@QEBAHXZ"(ptr @"static.50.0")
  store i32 %t14, ptr @"static.50.0.got2", align 4
  store ptr @"static.50.0.got2", ptr @"static.50.0.ptr2", align 8
  call void @_Init_thread_footer(ptr @"static.50.0.guard0")
  br label %L6
L6:
  %t15 = load ptr, ptr @"static.50.0.ptr0", align 8
  store ptr %t15, ptr %v51, align 8
  %t16 = load ptr, ptr @"static.50.0.ptr1", align 8
  store ptr %t16, ptr %v52, align 8
  %t17 = load ptr, ptr @"static.50.0.ptr2", align 8
  store ptr %t17, ptr %v53, align 8
  %t18 = load atomic i32, ptr @"static.55.2.guard" unordered, align 4
  %t19 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t20 = load i32, ptr %t19, align 4
  %t21 = icmp sgt i32 %t18, %t20
  br i1 %t21, label %L7, label %L9
L7:
  call void @_Init_thread_header(ptr @"static.55.2.guard")
  %t22 = load atomic i32, ptr @"static.55.2.guard" unordered, align 4
  %t23 = icmp eq i32 %t22, -1
  br i1 %t23, label %L8, label %L9
L8:
  %v55 = getelementptr inbounds i8, ptr @"static.55.2", i64 0
  store ptr @"static.54.1", ptr %v55, align 8
  call void @_Init_thread_footer(ptr @"static.55.2.guard")
  br label %L9
L9:
  %t24 = load atomic i32, ptr @"static.55.2.guard0" unordered, align 4
  %t25 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t26 = load i32, ptr %t25, align 4
  %t27 = icmp sgt i32 %t24, %t26
  br i1 %t27, label %L10, label %L12
L10:
  call void @_Init_thread_header(ptr @"static.55.2.guard0")
  %t28 = load atomic i32, ptr @"static.55.2.guard0" unordered, align 4
  %t29 = icmp eq i32 %t28, -1
  br i1 %t29, label %L11, label %L12
L11:
  %t30 = load ptr, ptr @"static.55.2", align 8
  %t31 = call ptr @"??$get@$0A@@R@@QEAAAEAHXZ"(ptr %t30)
  store ptr %t31, ptr @"static.55.2.ptr0", align 8
  %t32 = load ptr, ptr @"static.55.2", align 8
  %t33 = call ptr @"??$get@$00@R@@QEAAAEAHXZ"(ptr %t32)
  store ptr %t33, ptr @"static.55.2.ptr1", align 8
  call void @_Init_thread_footer(ptr @"static.55.2.guard0")
  br label %L12
L12:
  %t34 = load ptr, ptr @"static.55.2.ptr0", align 8
  store ptr %t34, ptr %v56, align 8
  %t35 = load ptr, ptr @"static.55.2.ptr1", align 8
  store ptr %t35, ptr %v57, align 8
  %t36 = load i32, ptr %v48, align 4
  %t37 = icmp ne i32 %t36, 0
  br i1 %t37, label %L13, label %L14
L13:
  %t38 = load i32, ptr %v48, align 4
  %t39 = load ptr, ptr %v51, align 8
  store i32 %t38, ptr %t39, align 4
  %t40 = load i32, ptr %v48, align 4
  %t41 = load ptr, ptr %v56, align 8
  store i32 %t40, ptr %t41, align 4
  br label %L14
L14:
  %t42 = load ptr, ptr %v51, align 8
  %t43 = load i32, ptr %t42, align 4
  %t44 = mul nsw i32 %t43, 100
  %t45 = load ptr, ptr %v52, align 8
  %t46 = load i32, ptr %t45, align 4
  %t47 = add nsw i32 %t44, %t46
  %t48 = load ptr, ptr %v53, align 8
  %t49 = load i32, ptr %t48, align 4
  %t50 = add nsw i32 %t47, %t49
  %t51 = load ptr, ptr %v56, align 8
  %t52 = load i32, ptr %t51, align 4
  %t53 = add nsw i32 %t50, %t52
  %t54 = load ptr, ptr %v57, align 8
  %t55 = load i32, ptr %t54, align 4
  %t56 = add nsw i32 %t53, %t55
  %t57 = sext i32 0 to i64
  %t58 = mul i64 %t57, 4
  %t59 = getelementptr inbounds i8, ptr @"static.54.1", i64 %t58
  %t60 = load i32, ptr %t59, align 4
  %t61 = add nsw i32 %t56, %t60
  ret i32 %t61
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v69 = alloca i32, align 4
  %t0 = call i32 @"?f@@YAHH@Z"(i32 0)
  store i32 %t0, ptr %v69, align 4
  %t1 = load i32, ptr %v69, align 4
  %t2 = mul nsw i32 %t1, 1000
  %t3 = call i32 @"?f@@YAHH@Z"(i32 7)
  %t4 = add nsw i32 %t2, %t3
  store i32 %t4, ptr %v69, align 4
  %t5 = load i32, ptr %v69, align 4
  %t6 = mul nsw i32 %t5, 1000
  %t7 = call i32 @"?f@@YAHH@Z"(i32 0)
  %t8 = add nsw i32 %t6, %t7
  store i32 %t8, ptr %v69, align 4
  %t9 = load i32, ptr %v69, align 4
  %t10 = mul nsw i32 %t9, 1000
  %t11 = call i32 @"?g@@YAHH@Z"(i32 2)
  %t12 = add nsw i32 %t10, %t11
  %t13 = call i32 @"?g@@YAHH@Z"(i32 0)
  %t14 = add nsw i32 %t12, %t13
  store i32 %t14, ptr %v69, align 4
  %t15 = load i32, ptr %v69, align 4
  %t16 = mul nsw i32 %t15, 10
  %t17 = load i32, ptr @"?made@@3HA", align 4
  %t18 = add nsw i32 %t16, %t17
  ret i32 %t18
}

define linkonce_odr dso_local i32 @"??$get@$0A@@P@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

$"??$get@$0A@@P@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$get@$00@P@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

$"??$get@$00@P@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$get@$01@P@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sext i32 2 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

$"??$get@$01@P@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$get@$0A@@R@@QEAAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  ret ptr %t3
}

$"??$get@$0A@@R@@QEAAAEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$get@$00@R@@QEAAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  ret ptr %t3
}

$"??$get@$00@R@@QEAAAEAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v58 = alloca i32, align 4
  %v61 = alloca ptr, align 8
  %v62 = alloca ptr, align 8
  %v63 = alloca ptr, align 8
  %v66 = alloca ptr, align 8
  %v67 = alloca ptr, align 8
  store i32 %a0, ptr %v58, align 4
  %t0 = load atomic i32, ptr @"?$TSS0@?1??g@@YAHH@Z@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1??g@@YAHH@Z@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1??g@@YAHH@Z@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v60 = getelementptr inbounds i8, ptr @"?$S1@?1??g@@YAHH@Z@4UP@@A", i64 0
  call void @"?make@@YA?AUP@@XZ"(ptr sret([12 x i8]) align 4 %v60)
  call void @_Init_thread_footer(ptr @"?$TSS0@?1??g@@YAHH@Z@4HA")
  br label %L3
L3:
  %t6 = load atomic i32, ptr @"?$S1@?1??g@@YAHH@Z@4UP@@A.guard0" unordered, align 4
  %t7 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t8 = load i32, ptr %t7, align 4
  %t9 = icmp sgt i32 %t6, %t8
  br i1 %t9, label %L4, label %L6
L4:
  call void @_Init_thread_header(ptr @"?$S1@?1??g@@YAHH@Z@4UP@@A.guard0")
  %t10 = load atomic i32, ptr @"?$S1@?1??g@@YAHH@Z@4UP@@A.guard0" unordered, align 4
  %t11 = icmp eq i32 %t10, -1
  br i1 %t11, label %L5, label %L6
L5:
  %t12 = call i32 @"??$get@$0A@@P@@QEBAHXZ"(ptr @"?$S1@?1??g@@YAHH@Z@4UP@@A")
  store i32 %t12, ptr @"?$S1@?1??g@@YAHH@Z@4UP@@A.got0", align 4
  store ptr @"?$S1@?1??g@@YAHH@Z@4UP@@A.got0", ptr @"?$S1@?1??g@@YAHH@Z@4UP@@A.ptr0", align 8
  %t13 = call i32 @"??$get@$00@P@@QEBAHXZ"(ptr @"?$S1@?1??g@@YAHH@Z@4UP@@A")
  store i32 %t13, ptr @"?$S1@?1??g@@YAHH@Z@4UP@@A.got1", align 4
  store ptr @"?$S1@?1??g@@YAHH@Z@4UP@@A.got1", ptr @"?$S1@?1??g@@YAHH@Z@4UP@@A.ptr1", align 8
  %t14 = call i32 @"??$get@$01@P@@QEBAHXZ"(ptr @"?$S1@?1??g@@YAHH@Z@4UP@@A")
  store i32 %t14, ptr @"?$S1@?1??g@@YAHH@Z@4UP@@A.got2", align 4
  store ptr @"?$S1@?1??g@@YAHH@Z@4UP@@A.got2", ptr @"?$S1@?1??g@@YAHH@Z@4UP@@A.ptr2", align 8
  call void @_Init_thread_footer(ptr @"?$S1@?1??g@@YAHH@Z@4UP@@A.guard0")
  br label %L6
L6:
  %t15 = load ptr, ptr @"?$S1@?1??g@@YAHH@Z@4UP@@A.ptr0", align 8
  store ptr %t15, ptr %v61, align 8
  %t16 = load ptr, ptr @"?$S1@?1??g@@YAHH@Z@4UP@@A.ptr1", align 8
  store ptr %t16, ptr %v62, align 8
  %t17 = load ptr, ptr @"?$S1@?1??g@@YAHH@Z@4UP@@A.ptr2", align 8
  store ptr %t17, ptr %v63, align 8
  %t18 = load atomic i32, ptr @"?$TSS1@?1??g@@YAHH@Z@4HA" unordered, align 4
  %t19 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t20 = load i32, ptr %t19, align 4
  %t21 = icmp sgt i32 %t18, %t20
  br i1 %t21, label %L7, label %L9
L7:
  call void @_Init_thread_header(ptr @"?$TSS1@?1??g@@YAHH@Z@4HA")
  %t22 = load atomic i32, ptr @"?$TSS1@?1??g@@YAHH@Z@4HA" unordered, align 4
  %t23 = icmp eq i32 %t22, -1
  br i1 %t23, label %L8, label %L9
L8:
  %v65 = getelementptr inbounds i8, ptr @"?$S2@?1??g@@YAHH@Z@4PAHA", i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v65, ptr align 4 @"?arr@?1??g@@YAHH@Z@4PAHA", i64 8, i1 false)
  call void @_Init_thread_footer(ptr @"?$TSS1@?1??g@@YAHH@Z@4HA")
  br label %L9
L9:
  store ptr @"?$S2@?1??g@@YAHH@Z@4PAHA", ptr %v66, align 8
  %t24 = getelementptr inbounds i8, ptr @"?$S2@?1??g@@YAHH@Z@4PAHA", i64 4
  store ptr %t24, ptr %v67, align 8
  %t25 = load i32, ptr %v58, align 4
  %t26 = icmp ne i32 %t25, 0
  br i1 %t26, label %L10, label %L11
L10:
  %t27 = load i32, ptr %v58, align 4
  %t28 = load ptr, ptr %v61, align 8
  %t29 = load i32, ptr %t28, align 4
  %t30 = add nsw i32 %t29, %t27
  store i32 %t30, ptr %t28, align 4
  %t31 = load i32, ptr %v58, align 4
  %t32 = load ptr, ptr %v66, align 8
  %t33 = load i32, ptr %t32, align 4
  %t34 = add nsw i32 %t33, %t31
  store i32 %t34, ptr %t32, align 4
  br label %L11
L11:
  %t35 = load ptr, ptr %v61, align 8
  %t36 = load i32, ptr %t35, align 4
  %t37 = load ptr, ptr %v62, align 8
  %t38 = load i32, ptr %t37, align 4
  %t39 = add nsw i32 %t36, %t38
  %t40 = load ptr, ptr %v63, align 8
  %t41 = load i32, ptr %t40, align 4
  %t42 = add nsw i32 %t39, %t41
  %t43 = load ptr, ptr %v66, align 8
  %t44 = load i32, ptr %t43, align 4
  %t45 = add nsw i32 %t42, %t44
  %t46 = load ptr, ptr %v67, align 8
  %t47 = load i32, ptr %t46, align 4
  %t48 = add nsw i32 %t45, %t47
  ret i32 %t48
}

$"?g@@YAHH@Z" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"static.50.0" = internal global [12 x i8] zeroinitializer, align 4

@"static.50.0.guard" = internal global i32 0, align 4

@"static.50.0.guard0" = internal global i32 0, align 4

@"static.50.0.ptr0" = internal global ptr null, align 8

@"static.50.0.got0" = internal global [4 x i8] zeroinitializer, align 4

@"static.50.0.ptr1" = internal global ptr null, align 8

@"static.50.0.got1" = internal global [4 x i8] zeroinitializer, align 4

@"static.50.0.ptr2" = internal global ptr null, align 8

@"static.50.0.got2" = internal global [4 x i8] zeroinitializer, align 4

@"static.54.1" = internal global [8 x i8] c"\04\00\00\00\05\00\00\00", align 4

@"static.55.2" = internal global ptr null, align 8

@"static.55.2.guard" = internal global i32 0, align 4

@"static.55.2.guard0" = internal global i32 0, align 4

@"static.55.2.ptr0" = internal global ptr null, align 8

@"static.55.2.ptr1" = internal global ptr null, align 8

$"?$S1@?1??g@@YAHH@Z@4UP@@A" = comdat any

@"?$S1@?1??g@@YAHH@Z@4UP@@A" = linkonce_odr dso_local global [12 x i8] zeroinitializer, comdat, align 4

$"?$TSS0@?1??g@@YAHH@Z@4HA" = comdat any

@"?$TSS0@?1??g@@YAHH@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?$S1@?1??g@@YAHH@Z@4UP@@A.guard0" = comdat any

@"?$S1@?1??g@@YAHH@Z@4UP@@A.guard0" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?$S1@?1??g@@YAHH@Z@4UP@@A.ptr0" = comdat any

@"?$S1@?1??g@@YAHH@Z@4UP@@A.ptr0" = linkonce_odr dso_local global ptr null, comdat, align 8

$"?$S1@?1??g@@YAHH@Z@4UP@@A.got0" = comdat any

@"?$S1@?1??g@@YAHH@Z@4UP@@A.got0" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"?$S1@?1??g@@YAHH@Z@4UP@@A.ptr1" = comdat any

@"?$S1@?1??g@@YAHH@Z@4UP@@A.ptr1" = linkonce_odr dso_local global ptr null, comdat, align 8

$"?$S1@?1??g@@YAHH@Z@4UP@@A.got1" = comdat any

@"?$S1@?1??g@@YAHH@Z@4UP@@A.got1" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"?$S1@?1??g@@YAHH@Z@4UP@@A.ptr2" = comdat any

@"?$S1@?1??g@@YAHH@Z@4UP@@A.ptr2" = linkonce_odr dso_local global ptr null, comdat, align 8

$"?$S1@?1??g@@YAHH@Z@4UP@@A.got2" = comdat any

@"?$S1@?1??g@@YAHH@Z@4UP@@A.got2" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"?arr@?1??g@@YAHH@Z@4PAHA" = comdat any

@"?arr@?1??g@@YAHH@Z@4PAHA" = linkonce_odr dso_local global [8 x i8] c"\07\00\00\00\08\00\00\00", comdat, align 4

$"?$S2@?1??g@@YAHH@Z@4PAHA" = comdat any

@"?$S2@?1??g@@YAHH@Z@4PAHA" = linkonce_odr dso_local global [8 x i8] zeroinitializer, comdat, align 4

$"?$TSS1@?1??g@@YAHH@Z@4HA" = comdat any

@"?$TSS1@?1??g@@YAHH@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

