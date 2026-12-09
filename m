Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796797617;
	b=DVFg9JKWlhW19khGKqfGUuzTBg8xQm4qPUxz5J7v6W7LAQRiJr/rzqcXi8JeR6g1HY8U
	 FqLycuTlD3LCGPyhC0+uYNMO2bYOlkpF9/xPmZMEmt+QMkkfdZV2Qh8KVnCp4gL9siRxw
	 nnYpQBEq6lVHchJ+XsTh/kt5I9ZLthie27audnUdyIZD1qsieHudJRg9dGy91EYvSsco3
	 J4MJGbU4KpQKfn1GAkz0TqAsIXeliB8Apob4ExoYv6Y6AX+29tkUPRg7yIbR58HjAnPle
	 dKKzs7g25MqbUan6hVBq4iLy20Pc8JASDhooa/h8o4+0VhevGjS6VQcycP5WggO6cQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Pt7hm5PBYXgTtOYhr9uVWm5k3S2iZZkRUiAdeNecwGA=;
	b=3u2fzRl3EZ2SgLQ5BuJq32AqxJ+PiBeA9QsDnQSPGXRnXn/+tuQRX0J1po9JUyTZxohQ
	 4pAkC0qocGs0rZuYPC+pi2s9vvlubCZkqnlmSTGhZuu5WwLtuDrOdsADLMOz8pquHfAi3
	 mNTDfounxHhQFPPCTKJ74KJcSk8zEEm+8biZiZapASlYFTzrU77+q/5/wCwQjpEvJS+vm
	 cVVt2O4Gu28CE/CZmyD2hWcQIhZ4HV9bPkyW6Mel/L8cUO2mIS9mTKsAGjhMn5eY5jHw+
	 kg6kGv3UiCYif1fFUTytzIP61KicHArO6CgTQ9zmCjti5kib4/q+j0JMJFOAlQQw30A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B2DlsgqE;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5881606A320
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 06:26:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5881606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B2DlsgqE
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38190551625so896755eec.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 22:26:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796797616; x=1797402416; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pt7hm5PBYXgTtOYhr9uVWm5k3S2iZZkRUiAdeNecwGA=;
        b=B2DlsgqEVdS/NJ1Hoh19tSX1wG/NHRng9jYXxwvM5vBdvzYppfB9liTWuwjrU/suFE
         mmQomQSOOQYnLRSbJ8QgWSI/0S80/2HA5++yuKgzzOokbX3wEN7wWznhVVa9PvzbbcGQ
         3oMyHEo9ZwZBCxPpI3pMFEonMNGe8LoyeJ7wJlLNPoLDBu0R8gdA98FkLZlSlfAkVlxW
         L2MTSIXHe75ZRK3xQEskGDqxLM2/dMejwUCYEkZBmuRIJvZHPABgJSlglpHb5YFQmnDl
         XnNHahTtBDdRELKz//JlB5rpaW4Bt0tT9mIoCr21ABXdinoZT1cArOvdc1i/07SBw17I
         1zog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796797616; x=1797402416;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pt7hm5PBYXgTtOYhr9uVWm5k3S2iZZkRUiAdeNecwGA=;
        b=sPiJEhl7bxeKFuX0YRye1Xbf+swM4MQjp0KLmn2PHI7uycOCZcpBcTeEn/O1AtKCmT
         dtoa0CVZDwnO0PrHwVXiPlOCFekqq1kgaMn99qeL1Njo5FGsnYH0RdSwvXPBua0CjOhA
         cpmIWUr2G7dr5ouzZBli2mK21ZWuQse3nuLdc9fGB8iZKVmBIyzqKnbIqtNp/4WljigS
         vNDT4+hJCJq7Gi4ZgjxRvdSC2frv+6atSYUEyAivQRh2rBhMEWf0W09l4G34HR2za0LJ
         TvbffLr5Y9CsW+XC1iCzHNEODhLK/ujjaZ+pK50jxUUgBdTxKYa+xqoe3qWv4v84SDNt
         +b6Q==
X-Forwarded-Encrypted: i=1; AL+hErG02YBNLRPaFx6Ce1BZwmhkBL4HSycIotb1Szi5p9quGlR0dYsqI6hbseLlpLJSU+4KrABfnew=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsbCtblsT7bMvVg15WRzFvmIIGRpHCaetiULCu7yOnL398zR2U
	tHQDp6f56E3uiBzzoZiJbLUraC1REaXLtK9mgwOFI1uyasWl9vv+magg
