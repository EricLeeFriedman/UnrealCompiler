target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?White@LC@@2U1@B" = dso_local constant [16 x i8] c"\00\00\80?\00\00\80?\00\00\80?\00\00\80?", align 4

@"?Grey@@3ULC@@B" = internal constant [16 x i8] c"\00\00\00?\00\00\00?\00\00\00?\00\00\00?", align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?White@LC@@2U1@B", i64 12
  %t1 = load float, ptr %t0, align 4
  %t2 = fcmp oeq float %t1, 0x3FF0000000000000
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = getelementptr inbounds i8, ptr @"?Default@Style@@2ULC@@B", i64 4
  %t4 = load float, ptr %t3, align 4
  %t5 = fcmp oeq float %t4, 0x3FD0000000000000
  br label %L2
L2:
  %t6 = phi i1 [ false, %L0 ], [ %t5, %L1 ]
  br i1 %t6, label %L3, label %L4
L3:
  %t7 = fcmp oeq float 0x4000000000000000, 0x4000000000000000
  br label %L4
L4:
  %t8 = phi i1 [ false, %L2 ], [ %t7, %L3 ]
  br i1 %t8, label %L5, label %L6
L5:
  br label %L7
L6:
  br label %L7
L7:
  %t9 = phi i32 [ 0, %L5 ], [ 1, %L6 ]
  ret i32 %t9
}

$"?Default@Style@@2ULC@@B" = comdat any

@"?Default@Style@@2ULC@@B" = linkonce_odr dso_local constant [16 x i8] c"\00\00\00?\00\00\80>\00\00\80?\00\00\80?", comdat, align 4

