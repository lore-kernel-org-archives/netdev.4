Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981867;
	b=j8np1hxr0jl+L/X6kwaNsn/o4+Rp+YQhudHHgzUvF5lp/wud/eLlYmKu7VErv1IOIj9h
	 k1cBwSXCWwc195HXk8g98UiJBhByEdY1wa4mOLqqw0a/0UZs2Bj3RmX4JgC9/aCzIdnZE
	 6sdSiYMQE6KnuDJsxhwxCIec/Q/D5x6phzoSaMJVCFwTM//qSzpCHDtw+nUDAGuP+xbnp
	 QN/dwVtcf63GHRtLpJ1R8qeqCUrzOSW8cB2WIVcvIj9k3ucdo7VqlLB+yx6vu8XzKckxn
	 ygGTHqz5pAyFTKgI6IypAYnEeT/PydSgG653clMnOCf3MOg7F0G7x+0ZWJy932iG+LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FqMeCvSdmIZbEJ6G0S5/K2lh0KU7j6yGaTSY2dxHMXU=;
	b=uZ22V/Y27+vMueBBKbg1M3DHqKr3hArofKcPgkVcRptaogoiHhtGv8Bwv29CnXldhffS
	 S2GZ7qGgJDby600qT618cQP2LPnCBv883zfcbj/6ZfwjdlAqtzmQBA7M7N3xi3YCux855
	 hxCI4Lz2VQ0Z4RgvNbdGAylFFWO1K4/gF0SmoQ4jeHoyEit7dp3YfYW3zgkQHeEGGFuhr
	 JLp+ZMJDDURnKs8flHjd/rbp2dQ0XXgS6soCQjTvodluFFfz69ANJ+/DrWop34zS68V72
	 zBp0E1kH0G9RkWkaca9Pkc91RSOXvQ8ylzVN0UMOLgddvDkWdclnpJCqaWj82ymuHgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fbP5IFH2;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81FC3606A325
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 09:37:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81FC3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fbP5IFH2
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5ffcf1681so981023c88.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 01:37:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796981867; x=1797586667; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FqMeCvSdmIZbEJ6G0S5/K2lh0KU7j6yGaTSY2dxHMXU=;
        b=fbP5IFH2z4T7YV0S/bBiJPXD4XUk1Z31dym8kgursEpQQHxdxwi3zsmsEArSwrJQJv
         GuafDnycWuMzTFBlzi16grnDl0zBspmxc+7Tiv92bzO/gQwWnxk72PU31JPIrh+5g8uB
         MDYy5l7PpMwH2cDvg/JL1IlqDk/j62XVFHuJciVMFFR6CMuRN5Qtfav8Tc2UC6Jx6P81
         Yui1ka6bG5uK9kffd+AcolJRKNC67uqffeW83opeT3QPmTfhTTxX0U40Cz3Y1cX/LCWT
         MDxOgDSeuGkwA/t7OrH/9313ZayzvuLeKj9nEg+fIrSTMKtk0jnAt2EJlpdpPXkX7iGG
         aqnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796981867; x=1797586667;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FqMeCvSdmIZbEJ6G0S5/K2lh0KU7j6yGaTSY2dxHMXU=;
        b=DC7MaOjlvEQP+ChRgAmq8thFKnVDWl73ViLzmEH63+xJAngcRR3pU1i8KqtXoVU2k/
         YdAkvEJGaXXLI8M0eFVxB60BXEDtYDXbTamkdylDvhrJSnYKhon8PCATSJqiRj/TufSa
         Io/bWtnDeEJMZUcX+KOvndiN1/pDcb1LiTcj/pLWCa5W2ejtiP4/KxaLLvOxE7VwfKYN
         dB+g0euYTzl0CtewkDj3WvT96x5q/hEVmLgYI50YFSjxMkVXcZ0JK6sJEprukq79N9Am
         mRmK/RSkLQv0YbyB0duCRPfwfaV6tdVPbf8lMj58nSJwqoLfiwh1LM8/+W8DPgbGmEj4
         vi8w==
X-Forwarded-Encrypted: i=1; AL+hErGpie7uKc+Dem7Dq3etlI243dPqVY2nVwHH7M8hPbOcZR1RJ7mzuDRW+Z9qOdQbBTAzR0rPjx8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Atqy+h3Dj/O2P+pVmUHMzc1wHgmMS/pKynpShT+8YsnPnP89t
	WSrMdg6PPHma46axuEOCXDN63cIHvXAw41Kq3hQc4QGKrc/EjPdPyTqbRyVG9w==
