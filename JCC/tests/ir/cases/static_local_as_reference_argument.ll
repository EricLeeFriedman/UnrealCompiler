target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?keys0@@3QBUsv@@B" = internal constant <{ ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @.str.0, [8 x i8] c"\01\00\00\00\00\00\00\00", ptr @.str.1, [8 x i8] c"\02\00\00\00\00\00\00\00", ptr @.str.2, [8 x i8] c"\03\00\00\00\00\00\00\00" }>, align 16

define dso_local i32 @"?a@@YAHXZ"() {
L0:
  %t0 = call i64 @"??$fa@$1?key@?1??a@@YAHXZ@4Usv@@B@@YA_KXZ"()
  %t1 = trunc i64 %t0 to i32
  ret i32 %t1
}

define dso_local i32 @"?b@@YAHXZ"() {
L0:
  %t0 = trunc i64 3 to i32
  ret i32 %t0
}

define dso_local i32 @"?c@@YAHXZ"() {
L0:
  %t0 = call i64 @"??$fa@$1?key@?1??c@@YAHXZ@4Usv@@B@@YA_KXZ"()
  %t1 = trunc i64 %t0 to i32
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?a@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 10000
  %t2 = call i32 @"?b@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 1000
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?c@@YAHXZ"()
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"??$d@$00@@YAHXZ"()
  %t9 = mul nsw i32 %t8, 10
  %t10 = add nsw i32 %t7, %t9
  %t11 = call i32 @"??$e@$00@@YAHXZ"()
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

define internal i64 @"??$fa@$1?key@?1??a@@YAHXZ@4Usv@@B@@YA_KXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"static.23.0", i64 8
  %t1 = load i64, ptr %t0, align 8
  ret i64 %t1
}

define internal i64 @"??$fa@$1?key@?1??c@@YAHXZ@4Usv@@B@@YA_KXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"static.27.1", i64 8
  %t1 = load i64, ptr %t0, align 8
  ret i64 %t1
}

define linkonce_odr dso_local i32 @"??$d@$00@@YAHXZ"() comdat {
L0:
  %t0 = call i64 @"??$fa@$1?key@?1???$d@$00@@YAHXZ@4Usv@@B@@YA_KXZ"()
  %t1 = trunc i64 %t0 to i32
  ret i32 %t1
}

$"??$d@$00@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$e@$00@@YAHXZ"() comdat {
L0:
  %t0 = call i64 @"??$fa@$1?key@?1???$e@$00@@YAHXZ@4Usv@@B@@YA_KXZ"()
  %t1 = trunc i64 %t0 to i32
  ret i32 %t1
}

$"??$e@$00@@YAHXZ" = comdat any

define linkonce_odr dso_local i64 @"??$fa@$1?key@?1???$d@$00@@YAHXZ@4Usv@@B@@YA_KXZ"() comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr @"static.31.3", i64 8
  %t1 = load i64, ptr %t0, align 8
  ret i64 %t1
}

$"??$fa@$1?key@?1???$d@$00@@YAHXZ@4Usv@@B@@YA_KXZ" = comdat any

define linkonce_odr dso_local i64 @"??$fa@$1?key@?1???$e@$00@@YAHXZ@4Usv@@B@@YA_KXZ"() comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr @"static.36.4", i64 8
  %t1 = load i64, ptr %t0, align 8
  ret i64 %t1
}

$"??$fa@$1?key@?1???$e@$00@@YAHXZ@4Usv@@B@@YA_KXZ" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"a\00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"bb\00", align 1

@.str.2 = private unnamed_addr constant [4 x i8] c"ccc\00", align 1

@"static.23.0" = internal constant <{ ptr, [8 x i8] }> <{ ptr @.str.1, [8 x i8] c"\02\00\00\00\00\00\00\00" }>, align 8

@"static.27.1" = internal constant <{ ptr, [8 x i8] }> <{ ptr @.str.1, [8 x i8] c"\02\00\00\00\00\00\00\00" }>, align 8

$"?keys@?1???$e@$00@@YAHXZ@4QBUsv@@B" = comdat any

@"?keys@?1???$e@$00@@YAHXZ@4QBUsv@@B" = linkonce_odr dso_local constant <{ ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @.str.0, [8 x i8] c"\01\00\00\00\00\00\00\00", ptr @.str.1, [8 x i8] c"\02\00\00\00\00\00\00\00", ptr @.str.2, [8 x i8] c"\03\00\00\00\00\00\00\00" }>, comdat, align 16

@"static.31.3" = internal constant <{ ptr, [8 x i8] }> <{ ptr @.str.1, [8 x i8] c"\02\00\00\00\00\00\00\00" }>, align 8

@"static.36.4" = internal constant <{ ptr, [8 x i8] }> <{ ptr @.str.1, [8 x i8] c"\02\00\00\00\00\00\00\00" }>, align 8

