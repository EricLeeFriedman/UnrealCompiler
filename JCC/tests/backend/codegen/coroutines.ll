; Coroutines written as clang writes them (llvm.coro.await.suspend.*), and what C++ our frontend is given does not
; reach: values made before the frame and used after a suspension, a phi entered from a suspend point, a variable
; aligned more than the frame is, an allocation that fails, and the frame's layout as other objects rely on it.
target triple = "x86_64-pc-windows-msvc"

@pool = internal global [4096 x i8] zeroinitializer, align 16
@fail = internal global i1 false
@freed = internal global i32 0
@seen = internal global i64 0

declare token @llvm.coro.id(i32, ptr, ptr, ptr)
declare i1 @llvm.coro.alloc(token)
declare i64 @llvm.coro.size.i64()
declare i64 @llvm.coro.align.i64()
declare ptr @llvm.coro.begin(token, ptr)
declare token @llvm.coro.save(ptr)
declare i8 @llvm.coro.suspend(token, i1)
declare ptr @llvm.coro.free(token, ptr)
declare i1 @llvm.coro.end(ptr, i1, token)
declare void @llvm.coro.resume(ptr)
declare void @llvm.coro.destroy(ptr)
declare i1 @llvm.coro.done(ptr)
declare ptr @llvm.coro.promise(ptr, i32, i1)
declare ptr @llvm.coro.noop()
declare void @llvm.coro.await.suspend.void(ptr, ptr, ptr)
declare i1 @llvm.coro.await.suspend.bool(ptr, ptr, ptr)
declare void @llvm.coro.await.suspend.handle(ptr, ptr, ptr)

define internal void @note(i64 %v) {
  %a = load i64, ptr @seen
  %b = mul i64 %a, 31
  %c = add i64 %b, %v
  store i64 %c, ptr @seen
  ret void
}

define internal void @wait_void(ptr %awaiter, ptr %frame) {
  %v = load i64, ptr %awaiter
  call void @note(i64 %v)
  ret void
}

; Suspends when what it is given is odd.
define internal i1 @wait_bool(ptr %awaiter, ptr %frame) {
  %v = load i64, ptr %awaiter
  %b = trunc i64 %v to i1
  ret i1 %b
}

define internal ptr @wait_handle(ptr %awaiter, ptr %frame) {
  %h = call ptr @llvm.coro.noop()
  ret ptr %h
}

define internal ptr @take(i64 %size) {
  %f = load i1, ptr @fail
  %small = icmp ult i64 %size, 4096
  %no = xor i1 %small, true
  %null = or i1 %f, %no
  %p = select i1 %null, ptr null, ptr @pool
  ret ptr %p
}

define internal i64 @count(i32 %n, double %d, i128 %wide, ptr byval({ i32, float }) align 8 %pair) presplitcoroutine {
entry:
  %result = alloca i64
  %promise = alloca i64, align 32
  %over = alloca [4 x i32], align 64
  %awaiter = alloca i64
  %n.addr = alloca i32
  store i32 %n, ptr %n.addr
  %early = mul i32 %n, 3
  %vec = insertelement <4 x float> <float 1.0, float 2.0, float 3.0, float 4.0>, float 9.0, i32 %n
  %agg = insertvalue { i32, double, ptr } { i32 5, double 1.0, ptr null }, double %d, 1
  %id = call token @llvm.coro.id(i32 16, ptr %promise, ptr null, ptr null)
  %need = call i1 @llvm.coro.alloc(token %id)
  br i1 %need, label %allocate, label %begin
allocate:
  %size = call i64 @llvm.coro.size.i64()
  %new = call ptr @take(i64 %size)
  %got = icmp ne ptr %new, null
  br i1 %got, label %begin, label %failed
failed:
  store i64 -1, ptr %result
  br label %return
begin:
  %memory = phi ptr [ null, %entry ], [ %new, %allocate ]
  %frame = call ptr @llvm.coro.begin(token %id, ptr %memory)
  store i64 0, ptr %promise
  %as.int = ptrtoint ptr %frame to i64
  store i64 %as.int, ptr %result
  %address = ptrtoint ptr %over to i64
  %low = and i64 %address, 63
  call void @note(i64 %low)
  store i32 %early, ptr %over
  store i64 100, ptr %awaiter
  %save0 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %awaiter, ptr %frame, ptr @wait_void)
  %s0 = call i8 @llvm.coro.suspend(token %save0, i1 false)
  switch i8 %s0, label %suspended [ i8 0, label %loop
                                    i8 1, label %cleanup ]
loop:
  ; (Entered from two suspend points and from the block that did not suspend.)
  %i = phi i64 [ 0, %begin ], [ %next, %step ], [ %next, %pause ]
  %kind = phi i64 [ 7, %begin ], [ 8, %step ], [ %i, %pause ]
  call void @note(i64 %kind)
  %now = load i32, ptr %n.addr
  %limit = zext i32 %now to i64
  %more = icmp ult i64 %i, %limit
  br i1 %more, label %step, label %last
