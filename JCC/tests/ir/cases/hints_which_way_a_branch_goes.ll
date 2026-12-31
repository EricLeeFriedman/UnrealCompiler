target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?failed@@3HA" = dso_local global i32 0, align 4

define dso_local zeroext i1 @"?report@@YA_NXZ"() {
L0:
  %t0 = load i32, ptr @"?failed@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?failed@@3HA", align 4
  ret i1 true
}

define dso_local i32 @"?made@@YAHH@Z"(i32 %a0) {
L0:
  %v19 = alloca i32, align 4
  store i32 %a0, ptr %v19, align 4
  %t0 = load atomic i32, ptr @"static.21.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.21.0.guard")
  %t4 = load atomic i32, ptr @"static.21.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v21 = getelementptr inbounds i8, ptr @"static.21.0", i64 0
  %t6 = load i32, ptr %v19, align 4
  %t7 = call ptr @"??0Made@@QEAA@H@Z"(ptr %v21, i32 %t6)
  %t8 = call i32 @atexit(ptr @"static.end.0")
  call void @_Init_thread_footer(ptr @"static.21.0.guard")
  br label %L3
L3:
  %t9 = load i32, ptr @"static.21.0", align 4
  ret i32 %t9
}

define dso_local i32 @"?one@@YAHH@Z"(i32 %a0) {
L0:
  %v22 = alloca i32, align 4
  %v24 = alloca i32, align 4
  store i32 %a0, ptr %v22, align 4
  %t0 = load i32, ptr %v22, align 4
  %t1 = icmp sgt i32 %t0, 0
  %t2 = xor i1 %t1, true
  %t3 = xor i1 %t2, true
  %t4 = xor i1 %t3, true
  %t5 = zext i1 %t4 to i32
  %t6 = icmp ne i32 %t5, 0
  br i1 %t6, label %L1, label %L2, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  %t7 = call zeroext i1 @"?report@@YA_NXZ"()
  %t8 = sub nsw i32 0, 1
  ret i32 %t8
L2:
  %t9 = load i32, ptr %v22, align 4
  %t10 = icmp slt i32 %t9, 100
  %t11 = xor i1 %t10, true
  %t12 = xor i1 %t11, true
  %t13 = zext i1 %t12 to i32
  %t14 = icmp ne i32 %t13, 0
  %t15 = xor i1 %t14, true
  br i1 %t15, label %L3, label %L4, !prof !{!"branch_weights", i32 1, i32 2000}
L3:
  ret i32 100
L4:
  %t16 = load i32, ptr %v22, align 4
  %t17 = icmp ne i32 %t16, 7
  %t18 = xor i1 %t17, true
  %t19 = xor i1 %t18, true
  %t20 = zext i1 %t19 to i32
  %t21 = icmp ne i32 %t20, 0
  br i1 %t21, label %L6, label %L5, !prof !{!"branch_weights", i32 2000, i32 1}
L5:
  %t22 = call zeroext i1 @"?report@@YA_NXZ"()
  br label %L6
L6:
  %t23 = phi i1 [ true, %L4 ], [ %t22, %L5 ]
  br i1 %t23, label %L7, label %L8
L7:
  %t24 = load i32, ptr %v22, align 4
  br label %L9
L8:
  br label %L9
L9:
  %t25 = phi i32 [ %t24, %L7 ], [ 0, %L8 ]
  store i32 %t25, ptr %v24, align 4
  %t26 = load i32, ptr %v22, align 4
  %t27 = icmp eq i32 %t26, 9
  br i1 %t27, label %L10, label %L11, !prof !{!"branch_weights", i32 1, i32 2000}
L10:
  %t28 = load i32, ptr %v24, align 4
  %t29 = add nsw i32 %t28, 1000
  store i32 %t29, ptr %v24, align 4
  br label %L12
L11:
  %t30 = load i32, ptr %v22, align 4
  %t31 = icmp eq i32 %t30, 8
  br i1 %t31, label %L13, label %L14, !prof !{!"branch_weights", i32 2000, i32 1}
L13:
  %t32 = load i32, ptr %v24, align 4
  %t33 = add nsw i32 %t32, 10
  store i32 %t33, ptr %v24, align 4
  br label %L14
L14:
  br label %L12
L12:
  %t34 = load i32, ptr %v22, align 4
  %t35 = icmp eq i32 %t34, 5
  %t36 = xor i1 %t35, true
  %t37 = xor i1 %t36, true
  %t38 = zext i1 %t37 to i32
  %t39 = icmp ne i32 %t38, 0
  br i1 %t39, label %L15, label %L16, !prof !{!"branch_weights", i32 1, i32 2000}
L15:
  br label %L17
L16:
  br label %L17
L17:
  %t40 = phi i32 [ 500, %L15 ], [ 1, %L16 ]
  %t41 = load i32, ptr %v24, align 4
  %t42 = add nsw i32 %t41, %t40
  store i32 %t42, ptr %v24, align 4
  %t43 = load i32, ptr %v24, align 4
  ret i32 %t43
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?one@@YAHH@Z"(i32 0)
  %t1 = sub nsw i32 0, 1
  %t2 = icmp eq i32 %t0, %t1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = call i32 @"?one@@YAHH@Z"(i32 200)
  %t4 = icmp eq i32 %t3, 100
  br label %L2
L2:
  %t5 = phi i1 [ false, %L0 ], [ %t4, %L1 ]
  br i1 %t5, label %L3, label %L4
L3:
  %t6 = call i32 @"?one@@YAHH@Z"(i32 7)
  %t7 = icmp eq i32 %t6, 8
  br label %L4
L4:
  %t8 = phi i1 [ false, %L2 ], [ %t7, %L3 ]
  br i1 %t8, label %L5, label %L6
L5:
  %t9 = call i32 @"?one@@YAHH@Z"(i32 9)
  %t10 = icmp eq i32 %t9, 1010
  br label %L6
L6:
  %t11 = phi i1 [ false, %L4 ], [ %t10, %L5 ]
  br i1 %t11, label %L7, label %L8
L7:
  %t12 = call i32 @"?one@@YAHH@Z"(i32 8)
  %t13 = icmp eq i32 %t12, 19
  br label %L8
L8:
  %t14 = phi i1 [ false, %L6 ], [ %t13, %L7 ]
  br i1 %t14, label %L9, label %L10
L9:
  %t15 = call i32 @"?one@@YAHH@Z"(i32 5)
  %t16 = icmp eq i32 %t15, 505
  br label %L10
L10:
  %t17 = phi i1 [ false, %L8 ], [ %t16, %L9 ]
  br i1 %t17, label %L11, label %L12
L11:
  %t18 = load i32, ptr @"?failed@@3HA", align 4
  %t19 = icmp eq i32 %t18, 2
  br label %L12
L12:
  %t20 = phi i1 [ false, %L10 ], [ %t19, %L11 ]
  br i1 %t20, label %L13, label %L14
L13:
  %t21 = call i32 @"??$most@H@@YAHHH@Z"(i32 3, i32 4)
  %t22 = icmp eq i32 %t21, 4
  br label %L14
L14:
  %t23 = phi i1 [ false, %L12 ], [ %t22, %L13 ]
  br i1 %t23, label %L15, label %L16
L15:
  %t24 = call double @"??$most@N@@YANNN@Z"(double 0x4004000000000000, double 0x3FF0000000000000)
  %t25 = fcmp oeq double %t24, 0x4004000000000000
  br label %L16
L16:
  %t26 = phi i1 [ false, %L14 ], [ %t25, %L15 ]
  br i1 %t26, label %L17, label %L18
L17:
  %t27 = call i32 @"?made@@YAHH@Z"(i32 6)
  %t28 = icmp eq i32 %t27, 6
  br label %L18
L18:
  %t29 = phi i1 [ false, %L16 ], [ %t28, %L17 ]
  br i1 %t29, label %L19, label %L20
L19:
  %t30 = call i32 @"?made@@YAHH@Z"(i32 8)
  %t31 = icmp eq i32 %t30, 6
  br label %L20
L20:
  %t32 = phi i1 [ false, %L18 ], [ %t31, %L19 ]
  %t33 = zext i1 %t32 to i32
  ret i32 %t33
}

