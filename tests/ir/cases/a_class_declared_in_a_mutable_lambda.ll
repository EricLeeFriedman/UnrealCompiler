target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v43 = alloca [1 x i8], align 1
  call void @"?AddRender@B@@QEAAXH@Z"(ptr %v43, i32 3)
  %t0 = load i32, ptr @"?g@@3HA", align 4
  ret i32 %t0
}

define internal void @"lambda.1"(ptr %closure) {
L0:
  %v37 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr @"?g@@3HA", align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr @"?g@@3HA", align 4
  ret void
}

define internal void @"lambda.0"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v37 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  call void @"??$Enqueue@UFTag_12@?1???R<lambda_1>@?0??AddRender@B@@QEAAXH@Z@QEAA?A?<auto>@@XZ@V<lambda_1>@?0???R<lambda_1>@?0??AddRender@B@@QEAAXH@Z@QEAA?A?<auto>@@XZ@@Dispatcher@@SAX$$QEAV<lambda_1>@?0???R<lambda_1>@?0??AddRender@B@@QEAAXH@Z@QEAA?A?<auto>@@XZ@@Z"(ptr %m0)
  ret void
}

define linkonce_odr dso_local void @"?AddRender@B@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v37 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v37, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v37, align 4
  store i32 %t1, ptr %m0, align 4
  call void @"??$AddCommandL@V<lambda_1>@?0??AddRender@B@@QEAAXH@Z@@B@@QEAAX$$QEAV<lambda_1>@?0??AddRender@0@QEAAXH@Z@@Z"(ptr %t0, ptr %m0)
  ret void
}

$"?AddRender@B@@QEAAXH@Z" = comdat any

define linkonce_odr dso_local void @"??$Enqueue@UFTag_12@?1???R<lambda_1>@?0??AddRender@B@@QEAAXH@Z@QEAA?A?<auto>@@XZ@V<lambda_1>@?0???R<lambda_1>@?0??AddRender@B@@QEAAXH@Z@QEAA?A?<auto>@@XZ@@Dispatcher@@SAX$$QEAV<lambda_1>@?0???R<lambda_1>@?0??AddRender@B@@QEAAXH@Z@QEAA?A?<auto>@@XZ@@Z"(ptr %a0) comdat {
L0:
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = call ptr @"?Name@FTag_12@?1???R<lambda_1>@?0??AddRender@B@@QEAAXH@Z@QEAA?A?<auto>@@XZ@SAPEBDXZ"()
  %t1 = load ptr, ptr %v25, align 8
  call void @"lambda.1"(ptr %t1)
  ret void
}

$"??$Enqueue@UFTag_12@?1???R<lambda_1>@?0??AddRender@B@@QEAAXH@Z@QEAA?A?<auto>@@XZ@V<lambda_1>@?0???R<lambda_1>@?0??AddRender@B@@QEAAXH@Z@QEAA?A?<auto>@@XZ@@Dispatcher@@SAX$$QEAV<lambda_1>@?0???R<lambda_1>@?0??AddRender@B@@QEAAXH@Z@QEAA?A?<auto>@@XZ@@Z" = comdat any

define linkonce_odr dso_local void @"??$AddCommandL@V<lambda_1>@?0??AddRender@B@@QEAAXH@Z@@B@@QEAAX$$QEAV<lambda_1>@?0??AddRender@0@QEAAXH@Z@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %v34, align 8
  call void @"lambda.0"(ptr %t0)
  ret void
}

$"??$AddCommandL@V<lambda_1>@?0??AddRender@B@@QEAAXH@Z@@B@@QEAAX$$QEAV<lambda_1>@?0??AddRender@0@QEAAXH@Z@@Z" = comdat any

define linkonce_odr dso_local ptr @"?Name@FTag_12@?1???R<lambda_1>@?0??AddRender@B@@QEAAXH@Z@QEAA?A?<auto>@@XZ@SAPEBDXZ"() comdat {
L0:
  ret ptr @.str.0
}

$"?Name@FTag_12@?1???R<lambda_1>@?0??AddRender@B@@QEAAXH@Z@QEAA?A?<auto>@@XZ@SAPEBDXZ" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"t\00", align 1

