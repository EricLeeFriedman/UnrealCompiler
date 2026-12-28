target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?arr@@3QBHB" = internal constant [3 x i32] [i32 1, i32 2, i32 3], align 4

@"?r@@3AEBHEB" = dso_local constant ptr getelementptr (i8, ptr @"?arr@@3QBHB", i64 8), align 8

@"?s@@3US@@B" = internal constant [8 x i8] c"\04\00\00\00\05\00\00\00", align 4

@"?rb@@3AEBHEB" = dso_local constant ptr getelementptr (i8, ptr @"?s@@3US@@B", i64 4), align 8

@"?t@@3QBUS@@B" = internal constant [16 x i8] c"\06\00\00\00\07\00\00\00\08\00\00\00\09\00\00\00", align 16

@"?p@@3PEBHEB" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr @"?t@@3QBUS@@B", i64 12) }>, align 8

@"?rt@@3AEBUS@@EB" = dso_local constant ptr getelementptr (i8, ptr @"?t@@3QBUS@@B", i64 8), align 8

@"?prt@@3PEBUS@@EB" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr @"?t@@3QBUS@@B", i64 8) }>, align 8

@"?cs@@3US@@B" = internal constant [8 x i8] c"\01\00\00\00\09\00\00\00", align 4

@"?csb@@3AEBHEB" = dso_local constant ptr getelementptr (i8, ptr @"?cs@@3US@@B", i64 4), align 8

@"?unused@@3AEBUS@@EB" = dso_local constant ptr @"?cs@@3US@@B", align 8

@"?pu@@3PEBHEB" = dso_local global <{ ptr }> <{ ptr @"?cs@@3US@@B" }>, align 8

@"?an@?A0x74C3D617@@3QBUS@@B" = internal constant [16 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00", align 16

@"?ai@?A0x74C3D617@@3HA" = internal global i32 5, align 4

@"?as@?A0x74C3D617@@3US@@A" = internal global [8 x i8] zeroinitializer, align 4

@"?ra@@3AEBHEB" = dso_local constant ptr getelementptr (i8, ptr @"?an@?A0x74C3D617@@3QBUS@@B", i64 8), align 8

@"?rai@@3AEAHEA" = dso_local constant ptr @"?ai@?A0x74C3D617@@3HA", align 8

@"?prai@@3PEAHEA" = dso_local global <{ ptr }> <{ ptr @"?ai@?A0x74C3D617@@3HA" }>, align 8

@"?ras@@3AEAUS@@EA" = dso_local constant ptr @"?as@?A0x74C3D617@@3US@@A", align 8

@"?pras@@3PEAHEA" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr @"?as@?A0x74C3D617@@3US@@A", i64 4) }>, align 8

@"?names@@3QBQEBDB" = internal constant <{ ptr, ptr }> <{ ptr @.str.0, ptr @.str.1 }>, align 16

@"?nm@@3AEBQEBDEB" = dso_local constant ptr getelementptr (i8, ptr @"?names@@3QBQEBDB", i64 8), align 8

@"?pnm@@3PEBQEBDEB" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr @"?names@@3QBQEBDB", i64 8) }>, align 8

@"?chr@@3AEBDEB" = dso_local constant ptr getelementptr (i8, ptr @.str.2, i64 1), align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?as@?A0x74C3D617@@3US@@A", i64 4
  store i32 3, ptr %t0, align 4
  %t1 = load ptr, ptr @"?r@@3AEBHEB", align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp ne i32 %t2, 3
  br i1 %t3, label %L2, label %L1
L1:
  %t4 = load ptr, ptr @"?rb@@3AEBHEB", align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = icmp ne i32 %t5, 5
  br label %L2
L2:
  %t7 = phi i1 [ true, %L0 ], [ %t6, %L1 ]
  br i1 %t7, label %L4, label %L3
L3:
  %t8 = load ptr, ptr @"?p@@3PEBHEB", align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = icmp ne i32 %t9, 9
  br label %L4
L4:
  %t11 = phi i1 [ true, %L2 ], [ %t10, %L3 ]
  br i1 %t11, label %L6, label %L5
L5:
  %t12 = load ptr, ptr @"?rt@@3AEBUS@@EB", align 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = icmp ne i32 %t13, 8
  br label %L6
