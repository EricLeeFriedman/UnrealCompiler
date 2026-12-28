target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@$2UW@@H04H09@@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 10000
  %t2 = call i32 @"??$f@$2UW@@H01H03@@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$g@$2UW@@H02H05@$2U1@H03H07@@@YAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"??$f@$2UW@@H04H09@@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @.str.0, align 4
  %t1 = getelementptr inbounds i8, ptr @.str.1, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

$"??$f@$2UW@@H04H09@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@$2UW@@H01H03@@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @.str.2, align 4
  %t1 = getelementptr inbounds i8, ptr @.str.3, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

$"??$f@$2UW@@H01H03@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$g@$2UW@@H02H05@$2U1@H03H07@@@YAHXZ"() comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr @.str.4, i64 4
  %t1 = getelementptr inbounds i8, ptr @.str.5, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 0
  %t4 = load i32, ptr %t0, align 4
  %t5 = add nsw i32 %t4, %t3
  ret i32 %t5
}

$"??$g@$2UW@@H02H05@$2U1@H03H07@@@YAHXZ" = comdat any

@.str.0 = private unnamed_addr constant [8 x i8] c"\05\00\00\00\0A\00\00\00", align 4

@.str.1 = private unnamed_addr constant [8 x i8] c"\05\00\00\00\0A\00\00\00", align 4

@.str.2 = private unnamed_addr constant [8 x i8] c"\02\00\00\00\04\00\00\00", align 4

@.str.3 = private unnamed_addr constant [8 x i8] c"\02\00\00\00\04\00\00\00", align 4

@.str.4 = private unnamed_addr constant [8 x i8] c"\03\00\00\00\06\00\00\00", align 4

@.str.5 = private unnamed_addr constant [8 x i8] c"\04\00\00\00\08\00\00\00", align 4