step:
  %next = add i64 %i, 1
  store i64 %next, ptr %promise
  store i64 %i, ptr %awaiter
  %save1 = call token @llvm.coro.save(ptr null)
  %stay = call i1 @llvm.coro.await.suspend.bool(ptr %awaiter, ptr %frame, ptr @wait_bool)
  br i1 %stay, label %pause, label %loop
pause:
  %s1 = call i8 @llvm.coro.suspend(token %save1, i1 false)
  switch i8 %s1, label %suspended [ i8 0, label %loop
                                    i8 1, label %cleanup ]
last:
  ; Everything that was made before the frame.
  %x0 = extractelement <4 x float> %vec, i32 0
  %xn = extractelement <4 x float> %vec, i32 %n
  %x = fadd float %x0, %xn
  %y = extractvalue { i32, double, ptr } %agg, 1
  %z = fpext float %x to double
  %w = fadd double %y, %z
  %wi = fptoui double %w to i64
  call void @note(i64 %wi)
  %high = lshr i128 %wide, 64
  %hi = trunc i128 %high to i64
  call void @note(i64 %hi)
  %o = load i32, ptr %over
  %oe = add i32 %o, %early
  %ow = zext i32 %oe to i64
  call void @note(i64 %ow)
  %address2 = ptrtoint ptr %over to i64
  %low2 = and i64 %address2, 63
  call void @note(i64 %low2)
  %save2 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.handle(ptr %awaiter, ptr %frame, ptr @wait_handle)
  %s2 = call i8 @llvm.coro.suspend(token %save2, i1 true)
  switch i8 %s2, label %suspended [ i8 0, label %cleanup
                                    i8 1, label %cleanup ]
cleanup:
  %why = phi i64 [ 11, %begin ], [ 12, %pause ], [ 13, %last ], [ 13, %last ]
  call void @note(i64 %why)
  %gone = call ptr @llvm.coro.free(token %id, ptr %frame)
  %free = icmp ne ptr %gone, null
  br i1 %free, label %release, label %suspended
release:
  %f = load i32, ptr @freed
  %f1 = add i32 %f, 1
  store i32 %f1, ptr @freed
  br label %suspended
suspended:
  %end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  br label %return
return:
  %r = load i64, ptr %result
  ret i64 %r
}

define internal i32 @drive(i32 %times) {
entry:
  %pair = alloca { i32, float }, align 8
  %wide = shl i128 77, 64
  %h = call i64 @count(i32 3, double 4.0, i128 %wide, ptr byval({ i32, float }) align 8 %pair)
  %frame = inttoptr i64 %h to ptr
  %promise = call ptr @llvm.coro.promise(ptr %frame, i32 32, i1 false)
  %back = call ptr @llvm.coro.promise(ptr %promise, i32 32, i1 true)
  %there = getelementptr i8, ptr %frame, i64 32
  %same = icmp eq ptr %there, %promise
  %same2 = icmp eq ptr %back, %frame
  %both = and i1 %same, %same2
  %both.wide = zext i1 %both to i64
  call void @note(i64 %both.wide)
  br label %loop
loop:
  %i = phi i32 [ 0, %entry ], [ %i1, %go ]
  %done = call i1 @llvm.coro.done(ptr %frame)
  %resume = load ptr, ptr %frame
  %null = icmp eq ptr %resume, null
  %agree = icmp eq i1 %done, %null
  %aw = zext i1 %agree to i64
  call void @note(i64 %aw)
  %p = load i64, ptr %promise
  call void @note(i64 %p)
  %out = icmp eq i32 %i, %times
  %stop = or i1 %out, %done
  br i1 %stop, label %finish, label %go
go:
  %i1 = add i32 %i, 1
  call void @llvm.coro.resume(ptr %frame)
  br label %loop
finish:
  ; The address to destroy it is the frame's second word.
  %at = getelementptr i8, ptr %frame, i64 8
  %destroy = load ptr, ptr %at
  call void %destroy(ptr %frame)
  ret i32 %i
}

define i32 @main() {
  %a = call i32 @drive(i32 0)
  %b = call i32 @drive(i32 1)
  %c = call i32 @drive(i32 9)
  store i1 true, ptr @fail
  %pair = alloca { i32, float }, align 8
  %none = call i64 @count(i32 3, double 4.0, i128 0, ptr byval({ i32, float }) align 8 %pair)
  %failed = icmp eq i64 %none, -1
  %s = load i64, ptr @seen
  %right = icmp eq i64 %s, 5692084038518277942
  %n = load i32, ptr @freed
  %three = icmp eq i32 %n, 3
  %steps = icmp eq i32 %c, 2
  %noop = call ptr @llvm.coro.noop()
  call void @llvm.coro.resume(ptr %noop)
  call void @llvm.coro.destroy(ptr %noop)
  %x = and i1 %right, %three
  %y = and i1 %steps, %failed
  %z = and i1 %x, %y
  %status = select i1 %z, i32 0, i32 1
  ret i32 %status
}