X-Gm-Gg: AZFdTZdkNPvutA4twYDDcSI47RKxfkYRaga0NqeNcvLzKM+mn3hssQ69+SxRQWkNYLf
	hMPausvaVm4otYoYfgBj+Eq8dWn2TjA0YNvL1Z/uYaTeRCC9KDm84aq1FEqXUb4aex2rCOqhKOP
	V4oz45mef6YzSu3cmPpulWPX/gC21pI6LAIwKZbevBfHGEQUdnl8OtJIObeIqXTUyhMTbcvIYcL
	9jJs+qP5T8X+73vANVHQiNMiWCLMBeDkKmYc+IuKuLy0L8NqMrJXA8E4mQFc+egvYSX0IWorlA4
	/tCMB76lozz8JeIeLEn9azG/ncVQ61kZqwEe1wpbPX7lvt4gOwTl4nXhsdXlcbHWkhE8ljLVAgl
	tO9934EJ0DV3iOtdlTd2Y139G6mXP88aBpYxLw+ZE50mG4LX1pBfFztMakst9qNJcZBhUeTQWjh
	k204iIOodqyrsNbhvxWJJMuLOA3OVdNYUqDZEqiUMF/dkYroQIXa6lZrb1hbqwJUpbEKqQHmMGC
	UDerhWndtni/hS5/lMdoru7ckeGpMGkEBYk+xHNERGQsJt+0qKEitFgdoAtuVEF+t0Tb6KnDhQB
	0bDcDmytoQZxTe+w40BBpPQCFrH/J74OJQ==
X-Received: by 2002:a05:7300:e9d9:10b0:386:b54a:7f6e with SMTP id 5a478bee46e88-389bc5627dcmr1668275eec.6.1796797615777;
        Tue, 08 Dec 2026 22:26:55 -0800 (PST)
Received: from fedora ([2409:40f0:5044:ec3d:f795:6a94:7a2d:dde8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc17c7sm5766498eec.22.2026.12.08.22.26.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:26:55 -0800 (PST)
From: Prabhakar Reddy K <k.prabhakarr84@gmail.com>
X-Google-Original-From: Prabhakar Reddy K <K.Prabhakarr84@gmail.com>
To: "Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowang@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Prabhakar Reddy K <K.Prabhakarr84@gmail.com>,
	syzbot+f59eab881ec20d423ab0@syzkaller.appspotmail.com
Subject: [PATCH v3] vhost_task: don't wait for frozen worker in vhost_task_stop()
Date: Wed,  9 Dec 2026 11:56:21 +0530
Message-ID: <20261209062621.899997-1-K.Prabhakarr84@gmail.com>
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
reference-counting struct vhost_task with refcount_t:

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
Signed-off-by: Prabhakar Reddy K <K.Prabhakarr84@gmail.com>
---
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
index 3717885a5..622de71af 100644
--- a/kernel/vhost_task.c
+++ b/kernel/vhost_task.c
@@ -4,6 +4,7 @@
  */
 #include <linux/slab.h>
 #include <linux/completion.h>
+#include <linux/refcount.h>
 #include <linux/sched/task.h>
 #include <linux/sched/vhost_task.h>
 #include <linux/sched/signal.h>
@@ -11,6 +12,7 @@
 enum vhost_task_flags {
 	VHOST_TASK_FLAGS_STOP,
 	VHOST_TASK_FLAGS_KILLED,
+	VHOST_TASK_FLAGS_IN_SIGNAL,
 };
 
 struct vhost_task {
@@ -20,10 +22,19 @@ struct vhost_task {
 	struct completion exited;
 	unsigned long flags;
 	struct task_struct *task;
-	/* serialize SIGKILL and vhost_task_stop calls */
+	/* serialize SIGKILL, IN_SIGNAL, and vhost_task_stop calls */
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
@@ -33,8 +44,33 @@ static int vhost_task_fn(void *data)
 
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
+				 * If a vhost_task_stop and SIGKILL race, we
+				 * can ignore the SIGKILL. When the vhost layer
+				 * has called vhost_task_stop it's already
+				 * stopped new work and flushed.
+				 */
+				set_bit(VHOST_TASK_FLAGS_KILLED, &vtsk->flags);
+				vtsk->handle_sigkill(vtsk->data);
+			}
+			mutex_unlock(&vtsk->exit_mutex);
+			if (fatal || stopped)
 				break;
 		}
 
@@ -51,18 +87,8 @@ static int vhost_task_fn(void *data)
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
@@ -88,20 +114,25 @@ EXPORT_SYMBOL_GPL(vhost_task_wake);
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
 
@@ -136,6 +167,7 @@ struct vhost_task *vhost_task_create(bool (*fn)(void *),
 		return ERR_PTR(-ENOMEM);
 	init_completion(&vtsk->exited);
 	mutex_init(&vtsk->exit_mutex);
+	refcount_set(&vtsk->refcnt, 2);
 	vtsk->data = arg;
 	vtsk->fn = fn;
 	vtsk->handle_sigkill = handle_sigkill;
-- 
2.56.1

