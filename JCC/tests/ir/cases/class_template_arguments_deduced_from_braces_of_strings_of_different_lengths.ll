target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [24 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %t0 = load atomic i32, ptr @"static.33.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.33.0.guard")
  %t4 = load atomic i32, ptr @"static.33.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v33 = getelementptr inbounds i8, ptr @"static.33.0", i64 0
  store ptr @.str.0, ptr %m1, align 8
  %t6 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr @.str.1, ptr %t6, align 8
  %t7 = getelementptr inbounds i8, ptr %m1, i64 16
  store ptr @.str.2, ptr %t7, align 8
  store ptr %m1, ptr %m0, align 8
  %t8 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 3, ptr %t8, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t9 = call ptr @"??0?$TArr@PEBD@@QEAA@V?$initializer_list@PEBD@std@@@Z"(ptr %v33, ptr %m2)
  call void @_Init_thread_footer(ptr @"static.33.0.guard")
  br label %L3
L3:
  %t10 = getelementptr inbounds i8, ptr @"static.33.0", i64 64
  %t11 = load i32, ptr %t10, align 4
  %t12 = sext i32 1 to i64
  %t13 = call ptr @"??A?$TArr@PEBD@@QEAAAEAPEBD_J@Z"(ptr @"static.33.0", i64 %t12)
  %t14 = load ptr, ptr %t13, align 8
  %t15 = sext i32 0 to i64
  %t16 = getelementptr inbounds i8, ptr %t14, i64 %t15
  %t17 = load i8, ptr %t16, align 1
  %t18 = sext i8 %t17 to i32
  %t19 = add nsw i32 %t11, %t18
  ret i32 %t19
}

define linkonce_odr dso_local ptr @"??0?$TArr@PEBD@@QEAA@V?$initializer_list@PEBD@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 64
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %v27, align 8
  %t4 = call ptr @"?begin@?$initializer_list@PEBD@std@@QEBAPEBQEBDXZ"(ptr %t3)
  store ptr %t4, ptr %v31, align 8
  br label %L1
L1:
  %t5 = load ptr, ptr %v31, align 8
  %t6 = load ptr, ptr %v27, align 8
  %t7 = call ptr @"?begin@?$initializer_list@PEBD@std@@QEBAPEBQEBDXZ"(ptr %t6)
  %t8 = load ptr, ptr %v27, align 8
  %t9 = call i64 @"?size@?$initializer_list@PEBD@std@@QEBA_KXZ"(ptr %t8)
  %t10 = mul i64 %t9, 8
  %t11 = getelementptr inbounds i8, ptr %t7, i64 %t10
  %t12 = icmp ne ptr %t5, %t11
  br i1 %t12, label %L2, label %L4
L2:
  %t13 = load ptr, ptr %v31, align 8
  %t14 = load ptr, ptr %t13, align 8
  %t15 = load ptr, ptr %this.addr, align 8
  %t16 = load ptr, ptr %this.addr, align 8
  %t17 = getelementptr inbounds i8, ptr %t16, i64 64
  %t18 = load i32, ptr %t17, align 4
  %t19 = add nsw i32 %t18, 1
  store i32 %t19, ptr %t17, align 4
  %t20 = sext i32 %t18 to i64
  %t21 = mul i64 %t20, 8
  %t22 = getelementptr inbounds i8, ptr %t15, i64 %t21
  store ptr %t14, ptr %t22, align 8
  br label %L3
L3:
  %t23 = load ptr, ptr %v31, align 8
  %t24 = mul i64 1, 8
  %t25 = getelementptr inbounds i8, ptr %t23, i64 %t24
  store ptr %t25, ptr %v31, align 8
  br label %L1
L4:
  %t26 = load ptr, ptr %this.addr, align 8
  ret ptr %t26
}

$"??0?$TArr@PEBD@@QEAA@V?$initializer_list@PEBD@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??A?$TArr@PEBD@@QEAAAEAPEBD_J@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i64, ptr %v29, align 8
  %t2 = mul i64 %t1, 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  ret ptr %t3
}

$"??A?$TArr@PEBD@@QEAAAEAPEBD_J@Z" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@PEBD@std@@QEBAPEBQEBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@PEBD@std@@QEBAPEBQEBDXZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@PEBD@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@PEBD@std@@QEBA_KXZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@.str.0 = private unnamed_addr constant [6 x i8] c"bytes\00", align 1

@.str.1 = private unnamed_addr constant [4 x i8] c"KiB\00", align 1

@.str.2 = private unnamed_addr constant [4 x i8] c"MiB\00", align 1

@"static.33.0" = internal global [72 x i8] zeroinitializer, align 8

@"static.33.0.guard" = internal global i32 0, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