L6:
  %t15 = phi i1 [ true, %L4 ], [ %t14, %L5 ]
  br i1 %t15, label %L8, label %L7
L7:
  %t16 = load ptr, ptr @"?prt@@3PEBUS@@EB", align 8
  %t17 = getelementptr inbounds i8, ptr %t16, i64 4
  %t18 = load i32, ptr %t17, align 4
  %t19 = icmp ne i32 %t18, 9
  br label %L8
L8:
  %t20 = phi i1 [ true, %L6 ], [ %t19, %L7 ]
  br i1 %t20, label %L10, label %L9
L9:
  %t21 = load ptr, ptr @"?csb@@3AEBHEB", align 8
  %t22 = load i32, ptr %t21, align 4
  %t23 = icmp ne i32 %t22, 9
  br label %L10
L10:
  %t24 = phi i1 [ true, %L8 ], [ %t23, %L9 ]
  br i1 %t24, label %L12, label %L11
L11:
  %t25 = load ptr, ptr @"?pu@@3PEBHEB", align 8
  %t26 = load i32, ptr %t25, align 4
  %t27 = icmp ne i32 %t26, 1
  br label %L12
L12:
  %t28 = phi i1 [ true, %L10 ], [ %t27, %L11 ]
  br i1 %t28, label %L13, label %L14
L13:
  ret i32 1
L14:
  %t29 = load ptr, ptr @"?ra@@3AEBHEB", align 8
  %t30 = load i32, ptr %t29, align 4
  %t31 = icmp ne i32 %t30, 3
  br i1 %t31, label %L16, label %L15
L15:
  %t32 = load ptr, ptr @"?prai@@3PEAHEA", align 8
  %t33 = load i32, ptr %t32, align 4
  %t34 = icmp ne i32 %t33, 5
  br label %L16
L16:
  %t35 = phi i1 [ true, %L14 ], [ %t34, %L15 ]
  br i1 %t35, label %L18, label %L17
L17:
  %t36 = load ptr, ptr @"?pras@@3PEAHEA", align 8
  %t37 = load i32, ptr %t36, align 4
  %t38 = icmp ne i32 %t37, 3
  br label %L18
L18:
  %t39 = phi i1 [ true, %L16 ], [ %t38, %L17 ]
  br i1 %t39, label %L20, label %L19
L19:
  %t40 = load ptr, ptr @"?nm@@3AEBQEBDEB", align 8
  %t41 = load ptr, ptr %t40, align 8
  %t42 = sext i32 1 to i64
  %t43 = getelementptr inbounds i8, ptr %t41, i64 %t42
  %t44 = load i8, ptr %t43, align 1
  %t45 = sext i8 %t44 to i32
  %t46 = sext i8 99 to i32
  %t47 = icmp ne i32 %t45, %t46
  br label %L20
L20:
  %t48 = phi i1 [ true, %L18 ], [ %t47, %L19 ]
  br i1 %t48, label %L22, label %L21
L21:
  %t49 = load ptr, ptr @"?pnm@@3PEBQEBDEB", align 8
  %t50 = load ptr, ptr %t49, align 8
  %t51 = sext i32 0 to i64
  %t52 = getelementptr inbounds i8, ptr %t50, i64 %t51
  %t53 = load i8, ptr %t52, align 1
  %t54 = sext i8 %t53 to i32
  %t55 = sext i8 98 to i32
  %t56 = icmp ne i32 %t54, %t55
  br label %L22
L22:
  %t57 = phi i1 [ true, %L20 ], [ %t56, %L21 ]
  br i1 %t57, label %L24, label %L23
L23:
  %t58 = load ptr, ptr @"?chr@@3AEBDEB", align 8
  %t59 = load i8, ptr %t58, align 1
  %t60 = sext i8 %t59 to i32
  %t61 = sext i8 121 to i32
  %t62 = icmp ne i32 %t60, %t61
  br label %L24
L24:
  %t63 = phi i1 [ true, %L22 ], [ %t62, %L23 ]
  br i1 %t63, label %L25, label %L26
L25:
  ret i32 2
L26:
  ret i32 0
}

@.str.0 = private unnamed_addr constant [2 x i8] c"a\00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"bc\00", align 1

@.str.2 = private unnamed_addr constant [4 x i8] c"xyz\00", align 1

