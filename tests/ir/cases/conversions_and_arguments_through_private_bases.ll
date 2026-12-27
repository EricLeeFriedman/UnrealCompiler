target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local zeroext i1 @"?wrong_Arrow@@YA_NXZ"() {
L0:
  %t0 = xor i1 true, true
  br i1 %t0, label %L2, label %L1
L1:
  %t1 = xor i1 true, true
  br label %L2
L2:
  %t2 = phi i1 [ true, %L0 ], [ %t1, %L1 ]
  br i1 %t2, label %L4, label %L3
L3:
  br label %L4
L4:
  %t3 = phi i1 [ true, %L2 ], [ false, %L3 ]
  br i1 %t3, label %L6, label %L5
L5:
  br label %L6
L6:
  %t4 = phi i1 [ true, %L4 ], [ false, %L5 ]
  br i1 %t4, label %L8, label %L7
L7:
  br label %L8
L8:
  %t5 = phi i1 [ true, %L6 ], [ false, %L7 ]
  br i1 %t5, label %L10, label %L9
L9:
  %t6 = zext i1 false to i32
  %t7 = zext i1 false to i32
  %t8 = icmp ne i32 %t6, %t7
  br label %L10
L10:
  %t9 = phi i1 [ true, %L8 ], [ %t8, %L9 ]
  ret i1 %t9
}

define dso_local zeroext i1 @"?wrong_ArrayBound@@YA_NXZ"() {
L0:
  %t0 = xor i1 true, true
  br i1 %t0, label %L2, label %L1
L1:
  %t1 = xor i1 true, true
  br label %L2
L2:
  %t2 = phi i1 [ true, %L0 ], [ %t1, %L1 ]
  br i1 %t2, label %L4, label %L3
L3:
  br label %L4
L4:
  %t3 = phi i1 [ true, %L2 ], [ false, %L3 ]
  br i1 %t3, label %L6, label %L5
L5:
  br label %L6
L6:
  %t4 = phi i1 [ true, %L4 ], [ false, %L5 ]
  br i1 %t4, label %L8, label %L7
L7:
  br label %L8
L8:
  %t5 = phi i1 [ true, %L6 ], [ false, %L7 ]
  br i1 %t5, label %L10, label %L9
L9:
  %t6 = zext i1 true to i32
  %t7 = zext i1 true to i32
  %t8 = icmp ne i32 %t6, %t7
  br label %L10
L10:
  %t9 = phi i1 [ true, %L8 ], [ %t8, %L9 ]
  ret i1 %t9
}

define dso_local zeroext i1 @"?wrong_ExplicitOne@@YA_NXZ"() {
L0:
  %t0 = xor i1 true, true
  br i1 %t0, label %L2, label %L1
L1:
  %t1 = xor i1 true, true
  br label %L2
L2:
  %t2 = phi i1 [ true, %L0 ], [ %t1, %L1 ]
  br i1 %t2, label %L4, label %L3
L3:
  br label %L4
L4:
  %t3 = phi i1 [ true, %L2 ], [ false, %L3 ]
  br i1 %t3, label %L6, label %L5
L5:
  br label %L6
L6:
  %t4 = phi i1 [ true, %L4 ], [ false, %L5 ]
  br i1 %t4, label %L8, label %L7
L7:
  br label %L8
L8:
  %t5 = phi i1 [ true, %L6 ], [ false, %L7 ]
  br i1 %t5, label %L10, label %L9
L9:
  %t6 = zext i1 false to i32
  %t7 = zext i1 false to i32
  %t8 = icmp ne i32 %t6, %t7
  br label %L10
L10:
  %t9 = phi i1 [ true, %L8 ], [ %t8, %L9 ]
  ret i1 %t9
}

define dso_local zeroext i1 @"?wrong_Written@@YA_NXZ"() {
L0:
  %t0 = xor i1 true, true
  br i1 %t0, label %L2, label %L1
L1:
  %t1 = xor i1 true, true
  br label %L2
L2:
  %t2 = phi i1 [ true, %L0 ], [ %t1, %L1 ]
  br i1 %t2, label %L4, label %L3
L3:
  br label %L4
L4:
  %t3 = phi i1 [ true, %L2 ], [ false, %L3 ]
  br i1 %t3, label %L6, label %L5
L5:
  br label %L6
L6:
  %t4 = phi i1 [ true, %L4 ], [ false, %L5 ]
  br i1 %t4, label %L8, label %L7
L7:
  br label %L8
L8:
  %t5 = phi i1 [ true, %L6 ], [ false, %L7 ]
  br i1 %t5, label %L10, label %L9
L9:
  %t6 = zext i1 false to i32
  %t7 = zext i1 false to i32
  %t8 = icmp ne i32 %t6, %t7
  br label %L10
L10:
  %t9 = phi i1 [ true, %L8 ], [ %t8, %L9 ]
  ret i1 %t9
}

define dso_local zeroext i1 @"?wrong_DynamicPointer@@YA_NXZ"() {
L0:
  %t0 = xor i1 true, true
  br i1 %t0, label %L2, label %L1
L1:
  %t1 = xor i1 true, true
  br label %L2
L2:
  %t2 = phi i1 [ true, %L0 ], [ %t1, %L1 ]
  br i1 %t2, label %L4, label %L3
L3:
  br label %L4
L4:
  %t3 = phi i1 [ true, %L2 ], [ false, %L3 ]
  br i1 %t3, label %L6, label %L5
L5:
  br label %L6
L6:
  %t4 = phi i1 [ true, %L4 ], [ false, %L5 ]
  br i1 %t4, label %L8, label %L7
L7:
  br label %L8
L8:
  %t5 = phi i1 [ true, %L6 ], [ false, %L7 ]
  br i1 %t5, label %L10, label %L9
L9:
  %t6 = zext i1 false to i32
  %t7 = zext i1 false to i32
  %t8 = icmp ne i32 %t6, %t7
  br label %L10
L10:
  %t9 = phi i1 [ true, %L8 ], [ %t8, %L9 ]
  ret i1 %t9
}

define dso_local zeroext i1 @"?wrong_DynamicReference@@YA_NXZ"() {
L0:
  %t0 = xor i1 true, true
  br i1 %t0, label %L2, label %L1
L1:
  %t1 = xor i1 true, true
  br label %L2
L2:
  %t2 = phi i1 [ true, %L0 ], [ %t1, %L1 ]
  br i1 %t2, label %L4, label %L3
L3:
  br label %L4
L4:
  %t3 = phi i1 [ true, %L2 ], [ false, %L3 ]
  br i1 %t3, label %L6, label %L5
L5:
  br label %L6
L6:
  %t4 = phi i1 [ true, %L4 ], [ false, %L5 ]
  br i1 %t4, label %L8, label %L7
L7:
  br label %L8
L8:
  %t5 = phi i1 [ true, %L6 ], [ false, %L7 ]
  br i1 %t5, label %L10, label %L9
L9:
  %t6 = zext i1 false to i32
  %t7 = zext i1 false to i32
  %t8 = icmp ne i32 %t6, %t7
  br label %L10
L10:
  %t9 = phi i1 [ true, %L8 ], [ %t8, %L9 ]
  ret i1 %t9
}

