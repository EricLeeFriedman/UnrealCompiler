target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"??_U@YAPEAX_K@Z"(i64 %a0) {
L0:
  %v22 = alloca i64, align 8
  store i64 %a0, ptr %v22, align 8
  %t0 = load i64, ptr %v22, align 8
  %t1 = icmp ne i64 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i64, ptr %v22, align 8
  br label %L3
L2:
  %t3 = sext i32 1 to i64
  br label %L3
L3:
  %t4 = phi i64 [ %t2, %L1 ], [ %t3, %L2 ]
  %t5 = call ptr @"??2@YAPEAX_K@Z"(i64 %t4)
  ret ptr %t5
}

define dso_local void @"??_V@YAXPEAX@Z"(ptr %a0) {
L0:
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %v24, align 8
  call void @"??3@YAXPEAX@Z"(ptr %t0)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v33 = alloca ptr, align 8
  %v34 = alloca i32, align 4
  %t0 = call i32 @"atexit"(ptr @"?bye@@YAXXZ")
  %t1 = sext i32 2 to i64
  %t2 = mul i64 %t1, 4
  %t3 = add i64 %t2, 8
  %t4 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t3)
  store i64 %t1, ptr %t4, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  store i64 0, ptr %m0, align 8
  br label %L1
L1:
  %t6 = load i64, ptr %m0, align 8
  %t7 = icmp ult i64 %t6, %t1
  br i1 %t7, label %L2, label %L3
L2:
  %t8 = getelementptr inbounds [4 x i8], ptr %t5, i64 %t6
  %t9 = call ptr @"??0S@@QEAA@XZ"(ptr %t8)
  %t10 = add i64 %t6, 1
  store i64 %t10, ptr %m0, align 8
  br label %L1
L3:
  store ptr %t5, ptr %v33, align 8
  %t11 = load ptr, ptr %v33, align 8
  %t12 = sext i32 1 to i64
  %t13 = mul i64 %t12, 4
  %t14 = getelementptr inbounds i8, ptr %t11, i64 %t13
  %t15 = load i32, ptr %t14, align 4
  store i32 %t15, ptr %v34, align 4
  %t16 = load ptr, ptr %v33, align 8
  %t17 = icmp ne ptr %t16, null
  br i1 %t17, label %L4, label %L5
L4:
  %t18 = getelementptr inbounds i8, ptr %t16, i64 -8
  %t19 = load i64, ptr %t18, align 8
  store i64 %t19, ptr %m1, align 8
  br label %L6
L6:
  %t20 = load i64, ptr %m1, align 8
  %t21 = icmp ne i64 %t20, 0
  br i1 %t21, label %L7, label %L8
L7:
  %t22 = sub i64 %t20, 1
  store i64 %t22, ptr %m1, align 8
  %t23 = getelementptr inbounds [4 x i8], ptr %t16, i64 %t22
  call void @"??1S@@QEAA@XZ"(ptr %t23)
  br label %L6
L8:
  %t24 = mul i64 %t19, 4
  %t25 = add i64 %t24, 8
  call void @"??_V@YAXPEAX_K@Z"(ptr %t18, i64 %t25)
  br label %L5
L5:
  %t26 = load atomic i32, ptr @"static.35.0.guard" unordered, align 4
  %t27 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t28 = load i32, ptr %t27, align 4
  %t29 = icmp sgt i32 %t26, %t28
  br i1 %t29, label %L9, label %L11
L9:
  call void @_Init_thread_header(ptr @"static.35.0.guard")
  %t30 = load atomic i32, ptr @"static.35.0.guard" unordered, align 4
  %t31 = icmp eq i32 %t30, -1
  br i1 %t31, label %L10, label %L11
L10:
  %v35 = getelementptr inbounds i8, ptr @"static.35.0", i64 0
  %t32 = call ptr @"??0S@@QEAA@XZ"(ptr %v35)
  %t33 = call i32 @atexit(ptr @"static.end.0")
  call void @_Init_thread_footer(ptr @"static.35.0.guard")
  br label %L11
L11:
  %t34 = load i32, ptr %v34, align 4
  %t35 = load i32, ptr @"static.35.0", align 4
  %t36 = add nsw i32 %t34, %t35
  ret i32 %t36
}

define internal void @"static.end.0"() {
L0:
  call void @"??1S@@QEAA@XZ"(ptr @"static.35.0")
  ret void
}

define internal void @"?bye@@YAXXZ"() {
L0:
  ret void
}

define linkonce_odr dso_local ptr @"??0S@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0S@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1S@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1S@@QEAA@XZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

declare dso_local void @"??_V@YAXPEAX_K@Z"(ptr, i64)

@"static.35.0" = internal global [4 x i8] zeroinitializer, align 4

@"static.35.0.guard" = internal global i32 0, align 4

declare dso_local ptr @"??2@YAPEAX_K@Z"(i64)

declare dso_local void @"??3@YAXPEAX@Z"(ptr)

declare dso_local i32 @"atexit"(ptr)

