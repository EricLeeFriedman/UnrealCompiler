target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?ext@@YAHH@Z"(i32 %a0) {
L0:
  %v32 = alloca i32, align 4
  %v42 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v32, align 4
  %t0 = load atomic i32, ptr @"static.41.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.41.0.guard")
  %t4 = load atomic i32, ptr @"static.41.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v41 = getelementptr inbounds i8, ptr @"static.41.0", i64 0
  %t6 = call ptr @"??0?$Stat@UC@?1??ext@@YAHH@Z@@@QEAA@XZ"(ptr %v41)
  call void @_Init_thread_footer(ptr @"static.41.0.guard")
  br label %L3
L3:
  %t7 = call ptr @"??0C@?1??ext@@YAHH@Z@QEAA@XZ"(ptr %v42)
  %t8 = load i32, ptr @"static.41.0", align 4
  %t9 = load i32, ptr %v42, align 4
  %t10 = mul nsw i32 %t9, 1000
  %t11 = add nsw i32 %t8, %t10
  %t12 = load i32, ptr %v32, align 4
  %t13 = add nsw i32 %t11, %t12
  call void @"??1C@?1??ext@@YAHH@Z@QEAA@XZ"(ptr %v42)
  ret i32 %t13
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?inl@@YAHH@Z"(i32 0)
  %t1 = call i32 @"?inl@@YAHH@Z"(i32 1)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?ext@@YAHH@Z"(i32 0)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define linkonce_odr dso_local ptr @"??0?$Stat@UC@?1??ext@@YAHH@Z@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call i32 @"?flags@C@?1??ext@@YAHH@Z@SAHXZ"()
  %t3 = call ptr @"?name@C@?1??ext@@YAHH@Z@SAPEBDXZ"()
  %t4 = sext i32 0 to i64
  %t5 = getelementptr inbounds i8, ptr %t3, i64 %t4
  %t6 = load i8, ptr %t5, align 1
  %t7 = sext i8 %t6 to i32
  %t8 = sext i8 115 to i32
  %t9 = icmp eq i32 %t7, %t8
  br i1 %t9, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t10 = phi i32 [ 100, %L1 ], [ 0, %L2 ]
  %t11 = add nsw i32 %t2, %t10
  store i32 %t11, ptr %t1, align 4
  %t12 = load ptr, ptr %this.addr, align 8
  ret ptr %t12
}

$"??0?$Stat@UC@?1??ext@@YAHH@Z@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0C@?1??ext@@YAHH@Z@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 5, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0C@?1??ext@@YAHH@Z@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1C@?1??ext@@YAHH@Z@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1C@?1??ext@@YAHH@Z@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?inl@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v17 = alloca i32, align 4
  %v31 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v17, align 4
  %t0 = load i32, ptr %v17, align 4
  %t1 = icmp sgt i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load atomic i32, ptr @"?$TSS0@?4??inl@@YAHH@Z@4HA" unordered, align 4
  %t3 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp sgt i32 %t2, %t4
  br i1 %t5, label %L3, label %L5, !prof !{!"branch_weights", i32 1, i32 2000}
L3:
  call void @_Init_thread_header(ptr @"?$TSS0@?4??inl@@YAHH@Z@4HA")
  %t6 = load atomic i32, ptr @"?$TSS0@?4??inl@@YAHH@Z@4HA" unordered, align 4
  %t7 = icmp eq i32 %t6, -1
  br i1 %t7, label %L4, label %L5
L4:
  %v29 = getelementptr inbounds i8, ptr @"?sb@?4??inl@@YAHH@Z@4U?$Stat@UB@?4??inl@@YAHH@Z@@@A", i64 0
  %t8 = call ptr @"??0?$Stat@UB@?4??inl@@YAHH@Z@@@QEAA@XZ"(ptr %v29)
  call void @_Init_thread_footer(ptr @"?$TSS0@?4??inl@@YAHH@Z@4HA")
  br label %L5
L5:
  %t9 = load i32, ptr @"?sb@?4??inl@@YAHH@Z@4U?$Stat@UB@?4??inl@@YAHH@Z@@@A", align 4
  ret i32 %t9
L2:
  %t10 = load atomic i32, ptr @"?$TSS1@?1??inl@@YAHH@Z@4HA" unordered, align 4
  %t11 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t12 = load i32, ptr %t11, align 4
  %t13 = icmp sgt i32 %t10, %t12
  br i1 %t13, label %L6, label %L8, !prof !{!"branch_weights", i32 1, i32 2000}
L6:
  call void @_Init_thread_header(ptr @"?$TSS1@?1??inl@@YAHH@Z@4HA")
  %t14 = load atomic i32, ptr @"?$TSS1@?1??inl@@YAHH@Z@4HA" unordered, align 4
  %t15 = icmp eq i32 %t14, -1
  br i1 %t15, label %L7, label %L8
L7:
  %v30 = getelementptr inbounds i8, ptr @"?sa@?1??inl@@YAHH@Z@4U?$Stat@UA@?1??inl@@YAHH@Z@@@A", i64 0
  %t16 = call ptr @"??0?$Stat@UA@?1??inl@@YAHH@Z@@@QEAA@XZ"(ptr %v30)
  call void @_Init_thread_footer(ptr @"?$TSS1@?1??inl@@YAHH@Z@4HA")
  br label %L8
