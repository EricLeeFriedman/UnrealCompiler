target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?next@@3HA" = dso_local global i32 0, align 4

define linkonce_odr dso_local void @"??__Efirst@@3HB@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"?enroll@@YAHXZ"()
  store i32 %t0, ptr @"?first@@3HB", align 4
  ret void
}

$"??__Efirst@@3HB@@YAXXZ" = comdat any

$"?first@@3HB" = comdat any

@"?first@@3HB" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

define linkonce_odr dso_local void @"??__Esecond@@3HB@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"?enroll@@YAHXZ"()
  %t1 = load i32, ptr @"?first@@3HB", align 4
  %t2 = add nsw i32 %t0, %t1
  store i32 %t2, ptr @"?second@@3HB", align 4
  ret void
}

$"??__Esecond@@3HB@@YAXXZ" = comdat any

$"?second@@3HB" = comdat any

@"?second@@3HB" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

define linkonce_odr dso_local void @"??__Ethird@@3US@@B@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"??0S@@QEAA@H@Z"(ptr @"?third@@3US@@B", i32 10)
  ret void
}

$"??__Ethird@@3US@@B@@YAXXZ" = comdat any

$"?third@@3US@@B" = comdat any

@"?third@@3US@@B" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

define linkonce_odr dso_local void @"??__Efourth@N@@3HB@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"?enroll@@YAHXZ"()
  store i32 %t0, ptr @"?fourth@N@@3HB", align 4
  ret void
}

$"??__Efourth@N@@3HB@@YAXXZ" = comdat any

$"?fourth@N@@3HB" = comdat any

@"?fourth@N@@3HB" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

@"?given@@3HA" = dso_local global i32 7, align 4

$"?at@@3QEBHEB" = comdat any

@"?at@@3QEBHEB" = linkonce_odr dso_local constant <{ ptr }> <{ ptr @"?given@@3HA" }>, comdat, align 8

$"?fixed@@3HB" = comdat any

@"?fixed@@3HB" = linkonce_odr dso_local constant i32 4, comdat, align 4

define dso_local i32 @"?enroll@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?next@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?next@@3HA", align 4
  %t2 = load i32, ptr @"?next@@3HA", align 4
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?first@@3HB", align 4
  %t1 = icmp ne i32 %t0, 1
  br i1 %t1, label %L2, label %L1
L1:
  %t2 = load i32, ptr @"?second@@3HB", align 4
  %t3 = icmp ne i32 %t2, 3
  br label %L2
L2:
  %t4 = phi i1 [ true, %L0 ], [ %t3, %L1 ]
  br i1 %t4, label %L4, label %L3
L3:
  %t5 = load i32, ptr @"?third@@3US@@B", align 4
  %t6 = icmp ne i32 %t5, 13
  br label %L4
L4:
  %t7 = phi i1 [ true, %L2 ], [ %t6, %L3 ]
  br i1 %t7, label %L6, label %L5
L5:
  %t8 = load i32, ptr @"?fourth@N@@3HB", align 4
  %t9 = icmp ne i32 %t8, 4
  br label %L6
L6:
  %t10 = phi i1 [ true, %L4 ], [ %t9, %L5 ]
  br i1 %t10, label %L8, label %L7
L7:
  %t11 = load i32, ptr @"?fifth@M@@2HB", align 4
  %t12 = icmp ne i32 %t11, 5
  br label %L8
L8:
  %t13 = phi i1 [ true, %L6 ], [ %t12, %L7 ]
  br i1 %t13, label %L10, label %L9
L9:
  %t14 = load i32, ptr @"?next@@3HA", align 4
  %t15 = icmp ne i32 %t14, 5
  br label %L10
L10:
  %t16 = phi i1 [ true, %L8 ], [ %t15, %L9 ]
  br i1 %t16, label %L11, label %L12
L11:
  ret i32 1
L12:
  %t17 = call ptr @"?where@@YAPEBHXZ"()
  %t18 = icmp ne ptr %t17, @"?first@@3HB"
  br i1 %t18, label %L14, label %L13
L13:
  %t19 = load ptr, ptr @"?at@@3QEBHEB", align 8
  %t20 = load i32, ptr %t19, align 4
  %t21 = icmp ne i32 %t20, 7
  br label %L14