define dso_local zeroext i1 @"?wrong_CommaOperator@@YA_NXZ"() {
L0:
  %t0 = xor i1 true, true
  br i1 %t0, label %L2, label %L1
L1:
  %t1 = xor i1 true, true
  br label %L2
L2:
  %t2 = phi i1 [ true, %L0 ], [ %t1, %L1 ]
  br i1 %t2, label %L4, label %L3
L3:
  br label %L4
L4:
  %t3 = phi i1 [ true, %L2 ], [ false, %L3 ]
  br i1 %t3, label %L6, label %L5
L5:
  br label %L6
L6:
  %t4 = phi i1 [ true, %L4 ], [ false, %L5 ]
  br i1 %t4, label %L8, label %L7
L7:
  br label %L8
L8:
  %t5 = phi i1 [ true, %L6 ], [ false, %L7 ]
  br i1 %t5, label %L10, label %L9
L9:
  %t6 = zext i1 false to i32
  %t7 = zext i1 false to i32
  %t8 = icmp ne i32 %t6, %t7
  br label %L10
L10:
  %t9 = phi i1 [ true, %L8 ], [ %t8, %L9 ]
  ret i1 %t9
}

define dso_local zeroext i1 @"?wrong_Conditional@@YA_NXZ"() {
L0:
  %t0 = xor i1 true, true
  br i1 %t0, label %L2, label %L1
L1:
  %t1 = xor i1 true, true
  br label %L2
L2:
  %t2 = phi i1 [ true, %L0 ], [ %t1, %L1 ]
  br i1 %t2, label %L4, label %L3
L3:
  br label %L4
L4:
  %t3 = phi i1 [ true, %L2 ], [ false, %L3 ]
  br i1 %t3, label %L6, label %L5
L5:
  br label %L6
L6:
  %t4 = phi i1 [ true, %L4 ], [ false, %L5 ]
  br i1 %t4, label %L8, label %L7
L7:
  br label %L8
L8:
  %t5 = phi i1 [ true, %L6 ], [ false, %L7 ]
  br i1 %t5, label %L10, label %L9
L9:
  %t6 = zext i1 true to i32
  %t7 = zext i1 true to i32
  %t8 = icmp ne i32 %t6, %t7
  br label %L10
L10:
  %t9 = phi i1 [ true, %L8 ], [ %t8, %L9 ]
  ret i1 %t9
}

define dso_local zeroext i1 @"?wrong_Braces@@YA_NXZ"() {
L0:
  %t0 = xor i1 true, true
  br i1 %t0, label %L2, label %L1
L1:
  %t1 = xor i1 true, true
  br label %L2
L2:
  %t2 = phi i1 [ true, %L0 ], [ %t1, %L1 ]
  br i1 %t2, label %L4, label %L3
L3:
  br label %L4
L4:
  %t3 = phi i1 [ true, %L2 ], [ false, %L3 ]
  br i1 %t3, label %L6, label %L5
L5:
  br label %L6
L6:
  %t4 = phi i1 [ true, %L4 ], [ false, %L5 ]
  br i1 %t4, label %L8, label %L7
L7:
  br label %L8
L8:
  %t5 = phi i1 [ true, %L6 ], [ false, %L7 ]
  br i1 %t5, label %L10, label %L9
L9:
  %t6 = zext i1 true to i32
  %t7 = zext i1 true to i32
  %t8 = icmp ne i32 %t6, %t7
  br label %L10
L10:
  %t9 = phi i1 [ true, %L8 ], [ %t8, %L9 ]
  ret i1 %t9
}

define dso_local zeroext i1 @"?wrong_Truth@@YA_NXZ"() {
L0:
  %t0 = xor i1 true, true
  br i1 %t0, label %L2, label %L1
L1:
  %t1 = xor i1 true, true
  br label %L2
L2:
  %t2 = phi i1 [ true, %L0 ], [ %t1, %L1 ]
  br i1 %t2, label %L4, label %L3
L3:
  br label %L4
L4:
  %t3 = phi i1 [ true, %L2 ], [ false, %L3 ]
  br i1 %t3, label %L6, label %L5
L5:
  br label %L6
L6:
  %t4 = phi i1 [ true, %L4 ], [ false, %L5 ]
  br i1 %t4, label %L8, label %L7
L7:
  br label %L8
L8:
  %t5 = phi i1 [ true, %L6 ], [ false, %L7 ]
  br i1 %t5, label %L10, label %L9
L9:
  %t6 = zext i1 true to i32
  %t7 = zext i1 true to i32
  %t8 = icmp ne i32 %t6, %t7
  br label %L10
L10:
  %t9 = phi i1 [ true, %L8 ], [ %t8, %L9 ]
  ret i1 %t9
}

define dso_local zeroext i1 @"?wrong_ToInt@@YA_NXZ"() {
L0:
  %t0 = xor i1 true, true
  br i1 %t0, label %L2, label %L1
L1:
  %t1 = xor i1 true, true
  br label %L2
L2:
  %t2 = phi i1 [ true, %L0 ], [ %t1, %L1 ]
  br i1 %t2, label %L4, label %L3
L3:
  br label %L4
L4:
  %t3 = phi i1 [ true, %L2 ], [ false, %L3 ]
  br i1 %t3, label %L6, label %L5
L5:
  br label %L6
L6:
  %t4 = phi i1 [ true, %L4 ], [ false, %L5 ]
  br i1 %t4, label %L8, label %L7
L7:
  br label %L8
L8:
  %t5 = phi i1 [ true, %L6 ], [ false, %L7 ]
  br i1 %t5, label %L10, label %L9
L9:
  %t6 = zext i1 true to i32
  %t7 = zext i1 true to i32
  %t8 = icmp ne i32 %t6, %t7
  br label %L10
L10:
  %t9 = phi i1 [ true, %L8 ], [ %t8, %L9 ]
  ret i1 %t9
}

define dso_local zeroext i1 @"?wrong_ToMade@@YA_NXZ"() {
L0:
  %t0 = xor i1 true, true
  br i1 %t0, label %L2, label %L1
L1:
  %t1 = xor i1 true, true
  br label %L2
L2:
  %t2 = phi i1 [ true, %L0 ], [ %t1, %L1 ]
  br i1 %t2, label %L4, label %L3
L3:
  br label %L4
L4:
  %t3 = phi i1 [ true, %L2 ], [ false, %L3 ]
  br i1 %t3, label %L6, label %L5
L5:
  br label %L6
L6:
  %t4 = phi i1 [ true, %L4 ], [ false, %L5 ]
  br i1 %t4, label %L8, label %L7
L7:
  br label %L8
L8:
  %t5 = phi i1 [ true, %L6 ], [ false, %L7 ]
  br i1 %t5, label %L10, label %L9
L9:
  %t6 = zext i1 true to i32
  %t7 = zext i1 true to i32
  %t8 = icmp ne i32 %t6, %t7
  br label %L10
L10:
  %t9 = phi i1 [ true, %L8 ], [ %t8, %L9 ]
  ret i1 %t9
}