L8:
  %t17 = load i32, ptr @"?sa@?1??inl@@YAHH@Z@4U?$Stat@UA@?1??inl@@YAHH@Z@@@A", align 4
  %t18 = load i32, ptr %v17, align 4
  %t19 = call i32 @"?twice@A@?1??inl@@YAHH@Z@QEBAHH@Z"(ptr %v31, i32 %t18)
  %t20 = add nsw i32 %t17, %t19
  ret i32 %t20
}

$"?inl@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?flags@C@?1??ext@@YAHH@Z@SAHXZ"() comdat {
L0:
  ret i32 3
}

$"?flags@C@?1??ext@@YAHH@Z@SAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?name@C@?1??ext@@YAHH@Z@SAPEBDXZ"() comdat {
L0:
  ret ptr @.str.0
}

$"?name@C@?1??ext@@YAHH@Z@SAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Stat@UB@?4??inl@@YAHH@Z@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call i32 @"?flags@B@?4??inl@@YAHH@Z@SAHXZ"()
  %t3 = call ptr @"?name@B@?4??inl@@YAHH@Z@SAPEBDXZ"()
  %t4 = sext i32 0 to i64
  %t5 = getelementptr inbounds i8, ptr %t3, i64 %t4
  %t6 = load i8, ptr %t5, align 1
  %t7 = sext i8 %t6 to i32
  %t8 = sext i8 115 to i32
  %t9 = icmp eq i32 %t7, %t8
  br i1 %t9, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t10 = phi i32 [ 100, %L1 ], [ 0, %L2 ]
  %t11 = add nsw i32 %t2, %t10
  store i32 %t11, ptr %t1, align 4
  %t12 = load ptr, ptr %this.addr, align 8
  ret ptr %t12
}

$"??0?$Stat@UB@?4??inl@@YAHH@Z@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Stat@UA@?1??inl@@YAHH@Z@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call i32 @"?flags@A@?1??inl@@YAHH@Z@SAHXZ"()
  %t3 = call ptr @"?name@A@?1??inl@@YAHH@Z@SAPEBDXZ"()
  %t4 = sext i32 0 to i64
  %t5 = getelementptr inbounds i8, ptr %t3, i64 %t4
  %t6 = load i8, ptr %t5, align 1
  %t7 = sext i8 %t6 to i32
  %t8 = sext i8 115 to i32
  %t9 = icmp eq i32 %t7, %t8
  br i1 %t9, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t10 = phi i32 [ 100, %L1 ], [ 0, %L2 ]
  %t11 = add nsw i32 %t2, %t10
  store i32 %t11, ptr %t1, align 4
  %t12 = load ptr, ptr %this.addr, align 8
  ret ptr %t12
}

$"??0?$Stat@UA@?1??inl@@YAHH@Z@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?twice@A@?1??inl@@YAHH@Z@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v23, align 4
  %t0 = load i32, ptr %v23, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

$"?twice@A@?1??inl@@YAHH@Z@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?flags@B@?4??inl@@YAHH@Z@SAHXZ"() comdat {
L0:
  ret i32 2
}

$"?flags@B@?4??inl@@YAHH@Z@SAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?name@B@?4??inl@@YAHH@Z@SAPEBDXZ"() comdat {
L0:
  ret ptr @.str.1
}

$"?name@B@?4??inl@@YAHH@Z@SAPEBDXZ" = comdat any

define linkonce_odr dso_local i32 @"?flags@A@?1??inl@@YAHH@Z@SAHXZ"() comdat {
L0:
  ret i32 1
}

$"?flags@A@?1??inl@@YAHH@Z@SAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?name@A@?1??inl@@YAHH@Z@SAPEBDXZ"() comdat {
L0:
  ret ptr @.str.2
}

$"?name@A@?1??inl@@YAHH@Z@SAPEBDXZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@.str.0 = private unnamed_addr constant [3 x i8] c"sc\00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"xb\00", align 1

@.str.2 = private unnamed_addr constant [3 x i8] c"sa\00", align 1

@"static.41.0" = internal global [4 x i8] zeroinitializer, align 4

@"static.41.0.guard" = internal global i32 0, align 4

$"?sb@?4??inl@@YAHH@Z@4U?$Stat@UB@?4??inl@@YAHH@Z@@@A" = comdat any

@"?sb@?4??inl@@YAHH@Z@4U?$Stat@UB@?4??inl@@YAHH@Z@@@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"?$TSS0@?4??inl@@YAHH@Z@4HA" = comdat any

@"?$TSS0@?4??inl@@YAHH@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?sa@?1??inl@@YAHH@Z@4U?$Stat@UA@?1??inl@@YAHH@Z@@@A" = comdat any

@"?sa@?1??inl@@YAHH@Z@4U?$Stat@UA@?1??inl@@YAHH@Z@@@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"?$TSS1@?1??inl@@YAHH@Z@4HA" = comdat any

@"?$TSS1@?1??inl@@YAHH@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