X-Gm-Gg: AZFdTZf3ObiFj7KbC1XXTZCpnxadlPZqrYfjPNGUlSg7dgdYdZncLbDEmBRdiL6uu7t
	V5+ALOa2IXgjgUzF2duM7IVNNnFvQN01YUhBX2kzg0jIMBS5Z38o09138wjQp6HJFuKUUrw427K
	AyTC7l6cydBgM6Z6zOi44v5uaqJ1+nalwVGpV7f6ZNLwaAZiZG16V6FsbjbZZ+JcRR+ZP5d3g3r
	ks0CmjGlQRFY5zK6OXlXZC8XUlZu90iiCeZN+55qRnRWrw66AB0pkbwQAs0oM+BOe6gPaZApR2h
	d1QwBRRBNs7fL+2KdDLSZO/kOdObJsgDTZRitngswDKdZxL8DNiS3TF9u5iW0ggzsQzRTLz5pyU
	Ao0y5mp6Q60QFEO5iHFmaPeQe+M79DdOCSlRtT5HWuV/IstNo4oTIQnWav/0s8irmhpatYzK8RC
	V5gC5mP6t1Fy22lU6rXpRcK9VUo+Ee0cgKBAC+7A3PAWJNUZYCBRYXHnD1gfgojUbWgi6M14DIt
	aqPps8B/O4efIlnr0qE/R1pHuoCQoW0+sEFtofSeaawKMsdZJXOr9ifxxQfmciJVOTICftlo2r2
	BXAZMWpbykV4As7CzteppeFPXdj7V7w=
X-Received: by 2002:a05:7022:29c:20b0:184:992:c9ec with SMTP id a92af1059eb24-1b614dfad84mr1837001c88.38.1796981866525;
        Fri, 11 Dec 2026 01:37:46 -0800 (PST)
Received: from fedora ([2409:40f0:505e:57cb:4726:e53a:8463:cf7a])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618941205sm4266319c88.1.2026.12.11.01.37.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:37:46 -0800 (PST)
From: Prabhakar Reddy K <k.prabhakarr84@gmail.com>
X-Google-Original-From: Prabhakar Reddy K <K.Prabhakarr84@gmail.com>
To: "Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowang@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: Bradley Morgan <bradley.morgan@linux.dev>,
	Jiaming Fan <fan.jiaming@hotmail.com>,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Prabhakar Reddy K <K.Prabhakarr84@gmail.com>,
	syzbot+f59eab881ec20d423ab0@syzkaller.appspotmail.com
Subject: [PATCH v4] vhost_task: don't wait for frozen worker in vhost_task_stop()
Date: Fri, 11 Dec 2026 15:06:39 +0530
Message-ID: <20261211093639.74817-1-K.Prabhakarr84@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

vhost_task_stop() currently waits for the worker thread to exit by calling
wait_for_completion(&vtsk->exited). However, vhost_task workers run as
PF_USER_WORKER threads and call get_signal() when a signal or freeze
request is pending.

This causes an indefinite hang in the following scenario:
1. A process holding a vhost_task worker (for example, KVM's
   kvm-nx-lpage-recovery thread) is frozen via cgroup v1 (__refrigerator),
   cgroup v2 (do_freezer_trap), or stopped via SIGSTOP (do_signal_stop).
2. Another unfrozen process closes the last reference to the VM/device and
   calls vhost_task_stop().
3. vhost_task_stop() sets VHOST_TASK_FLAGS_STOP and wakes the worker, but
   get_signal() immediately loops back into the freeze/stop trap without
   returning to vhost_task_fn().
4. complete(&vtsk->exited) is never reached, so vhost_task_stop() blocks
   forever in D state.

Fix this strictly in the signal_pending() slow path by adding
VHOST_TASK_FLAGS_IN_SIGNAL (serialized under the existing exit_mutex) and
reference-counting struct vhost_task with refcount_t (similar to commit
360395e8dbf9 ("io_uring/sqpoll: don't wait for the thread to exit")):

- Initialize vtsk->refcnt to 2 in vhost_task_create() (one reference for
  vhost_task_stop() and one for vhost_task_fn()), releasing vtsk->task
  and freeing vtsk via vhost_task_put() only when the last reference is
  dropped.
- Before entering get_signal(), vhost_task_fn() acquires exit_mutex. If
  VHOST_TASK_FLAGS_STOP is already set, it breaks out without entering
  get_signal(); otherwise it sets VHOST_TASK_FLAGS_IN_SIGNAL and unlocks.
