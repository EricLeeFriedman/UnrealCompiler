target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?counter@@3HA" = dso_local global i32 0, align 4

@"?table@@3PAHA" = dso_local global [3 x i32] zeroinitializer, align 4

@"?several@@3PAHA" = dso_local global [4 x i32] zeroinitializer, align 16

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"??$bump@$03@@YAXXZ"()
  %t0 = call i32 @"??$g@H@@YAHH@Z"(i32 2)
  ret i32 %t0
}

define linkonce_odr dso_local void @"??$bump@$03@@YAXXZ"() comdat {
L0:
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?several@@3PAHA", i64 %t1
  store i32 4, ptr %t2, align 4
  %t3 = load i32, ptr @"?counter@@3HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?counter@@3HA", align 4
  ret void
}

$"??$bump@$03@@YAXXZ" = comdat any

define linkonce_odr dso_local i32 @"??$g@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v14 = alloca i32, align 4
  store i32 %a0, ptr %v14, align 4
  %t0 = load i32, ptr @"?counter@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?counter@@3HA", align 4
  %t2 = load i32, ptr %v14, align 4
  %t3 = sext i32 0 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr @"?table@@3PAHA", i64 %t4
  store i32 %t2, ptr %t5, align 4
  %t6 = load i32, ptr @"?counter@@3HA", align 4
  %t7 = sext i32 0 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr @"?table@@3PAHA", i64 %t8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t6, %t10
  ret i32 %t11
}

$"??$g@H@@YAHH@Z" = comdat any

