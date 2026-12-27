target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?measure@@YAHPEBD@Z"(ptr %a0) {
L0:
  %v15 = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %a0, ptr %v15, align 8
  store i32 0, ptr %v17, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v15, align 8
  %t1 = load i32, ptr %v17, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i8, ptr %t3, align 1
  %t5 = icmp ne i8 %t4, 0
  br i1 %t5, label %L2, label %L3
L2:
  %t6 = load i32, ptr %v17, align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr %v17, align 4
  br label %L1
L3:
  %t8 = load i32, ptr %v17, align 4
  ret i32 %t8
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?NameLength@?$Contract@UA@@UB@@@@SAHH@Z"(i32 1)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"?NameLength@?$Contract@UA@@UB@@@@SAHH@Z"(i32 2)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"?NameLength@?$Contract@UA@@UB@@@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v36 = alloca i32, align 4
  %v38 = alloca i32, align 4
  store i32 %a0, ptr %v36, align 4
  %t0 = sub nsw i32 0, 1
  store i32 %t0, ptr %v38, align 4
  %t1 = load i32, ptr @"?Id@?$Cap@UA@@@@2HA", align 4
  %t2 = load i32, ptr %v36, align 4
  %t3 = icmp eq i32 %t1, %t2
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = getelementptr inbounds i8, ptr @"?Value@?$Cap@UA@@@@2UName@@B", i64 8
  %t5 = load i32, ptr %t4, align 4
  store i32 %t5, ptr %v38, align 4
  br label %L3
L3:
  %t6 = phi i1 [ false, %L0 ], [ true, %L2 ]
  br i1 %t6, label %L1, label %L4
L4:
  %t7 = load i32, ptr @"?Id@?$Cap@UB@@@@2HA", align 4
  %t8 = load i32, ptr %v36, align 4
  %t9 = icmp eq i32 %t7, %t8
  br i1 %t9, label %L5, label %L6
L5:
  %t10 = getelementptr inbounds i8, ptr @"?Value@?$Cap@UB@@@@2UName@@B", i64 8
  %t11 = load i32, ptr %t10, align 4
  store i32 %t11, ptr %v38, align 4
  br label %L6
L6:
  %t12 = phi i1 [ false, %L4 ], [ true, %L5 ]
  br label %L1
L1:
  %t13 = phi i1 [ true, %L3 ], [ %t12, %L6 ]
  %t14 = load i32, ptr %v38, align 4
  ret i32 %t14
}

$"?NameLength@?$Contract@UA@@UB@@@@SAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"?text@A@@SAPEBDXZ"() comdat {
L0:
  ret ptr @.str.0
}

$"?text@A@@SAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?text@B@@SAPEBDXZ"() comdat {
L0:
  ret ptr @.str.1
}

$"?text@B@@SAPEBDXZ" = comdat any

@llvm.global_ctors = appending global [2 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__E?Value@?$Cap@UA@@@@2UName@@B@@YAXXZ", ptr @"?Value@?$Cap@UA@@@@2UName@@B" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?Value@?$Cap@UB@@@@2UName@@B@@YAXXZ", ptr @"?Value@?$Cap@UB@@@@2UName@@B" }]

@llvm.used = appending global [2 x ptr] [ptr @"?Value@?$Cap@UA@@@@2UName@@B", ptr @"?Value@?$Cap@UB@@@@2UName@@B"], section "llvm.metadata"

@.str.0 = private unnamed_addr constant [6 x i8] c"alpha\00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"be\00", align 1

define linkonce_odr dso_local void @"??__E?Value@?$Cap@UA@@@@2UName@@B@@YAXXZ"() comdat {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?Value@?$Cap@UA@@@@2UName@@B", i8 0, i64 16, i1 false)
  %t0 = call ptr @"?text@A@@SAPEBDXZ"()
  store ptr %t0, ptr @"?Value@?$Cap@UA@@@@2UName@@B", align 8
  %t1 = getelementptr inbounds i8, ptr @"?Value@?$Cap@UA@@@@2UName@@B", i64 8
  %t2 = call ptr @"?text@A@@SAPEBDXZ"()
  %t3 = call i32 @"?measure@@YAHPEBD@Z"(ptr %t2)
  store i32 %t3, ptr %t1, align 4
  ret void
}

$"??__E?Value@?$Cap@UA@@@@2UName@@B@@YAXXZ" = comdat any

$"?Value@?$Cap@UA@@@@2UName@@B" = comdat any

@"?Value@?$Cap@UA@@@@2UName@@B" = linkonce_odr dso_local global [16 x i8] zeroinitializer, comdat, align 8

define linkonce_odr dso_local void @"??__E?Value@?$Cap@UB@@@@2UName@@B@@YAXXZ"() comdat {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?Value@?$Cap@UB@@@@2UName@@B", i8 0, i64 16, i1 false)
  %t0 = call ptr @"?text@B@@SAPEBDXZ"()
  store ptr %t0, ptr @"?Value@?$Cap@UB@@@@2UName@@B", align 8
  %t1 = getelementptr inbounds i8, ptr @"?Value@?$Cap@UB@@@@2UName@@B", i64 8
  %t2 = call ptr @"?text@B@@SAPEBDXZ"()
  %t3 = call i32 @"?measure@@YAHPEBD@Z"(ptr %t2)
  store i32 %t3, ptr %t1, align 4
  ret void
}

$"??__E?Value@?$Cap@UB@@@@2UName@@B@@YAXXZ" = comdat any

$"?Value@?$Cap@UB@@@@2UName@@B" = comdat any

@"?Value@?$Cap@UB@@@@2UName@@B" = linkonce_odr dso_local global [16 x i8] zeroinitializer, comdat, align 8

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

$"?Id@?$Cap@UA@@@@2HA" = comdat any

@"?Id@?$Cap@UA@@@@2HA" = linkonce_odr dso_local global i32 1, comdat, align 4

$"?Id@?$Cap@UB@@@@2HA" = comdat any

@"?Id@?$Cap@UB@@@@2HA" = linkonce_odr dso_local global i32 2, comdat, align 4