- When get_signal() returns (after thaw, SIGCONT, or SIGKILL),
  vhost_task_fn() re-acquires exit_mutex, clears
  VHOST_TASK_FLAGS_IN_SIGNAL, and checks VHOST_TASK_FLAGS_STOP. If a
  fatal signal was received and STOP is not set, it marks
  VHOST_TASK_FLAGS_KILLED and invokes handle_sigkill(). If either fatal
  or STOP is set, it breaks out, calls complete(&vtsk->exited), drops its
  reference via vhost_task_put(), and calls do_exit(0) without touching
  vtsk->data again.
- In vhost_task_stop(), while holding exit_mutex, check
  VHOST_TASK_FLAGS_IN_SIGNAL. If set, set VHOST_TASK_FLAGS_STOP, skip
  wake-up and wait_for_completion(&vtsk->exited), and drop its reference
  via vhost_task_put() after unlocking exit_mutex.

Keeping a reference on both sides across mutex_unlock(&vtsk->exit_mutex)
and complete()/wait_for_completion() prevents a use-after-free if the
worker wakes from get_signal(), contends on exit_mutex, and exits while
vhost_task_stop() is still finishing __mutex_unlock_slowpath(). The
!signal_pending() hot path remains completely untouched.

Reported-by: syzbot+f59eab881ec20d423ab0@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=f59eab881ec20d423ab0
Fixes: f9010dbdce91 ("fork, vhost: Use CLONE_THREAD to fix freezer/ps regression")
Suggested-by: Jiaming Fan <fan.jiaming@hotmail.com>
Signed-off-by: Prabhakar Reddy K <K.Prabhakarr84@gmail.com>
---
Changes in v4:
- Rebase onto latest master (resolving context conflict with
  resume_user_mode_work()).
- Clarify exit_mutex comment to describe IN_SIGNAL as a state rather
  than a call (Bradley Morgan).
- Update comment in if (fatal && !stopped) to explain that !stopped
  prevents touching freed vtsk->data after an early vhost_task_stop()
  return (Bradley Morgan).
- Add Suggested-by tag for Jiaming Fan and reference commit 360395e8dbf9.

Changes in v3:
- Add refcount_t refcnt (initialized to 2) and vhost_task_put() so struct
  vhost_task stays alive until both vhost_task_stop() and vhost_task_fn()
  finish mutex_unlock(&vtsk->exit_mutex), fixing a use-after-free in
  __mutex_unlock_slowpath() when the resuming worker contends on exit_mutex.
- Verified with KASAN + Lockdep across cgroup v1/v2 freezer, SIGSTOP/SIGCONT,
  SIGSTOP/SIGKILL, ptrace, multi-CPU unlock contention races, and the syzbot
  reproducer.

Changes in v2:
- Avoid locking exit_mutex on the !signal_pending() hot path by tracking
  VHOST_TASK_FLAGS_IN_SIGNAL strictly around get_signal().
 kernel/vhost_task.c | 68 +++++++++++++++++++++++++++++++++------------
 1 file changed, 50 insertions(+), 18 deletions(-)

diff --git a/kernel/vhost_task.c b/kernel/vhost_task.c
index f63ac0052..83748a429 100644
--- a/kernel/vhost_task.c
+++ b/kernel/vhost_task.c
@@ -4,6 +4,7 @@
  */
 #include <linux/slab.h>
 #include <linux/completion.h>
+#include <linux/refcount.h>
 #include <linux/sched/task.h>
 #include <linux/sched/vhost_task.h>
 #include <linux/resume_user_mode.h>
