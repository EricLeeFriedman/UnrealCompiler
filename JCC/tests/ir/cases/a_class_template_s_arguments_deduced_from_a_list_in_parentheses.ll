target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?find_static@@YAHW4Part@@@Z"(i32 %a0) {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [12 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %v41 = alloca i32, align 4
  store i32 %a0, ptr %v41, align 4
  %t0 = load atomic i32, ptr @"static.43.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.43.0.guard")
  %t4 = load atomic i32, ptr @"static.43.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v43 = getelementptr inbounds i8, ptr @"static.43.0", i64 0
  store i32 0, ptr %m1, align 4
  %t6 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 1, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %m1, i64 8
  store i32 2, ptr %t7, align 4
  store ptr %m1, ptr %m0, align 8
  %t8 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 3, ptr %t8, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t9 = call ptr @"??0?$Arr@W4Part@@@@QEAA@V?$initializer_list@W4Part@@@std@@@Z"(ptr %v43, ptr %m2)
  call void @_Init_thread_footer(ptr @"static.43.0.guard")
  br label %L3
L3:
  %t10 = load i32, ptr %v41, align 4
  %t11 = call i32 @"?find@?$Arr@W4Part@@@@QEBAHW4Part@@@Z"(ptr @"static.43.0", i32 %t10)
  ret i32 %t11
}

define dso_local i32 @"?find_local@@YAHW4Part@@@Z"(i32 %a0) {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %v44 = alloca i32, align 4
  %v46 = alloca [36 x i8], align 4
  store i32 %a0, ptr %v44, align 4
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 3, ptr %t0, align 4
  store ptr %m1, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t2 = call ptr @"??0?$Arr@W4Part@@@@QEAA@V?$initializer_list@W4Part@@@std@@@Z"(ptr %v46, ptr %m2)
  %t3 = load i32, ptr %v44, align 4
  %t4 = call i32 @"?find@?$Arr@W4Part@@@@QEBAHW4Part@@@Z"(ptr %v46, i32 %t3)
  %t5 = getelementptr inbounds i8, ptr %v46, i64 32
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t4, %t7
  ret i32 %t8
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?find_static@@YAHW4Part@@@Z"(i32 2)
  %t1 = call i32 @"?find_local@@YAHW4Part@@@Z"(i32 3)
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?find_static@@YAHW4Part@@@Z"(i32 3)
  %t5 = mul nsw i32 %t4, 1000
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define linkonce_odr dso_local ptr @"??0?$Arr@W4Part@@@@QEAA@V?$initializer_list@W4Part@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 32
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %v30, align 8
  %t4 = call ptr @"?begin@?$initializer_list@W4Part@@@std@@QEBAPEBW4Part@@XZ"(ptr %t3)
  store ptr %t4, ptr %v34, align 8
  br label %L1
L1:
  %t5 = load ptr, ptr %v34, align 8
  %t6 = load ptr, ptr %v30, align 8
  %t7 = call ptr @"?begin@?$initializer_list@W4Part@@@std@@QEBAPEBW4Part@@XZ"(ptr %t6)
  %t8 = load ptr, ptr %v30, align 8
  %t9 = call i64 @"?size@?$initializer_list@W4Part@@@std@@QEBA_KXZ"(ptr %t8)
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %t7, i64 %t10
  %t12 = icmp ne ptr %t5, %t11
  br i1 %t12, label %L2, label %L4
L2:
  %t13 = load ptr, ptr %v34, align 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = load ptr, ptr %this.addr, align 8
  %t16 = load ptr, ptr %this.addr, align 8
  %t17 = getelementptr inbounds i8, ptr %t16, i64 32
  %t18 = load i32, ptr %t17, align 4
  %t19 = add nsw i32 %t18, 1
  store i32 %t19, ptr %t17, align 4
  %t20 = sext i32 %t18 to i64
  %t21 = mul i64 %t20, 4
  %t22 = getelementptr inbounds i8, ptr %t15, i64 %t21
  store i32 %t14, ptr %t22, align 4
  br label %L3
L3:
  %t23 = load ptr, ptr %v34, align 8
  %t24 = mul i64 1, 4
  %t25 = getelementptr inbounds i8, ptr %t23, i64 %t24
  store ptr %t25, ptr %v34, align 8
  br label %L1
L4:
  %t26 = load ptr, ptr %this.addr, align 8
  ret ptr %t26
}

$"??0?$Arr@W4Part@@@@QEAA@V?$initializer_list@W4Part@@@std@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?find@?$Arr@W4Part@@@@QEBAHW4Part@@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca i32, align 4
  %v35 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v32, align 4
  store i32 0, ptr %v35, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v35, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 32
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp slt i32 %t0, %t3
  br i1 %t4, label %L2, label %L4
L2:
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load i32, ptr %v35, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %t5, i64 %t8
  %t10 = load i32, ptr %t9, align 4
  %t11 = load i32, ptr %v32, align 4
  %t12 = icmp eq i32 %t10, %t11
  br i1 %t12, label %L5, label %L6
L5:
  %t13 = load i32, ptr %v35, align 4
  ret i32 %t13
L6:
  br label %L3
L3:
  %t14 = load i32, ptr %v35, align 4
  %t15 = add nsw i32 %t14, 1
  store i32 %t15, ptr %v35, align 4
  br label %L1
L4:
  %t16 = sub nsw i32 0, 1
  ret i32 %t16
}

$"?find@?$Arr@W4Part@@@@QEBAHW4Part@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@W4Part@@@std@@QEBAPEBW4Part@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@W4Part@@@std@@QEBAPEBW4Part@@XZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@W4Part@@@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@W4Part@@@std@@QEBA_KXZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"static.43.0" = internal global [36 x i8] zeroinitializer, align 4

@"static.43.0.guard" = internal global i32 0, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

