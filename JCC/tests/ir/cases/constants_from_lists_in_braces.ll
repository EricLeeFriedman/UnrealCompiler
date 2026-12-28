target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?one@@3UListed@@B" = internal constant [4 x i8] c"i\00\00\00", align 4

@"?two@@3UPlain@@B" = internal constant [4 x i8] c"\05\00\00\00", align 4

@"?c1@@3HB" = dso_local constant i32 105100, align 4

@"?c2@@3HB" = dso_local constant i32 105105, align 4

@"?c3@@3HB" = dso_local constant i32 53, align 4

@"?c4@@3HB" = dso_local constant i32 13, align 4

@"?c5@@3HB" = dso_local constant i32 10, align 4

@"?c6@@3HB" = dso_local constant i32 10, align 4

@"?c7@@3HB" = dso_local constant i32 10, align 4

@"?c8@@3HB" = dso_local constant i32 1, align 4

@"?c9@@3HB" = dso_local constant i32 4, align 4

@"?c10@@3HB" = dso_local constant i32 13, align 4

@"?c11@@3HB" = dso_local constant i32 101103, align 4

@"?row@@3URow@@B" = internal constant [16 x i8] c"i\00\00\00d\00\00\00d\00\00\00d\00\00\00", align 4

@"?c12@@3HB" = dso_local constant i32 200, align 4

@"?holds@@3UHolds@@B" = internal constant [8 x i8] c"i\00\00\00d\00\00\00", align 4

@"?c13@@3HB" = dso_local constant i32 100, align 4

@"?derived@@3UDerived@@B" = internal constant [8 x i8] c"d\00\00\00\00\00\00\00", align 4

@"?c14@@3HB" = dso_local constant i32 100, align 4

@"?rows@@3QAY01$$CBUListed@@A" = internal global [16 x i8] c"i\00\00\00d\00\00\00d\00\00\00d\00\00\00", align 16

@"?c15@@3HB" = dso_local constant i32 200, align 4

@"?c16@@3HB" = dso_local constant i32 2, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?c1@@3HB", align 4
  %t1 = icmp ne i32 %t0, 105100
  br i1 %t1, label %L1, label %L2
L1:
  ret i32 1
L2:
  %t2 = load i32, ptr @"?c2@@3HB", align 4
  %t3 = icmp ne i32 %t2, 105105
  br i1 %t3, label %L3, label %L4
L3:
  ret i32 2
L4:
  %t4 = load i32, ptr @"?c3@@3HB", align 4
  %t5 = icmp ne i32 %t4, 53
  br i1 %t5, label %L5, label %L6
L5:
  ret i32 3
L6:
  %t6 = load i32, ptr @"?c4@@3HB", align 4
  %t7 = icmp ne i32 %t6, 13
  br i1 %t7, label %L7, label %L8
L7:
  ret i32 4
L8:
  %t8 = load i32, ptr @"?c5@@3HB", align 4
  %t9 = icmp ne i32 %t8, 10
  br i1 %t9, label %L9, label %L10
L9:
  ret i32 5
L10:
  %t10 = load i32, ptr @"?c6@@3HB", align 4
  %t11 = icmp ne i32 %t10, 10
  br i1 %t11, label %L11, label %L12
L11:
  ret i32 6
L12:
  %t12 = load i32, ptr @"?c7@@3HB", align 4
  %t13 = icmp ne i32 %t12, 10
  br i1 %t13, label %L13, label %L14
L13:
  ret i32 7
L14:
  %t14 = load i32, ptr @"?c8@@3HB", align 4
  %t15 = icmp ne i32 %t14, 1
  br i1 %t15, label %L15, label %L16
L15:
  ret i32 8
L16:
  %t16 = load i32, ptr @"?c9@@3HB", align 4
  %t17 = icmp ne i32 %t16, 4
  br i1 %t17, label %L17, label %L18
L17:
  ret i32 9
L18:
  %t18 = load i32, ptr @"?c10@@3HB", align 4
  %t19 = icmp ne i32 %t18, 13
  br i1 %t19, label %L19, label %L20
L19:
  ret i32 10
L20:
  %t20 = load i32, ptr @"?c11@@3HB", align 4
  %t21 = icmp ne i32 %t20, 101103
  br i1 %t21, label %L21, label %L22
L21:
  ret i32 11
L22:
  %t22 = load i32, ptr @"?c12@@3HB", align 4
  %t23 = icmp ne i32 %t22, 200
  br i1 %t23, label %L23, label %L24
L23:
  ret i32 12
L24:
  %t24 = load i32, ptr @"?c13@@3HB", align 4
  %t25 = icmp ne i32 %t24, 100
  br i1 %t25, label %L25, label %L26
L25:
  ret i32 13
L26:
  %t26 = load i32, ptr @"?c14@@3HB", align 4
  %t27 = icmp ne i32 %t26, 100
  br i1 %t27, label %L27, label %L28
L27:
  ret i32 14
L28:
  %t28 = load i32, ptr @"?c15@@3HB", align 4
  %t29 = icmp ne i32 %t28, 200
  br i1 %t29, label %L29, label %L30
L29:
  ret i32 15
L30:
  %t30 = load i32, ptr @"?c16@@3HB", align 4
  %t31 = icmp ne i32 %t30, 2
  br i1 %t31, label %L31, label %L32
L31:
  ret i32 16
L32:
  ret i32 0
}