@@ -12,6 +13,7 @@
 enum vhost_task_flags {
 	VHOST_TASK_FLAGS_STOP,
 	VHOST_TASK_FLAGS_KILLED,
+	VHOST_TASK_FLAGS_IN_SIGNAL,
 };
 
 struct vhost_task {
@@ -21,10 +23,19 @@ struct vhost_task {
 	struct completion exited;
 	unsigned long flags;
 	struct task_struct *task;
-	/* serialize SIGKILL and vhost_task_stop calls */
+	/* serialize SIGKILL and vhost_task_stop, and guard IN_SIGNAL */
 	struct mutex exit_mutex;
+	refcount_t refcnt;
 };
 
+static void vhost_task_put(struct vhost_task *vtsk)
+{
+	if (refcount_dec_and_test(&vtsk->refcnt)) {
+		put_task_struct(vtsk->task);
+		kfree(vtsk);
+	}
+}
+
 static int vhost_task_fn(void *data)
 {
 	struct vhost_task *vtsk = data;
@@ -42,8 +53,33 @@ static int vhost_task_fn(void *data)
 
 		if (signal_pending(current)) {
 			struct ksignal ksig;
+			bool stopped, fatal;
+
+			mutex_lock(&vtsk->exit_mutex);
+			stopped = test_bit(VHOST_TASK_FLAGS_STOP, &vtsk->flags);
+			if (!stopped)
+				set_bit(VHOST_TASK_FLAGS_IN_SIGNAL, &vtsk->flags);
+			mutex_unlock(&vtsk->exit_mutex);
+			if (stopped)
+				break;
 
-			if (get_signal(&ksig))
+			fatal = get_signal(&ksig);
+
+			mutex_lock(&vtsk->exit_mutex);
+			clear_bit(VHOST_TASK_FLAGS_IN_SIGNAL, &vtsk->flags);
+			stopped = test_bit(VHOST_TASK_FLAGS_STOP, &vtsk->flags);
+			if (fatal && !stopped) {
+				/*
+				 * STOP wins over SIGKILL here, and it has to.
+				 * vhost_task_stop() may already have returned
+				 * and the caller may have freed vtsk->data, so
+				 * it must not be touched after this point.
+				 */
+				set_bit(VHOST_TASK_FLAGS_KILLED, &vtsk->flags);
+				vtsk->handle_sigkill(vtsk->data);
+			}
+			mutex_unlock(&vtsk->exit_mutex);
+			if (fatal || stopped)
 				break;
 		}
 
@@ -60,18 +96,8 @@ static int vhost_task_fn(void *data)
 			schedule();
 	}
 
-	mutex_lock(&vtsk->exit_mutex);
-	/*
-	 * If a vhost_task_stop and SIGKILL race, we can ignore the SIGKILL.
-	 * When the vhost layer has called vhost_task_stop it's already stopped
-	 * new work and flushed.
-	 */
-	if (!test_bit(VHOST_TASK_FLAGS_STOP, &vtsk->flags)) {
-		set_bit(VHOST_TASK_FLAGS_KILLED, &vtsk->flags);
-		vtsk->handle_sigkill(vtsk->data);
-	}
-	mutex_unlock(&vtsk->exit_mutex);
 	complete(&vtsk->exited);
+	vhost_task_put(vtsk);
 
 	do_exit(0);
 }
@@ -97,20 +123,25 @@ EXPORT_SYMBOL_GPL(vhost_task_wake);
  */
 void vhost_task_stop(struct vhost_task *vtsk)
 {
+	bool in_signal;
+
 	mutex_lock(&vtsk->exit_mutex);
+	in_signal = test_bit(VHOST_TASK_FLAGS_IN_SIGNAL, &vtsk->flags);
 	if (!test_bit(VHOST_TASK_FLAGS_KILLED, &vtsk->flags)) {
 		set_bit(VHOST_TASK_FLAGS_STOP, &vtsk->flags);
-		vhost_task_wake(vtsk);
+		if (!in_signal)
+			vhost_task_wake(vtsk);
 	}
 	mutex_unlock(&vtsk->exit_mutex);
 
 	/*
 	 * Make sure vhost_task_fn is no longer accessing the vhost_task before
-	 * freeing it below.
+	 * returning, unless it is blocked in get_signal() (e.g. frozen or
+	 * stopped), in which case it will drop its ref and exit upon resuming.
 	 */
-	wait_for_completion(&vtsk->exited);
-	put_task_struct(vtsk->task);
-	kfree(vtsk);
+	if (!in_signal)
+		wait_for_completion(&vtsk->exited);
+	vhost_task_put(vtsk);
 }
 EXPORT_SYMBOL_GPL(vhost_task_stop);
 
@@ -145,6 +176,7 @@ struct vhost_task *vhost_task_create(bool (*fn)(void *),
 		return ERR_PTR(-ENOMEM);
 	init_completion(&vtsk->exited);
 	mutex_init(&vtsk->exit_mutex);
+	refcount_set(&vtsk->refcnt, 2);
 	vtsk->data = arg;
 	vtsk->fn = fn;
 	vtsk->handle_sigkill = handle_sigkill;

base-commit: b3b75d4f18c4fe2f2be3cb718095483d46330808
-- 
2.56.1

