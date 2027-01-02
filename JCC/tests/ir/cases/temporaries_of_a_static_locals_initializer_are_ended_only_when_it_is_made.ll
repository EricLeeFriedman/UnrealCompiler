target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ended@@3HA" = dso_local global i32 0, align 4

define dso_local void @"?dir@@YA?AUS@@XZ"(ptr sret([8 x i8]) align 8 %ret) {
L0:
  %t0 = call ptr @"??0S@@QEAA@XZ"(ptr %ret)
  ret void
}

define dso_local zeroext i1 @"?exists@@YA_NAEBUS@@@Z"(ptr %a0) {
L0:
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v27, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = icmp eq i32 %t5, 7
  br label %L2
L2:
  %t7 = phi i1 [ false, %L0 ], [ %t6, %L1 ]
  ret i1 %t7
}

define dso_local i32 @"?length@@YAHAEBUT@@@Z"(ptr %a0) {
L0:
  %v29 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %v29, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local zeroext i1 @"?internal@@YA_NXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = load atomic i32, ptr @"static.32.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.32.0.guard")
  %t4 = load atomic i32, ptr @"static.32.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v32 = getelementptr inbounds i8, ptr @"static.32.0", i64 0
  call void @"?dir@@YA?AUS@@XZ"(ptr sret([8 x i8]) align 8 %m0)
  call void @"??K@YA?AUS@@$$QEAU0@PEBD@Z"(ptr sret([8 x i8]) align 8 %m1, ptr %m0, ptr @.str.0)
  %t6 = call zeroext i1 @"?exists@@YA_NAEBUS@@@Z"(ptr %m1)
  %t7 = zext i1 %t6 to i8
  store i8 %t7, ptr %v32, align 1
  call void @"??1S@@QEAA@XZ"(ptr %m1)
  call void @"??1S@@QEAA@XZ"(ptr %m0)
  call void @_Init_thread_footer(ptr @"static.32.0.guard")
  br label %L3
L3:
  %t8 = load i8, ptr @"static.32.0", align 1
  %t9 = trunc i8 %t8 to i1
  ret i1 %t9
}

define dso_local i32 @"?size@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr @llvm.threadlocal.address.p0(ptr @"static.34.1")
  %t1 = call ptr @llvm.threadlocal.address.p0(ptr @"static.34.1.thread")
  %v34 = getelementptr inbounds i8, ptr %t0, i64 0
  %t2 = load i32, ptr %t1, align 4
  %t3 = and i32 %t2, 1
  %t4 = icmp eq i32 %t3, 0
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = or i32 %t2, 1
  store i32 %t5, ptr %t1, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 3, ptr %m0, align 4
  %t6 = call i32 @"?length@@YAHAEBUT@@@Z"(ptr %m0)
  store i32 %t6, ptr %v34, align 4
  call void @"??1T@@QEAA@XZ"(ptr %m0)
  br label %L2
L2:
  %t7 = call ptr @llvm.threadlocal.address.p0(ptr @"static.34.1")
  %t8 = load i32, ptr %t7, align 4
  ret i32 %t8
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v36 = alloca i32, align 4
  %v37 = alloca i32, align 4
  store i32 0, ptr %v36, align 4
  store i32 0, ptr %v37, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v37, align 4
  %t1 = icmp slt i32 %t0, 3
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = call zeroext i1 @"?internal@@YA_NXZ"()
  %t3 = call i32 @"?size@@YAHXZ"()
  %t4 = zext i1 %t2 to i32
  %t5 = add nsw i32 %t4, %t3
  %t6 = load i32, ptr %v36, align 4
  %t7 = add nsw i32 %t6, %t5
  store i32 %t7, ptr %v36, align 4
  br label %L3
L3:
  %t8 = load i32, ptr %v37, align 4
  %t9 = add nsw i32 %t8, 1
  store i32 %t9, ptr %v37, align 4
  br label %L1
L4:
  %t10 = load i32, ptr %v36, align 4
  %t11 = mul nsw i32 %t10, 10
  %t12 = load i32, ptr @"?ended@@3HA", align 4
  %t13 = add nsw i32 %t11, %t12
  ret i32 %t13
}

define linkonce_odr dso_local ptr @"??0S@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  store i32 7, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  store ptr %t2, ptr %t3, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0S@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??K@YA?AUS@@$$QEAU0@PEBD@Z"(ptr sret([8 x i8]) align 8 %ret, ptr %a0, ptr %a1) comdat {
L0:
  %v18 = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %a0, ptr %v18, align 8
  store ptr %a1, ptr %v19, align 8
  %t0 = load ptr, ptr %v18, align 8
  %t1 = call ptr @"??0S@@QEAA@$$QEAU0@@Z"(ptr %ret, ptr %t0)
  ret void
}

$"??K@YA?AUS@@$$QEAU0@PEBD@Z" = comdat any

define linkonce_odr dso_local void @"??1S@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = icmp ne i32 %t5, 7
  br i1 %t6, label %L4, label %L5
L4:
  call void @llvm.trap()
  unreachable
L5:
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = load ptr, ptr %t7, align 8
  store i32 0, ptr %t8, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = load ptr, ptr %t9, align 8
  %t11 = icmp ne ptr %t10, null
  br i1 %t11, label %L6, label %L7
L6:
  call void @"??3@YAXPEAX_K@Z"(ptr %t10, i64 4)
  br label %L7
L7:
  br label %L3
L3:
  br label %L1
L1:
  %t12 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1S@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1T@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?ended@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1T@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0S@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v15, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  store ptr %t3, ptr %t4, align 8
  %t5 = load ptr, ptr %v15, align 8
  store ptr null, ptr %t5, align 8
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0S@@QEAA@$$QEAU0@@Z" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

declare void @llvm.trap()

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

@.str.0 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@"static.32.0" = internal global i8 0, align 1

@"static.32.0.guard" = internal global i32 0, align 4

@"static.34.1" = internal thread_local global i32 0, align 4

@"static.34.1.thread" = internal thread_local global i32 0, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

