target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?a@@3NA" = dso_local global [8 x i8] c"\00\00\00\00\00\00\00@", align 8

@"?b@@3MA" = dso_local global [4 x i8] c"\00\00@@", align 4

@"?c@@3NA" = dso_local global [8 x i8] c"\00\00\00\00\00\00\00\C0", align 8

@"?d@@3NA" = dso_local global [8 x i8] c"\00\00\00\00\00\00\00\80", align 8

@"?e@@3NA" = dso_local global [8 x i8] c"\00\00\00\00\00\00\00\00", align 8

@"?f@@3NA" = dso_local global [8 x i8] c"\00\00\00\00\00\00\F8?", align 8

@"?g@@3NA" = dso_local global [8 x i8] c"\00\00\00\00\00\00\04@", align 8

@"?h@@3NA" = dso_local global [8 x i8] c"\03\00\00\00\00\00\F8\7F", align 8

@"?i@@3NA" = dso_local global [8 x i8] c"\07\00\00\00\00\00\F8\7F", align 8

@"?j@@3MA" = dso_local global [4 x i8] c"\00\00\C0\BF", align 4

@"?k@@3_JA" = dso_local global i64 5, align 8

@"?l@@3HA" = dso_local global i32 15, align 4

@"?m@@3HA" = dso_local global i32 1, align 4

@"?n@@3HA" = dso_local global i32 1413, align 4

@"?o@@3_NA" = dso_local global i8 1, align 1

@"?p@@3HA" = dso_local global i32 4, align 4

@"?q@@3PADA" = dso_local global [4 x i8] zeroinitializer, align 1

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?p@@3HA", align 4
  %t1 = load double, ptr @"?a@@3NA", align 8
  %t2 = load float, ptr @"?b@@3MA", align 4
  %t3 = fpext float %t2 to double
  %t4 = fadd double %t1, %t3
  %t5 = load i64, ptr @"?k@@3_JA", align 8
  %t6 = sitofp i64 %t5 to double
  %t7 = fadd double %t4, %t6
  %t8 = fptosi double %t7 to i32
  %t9 = add nsw i32 %t0, %t8
  %t10 = trunc i64 4 to i32
  %t11 = add nsw i32 %t9, %t10
  ret i32 %t11
}

