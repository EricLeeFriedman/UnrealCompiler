target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?kNumbers@@3QBHB" = internal constant [3 x i32] [i32 4, i32 5, i32 6], align 4

@"?kSecond@@3UInts@@B" = internal constant <{ ptr }> <{ ptr getelementptr inbounds (i8, ptr @"?kNumbers@@3QBHB", i64 4) }>, align 8

@"?kAll@@3UInts@@B" = internal constant <{ ptr }> <{ ptr @"?kNumbers@@3QBHB" }>, align 8

@"?made@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?table@@YAHH@Z"(i32 %a0) {
L0:
  %v33 = alloca i32, align 4
  %v43 = alloca [8 x i8], align 4
  store i32 %a0, ptr %v33, align 4
  %t0 = load atomic i32, ptr @"static.36.1.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.36.1.guard")
  %t4 = load atomic i32, ptr @"static.36.1.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v36 = getelementptr inbounds i8, ptr @"static.36.1", i64 0
  %t6 = call ptr @"??0Text@@QEAA@PEBD@Z"(ptr %v36, ptr @"static.35.0")
  call void @_Init_thread_footer(ptr @"static.36.1.guard")
  br label %L3
L3:
  %t7 = load atomic i32, ptr @"static.37.2.guard" unordered, align 4
  %t8 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t9 = load i32, ptr %t8, align 4
  %t10 = icmp sgt i32 %t7, %t9
  br i1 %t10, label %L4, label %L6, !prof !{!"branch_weights", i32 1, i32 2000}
L4:
  call void @_Init_thread_header(ptr @"static.37.2.guard")
  %t11 = load atomic i32, ptr @"static.37.2.guard" unordered, align 4
  %t12 = icmp eq i32 %t11, -1
  br i1 %t12, label %L5, label %L6
L5:
  %v37 = getelementptr inbounds i8, ptr @"static.37.2", i64 0
  %t13 = call ptr @"??$?0$02@Sized@@QEAA@AEAY02$$CBD@Z"(ptr %v37, ptr @"static.35.0")
  call void @_Init_thread_footer(ptr @"static.37.2.guard")
  br label %L6
L6:
  call void @llvm.memset.p0.i64(ptr align 4 %v43, i8 0, i64 8, i1 false)
  %t14 = load i32, ptr %v33, align 4
  store i32 %t14, ptr %v43, align 4
  %t15 = getelementptr inbounds i8, ptr %v43, i64 4
  %t16 = load ptr, ptr @"static.36.1", align 8
  %t17 = sext i32 1 to i64
  %t18 = getelementptr inbounds i8, ptr %t16, i64 %t17
  %t19 = load i8, ptr %t18, align 1
  %t20 = sext i8 %t19 to i32
  store i32 %t20, ptr %t15, align 4
  %t21 = call i32 @"?get@Entry@?1??table@@YAHH@Z@QEBAHXZ"(ptr %v43)
  %t22 = mul nsw i32 %t21, 10
  %t23 = getelementptr inbounds i8, ptr %v43, i64 4
  %t24 = load i32, ptr %t23, align 4
  %t25 = add nsw i32 %t22, %t24
  ret i32 %t25
}

define dso_local i32 @"?late@@YAHH@Z"(i32 %a0) {
L0:
  %v45 = alloca i32, align 4
  store i32 %a0, ptr %v45, align 4
  %t0 = load i32, ptr %v45, align 4
  %t1 = load i32, ptr @"?made@@3HA", align 4
  %t2 = add nsw i32 %t1, %t0
  store i32 %t2, ptr @"?made@@3HA", align 4
  %t3 = load i32, ptr @"?made@@3HA", align 4
  ret i32 %t3
}

define dso_local i32 @"?counted@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = load atomic i32, ptr @"static.48.3.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.48.3.guard")
  %t4 = load atomic i32, ptr @"static.48.3.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v48 = getelementptr inbounds i8, ptr @"static.48.3", i64 0
  %t6 = call i32 @"?late@@YAHH@Z"(i32 5)
  store i32 %t6, ptr %v48, align 4
  call void @_Init_thread_footer(ptr @"static.48.3.guard")
  br label %L3
L3:
  %t7 = load atomic i32, ptr @"static.49.4.guard" unordered, align 4
  %t8 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t9 = load i32, ptr %t8, align 4
  %t10 = icmp sgt i32 %t7, %t9
  br i1 %t10, label %L4, label %L6, !prof !{!"branch_weights", i32 1, i32 2000}
L4:
  call void @_Init_thread_header(ptr @"static.49.4.guard")
  %t11 = load atomic i32, ptr @"static.49.4.guard" unordered, align 4
  %t12 = icmp eq i32 %t11, -1
  br i1 %t12, label %L5, label %L6
L5:
  %v49 = getelementptr inbounds i8, ptr @"static.49.4", i64 0
  %t13 = load i32, ptr @"?made@@3HA", align 4
  %t14 = icmp sgt i32 %t13, 100
  br i1 %t14, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t15 = phi i32 [ 0, %L7 ], [ 2, %L8 ]
  %t16 = sext i32 %t15 to i64
  %t17 = mul i64 %t16, 4
  %t18 = getelementptr inbounds i8, ptr @"?kNumbers@@3QBHB", i64 %t17
  %t19 = call ptr @"??0Ints@@QEAA@PEBH@Z"(ptr %v49, ptr %t18)
  call void @_Init_thread_footer(ptr @"static.49.4.guard")
  br label %L6