define dso_local zeroext i1 @"?wrong_AfterDeduced@@YA_NXZ"() {
L0:
  %t0 = xor i1 true, true
  br i1 %t0, label %L2, label %L1
L1:
  %t1 = xor i1 true, true
  br label %L2
L2:
  %t2 = phi i1 [ true, %L0 ], [ %t1, %L1 ]
  br i1 %t2, label %L4, label %L3
L3:
  br label %L4
L4:
  %t3 = phi i1 [ true, %L2 ], [ false, %L3 ]
  br i1 %t3, label %L6, label %L5
L5:
  br label %L6
L6:
  %t4 = phi i1 [ true, %L4 ], [ false, %L5 ]
  br i1 %t4, label %L8, label %L7
L7:
  br label %L8
L8:
  %t5 = phi i1 [ true, %L6 ], [ false, %L7 ]
  br i1 %t5, label %L10, label %L9
L9:
  %t6 = zext i1 true to i32
  %t7 = zext i1 true to i32
  %t8 = icmp ne i32 %t6, %t7
  br label %L10
L10:
  %t9 = phi i1 [ true, %L8 ], [ %t8, %L9 ]
  ret i1 %t9
}

define dso_local zeroext i1 @"?wrong_NumberOfMember@@YA_NXZ"() {
L0:
  %t0 = xor i1 true, true
  br i1 %t0, label %L2, label %L1
L1:
  %t1 = xor i1 true, true
  br label %L2
L2:
  %t2 = phi i1 [ true, %L0 ], [ %t1, %L1 ]
  br i1 %t2, label %L4, label %L3
L3:
  br label %L4
L4:
  %t3 = phi i1 [ true, %L2 ], [ false, %L3 ]
  br i1 %t3, label %L6, label %L5
L5:
  br label %L6
L6:
  %t4 = phi i1 [ true, %L4 ], [ false, %L5 ]
  br i1 %t4, label %L8, label %L7
L7:
  br label %L8
L8:
  %t5 = phi i1 [ true, %L6 ], [ false, %L7 ]
  br i1 %t5, label %L10, label %L9
L9:
  %t6 = zext i1 true to i32
  %t7 = zext i1 true to i32
  %t8 = icmp ne i32 %t6, %t7
  br label %L10
L10:
  %t9 = phi i1 [ true, %L8 ], [ %t8, %L9 ]
  ret i1 %t9
}

define dso_local zeroext i1 @"?wrong_ToLambda@@YA_NXZ"() {
L0:
  %t0 = xor i1 true, true
  br i1 %t0, label %L2, label %L1
L1:
  %t1 = xor i1 true, true
  br label %L2
L2:
  %t2 = phi i1 [ true, %L0 ], [ %t1, %L1 ]
  br i1 %t2, label %L4, label %L3
L3:
  br label %L4
L4:
  %t3 = phi i1 [ true, %L2 ], [ false, %L3 ]
  br i1 %t3, label %L6, label %L5
L5:
  br label %L6
L6:
  %t4 = phi i1 [ true, %L4 ], [ false, %L5 ]
  br i1 %t4, label %L8, label %L7
L7:
  br label %L8
L8:
  %t5 = phi i1 [ true, %L6 ], [ false, %L7 ]
  br i1 %t5, label %L10, label %L9
L9:
  %t6 = zext i1 true to i32
  %t7 = zext i1 true to i32
  %t8 = icmp ne i32 %t6, %t7
  br label %L10
L10:
  %t9 = phi i1 [ true, %L8 ], [ %t8, %L9 ]
  ret i1 %t9
}

define dso_local zeroext i1 @"?wrong_BaseToLambda@@YA_NXZ"() {
L0:
  %t0 = xor i1 true, true
  br i1 %t0, label %L2, label %L1
L1:
  %t1 = xor i1 true, true
  br label %L2
L2:
  %t2 = phi i1 [ true, %L0 ], [ %t1, %L1 ]
  br i1 %t2, label %L4, label %L3
L3:
  br label %L4
L4:
  %t3 = phi i1 [ true, %L2 ], [ false, %L3 ]
  br i1 %t3, label %L6, label %L5
L5:
  br label %L6
L6:
  %t4 = phi i1 [ true, %L4 ], [ false, %L5 ]
  br i1 %t4, label %L8, label %L7
L7:
  br label %L8
L8:
  %t5 = phi i1 [ true, %L6 ], [ false, %L7 ]
  br i1 %t5, label %L10, label %L9
L9:
  %t6 = zext i1 false to i32
  %t7 = zext i1 false to i32
  %t8 = icmp ne i32 %t6, %t7
  br label %L10
L10:
  %t9 = phi i1 [ true, %L8 ], [ %t8, %L9 ]
  ret i1 %t9
}

define dso_local zeroext i1 @"?wrong_PointerToBase@@YA_NXZ"() {
L0:
  %t0 = xor i1 true, true
  br i1 %t0, label %L2, label %L1
L1:
  %t1 = xor i1 true, true
  br label %L2
L2:
  %t2 = phi i1 [ true, %L0 ], [ %t1, %L1 ]
  br i1 %t2, label %L4, label %L3
L3:
  br label %L4
L4:
  %t3 = phi i1 [ true, %L2 ], [ false, %L3 ]
  br i1 %t3, label %L6, label %L5
L5:
  br label %L6
L6:
  %t4 = phi i1 [ true, %L4 ], [ false, %L5 ]
  br i1 %t4, label %L8, label %L7
L7:
  br label %L8
L8:
  %t5 = phi i1 [ true, %L6 ], [ false, %L7 ]
  br i1 %t5, label %L10, label %L9
L9:
  %t6 = zext i1 false to i32
  %t7 = zext i1 false to i32
  %t8 = icmp ne i32 %t6, %t7
  br label %L10
L10:
  %t9 = phi i1 [ true, %L8 ], [ %t8, %L9 ]
  ret i1 %t9
}

define dso_local zeroext i1 @"?wrong_Member@@YA_NXZ"() {
L0:
  %t0 = xor i1 true, true
  br i1 %t0, label %L2, label %L1
L1:
  %t1 = xor i1 true, true
  br label %L2
L2:
  %t2 = phi i1 [ true, %L0 ], [ %t1, %L1 ]
  br i1 %t2, label %L4, label %L3
L3:
  br label %L4
L4:
  %t3 = phi i1 [ true, %L2 ], [ false, %L3 ]
  br i1 %t3, label %L6, label %L5
L5:
  br label %L6
L6:
  %t4 = phi i1 [ true, %L4 ], [ false, %L5 ]
  br i1 %t4, label %L8, label %L7
L7:
  br label %L8
L8:
  %t5 = phi i1 [ true, %L6 ], [ false, %L7 ]
  br i1 %t5, label %L10, label %L9
L9:
  %t6 = zext i1 false to i32
  %t7 = zext i1 false to i32
  %t8 = icmp ne i32 %t6, %t7
  br label %L10
L10:
  %t9 = phi i1 [ true, %L8 ], [ %t8, %L9 ]
  ret i1 %t9
}

