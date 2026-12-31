target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?a@@YAHAEAU?$Q@UG@A@@$00@@U?$W@$0A@@N@@@Z"(ptr %a0, i8 %a1) {
L0:
  %v41 = alloca ptr, align 8
  %v42 = alloca [1 x i8], align 1
  store ptr %a0, ptr %v41, align 8
  store i8 %a1, ptr %v42, align 1
  %t0 = call i32 @"strcmp"(ptr @.str.0, ptr @.str.0)
  %t1 = icmp eq i32 %t0, 0
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?b@@YAHAEAUG@A@@PEAUH@12@H@Z"(ptr %a0, ptr %a1, i32 %a2) {
L0:
  %v44 = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  %v46 = alloca i32, align 4
  store ptr %a0, ptr %v44, align 8
  store ptr %a1, ptr %v45, align 8
  store i32 %a2, ptr %v46, align 4
  %t0 = call i32 @"strcmp"(ptr @.str.1, ptr @.str.1)
  %t1 = icmp eq i32 %t0, 0
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?c@@YAHUG@A@@W4D@B@N@@AEAU?$Q@H$00@@@Z"(i8 %a0, i32 %a1, ptr %a2) {
L0:
  %v48 = alloca [1 x i8], align 1
  %v49 = alloca i32, align 4
  %v50 = alloca ptr, align 8
  store i8 %a0, ptr %v48, align 1
  store i32 %a1, ptr %v49, align 4
  store ptr %a2, ptr %v50, align 8
  %t0 = call i32 @"strcmp"(ptr @.str.2, ptr @.str.2)
  %t1 = icmp eq i32 %t0, 0
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v53 = alloca [1 x i8], align 1
  %v54 = alloca [1 x i8], align 1
  %v55 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"?a@@YAHAEAU?$Q@UG@A@@$00@@U?$W@$0A@@N@@@Z"(ptr %v53, i8 %t0)
  %t2 = call i32 @"?b@@YAHAEAUG@A@@PEAUH@12@H@Z"(ptr %v55, ptr null, i32 1)
  %t3 = mul nsw i32 2, %t2
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i8, ptr %m1, align 1
  %t6 = call i32 @"?c@@YAHUG@A@@W4D@B@N@@AEAU?$Q@H$00@@@Z"(i8 %t5, i32 0, ptr %v54)
  %t7 = mul nsw i32 4, %t6
  %t8 = add nsw i32 %t4, %t7
  ret i32 %t8
}

@.str.0 = private unnamed_addr constant [45 x i8] c"int a(Q<A::G, A::G::K::k1> &, N::W<N::E::X>)\00", align 1

@.str.1 = private unnamed_addr constant [35 x i8] c"int b(A::G &, A::G::H *, A::GA::I)\00", align 1

@.str.2 = private unnamed_addr constant [55 x i8] c"int c(struct A::G, enum N::B::D, Q<int, (A::G::K)1> &)\00", align 1

declare dso_local i32 @"strcmp"(ptr, ptr)