L6:
  %t20 = call i32 @"?get@Reader@?1??counted@@YAHXZ@QEBAHXZ"(ptr %m0)
  ret i32 %t20
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?table@@YAHH@Z"(i32 2)
  %t1 = call i32 @"?table@@YAHH@Z"(i32 1)
  %t2 = mul nsw i32 %t1, 3
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?counted@@YAHXZ"()
  %t5 = add nsw i32 %t3, %t4
  %t6 = call i32 @"?counted@@YAHXZ"()
  %t7 = mul nsw i32 %t6, 7
  %t8 = add nsw i32 %t5, %t7
  %t9 = load ptr, ptr @"?kSecond@@3UInts@@B", align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t8, %t10
  %t12 = load ptr, ptr @"?kAll@@3UInts@@B", align 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t11, %t13
  %t15 = call i32 @"??$sized@H@@YAHXZ"()
  %t16 = add nsw i32 %t14, %t15
  %t17 = call i32 @"??$sized@D@@YAHXZ"()
  %t18 = add nsw i32 %t16, %t17
  ret i32 %t18
}

define linkonce_odr dso_local ptr @"??0Text@@QEAA@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v15, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 3, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Text@@QEAA@PEBD@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0$02@Sized@@QEAA@AEAY02$$CBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v22, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 3, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0$02@Sized@@QEAA@AEAY02$$CBD@Z" = comdat any

define linkonce_odr dso_local i32 @"?get@Entry@?1??table@@YAHH@Z@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = getelementptr inbounds i8, ptr @"static.36.1", i64 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 100
  %t3 = load ptr, ptr @"static.36.1", align 8
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = getelementptr inbounds i8, ptr %t3, i64 %t6
  %t8 = load i8, ptr %t7, align 1
  %t9 = sext i8 %t8 to i32
  %t10 = add nsw i32 %t2, %t9
  %t11 = load ptr, ptr @"static.37.2", align 8
  %t12 = load ptr, ptr %this.addr, align 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = sext i32 %t13 to i64
  %t15 = getelementptr inbounds i8, ptr %t11, i64 %t14
  %t16 = load i8, ptr %t15, align 1
  %t17 = sext i8 %t16 to i32
  %t18 = mul nsw i32 %t17, 10
  %t19 = add nsw i32 %t10, %t18
  %t20 = getelementptr inbounds i8, ptr @"static.37.2", i64 8
  %t21 = load i32, ptr %t20, align 4
  %t22 = add nsw i32 %t19, %t21
  ret i32 %t22
}

$"?get@Entry@?1??table@@YAHH@Z@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Ints@@QEAA@PEBH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v28, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Ints@@QEAA@PEBH@Z" = comdat any

define linkonce_odr dso_local i32 @"?get@Reader@?1??counted@@YAHXZ@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"static.48.3", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load ptr, ptr @"static.49.4", align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"?get@Reader@?1??counted@@YAHXZ@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$sized@H@@YAHXZ"() comdat {
L0:
  %v61 = alloca [1 x i8], align 1
  %t0 = call i32 @"?get@Local@?1???$sized@H@@YAHXZ@QEAAHXZ"(ptr %v61)
  ret i32 %t0
}

$"??$sized@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$sized@D@@YAHXZ"() comdat {
L0:
  %v61 = alloca [1 x i8], align 1
  %t0 = call i32 @"?get@Local@?1???$sized@D@@YAHXZ@QEAAHXZ"(ptr %v61)
  ret i32 %t0
}

$"??$sized@D@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@Local@?1???$sized@H@@YAHXZ@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sext i32 2 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?Each@?1???$sized@H@@YAHXZ@4QBHB", i64 %t1
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 16, %t3
  ret i32 %t4
}

$"?get@Local@?1???$sized@H@@YAHXZ@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@Local@?1???$sized@D@@YAHXZ@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sext i32 2 to i64
  %t1 = getelementptr inbounds i8, ptr @"?Each@?1???$sized@D@@YAHXZ@4QBDB", i64 %t0
  %t2 = load i8, ptr %t1, align 1
  %t3 = sext i8 %t2 to i32
  %t4 = add nsw i32 4, %t3
  ret i32 %t4
}

$"?get@Local@?1???$sized@D@@YAHXZ@QEAAHXZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"static.35.0" = internal constant [3 x i8] c"\00\01\07", align 1

@"static.36.1" = internal global [16 x i8] zeroinitializer, align 8

@"static.36.1.guard" = internal global i32 0, align 4

@"static.37.2" = internal global [16 x i8] zeroinitializer, align 8

@"static.37.2.guard" = internal global i32 0, align 4

@"static.48.3" = internal global i32 0, align 4

@"static.48.3.guard" = internal global i32 0, align 4

@"static.49.4" = internal global [8 x i8] zeroinitializer, align 8

@"static.49.4.guard" = internal global i32 0, align 4

$"?Each@?1???$sized@H@@YAHXZ@4QBHB" = comdat any

@"?Each@?1???$sized@H@@YAHXZ@4QBHB" = linkonce_odr dso_local constant [16 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00", comdat, align 16

$"?Bytes@?1???$sized@H@@YAHXZ@4HB" = comdat any

@"?Bytes@?1???$sized@H@@YAHXZ@4HB" = linkonce_odr dso_local constant i32 16, comdat, align 4

$"?Each@?1???$sized@D@@YAHXZ@4QBDB" = comdat any

@"?Each@?1???$sized@D@@YAHXZ@4QBDB" = linkonce_odr dso_local constant [4 x i8] c"\01\02\03\04", comdat, align 1

$"?Bytes@?1???$sized@D@@YAHXZ@4HB" = comdat any

@"?Bytes@?1???$sized@D@@YAHXZ@4HB" = linkonce_odr dso_local constant i32 4, comdat, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