define dso_local zeroext i1 @"?wrong_Call@@YA_NXZ"() {
L0:
  %t0 = xor i1 true, true
  br i1 %t0, label %L2, label %L1
L1:
  %t1 = xor i1 true, true
  br label %L2
L2:
  %t2 = phi i1 [ true, %L0 ], [ %t1, %L1 ]
  br i1 %t2, label %L4, label %L3
L3:
  br label %L4
L4:
  %t3 = phi i1 [ true, %L2 ], [ false, %L3 ]
  br i1 %t3, label %L6, label %L5
L5:
  br label %L6
L6:
  %t4 = phi i1 [ true, %L4 ], [ false, %L5 ]
  br i1 %t4, label %L8, label %L7
L7:
  br label %L8
L8:
  %t5 = phi i1 [ true, %L6 ], [ false, %L7 ]
  br i1 %t5, label %L10, label %L9
L9:
  %t6 = zext i1 false to i32
  %t7 = zext i1 false to i32
  %t8 = icmp ne i32 %t6, %t7
  br label %L10
L10:
  %t9 = phi i1 [ true, %L8 ], [ %t8, %L9 ]
  ret i1 %t9
}

define dso_local zeroext i1 @"?wrong_Subscript@@YA_NXZ"() {
L0:
  %t0 = xor i1 true, true
  br i1 %t0, label %L2, label %L1
L1:
  %t1 = xor i1 true, true
  br label %L2
L2:
  %t2 = phi i1 [ true, %L0 ], [ %t1, %L1 ]
  br i1 %t2, label %L4, label %L3
L3:
  br label %L4
L4:
  %t3 = phi i1 [ true, %L2 ], [ false, %L3 ]
  br i1 %t3, label %L6, label %L5
L5:
  br label %L6
L6:
  %t4 = phi i1 [ true, %L4 ], [ false, %L5 ]
  br i1 %t4, label %L8, label %L7
L7:
  br label %L8
L8:
  %t5 = phi i1 [ true, %L6 ], [ false, %L7 ]
  br i1 %t5, label %L10, label %L9
L9:
  %t6 = zext i1 false to i32
  %t7 = zext i1 false to i32
  %t8 = icmp ne i32 %t6, %t7
  br label %L10
L10:
  %t9 = phi i1 [ true, %L8 ], [ %t8, %L9 ]
  ret i1 %t9
}

define dso_local zeroext i1 @"?wrong_MemberOperator@@YA_NXZ"() {
L0:
  %t0 = xor i1 true, true
  br i1 %t0, label %L2, label %L1
L1:
  %t1 = xor i1 true, true
  br label %L2
L2:
  %t2 = phi i1 [ true, %L0 ], [ %t1, %L1 ]
  br i1 %t2, label %L4, label %L3
L3:
  br label %L4
L4:
  %t3 = phi i1 [ true, %L2 ], [ false, %L3 ]
  br i1 %t3, label %L6, label %L5
L5:
  br label %L6
L6:
  %t4 = phi i1 [ true, %L4 ], [ false, %L5 ]
  br i1 %t4, label %L8, label %L7
L7:
  br label %L8
L8:
  %t5 = phi i1 [ true, %L6 ], [ false, %L7 ]
  br i1 %t5, label %L10, label %L9
L9:
  %t6 = zext i1 false to i32
  %t7 = zext i1 false to i32
  %t8 = icmp ne i32 %t6, %t7
  br label %L10
L10:
  %t9 = phi i1 [ true, %L8 ], [ %t8, %L9 ]
  ret i1 %t9
}

define dso_local zeroext i1 @"?wrong_FreeOperator@@YA_NXZ"() {
L0:
  %t0 = xor i1 true, true
  br i1 %t0, label %L2, label %L1
L1:
  %t1 = xor i1 true, true
  br label %L2
L2:
  %t2 = phi i1 [ true, %L0 ], [ %t1, %L1 ]
  br i1 %t2, label %L4, label %L3
L3:
  br label %L4
L4:
  %t3 = phi i1 [ true, %L2 ], [ false, %L3 ]
  br i1 %t3, label %L6, label %L5
L5:
  br label %L6
L6:
  %t4 = phi i1 [ true, %L4 ], [ false, %L5 ]
  br i1 %t4, label %L8, label %L7
L7:
  br label %L8
L8:
  %t5 = phi i1 [ true, %L6 ], [ false, %L7 ]
  br i1 %t5, label %L10, label %L9
L9:
  %t6 = zext i1 false to i32
  %t7 = zext i1 false to i32
  %t8 = icmp ne i32 %t6, %t7
  br label %L10
L10:
  %t9 = phi i1 [ true, %L8 ], [ %t8, %L9 ]
  ret i1 %t9
}

define dso_local zeroext i1 @"?wrong_Assign@@YA_NXZ"() {
L0:
  %t0 = xor i1 true, true
  br i1 %t0, label %L2, label %L1
L1:
  %t1 = xor i1 true, true
  br label %L2
L2:
  %t2 = phi i1 [ true, %L0 ], [ %t1, %L1 ]
  br i1 %t2, label %L4, label %L3
L3:
  br label %L4
L4:
  %t3 = phi i1 [ true, %L2 ], [ false, %L3 ]
  br i1 %t3, label %L6, label %L5
L5:
  br label %L6
L6:
  %t4 = phi i1 [ true, %L4 ], [ false, %L5 ]
  br i1 %t4, label %L8, label %L7
L7:
  br label %L8
L8:
  %t5 = phi i1 [ true, %L6 ], [ false, %L7 ]
  br i1 %t5, label %L10, label %L9
L9:
  %t6 = zext i1 false to i32
  %t7 = zext i1 false to i32
  %t8 = icmp ne i32 %t6, %t7
  br label %L10
L10:
  %t9 = phi i1 [ true, %L8 ], [ %t8, %L9 ]
  ret i1 %t9
}

define dso_local zeroext i1 @"?wrong_AssignByName@@YA_NXZ"() {
L0:
  %t0 = xor i1 true, true
  br i1 %t0, label %L2, label %L1
L1:
  %t1 = xor i1 true, true
  br label %L2
L2:
  %t2 = phi i1 [ true, %L0 ], [ %t1, %L1 ]
  br i1 %t2, label %L4, label %L3
L3:
  br label %L4
L4:
  %t3 = phi i1 [ true, %L2 ], [ false, %L3 ]
  br i1 %t3, label %L6, label %L5
L5:
  br label %L6
L6:
  %t4 = phi i1 [ true, %L4 ], [ false, %L5 ]
  br i1 %t4, label %L8, label %L7
L7:
  br label %L8
L8:
  %t5 = phi i1 [ true, %L6 ], [ false, %L7 ]
  br i1 %t5, label %L10, label %L9
L9:
  %t6 = zext i1 false to i32
  %t7 = zext i1 false to i32
  %t8 = icmp ne i32 %t6, %t7
  br label %L10
L10:
  %t9 = phi i1 [ true, %L8 ], [ %t8, %L9 ]
  ret i1 %t9
}

define dso_local zeroext i1 @"?wrong_Aggregate@@YA_NXZ"() {
L0:
  %t0 = xor i1 true, true
  br i1 %t0, label %L2, label %L1
L1:
  %t1 = xor i1 true, true
  br label %L2
L2:
  %t2 = phi i1 [ true, %L0 ], [ %t1, %L1 ]
  br i1 %t2, label %L4, label %L3
L3:
  br label %L4
L4:
  %t3 = phi i1 [ true, %L2 ], [ false, %L3 ]
  br i1 %t3, label %L6, label %L5
L5:
  br label %L6
L6:
  %t4 = phi i1 [ true, %L4 ], [ false, %L5 ]
  br i1 %t4, label %L8, label %L7
L7:
  br label %L8
L8:
  %t5 = phi i1 [ true, %L6 ], [ false, %L7 ]
  br i1 %t5, label %L10, label %L9
L9:
  %t6 = zext i1 false to i32
  %t7 = zext i1 false to i32
  %t8 = icmp ne i32 %t6, %t7
  br label %L10
L10:
  %t9 = phi i1 [ true, %L8 ], [ %t8, %L9 ]
  ret i1 %t9
}