define internal void @"static.end.0"() {
L0:
  call void @"??1Made@@QEAA@XZ"(ptr @"static.21.0")
  ret void
}

define linkonce_odr dso_local ptr @"??0Made@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v16, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Made@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$most@H@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v26 = alloca i32, align 4
  %v27 = alloca i32, align 4
  store i32 %a0, ptr %v26, align 4
  store i32 %a1, ptr %v27, align 4
  %t0 = load i32, ptr %v26, align 4
  %t1 = load i32, ptr %v27, align 4
  %t2 = icmp sgt i32 %t0, %t1
  %t3 = xor i1 %t2, true
  %t4 = xor i1 %t3, true
  %t5 = zext i1 %t4 to i32
  %t6 = icmp ne i32 %t5, 0
  br i1 %t6, label %L1, label %L2, !prof !{!"branch_weights", i32 2000, i32 1}
L1:
  %t7 = load i32, ptr %v26, align 4
  ret i32 %t7
L2:
  %t8 = load i32, ptr %v27, align 4
  ret i32 %t8
}

$"??$most@H@@YAHHH@Z" = comdat any

define linkonce_odr dso_local double @"??$most@N@@YANNN@Z"(double %a0, double %a1) comdat {
L0:
  %v26 = alloca double, align 8
  %v27 = alloca double, align 8
  store double %a0, ptr %v26, align 8
  store double %a1, ptr %v27, align 8
  %t0 = load double, ptr %v26, align 8
  %t1 = load double, ptr %v27, align 8
  %t2 = fcmp ogt double %t0, %t1
  %t3 = xor i1 %t2, true
  %t4 = xor i1 %t3, true
  %t5 = zext i1 %t4 to i32
  %t6 = icmp ne i32 %t5, 0
  br i1 %t6, label %L1, label %L2, !prof !{!"branch_weights", i32 2000, i32 1}
L1:
  %t7 = load double, ptr %v26, align 8
  ret double %t7
L2:
  %t8 = load double, ptr %v27, align 8
  ret double %t8
}

$"??$most@N@@YANNN@Z" = comdat any

define linkonce_odr dso_local void @"??1Made@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Made@@QEAA@XZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare dso_local i32 @atexit(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"static.21.0" = internal global [4 x i8] zeroinitializer, align 4

@"static.21.0.guard" = internal global i32 0, align 4

