target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  store i32 4, ptr @"?$RT1@g@@3U?$initializer_list@H@std@@B", align 4
  %t0 = getelementptr inbounds i8, ptr @"?$RT1@g@@3U?$initializer_list@H@std@@B", i64 4
  store i32 5, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr @"?$RT1@g@@3U?$initializer_list@H@std@@B", i64 8
  store i32 6, ptr %t1, align 4
  store ptr @"?$RT1@g@@3U?$initializer_list@H@std@@B", ptr @"?g@@3U?$initializer_list@H@std@@B", align 8
  %t2 = getelementptr inbounds i8, ptr @"?g@@3U?$initializer_list@H@std@@B", i64 8
  store i64 3, ptr %t2, align 8
  ret void
}

@"?g@@3U?$initializer_list@H@std@@B" = internal global [16 x i8] zeroinitializer, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 35, 100
  %t1 = mul nsw i32 3, 10
  %t2 = add nsw i32 %t0, %t1
  %t3 = sext i32 %t2 to i64
  %t4 = add i64 %t3, 1
  %t5 = call i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr @"?num@?$Foo@$04@@2U?$initializer_list@H@std@@B")
  %t6 = trunc i64 %t5 to i32
  %t7 = sext i32 %t6 to i64
  %t8 = add i64 %t4, %t7
  %t9 = trunc i64 %t8 to i32
  ret i32 %t9
}

define linkonce_odr dso_local i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@H@std@@QEBA_KXZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [2 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__E?num@?$Foo@$04@@2U?$initializer_list@H@std@@B@@YAXXZ", ptr @"?num@?$Foo@$04@@2U?$initializer_list@H@std@@B" }, { i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

$"?$RT1@g@@3U?$initializer_list@H@std@@B" = comdat any

@"?$RT1@g@@3U?$initializer_list@H@std@@B" = linkonce_odr dso_local global [12 x i8] zeroinitializer, comdat, align 4

$"?$RT1@num@?$Foo@$04@@2U?$initializer_list@H@std@@B" = comdat any

@"?$RT1@num@?$Foo@$04@@2U?$initializer_list@H@std@@B" = linkonce_odr dso_local global [8 x i8] zeroinitializer, comdat, align 4

define linkonce_odr dso_local void @"??__E?num@?$Foo@$04@@2U?$initializer_list@H@std@@B@@YAXXZ"() comdat {
L0:
  store i32 1, ptr @"?$RT1@num@?$Foo@$04@@2U?$initializer_list@H@std@@B", align 4
  %t0 = getelementptr inbounds i8, ptr @"?$RT1@num@?$Foo@$04@@2U?$initializer_list@H@std@@B", i64 4
  store i32 2, ptr %t0, align 4
  store ptr @"?$RT1@num@?$Foo@$04@@2U?$initializer_list@H@std@@B", ptr @"?num@?$Foo@$04@@2U?$initializer_list@H@std@@B", align 8
  %t1 = getelementptr inbounds i8, ptr @"?num@?$Foo@$04@@2U?$initializer_list@H@std@@B", i64 8
  store i64 2, ptr %t1, align 8
  ret void
}

$"??__E?num@?$Foo@$04@@2U?$initializer_list@H@std@@B@@YAXXZ" = comdat any

$"?num@?$Foo@$04@@2U?$initializer_list@H@std@@B" = comdat any

@"?num@?$Foo@$04@@2U?$initializer_list@H@std@@B" = linkonce_odr dso_local global [16 x i8] zeroinitializer, comdat, align 8