define dso_local zeroext i1 @"?wrong_Converts@@YA_NXZ"() {
L0:
  %t0 = xor i1 true, true
  br i1 %t0, label %L2, label %L1
L1:
  %t1 = xor i1 true, true
  br label %L2
L2:
  %t2 = phi i1 [ true, %L0 ], [ %t1, %L1 ]
  br i1 %t2, label %L4, label %L3
L3:
  br label %L4
L4:
  %t3 = phi i1 [ true, %L2 ], [ false, %L3 ]
  br i1 %t3, label %L6, label %L5
L5:
  br label %L6
L6:
  %t4 = phi i1 [ true, %L4 ], [ false, %L5 ]
  br i1 %t4, label %L8, label %L7
L7:
  br label %L8
L8:
  %t5 = phi i1 [ true, %L6 ], [ false, %L7 ]
  br i1 %t5, label %L10, label %L9
L9:
  %t6 = zext i1 true to i32
  %t7 = zext i1 true to i32
  %t8 = icmp ne i32 %t6, %t7
  br label %L10
L10:
  %t9 = phi i1 [ true, %L8 ], [ %t8, %L9 ]
  ret i1 %t9
}

define dso_local zeroext i1 @"?wrong_ConvertsFurther@@YA_NXZ"() {
L0:
  %t0 = xor i1 true, true
  br i1 %t0, label %L2, label %L1
L1:
  %t1 = xor i1 true, true
  br label %L2
L2:
  %t2 = phi i1 [ true, %L0 ], [ %t1, %L1 ]
  br i1 %t2, label %L4, label %L3
L3:
  br label %L4
L4:
  %t3 = phi i1 [ true, %L2 ], [ false, %L3 ]
  br i1 %t3, label %L6, label %L5
L5:
  br label %L6
L6:
  %t4 = phi i1 [ true, %L4 ], [ false, %L5 ]
  br i1 %t4, label %L8, label %L7
L7:
  br label %L8
L8:
  %t5 = phi i1 [ true, %L6 ], [ false, %L7 ]
  br i1 %t5, label %L10, label %L9
L9:
  %t6 = zext i1 true to i32
  %t7 = zext i1 true to i32
  %t8 = icmp ne i32 %t6, %t7
  br label %L10
L10:
  %t9 = phi i1 [ true, %L8 ], [ %t8, %L9 ]
  ret i1 %t9
}

define dso_local zeroext i1 @"?wrong_Constructs@@YA_NXZ"() {
L0:
  %t0 = xor i1 true, true
  br i1 %t0, label %L2, label %L1
L1:
  %t1 = xor i1 true, true
  br label %L2
L2:
  %t2 = phi i1 [ true, %L0 ], [ %t1, %L1 ]
  br i1 %t2, label %L4, label %L3
L3:
  br label %L4
L4:
  %t3 = phi i1 [ true, %L2 ], [ false, %L3 ]
  br i1 %t3, label %L6, label %L5
L5:
  br label %L6
L6:
  %t4 = phi i1 [ true, %L4 ], [ false, %L5 ]
  br i1 %t4, label %L8, label %L7
L7:
  br label %L8
L8:
  %t5 = phi i1 [ true, %L6 ], [ false, %L7 ]
  br i1 %t5, label %L10, label %L9
L9:
  %t6 = zext i1 true to i32
  %t7 = zext i1 true to i32
  %t8 = icmp ne i32 %t6, %t7
  br label %L10
L10:
  %t9 = phi i1 [ true, %L8 ], [ %t8, %L9 ]
  ret i1 %t9
}

define dso_local zeroext i1 @"?wrong_ConstructsPointer@@YA_NXZ"() {
L0:
  %t0 = xor i1 true, true
  br i1 %t0, label %L2, label %L1
L1:
  %t1 = xor i1 true, true
  br label %L2
L2:
  %t2 = phi i1 [ true, %L0 ], [ %t1, %L1 ]
  br i1 %t2, label %L4, label %L3
L3:
  br label %L4
L4:
  %t3 = phi i1 [ true, %L2 ], [ false, %L3 ]
  br i1 %t3, label %L6, label %L5
L5:
  br label %L6
L6:
  %t4 = phi i1 [ true, %L4 ], [ false, %L5 ]
  br i1 %t4, label %L8, label %L7
L7:
  br label %L8
L8:
  %t5 = phi i1 [ true, %L6 ], [ false, %L7 ]
  br i1 %t5, label %L10, label %L9
L9:
  %t6 = zext i1 false to i32
  %t7 = zext i1 false to i32
  %t8 = icmp ne i32 %t6, %t7
  br label %L10
L10:
  %t9 = phi i1 [ true, %L8 ], [ %t8, %L9 ]
  ret i1 %t9
}

define dso_local zeroext i1 @"?wrong_ConstructsMade@@YA_NXZ"() {
L0:
  %t0 = xor i1 true, true
  br i1 %t0, label %L2, label %L1
L1:
  %t1 = xor i1 true, true
  br label %L2
L2:
  %t2 = phi i1 [ true, %L0 ], [ %t1, %L1 ]
  br i1 %t2, label %L4, label %L3
L3:
  br label %L4
L4:
  %t3 = phi i1 [ true, %L2 ], [ false, %L3 ]
  br i1 %t3, label %L6, label %L5
L5:
  br label %L6
L6:
  %t4 = phi i1 [ true, %L4 ], [ false, %L5 ]
  br i1 %t4, label %L8, label %L7
L7:
  br label %L8
L8:
  %t5 = phi i1 [ true, %L6 ], [ false, %L7 ]
  br i1 %t5, label %L10, label %L9
L9:
  %t6 = zext i1 true to i32
  %t7 = zext i1 true to i32
  %t8 = icmp ne i32 %t6, %t7
  br label %L10
L10:
  %t9 = phi i1 [ true, %L8 ], [ %t8, %L9 ]
  ret i1 %t9
}

define dso_local zeroext i1 @"?wrong_ConstructsReference@@YA_NXZ"() {
L0:
  %t0 = xor i1 true, true
  br i1 %t0, label %L2, label %L1
L1:
  %t1 = xor i1 true, true
  br label %L2
L2:
  %t2 = phi i1 [ true, %L0 ], [ %t1, %L1 ]
  br i1 %t2, label %L4, label %L3
L3:
  br label %L4
L4:
  %t3 = phi i1 [ true, %L2 ], [ false, %L3 ]
  br i1 %t3, label %L6, label %L5
L5:
  br label %L6
L6:
  %t4 = phi i1 [ true, %L4 ], [ false, %L5 ]
  br i1 %t4, label %L8, label %L7
L7:
  br label %L8
L8:
  %t5 = phi i1 [ true, %L6 ], [ false, %L7 ]
  br i1 %t5, label %L10, label %L9
L9:
  %t6 = zext i1 true to i32
  %t7 = zext i1 true to i32
  %t8 = icmp ne i32 %t6, %t7
  br label %L10
L10:
  %t9 = phi i1 [ true, %L8 ], [ %t8, %L9 ]
  ret i1 %t9
}

