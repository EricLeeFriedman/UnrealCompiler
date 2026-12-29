target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v29 = alloca i32, align 4
  store i32 %a0, ptr %v29, align 4
  %t0 = load i32, ptr %v29, align 4
  ret i32 %t0
}

define internal i32 @"lambda.1"(ptr %closure, i8 %a0) {
L0:
  %v27 = alloca ptr, align 8
  %v31 = alloca i8, align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v27, align 8
  store i8 %a0, ptr %v31, align 1
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %v27 = alloca i32, align 4
  %v28 = alloca [1 x i8], align 1
  %v30 = alloca [4 x i8], align 4
  %v38 = alloca [4 x i8], align 4
  store i32 2, ptr %v27, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v28, ptr align 1 %m0, i64 1, i1 false)
  %t0 = load i32, ptr %v27, align 4
  store i32 %t0, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v30, ptr align 4 %m1, i64 4, i1 false)
  %t1 = xor i1 true, true
  br i1 %t1, label %L2, label %L1
L1:
  %t2 = xor i1 true, true
  br label %L2
L2:
  %t3 = phi i1 [ true, %L0 ], [ %t2, %L1 ]
  br i1 %t3, label %L4, label %L3
L3:
  br label %L4
L4:
  %t4 = phi i1 [ true, %L2 ], [ false, %L3 ]
  br i1 %t4, label %L6, label %L5
L5:
  br label %L6
L6:
  %t5 = phi i1 [ true, %L4 ], [ false, %L5 ]
  br i1 %t5, label %L7, label %L8
L7:
  ret i32 1
L8:
  %t6 = xor i1 true, true
  br i1 %t6, label %L10, label %L9
L9:
  %t7 = xor i1 true, true
  br label %L10
L10:
  %t8 = phi i1 [ true, %L8 ], [ %t7, %L9 ]
  br i1 %t8, label %L12, label %L11
L11:
  %t9 = xor i1 true, true
  br label %L12
L12:
  %t10 = phi i1 [ true, %L10 ], [ %t9, %L11 ]
  br i1 %t10, label %L14, label %L13
L13:
  br label %L14
L14:
  %t11 = phi i1 [ true, %L12 ], [ false, %L13 ]
  br i1 %t11, label %L16, label %L15
L15:
  br label %L16
L16:
  %t12 = phi i1 [ true, %L14 ], [ false, %L15 ]
  br i1 %t12, label %L18, label %L17
L17:
  br label %L18
L18:
  %t13 = phi i1 [ true, %L16 ], [ false, %L17 ]
  br i1 %t13, label %L19, label %L20
L19:
  ret i32 2
L20:
  %t14 = xor i1 true, true
  br i1 %t14, label %L22, label %L21
L21:
  %t15 = xor i1 true, true
  br label %L22
L22:
  %t16 = phi i1 [ true, %L20 ], [ %t15, %L21 ]
  br i1 %t16, label %L24, label %L23
L23:
  br label %L24
L24:
  %t17 = phi i1 [ true, %L22 ], [ false, %L23 ]
  br i1 %t17, label %L26, label %L25
L25:
  br label %L26
L26:
  %t18 = phi i1 [ true, %L24 ], [ false, %L25 ]
  br i1 %t18, label %L28, label %L27
L27:
  br label %L28
L28:
  %t19 = phi i1 [ true, %L26 ], [ false, %L27 ]
  br i1 %t19, label %L29, label %L30
L29:
  ret i32 3
L30:
  %t20 = xor i1 true, true
  br i1 %t20, label %L32, label %L31
L31:
  %t21 = xor i1 true, true
  br label %L32
L32:
  %t22 = phi i1 [ true, %L30 ], [ %t21, %L31 ]
  br i1 %t22, label %L34, label %L33
L33:
  %t23 = xor i1 true, true
  br label %L34
L34:
  %t24 = phi i1 [ true, %L32 ], [ %t23, %L33 ]
  br i1 %t24, label %L35, label %L36
L35:
  ret i32 4
L36:
  %t25 = xor i1 true, true
  br i1 %t25, label %L38, label %L37
L37:
  %t26 = xor i1 true, true
  br label %L38
L38:
  %t27 = phi i1 [ true, %L36 ], [ %t26, %L37 ]
  br i1 %t27, label %L40, label %L39
L39:
  br label %L40
L40:
  %t28 = phi i1 [ true, %L38 ], [ false, %L39 ]
  br i1 %t28, label %L42, label %L41
L41:
  br label %L42
L42:
  %t29 = phi i1 [ true, %L40 ], [ false, %L41 ]
  br i1 %t29, label %L43, label %L44
L43:
  ret i32 5
L44:
  call void @llvm.memset.p0.i64(ptr align 4 %v38, i8 0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v38, ptr align 1 %v30, i64 4, i1 false)
  %t30 = call i32 @"lambda.0"(ptr %v38, i32 3)
  %t31 = icmp eq i32 %t30, 3
  br i1 %t31, label %L45, label %L46
L45:
  %t32 = call i32 @"lambda.1"(ptr %v38, i8 97)
  %t33 = icmp eq i32 %t32, 2
  br label %L46
L46:
  %t34 = phi i1 [ false, %L44 ], [ %t33, %L45 ]
  br i1 %t34, label %L47, label %L48
L47:
  br label %L49
L48:
  br label %L49
L49:
  %t35 = phi i32 [ 0, %L47 ], [ 6, %L48 ]
  ret i32 %t35
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

