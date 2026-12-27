target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?read@@YAHAEBUName@@@Z"(ptr %a0) {
L0:
  %v33 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v36 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0TransformSelection@@QEAA@XZ"(ptr %v36)
  %t1 = call ptr @"??0Name@@QEAA@PEBD@Z"(ptr %m0, ptr @.str.3)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 @"?Mutable@Style@@2UName@@A", ptr align 4 %m0, i64 4, i1 false)
  %t2 = call i32 @"?read@@YAHAEBUName@@@Z"(ptr %v36)
  %t3 = mul nsw i32 %t2, 10000
  %t4 = call i32 @"?read@@YAHAEBUName@@@Z"(ptr @"?TypeName@Style@@2UName@@B")
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t3, %t5
  %t7 = call ptr @"??0Name@@QEAA@PEBD@Z"(ptr %m1, ptr @.str.4)
  %t8 = call zeroext i1 @"??8Name@@QEBA_NAEBU0@@Z"(ptr @"?TypeName@Style@@2UName@@B", ptr %m1)
  br i1 %t8, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t9 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t10 = add nsw i32 %t6, %t9
  %t11 = call i32 @"?read@@YAHAEBUName@@@Z"(ptr @"?Mutable@Style@@2UName@@A")
  %t12 = mul nsw i32 %t11, 100000000
  %t13 = add nsw i32 %t10, %t12
  %t14 = load i32, ptr @"?Count@Style@@2HA", align 4
  %t15 = add nsw i32 %t13, %t14
  %t16 = load float, ptr @"?Scale@Style@@2MB", align 4
  %t17 = fptosi float %t16 to i32
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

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

define linkonce_odr dso_local ptr @"??0TransformSelection@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0Selection@@QEAA@AEBUName@@@Z"(ptr %t0, ptr @"?GroupName@TransformSelection@@2UName@@B")
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0TransformSelection@@QEAA@XZ" = comdat any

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

define linkonce_odr dso_local ptr @"??0Selection@@QEAA@AEBUName@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v21, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t1, ptr align 4 %t2, i64 4, i1 false)
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Selection@@QEAA@AEBUName@@@Z" = comdat any

@llvm.global_ctors = appending global [3 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__E?GroupName@TransformSelection@@2UName@@B@@YAXXZ", ptr @"?GroupName@TransformSelection@@2UName@@B" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?TypeName@Style@@2UName@@B@@YAXXZ", ptr @"?TypeName@Style@@2UName@@B" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?Mutable@Style@@2UName@@A@@YAXXZ", ptr @"?Mutable@Style@@2UName@@A" }]

@llvm.used = appending global [3 x ptr] [ptr @"?GroupName@TransformSelection@@2UName@@B", ptr @"?TypeName@Style@@2UName@@B", ptr @"?Mutable@Style@@2UName@@A"], section "llvm.metadata"

@.str.0 = private unnamed_addr constant [3 x i8] c"Tr\00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"St\00", align 1

@.str.2 = private unnamed_addr constant [3 x i8] c"Mu\00", align 1

@.str.3 = private unnamed_addr constant [3 x i8] c"Zz\00", align 1

@.str.4 = private unnamed_addr constant [3 x i8] c"St\00", align 1

define linkonce_odr dso_local void @"??__E?GroupName@TransformSelection@@2UName@@B@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"??0Name@@QEAA@PEBD@Z"(ptr @"?GroupName@TransformSelection@@2UName@@B", ptr @.str.0)
  ret void
}

$"??__E?GroupName@TransformSelection@@2UName@@B@@YAXXZ" = comdat any

$"?GroupName@TransformSelection@@2UName@@B" = comdat any

@"?GroupName@TransformSelection@@2UName@@B" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

define linkonce_odr dso_local void @"??__E?TypeName@Style@@2UName@@B@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"??0Name@@QEAA@PEBD@Z"(ptr @"?TypeName@Style@@2UName@@B", ptr @.str.1)
  ret void
}

$"??__E?TypeName@Style@@2UName@@B@@YAXXZ" = comdat any

$"?TypeName@Style@@2UName@@B" = comdat any

@"?TypeName@Style@@2UName@@B" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

define linkonce_odr dso_local void @"??__E?Mutable@Style@@2UName@@A@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"??0Name@@QEAA@PEBD@Z"(ptr @"?Mutable@Style@@2UName@@A", ptr @.str.2)
  ret void
}

$"??__E?Mutable@Style@@2UName@@A@@YAXXZ" = comdat any

$"?Mutable@Style@@2UName@@A" = comdat any

@"?Mutable@Style@@2UName@@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"?Count@Style@@2HA" = comdat any

@"?Count@Style@@2HA" = linkonce_odr dso_local global [4 x i8] c"\03\00\00\00", comdat, align 4

$"?Scale@Style@@2MB" = comdat any

@"?Scale@Style@@2MB" = linkonce_odr dso_local constant [4 x i8] c"\00\00\C0@", comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