define dso_local zeroext i1 @"?wrong_AssignsNumber@@YA_NXZ"() {
L0:
  %t0 = xor i1 true, true
  br i1 %t0, label %L2, label %L1
L1:
  %t1 = xor i1 true, true
  br label %L2
L2:
  %t2 = phi i1 [ true, %L0 ], [ %t1, %L1 ]
  br i1 %t2, label %L4, label %L3
L3:
  br label %L4
L4:
  %t3 = phi i1 [ true, %L2 ], [ false, %L3 ]
  br i1 %t3, label %L6, label %L5
L5:
  br label %L6
L6:
  %t4 = phi i1 [ true, %L4 ], [ false, %L5 ]
  br i1 %t4, label %L8, label %L7
L7:
  br label %L8
L8:
  %t5 = phi i1 [ true, %L6 ], [ false, %L7 ]
  br i1 %t5, label %L10, label %L9
L9:
  %t6 = zext i1 true to i32
  %t7 = zext i1 true to i32
  %t8 = icmp ne i32 %t6, %t7
  br label %L10
L10:
  %t9 = phi i1 [ true, %L8 ], [ %t8, %L9 ]
  ret i1 %t9
}

define dso_local zeroext i1 @"?wrong_AssignsBase@@YA_NXZ"() {
L0:
  %t0 = xor i1 true, true
  br i1 %t0, label %L2, label %L1
L1:
  %t1 = xor i1 true, true
  br label %L2
L2:
  %t2 = phi i1 [ true, %L0 ], [ %t1, %L1 ]
  br i1 %t2, label %L4, label %L3
L3:
  br label %L4
L4:
  %t3 = phi i1 [ true, %L2 ], [ false, %L3 ]
  br i1 %t3, label %L6, label %L5
L5:
  br label %L6
L6:
  %t4 = phi i1 [ true, %L4 ], [ false, %L5 ]
  br i1 %t4, label %L8, label %L7
L7:
  br label %L8
L8:
  %t5 = phi i1 [ true, %L6 ], [ false, %L7 ]
  br i1 %t5, label %L10, label %L9
L9:
  %t6 = zext i1 false to i32
  %t7 = zext i1 false to i32
  %t8 = icmp ne i32 %t6, %t7
  br label %L10
L10:
  %t9 = phi i1 [ true, %L8 ], [ %t8, %L9 ]
  ret i1 %t9
}

define dso_local zeroext i1 @"?wrong_ConvertsPointer@@YA_NXZ"() {
L0:
  %t0 = xor i1 true, true
  br i1 %t0, label %L2, label %L1
L1:
  %t1 = xor i1 true, true
  br label %L2
L2:
  %t2 = phi i1 [ true, %L0 ], [ %t1, %L1 ]
  br i1 %t2, label %L4, label %L3
L3:
  br label %L4
L4:
  %t3 = phi i1 [ true, %L2 ], [ false, %L3 ]
  br i1 %t3, label %L6, label %L5
L5:
  br label %L6
L6:
  %t4 = phi i1 [ true, %L4 ], [ false, %L5 ]
  br i1 %t4, label %L8, label %L7
L7:
  br label %L8
L8:
  %t5 = phi i1 [ true, %L6 ], [ false, %L7 ]
  br i1 %t5, label %L10, label %L9
L9:
  %t6 = zext i1 false to i32
  %t7 = zext i1 false to i32
  %t8 = icmp ne i32 %t6, %t7
  br label %L10
L10:
  %t9 = phi i1 [ true, %L8 ], [ %t8, %L9 ]
  ret i1 %t9
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v375 = alloca [34 x ptr], align 8
  %v376 = alloca i32, align 4
  %v377 = alloca ptr, align 8
  %v378 = alloca [4 x i8], align 4
  %v379 = alloca [4 x i8], align 4
  %v380 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v375, i8 0, i64 272, i1 false)
  store ptr @"?wrong_Arrow@@YA_NXZ", ptr %v375, align 8
  %t0 = getelementptr inbounds i8, ptr %v375, i64 8
  store ptr @"?wrong_ArrayBound@@YA_NXZ", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %v375, i64 16
  store ptr @"?wrong_ExplicitOne@@YA_NXZ", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %v375, i64 24
  store ptr @"?wrong_Written@@YA_NXZ", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %v375, i64 32
  store ptr @"?wrong_DynamicPointer@@YA_NXZ", ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr %v375, i64 40
  store ptr @"?wrong_DynamicReference@@YA_NXZ", ptr %t4, align 8
  %t5 = getelementptr inbounds i8, ptr %v375, i64 48
  store ptr @"?wrong_CommaOperator@@YA_NXZ", ptr %t5, align 8
  %t6 = getelementptr inbounds i8, ptr %v375, i64 56
  store ptr @"?wrong_Conditional@@YA_NXZ", ptr %t6, align 8
  %t7 = getelementptr inbounds i8, ptr %v375, i64 64
  store ptr @"?wrong_Braces@@YA_NXZ", ptr %t7, align 8
  %t8 = getelementptr inbounds i8, ptr %v375, i64 72
  store ptr @"?wrong_Truth@@YA_NXZ", ptr %t8, align 8
  %t9 = getelementptr inbounds i8, ptr %v375, i64 80
  store ptr @"?wrong_ToInt@@YA_NXZ", ptr %t9, align 8
  %t10 = getelementptr inbounds i8, ptr %v375, i64 88
  store ptr @"?wrong_ToMade@@YA_NXZ", ptr %t10, align 8
  %t11 = getelementptr inbounds i8, ptr %v375, i64 96
  store ptr @"?wrong_AfterDeduced@@YA_NXZ", ptr %t11, align 8
  %t12 = getelementptr inbounds i8, ptr %v375, i64 104
  store ptr @"?wrong_NumberOfMember@@YA_NXZ", ptr %t12, align 8
  %t13 = getelementptr inbounds i8, ptr %v375, i64 112
  store ptr @"?wrong_ToLambda@@YA_NXZ", ptr %t13, align 8
  %t14 = getelementptr inbounds i8, ptr %v375, i64 120
  store ptr @"?wrong_BaseToLambda@@YA_NXZ", ptr %t14, align 8
  %t15 = getelementptr inbounds i8, ptr %v375, i64 128
  store ptr @"?wrong_PointerToBase@@YA_NXZ", ptr %t15, align 8
  %t16 = getelementptr inbounds i8, ptr %v375, i64 136
  store ptr @"?wrong_Member@@YA_NXZ", ptr %t16, align 8
  %t17 = getelementptr inbounds i8, ptr %v375, i64 144
  store ptr @"?wrong_Call@@YA_NXZ", ptr %t17, align 8
  %t18 = getelementptr inbounds i8, ptr %v375, i64 152
  store ptr @"?wrong_Subscript@@YA_NXZ", ptr %t18, align 8
  %t19 = getelementptr inbounds i8, ptr %v375, i64 160
  store ptr @"?wrong_MemberOperator@@YA_NXZ", ptr %t19, align 8
  %t20 = getelementptr inbounds i8, ptr %v375, i64 168
  store ptr @"?wrong_FreeOperator@@YA_NXZ", ptr %t20, align 8
  %t21 = getelementptr inbounds i8, ptr %v375, i64 176
  store ptr @"?wrong_Assign@@YA_NXZ", ptr %t21, align 8
  %t22 = getelementptr inbounds i8, ptr %v375, i64 184
  store ptr @"?wrong_AssignByName@@YA_NXZ", ptr %t22, align 8
  %t23 = getelementptr inbounds i8, ptr %v375, i64 192
  store ptr @"?wrong_Aggregate@@YA_NXZ", ptr %t23, align 8
  %t24 = getelementptr inbounds i8, ptr %v375, i64 200
  store ptr @"?wrong_Converts@@YA_NXZ", ptr %t24, align 8
  %t25 = getelementptr inbounds i8, ptr %v375, i64 208
  store ptr @"?wrong_ConvertsFurther@@YA_NXZ", ptr %t25, align 8
  %t26 = getelementptr inbounds i8, ptr %v375, i64 216
  store ptr @"?wrong_Constructs@@YA_NXZ", ptr %t26, align 8
  %t27 = getelementptr inbounds i8, ptr %v375, i64 224
  store ptr @"?wrong_ConstructsPointer@@YA_NXZ", ptr %t27, align 8
  %t28 = getelementptr inbounds i8, ptr %v375, i64 232
  store ptr @"?wrong_ConstructsMade@@YA_NXZ", ptr %t28, align 8
  %t29 = getelementptr inbounds i8, ptr %v375, i64 240
  store ptr @"?wrong_ConstructsReference@@YA_NXZ", ptr %t29, align 8
  %t30 = getelementptr inbounds i8, ptr %v375, i64 248
  store ptr @"?wrong_AssignsNumber@@YA_NXZ", ptr %t30, align 8
  %t31 = getelementptr inbounds i8, ptr %v375, i64 256
  store ptr @"?wrong_AssignsBase@@YA_NXZ", ptr %t31, align 8
  %t32 = getelementptr inbounds i8, ptr %v375, i64 264
  store ptr @"?wrong_ConvertsPointer@@YA_NXZ", ptr %t32, align 8
  store i32 0, ptr %v376, align 4
  store ptr %v375, ptr %m0, align 8
  %t33 = getelementptr inbounds i8, ptr %v375, i64 272
  store ptr %t33, ptr %m1, align 8
  br label %L1
