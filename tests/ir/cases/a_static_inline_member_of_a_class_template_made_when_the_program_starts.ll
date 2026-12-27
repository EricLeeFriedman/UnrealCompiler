target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %t0 = call i32 @"?Value@?$Policy@H@@SAHXZ"()
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"?Value@?$Policy@M@@SAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  %t4 = call ptr @"??0Name@@QEAA@PEBD@Z"(ptr %m0, ptr @.str.0)
  %t5 = load i32, ptr %m0, align 4
  %t6 = call zeroext i1 @"?Supports@?$Policy@H@@SA_NUName@@@Z"(i32 %t5)
  br i1 %t6, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t7 = phi i32 [ 7, %L1 ], [ 0, %L2 ]
  %t8 = add nsw i32 %t3, %t7
  %t9 = call ptr @"??0Name@@QEAA@PEBD@Z"(ptr %m1, ptr @.str.1)
  %t10 = load i32, ptr %m1, align 4
  %t11 = call zeroext i1 @"?Supports@?$Policy@M@@SA_NUName@@@Z"(i32 %t10)
  br i1 %t11, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t12 = phi i32 [ 100000, %L4 ], [ 0, %L5 ]
  %t13 = add nsw i32 %t8, %t12
  ret i32 %t13
}

define linkonce_odr dso_local i32 @"?Value@?$Policy@H@@SAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?TypeName_@?$Policy@H@@2UName@@B", align 4
  %t1 = load i32, ptr @"?Count@?$Policy@H@@2HA", align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

$"?Value@?$Policy@H@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Value@?$Policy@M@@SAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?TypeName_@?$Policy@M@@2UName@@B", align 4
  %t1 = load i32, ptr @"?Count@?$Policy@M@@2HA", align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

$"?Value@?$Policy@M@@SAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Name@@QEAA@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v14, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v14, align 8
  %t3 = sext i32 0 to i64
  %t4 = getelementptr inbounds i8, ptr %t2, i64 %t3
  %t5 = load i8, ptr %t4, align 1
  %t6 = load ptr, ptr %v14, align 8
  %t7 = sext i32 1 to i64
  %t8 = getelementptr inbounds i8, ptr %t6, i64 %t7
  %t9 = load i8, ptr %t8, align 1
  %t10 = sext i8 %t5 to i32
  %t11 = sext i8 %t9 to i32
  %t12 = add nsw i32 %t10, %t11
  store i32 %t12, ptr %t1, align 4
  %t13 = load ptr, ptr %this.addr, align 8
  ret ptr %t13
}

$"??0Name@@QEAA@PEBD@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?Supports@?$Policy@H@@SA_NUName@@@Z"(i32 %a0) comdat {
L0:
  %v31 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v31, align 4
  %t0 = call zeroext i1 @"??8Name@@QEBA_NAEBU0@@Z"(ptr %v31, ptr @"?TypeName_@?$Policy@H@@2UName@@B")
  ret i1 %t0
}

$"?Supports@?$Policy@H@@SA_NUName@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?Supports@?$Policy@M@@SA_NUName@@@Z"(i32 %a0) comdat {
L0:
  %v31 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v31, align 4
  %t0 = call zeroext i1 @"??8Name@@QEBA_NAEBU0@@Z"(ptr %v31, ptr @"?TypeName_@?$Policy@M@@2UName@@B")
  ret i1 %t0
}

$"?Supports@?$Policy@M@@SA_NUName@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?Get@?$TypeName@H@@SAPEBDXZ"() comdat {
L0:
  ret ptr @.str.2
}

$"?Get@?$TypeName@H@@SAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?Get@?$TypeName@M@@SAPEBDXZ"() comdat {
L0:
  ret ptr @.str.3
}

$"?Get@?$TypeName@M@@SAPEBDXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8Name@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v16, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t1, %t3
  ret i1 %t4
}

$"??8Name@@QEBA_NAEBU0@@Z" = comdat any

@llvm.global_ctors = appending global [4 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__E?TypeName_@?$Policy@H@@2UName@@B@@YAXXZ", ptr @"?TypeName_@?$Policy@H@@2UName@@B" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?Count@?$Policy@H@@2HA@@YAXXZ", ptr @"?Count@?$Policy@H@@2HA" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?TypeName_@?$Policy@M@@2UName@@B@@YAXXZ", ptr @"?TypeName_@?$Policy@M@@2UName@@B" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?Count@?$Policy@M@@2HA@@YAXXZ", ptr @"?Count@?$Policy@M@@2HA" }]

@llvm.used = appending global [4 x ptr] [ptr @"?TypeName_@?$Policy@H@@2UName@@B", ptr @"?Count@?$Policy@H@@2HA", ptr @"?TypeName_@?$Policy@M@@2UName@@B", ptr @"?Count@?$Policy@M@@2HA"], section "llvm.metadata"

@.str.0 = private unnamed_addr constant [3 x i8] c"in\00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"in\00", align 1

@.str.2 = private unnamed_addr constant [3 x i8] c"in\00", align 1

@.str.3 = private unnamed_addr constant [3 x i8] c"fl\00", align 1

define linkonce_odr dso_local void @"??__E?TypeName_@?$Policy@H@@2UName@@B@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"?Get@?$TypeName@H@@SAPEBDXZ"()
  %t1 = call ptr @"??0Name@@QEAA@PEBD@Z"(ptr @"?TypeName_@?$Policy@H@@2UName@@B", ptr %t0)
  ret void
}

$"??__E?TypeName_@?$Policy@H@@2UName@@B@@YAXXZ" = comdat any

$"?TypeName_@?$Policy@H@@2UName@@B" = comdat any

@"?TypeName_@?$Policy@H@@2UName@@B" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

define linkonce_odr dso_local void @"??__E?Count@?$Policy@H@@2HA@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"?Get@?$TypeName@H@@SAPEBDXZ"()
  %t1 = sext i32 0 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = sext i8 %t3 to i32
  store i32 %t4, ptr @"?Count@?$Policy@H@@2HA", align 4
  ret void
}

$"??__E?Count@?$Policy@H@@2HA@@YAXXZ" = comdat any

$"?Count@?$Policy@H@@2HA" = comdat any

@"?Count@?$Policy@H@@2HA" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

define linkonce_odr dso_local void @"??__E?TypeName_@?$Policy@M@@2UName@@B@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"?Get@?$TypeName@M@@SAPEBDXZ"()
  %t1 = call ptr @"??0Name@@QEAA@PEBD@Z"(ptr @"?TypeName_@?$Policy@M@@2UName@@B", ptr %t0)
  ret void
}

$"??__E?TypeName_@?$Policy@M@@2UName@@B@@YAXXZ" = comdat any

$"?TypeName_@?$Policy@M@@2UName@@B" = comdat any

@"?TypeName_@?$Policy@M@@2UName@@B" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

define linkonce_odr dso_local void @"??__E?Count@?$Policy@M@@2HA@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"?Get@?$TypeName@M@@SAPEBDXZ"()
  %t1 = sext i32 0 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = sext i8 %t3 to i32
  store i32 %t4, ptr @"?Count@?$Policy@M@@2HA", align 4
  ret void
}

$"??__E?Count@?$Policy@M@@2HA@@YAXXZ" = comdat any

$"?Count@?$Policy@M@@2HA" = comdat any

@"?Count@?$Policy@M@@2HA" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