L14:
  %t22 = phi i1 [ true, %L12 ], [ %t21, %L13 ]
  br i1 %t22, label %L16, label %L15
L15:
  %t23 = icmp ne i32 4, 4
  br label %L16
L16:
  %t24 = phi i1 [ true, %L14 ], [ %t23, %L15 ]
  br i1 %t24, label %L17, label %L18
L17:
  ret i32 2
L18:
  %t25 = load ptr, ptr @"?sixth@M@@2AEBUS@@EB", align 8
  %t26 = icmp ne ptr %t25, @"?third@@3US@@B"
  br i1 %t26, label %L20, label %L19
L19:
  %t27 = call i32 @"?all@M@@SAHXZ"()
  %t28 = icmp ne i32 %t27, 33
  br label %L20
L20:
  %t29 = phi i1 [ true, %L18 ], [ %t28, %L19 ]
  br i1 %t29, label %L22, label %L21
L21:
  %t30 = load ptr, ptr @"?seventh@M@@2AEBHEB", align 8
  %t31 = icmp ne ptr %t30, @"?given@@3HA"
  br label %L22
L22:
  %t32 = phi i1 [ true, %L20 ], [ %t31, %L21 ]
  br i1 %t32, label %L23, label %L24
L23:
  ret i32 3
L24:
  ret i32 0
}

define linkonce_odr dso_local ptr @"??0S@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v16, align 4
  %t3 = load i32, ptr @"?next@@3HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?next@@3HA", align 4
  %t5 = load i32, ptr @"?next@@3HA", align 4
  %t6 = add nsw i32 %t2, %t5
  store i32 %t6, ptr %t1, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0S@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"?where@@YAPEBHXZ"() comdat {
L0:
  ret ptr @"?first@@3HB"
}

$"?where@@YAPEBHXZ" = comdat any

define linkonce_odr dso_local i32 @"?all@M@@SAHXZ"() comdat {
L0:
  %t0 = load ptr, ptr @"?sixth@M@@2AEBUS@@EB", align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr @"?seventh@M@@2AEBHEB", align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = load ptr, ptr @"?eighth@M@@2$$QEBUS@@EB", align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

$"?all@M@@SAHXZ" = comdat any

@llvm.global_ctors = appending global [5 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__Efirst@@3HB@@YAXXZ", ptr @"?first@@3HB" }, { i32, ptr, ptr } { i32 65535, ptr @"??__Esecond@@3HB@@YAXXZ", ptr @"?second@@3HB" }, { i32, ptr, ptr } { i32 65535, ptr @"??__Ethird@@3US@@B@@YAXXZ", ptr @"?third@@3US@@B" }, { i32, ptr, ptr } { i32 65535, ptr @"??__Efourth@N@@3HB@@YAXXZ", ptr @"?fourth@N@@3HB" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?fifth@M@@2HB@@YAXXZ", ptr @"?fifth@M@@2HB" }]

@llvm.used = appending global [5 x ptr] [ptr @"?first@@3HB", ptr @"?second@@3HB", ptr @"?third@@3US@@B", ptr @"?fourth@N@@3HB", ptr @"?fifth@M@@2HB"], section "llvm.metadata"

define linkonce_odr dso_local void @"??__E?fifth@M@@2HB@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"?enroll@@YAHXZ"()
  store i32 %t0, ptr @"?fifth@M@@2HB", align 4
  ret void
}

$"??__E?fifth@M@@2HB@@YAXXZ" = comdat any

$"?fifth@M@@2HB" = comdat any

@"?fifth@M@@2HB" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"?sixth@M@@2AEBUS@@EB" = comdat any

@"?sixth@M@@2AEBUS@@EB" = linkonce_odr dso_local constant ptr @"?third@@3US@@B", comdat, align 8

$"?seventh@M@@2AEBHEB" = comdat any

@"?seventh@M@@2AEBHEB" = linkonce_odr dso_local constant ptr @"?given@@3HA", comdat, align 8

$"?eighth@M@@2$$QEBUS@@EB" = comdat any

@"?eighth@M@@2$$QEBUS@@EB" = linkonce_odr dso_local constant ptr @"?third@@3US@@B", comdat, align 8