L1:
  %t34 = load ptr, ptr %m0, align 8
  %t35 = load ptr, ptr %m1, align 8
  %t36 = icmp ne ptr %t34, %t35
  br i1 %t36, label %L2, label %L4
L2:
  %t37 = load ptr, ptr %m0, align 8
  %t38 = load ptr, ptr %t37, align 8
  store ptr %t38, ptr %v377, align 8
  %t39 = load i32, ptr %v376, align 4
  %t40 = add nsw i32 %t39, 1
  store i32 %t40, ptr %v376, align 4
  %t41 = load ptr, ptr %v377, align 8
  %t42 = call zeroext i1 %t41()
  br i1 %t42, label %L5, label %L6
L5:
  %t43 = load i32, ptr %v376, align 4
  ret i32 %t43
L6:
  br label %L3
L3:
  %t44 = load ptr, ptr %m0, align 8
  %t45 = getelementptr inbounds i8, ptr %t44, i64 8
  store ptr %t45, ptr %m0, align 8
  br label %L1
L4:
  %t46 = call i32 @"??$count@VInside@@@Inside@@SAHAEAV0@@Z"(ptr %v378)
  %t47 = icmp ne i32 %t46, 8
  br i1 %t47, label %L8, label %L7
L7:
  %t48 = call i32 @"??$count@VInside@@@Nested@Inside@@SAHAEAV1@@Z"(ptr %v378)
  %t49 = icmp ne i32 %t48, 8
  br label %L8
L8:
  %t50 = phi i1 [ true, %L4 ], [ %t49, %L7 ]
  br i1 %t50, label %L10, label %L9
L9:
  %t51 = call i32 @"??$count_as_friend@VInside@@@@YAHAEAVInside@@@Z"(ptr %v378)
  %t52 = icmp ne i32 %t51, 8
  br label %L10
L10:
  %t53 = phi i1 [ true, %L8 ], [ %t52, %L9 ]
  br i1 %t53, label %L11, label %L12
L11:
  ret i32 50
L12:
  %t54 = call i32 @"??$count_outside@VInside@@@@YAHAEAVInside@@@Z"(ptr %v378)
  %t55 = icmp ne i32 %t54, 0
  br i1 %t55, label %L14, label %L13
L13:
  %t56 = call i32 @"??$count@VProtected@@@Inside@@SAHAEAVProtected@@@Z"(ptr %v379)
  %t57 = icmp ne i32 %t56, 0
  br label %L14
L14:
  %t58 = phi i1 [ true, %L12 ], [ %t57, %L13 ]
  br i1 %t58, label %L16, label %L15
L15:
  %t59 = call i32 @"??$count@VInside@@@Derived@@SAHAEAVInside@@@Z"(ptr %v378)
  %t60 = icmp ne i32 %t59, 0
  br label %L16
L16:
  %t61 = phi i1 [ true, %L14 ], [ %t60, %L15 ]
  br i1 %t61, label %L17, label %L18
L17:
  ret i32 51
L18:
  %t62 = call i32 @"??$count@VDerived@@@Derived@@SAHAEAV0@@Z"(ptr %v380)
  %t63 = icmp ne i32 %t62, 8
  br i1 %t63, label %L20, label %L19
L19:
  %t64 = call i32 @"??$count_outside@VDerived@@@@YAHAEAVDerived@@@Z"(ptr %v380)
  %t65 = icmp ne i32 %t64, 0
  br label %L20
L20:
  %t66 = phi i1 [ true, %L18 ], [ %t65, %L19 ]
  br i1 %t66, label %L21, label %L22
L21:
  ret i32 52
L22:
  ret i32 0
}

define linkonce_odr dso_local i32 @"??$count@VInside@@@Inside@@SAHAEAV0@@Z"(ptr %a0) comdat {
L0:
  %v331 = alloca ptr, align 8
  %v344 = alloca ptr, align 8
  %v345 = alloca ptr, align 8
  %v346 = alloca i32, align 4
  store ptr %a0, ptr %v331, align 8
  store ptr null, ptr %v344, align 8
  store ptr null, ptr %v345, align 8
  store i32 0, ptr %v346, align 4
  %t0 = load i32, ptr %v346, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %v346, align 4
  %t2 = load i32, ptr %v346, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %v346, align 4
  %t4 = load i32, ptr %v346, align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr %v346, align 4
  %t6 = load i32, ptr %v346, align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr %v346, align 4
  %t8 = load i32, ptr %v346, align 4
  %t9 = add nsw i32 %t8, 1
  store i32 %t9, ptr %v346, align 4
  %t10 = load i32, ptr %v346, align 4
  %t11 = add nsw i32 %t10, 1
  store i32 %t11, ptr %v346, align 4
  %t12 = load i32, ptr %v346, align 4
  %t13 = add nsw i32 %t12, 1
  store i32 %t13, ptr %v346, align 4
  %t14 = load i32, ptr %v346, align 4
  %t15 = add nsw i32 %t14, 1
  store i32 %t15, ptr %v346, align 4
  %t16 = load i32, ptr %v346, align 4
  ret i32 %t16
}

