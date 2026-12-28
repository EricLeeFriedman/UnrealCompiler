target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Made@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v34 = alloca i8, align 1
  %t0 = call i64 @"?Lock@Table@@SA_KXZ"()
  %t1 = sext i32 1 to i64
  %t2 = icmp eq i64 %t0, %t1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = call ptr @"?Get@Table@@SAPEAU1@XZ"()
  %t4 = icmp eq ptr %t3, null
  br label %L2
L2:
  %t5 = phi i1 [ false, %L0 ], [ %t4, %L1 ]
  br i1 %t5, label %L3, label %L4
L3:
  %t6 = load i64, ptr @"?FreeListMutex@?$Allocator@H@@2UMutex@@A", align 8
  %t7 = sext i32 4 to i64
  %t8 = icmp eq i64 %t6, %t7
  br label %L4
L4:
  %t9 = phi i1 [ false, %L2 ], [ %t8, %L3 ]
  br i1 %t9, label %L5, label %L6
L5:
  %t10 = load i64, ptr @"?FreeListMutex@?$Allocator@N@@2UMutex@@A", align 8
  %t11 = sext i32 8 to i64
  %t12 = icmp eq i64 %t10, %t11
  br label %L6
L6:
  %t13 = phi i1 [ false, %L4 ], [ %t12, %L5 ]
  br i1 %t13, label %L7, label %L8
L7:
  %t14 = load i32, ptr @"?Count@Table@@2UCounted@@A", align 4
  %t15 = icmp eq i32 %t14, 4
  br label %L8
L8:
  %t16 = phi i1 [ false, %L6 ], [ %t15, %L7 ]
  br i1 %t16, label %L9, label %L10
L9:
  %t17 = load i32, ptr @"?Made@@3HA", align 4
  %t18 = icmp eq i32 %t17, 1
  br label %L10
L10:
  %t19 = phi i1 [ false, %L8 ], [ %t18, %L9 ]
  %t20 = zext i1 %t19 to i8
  store i8 %t20, ptr %v34, align 1
  %t21 = load i8, ptr %v34, align 1
  %t22 = trunc i8 %t21 to i1
  br i1 %t22, label %L11, label %L12
L11:
  br label %L13
L12:
  br label %L13
L13:
  %t23 = phi i32 [ 0, %L11 ], [ 1, %L12 ]
  ret i32 %t23
}

define linkonce_odr dso_local ptr @"??0Counted@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 4, ptr %t1, align 4
  %t2 = load i32, ptr @"?Made@@3HA", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?Made@@3HA", align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Counted@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i64 @"?Lock@Table@@SA_KXZ"() comdat {
L0:
  %t0 = load i64, ptr @"?CreateMutex@Table@@2UMutex@@A", align 8
  %t1 = sext i32 1 to i64
  %t2 = add i64 %t0, %t1
  store i64 %t2, ptr @"?CreateMutex@Table@@2UMutex@@A", align 8
  call void @"?Lock@?$Allocator@H@@SAXXZ"()
  call void @"?Lock@?$Allocator@N@@SAXXZ"()
  %t3 = load i64, ptr @"?CreateMutex@Table@@2UMutex@@A", align 8
  ret i64 %t3
}

$"?Lock@Table@@SA_KXZ" = comdat any

define linkonce_odr dso_local ptr @"?Get@Table@@SAPEAU1@XZ"() comdat {
L0:
  %t0 = load ptr, ptr @"?Global@Table@@2PEAU1@EA", align 8
  ret ptr %t0
}

$"?Get@Table@@SAPEAU1@XZ" = comdat any

define linkonce_odr dso_local void @"?Lock@?$Allocator@H@@SAXXZ"() comdat {
L0:
  store i64 4, ptr @"?FreeListMutex@?$Allocator@H@@2UMutex@@A", align 8
  ret void
}

$"?Lock@?$Allocator@H@@SAXXZ" = comdat any

define linkonce_odr dso_local void @"?Lock@?$Allocator@N@@SAXXZ"() comdat {
L0:
  store i64 8, ptr @"?FreeListMutex@?$Allocator@N@@2UMutex@@A", align 8
  ret void
}

$"?Lock@?$Allocator@N@@SAXXZ" = comdat any

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__E?Count@Table@@2UCounted@@A@@YAXXZ", ptr @"?Count@Table@@2UCounted@@A" }]

@llvm.used = appending global [1 x ptr] [ptr @"?Count@Table@@2UCounted@@A"], section "llvm.metadata"

define linkonce_odr dso_local void @"??__E?Count@Table@@2UCounted@@A@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"??0Counted@@QEAA@XZ"(ptr @"?Count@Table@@2UCounted@@A")
  ret void
}

$"??__E?Count@Table@@2UCounted@@A@@YAXXZ" = comdat any

$"?Count@Table@@2UCounted@@A" = comdat any

@"?Count@Table@@2UCounted@@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"?FreeListMutex@?$Allocator@H@@2UMutex@@A" = comdat any

@"?FreeListMutex@?$Allocator@H@@2UMutex@@A" = linkonce_odr dso_local global [8 x i8] c"\00\00\00\00\00\00\00\00", comdat, align 8

$"?FreeListMutex@?$Allocator@N@@2UMutex@@A" = comdat any

@"?FreeListMutex@?$Allocator@N@@2UMutex@@A" = linkonce_odr dso_local global [8 x i8] c"\00\00\00\00\00\00\00\00", comdat, align 8

$"?CreateMutex@Table@@2UMutex@@A" = comdat any

@"?CreateMutex@Table@@2UMutex@@A" = linkonce_odr dso_local global [8 x i8] c"\00\00\00\00\00\00\00\00", comdat, align 8

$"?Global@Table@@2PEAU1@EA" = comdat any

@"?Global@Table@@2PEAU1@EA" = linkonce_odr dso_local global ptr zeroinitializer, comdat, align 8

