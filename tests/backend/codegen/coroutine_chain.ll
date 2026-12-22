; not interpreted: the interpreter calls where a compiled program jumps
;
; Two coroutines that resume each other a million times (symmetric transfer): each time the one that suspends
; is replaced by the other, or the stack runs out. The first does it with llvm.coro.await.suspend.handle, as clang
; writes it, the second with llvm.coro.resume before the suspend, as our frontend does.
target triple = "x86_64-pc-windows-msvc"

@other = internal global ptr null
@one = internal global ptr null
@turns = internal global i32 0
@memory = internal global [2 x [256 x i8]] zeroinitializer, align 16

declare token @llvm.coro.id(i32, ptr, ptr, ptr)
declare i32 @llvm.coro.size.i32()
declare ptr @llvm.coro.begin(token, ptr)
declare token @llvm.coro.save(ptr)
declare i8 @llvm.coro.suspend(token, i1)
declare ptr @llvm.coro.frame()
declare i1 @llvm.coro.end(ptr, i1, token)
declare void @llvm.coro.resume(ptr)
declare void @llvm.coro.await.suspend.handle(ptr, ptr, ptr)

define internal ptr @to_other(ptr %awaiter, ptr %frame) {
  %h = load ptr, ptr @other
  ret ptr %h
}

define internal ptr @first() presplitcoroutine {
entry:
  %i = alloca i32
  %id = call token @llvm.coro.id(i32 0, ptr null, ptr null, ptr null)
  %frame = call ptr @llvm.coro.begin(token %id, ptr @memory)
  store i32 0, ptr %i
  %s0 = call i8 @llvm.coro.suspend(token none, i1 false)
  switch i8 %s0, label %out [ i8 0, label %loop
                              i8 1, label %out ]
loop:
  %n = load i32, ptr %i
  %n1 = add i32 %n, 1
  store i32 %n1, ptr %i
  store i32 %n1, ptr @turns
  %over = icmp eq i32 %n1, 1000000
  br i1 %over, label %out, label %pass
pass:
  %save = call token @llvm.coro.save(ptr %frame)
  call void @llvm.coro.await.suspend.handle(ptr null, ptr %frame, ptr @to_other)
  %s1 = call i8 @llvm.coro.suspend(token %save, i1 false)
  switch i8 %s1, label %out [ i8 0, label %loop
                              i8 1, label %out ]
out:
  %end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  ret ptr %frame
}

define internal ptr @second() presplitcoroutine {
entry:
  %id = call token @llvm.coro.id(i32 0, ptr null, ptr null, ptr null)
  %size = call i32 @llvm.coro.size.i32()
  %fits = icmp ule i32 %size, 256
  %at = select i1 %fits, ptr getelementptr (i8, ptr @memory, i64 256), ptr null
  %frame = call ptr @llvm.coro.begin(token %id, ptr %at)
  %s0 = call i8 @llvm.coro.suspend(token none, i1 false)
  switch i8 %s0, label %out [ i8 0, label %loop
                              i8 1, label %out ]
loop:
  %save = call token @llvm.coro.save(ptr null)
  %h = load ptr, ptr @one
  call void @llvm.coro.resume(ptr %h)
  %s1 = call i8 @llvm.coro.suspend(token %save, i1 false)
  switch i8 %s1, label %after [ i8 0, label %loop
                                i8 1, label %out ]
after:
  br label %out
out:
  %end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  %self = call ptr @llvm.coro.frame()
  ret ptr %self
}

define i32 @main() {
  %a = call ptr @first()
  %b = call ptr @second()
  store ptr %a, ptr @one
  store ptr %b, ptr @other
  call void @llvm.coro.resume(ptr %a)
  %n = load i32, ptr @turns
  %right = icmp eq i32 %n, 1000000
  %status = select i1 %right, i32 0, i32 1
  ret i32 %status
}