$"??$count@VInside@@@Inside@@SAHAEAV0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$count@VInside@@@Nested@Inside@@SAHAEAV1@@Z"(ptr %a0) comdat {
L0:
  %v337 = alloca ptr, align 8
  %v348 = alloca ptr, align 8
  %v349 = alloca ptr, align 8
  %v350 = alloca i32, align 4
  store ptr %a0, ptr %v337, align 8
  store ptr null, ptr %v348, align 8
  store ptr null, ptr %v349, align 8
  store i32 0, ptr %v350, align 4
  %t0 = load i32, ptr %v350, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %v350, align 4
  %t2 = load i32, ptr %v350, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %v350, align 4
  %t4 = load i32, ptr %v350, align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr %v350, align 4
  %t6 = load i32, ptr %v350, align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr %v350, align 4
  %t8 = load i32, ptr %v350, align 4
  %t9 = add nsw i32 %t8, 1
  store i32 %t9, ptr %v350, align 4
  %t10 = load i32, ptr %v350, align 4
  %t11 = add nsw i32 %t10, 1
  store i32 %t11, ptr %v350, align 4
  %t12 = load i32, ptr %v350, align 4
  %t13 = add nsw i32 %t12, 1
  store i32 %t13, ptr %v350, align 4
  %t14 = load i32, ptr %v350, align 4
  %t15 = add nsw i32 %t14, 1
  store i32 %t15, ptr %v350, align 4
  %t16 = load i32, ptr %v350, align 4
  ret i32 %t16
}

$"??$count@VInside@@@Nested@Inside@@SAHAEAV1@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$count_as_friend@VInside@@@@YAHAEAVInside@@@Z"(ptr %a0) comdat {
L0:
  %v341 = alloca ptr, align 8
  %v352 = alloca ptr, align 8
  %v353 = alloca ptr, align 8
  %v354 = alloca i32, align 4
  store ptr %a0, ptr %v341, align 8
  store ptr null, ptr %v352, align 8
  store ptr null, ptr %v353, align 8
  store i32 0, ptr %v354, align 4
  %t0 = load i32, ptr %v354, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %v354, align 4
  %t2 = load i32, ptr %v354, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %v354, align 4
  %t4 = load i32, ptr %v354, align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr %v354, align 4
  %t6 = load i32, ptr %v354, align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr %v354, align 4
  %t8 = load i32, ptr %v354, align 4
  %t9 = add nsw i32 %t8, 1
  store i32 %t9, ptr %v354, align 4
  %t10 = load i32, ptr %v354, align 4
  %t11 = add nsw i32 %t10, 1
  store i32 %t11, ptr %v354, align 4
  %t12 = load i32, ptr %v354, align 4
  %t13 = add nsw i32 %t12, 1
  store i32 %t13, ptr %v354, align 4
  %t14 = load i32, ptr %v354, align 4
  %t15 = add nsw i32 %t14, 1
  store i32 %t15, ptr %v354, align 4
  %t16 = load i32, ptr %v354, align 4
  ret i32 %t16
}

$"??$count_as_friend@VInside@@@@YAHAEAVInside@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$count_outside@VInside@@@@YAHAEAVInside@@@Z"(ptr %a0) comdat {
L0:
  %v367 = alloca ptr, align 8
  %v370 = alloca ptr, align 8
  %v371 = alloca ptr, align 8
  %v372 = alloca i32, align 4
  store ptr %a0, ptr %v367, align 8
  store ptr null, ptr %v370, align 8
  store ptr null, ptr %v371, align 8
  store i32 0, ptr %v372, align 4
  %t0 = load i32, ptr %v372, align 4
  ret i32 %t0
}

$"??$count_outside@VInside@@@@YAHAEAVInside@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$count@VProtected@@@Inside@@SAHAEAVProtected@@@Z"(ptr %a0) comdat {
L0:
  %v331 = alloca ptr, align 8
  %v344 = alloca ptr, align 8
  %v345 = alloca ptr, align 8
  %v346 = alloca i32, align 4
  store ptr %a0, ptr %v331, align 8
  store ptr null, ptr %v344, align 8
  store ptr null, ptr %v345, align 8
  store i32 0, ptr %v346, align 4
  %t0 = load i32, ptr %v346, align 4
  ret i32 %t0
}

$"??$count@VProtected@@@Inside@@SAHAEAVProtected@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$count@VInside@@@Derived@@SAHAEAVInside@@@Z"(ptr %a0) comdat {
L0:
  %v359 = alloca ptr, align 8
  %v362 = alloca ptr, align 8
  %v363 = alloca ptr, align 8
  %v364 = alloca i32, align 4
  store ptr %a0, ptr %v359, align 8
  store ptr null, ptr %v362, align 8
  store ptr null, ptr %v363, align 8
  store i32 0, ptr %v364, align 4
  %t0 = load i32, ptr %v364, align 4
  ret i32 %t0
}

$"??$count@VInside@@@Derived@@SAHAEAVInside@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$count@VDerived@@@Derived@@SAHAEAV0@@Z"(ptr %a0) comdat {
L0:
  %v359 = alloca ptr, align 8
  %v362 = alloca ptr, align 8
  %v363 = alloca ptr, align 8
  %v364 = alloca i32, align 4
  store ptr %a0, ptr %v359, align 8
  store ptr null, ptr %v362, align 8
  store ptr null, ptr %v363, align 8
  store i32 0, ptr %v364, align 4
  %t0 = load i32, ptr %v364, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %v364, align 4
  %t2 = load i32, ptr %v364, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %v364, align 4
  %t4 = load i32, ptr %v364, align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr %v364, align 4
  %t6 = load i32, ptr %v364, align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr %v364, align 4
  %t8 = load i32, ptr %v364, align 4
  %t9 = add nsw i32 %t8, 1
  store i32 %t9, ptr %v364, align 4
  %t10 = load i32, ptr %v364, align 4
  %t11 = add nsw i32 %t10, 1
  store i32 %t11, ptr %v364, align 4
  %t12 = load i32, ptr %v364, align 4
  %t13 = add nsw i32 %t12, 1
  store i32 %t13, ptr %v364, align 4
  %t14 = load i32, ptr %v364, align 4
  %t15 = add nsw i32 %t14, 1
  store i32 %t15, ptr %v364, align 4
  %t16 = load i32, ptr %v364, align 4
  ret i32 %t16
}

$"??$count@VDerived@@@Derived@@SAHAEAV0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$count_outside@VDerived@@@@YAHAEAVDerived@@@Z"(ptr %a0) comdat {
L0:
  %v367 = alloca ptr, align 8
  %v370 = alloca ptr, align 8
  %v371 = alloca ptr, align 8
  %v372 = alloca i32, align 4
  store ptr %a0, ptr %v367, align 8
  store ptr null, ptr %v370, align 8
  store ptr null, ptr %v371, align 8
  store i32 0, ptr %v372, align 4
  %t0 = load i32, ptr %v372, align 4
  ret i32 %t0
}

$"??$count_outside@VDerived@@@@YAHAEAVDerived@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

