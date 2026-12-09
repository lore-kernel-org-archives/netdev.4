Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796812337;
	b=tvgFHRxkpMfQvSm9vfJYNv+884QQoM/mvNMkTNMHx2hT3m4y6aRPutKeN00keKXhMuG5
	 GyLamydsTkP9vcslzBO10QBerx+NfAowuT6O6358HwNIcdEsnKTXKKRwjoHQVMAhqHw4T
	 7V2ziUI7+/XyDl+lT9qgJUytr0kXFlHwSvqlvYowlF7ZS5kkKVdp9yiahY7F6qQtI0/P0
	 C+dT/l0yDKyWaga0dqJAekAWm43QwWIzlKVQu6UZh3S+08QFI2VmvXOHuf8oSkwWGhVt8
	 IGgi4k8CtTj+/rks7/FM6PXoLSqO3bqtCfMNWnDyZZ9Fl3sURnzCXwrjSHTWtbaa/bA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gkN155gwbo9USeKlRR+EwHw0/JjEalP/gH5/OAEuyUY=;
	b=mz8MslbJdaiqpcU+zoSdnWwE/72eqrE9UhD1hGMpUDJ8PTdWnaPQLbZpoJ7lgLY/44sS
	 VjvCjvgG140rF/0ZhUPf4CfxJG9qTi0Yxn2nKPqQyxZrivbOkWj2TjWB5WjnTft1Ym1oV
	 i3kCqtpLcBzupaSl3nETGfTu/b0m0o/31suIyV0sq5h2Lx9g/NO9Wq3gUiAHMRdrttRRg
	 WHIJPCmu0iJXz3vdKUImiivUZWBNUpnZ1aN4oQdA2j1xiTqXI8DFF0bIboEC4v0mmm/a0
	 hg+6bezHANHkdWq6cGRo6JrncAOpGSwmjrkNp00BSIwoh7oLVUUotbK3IT2TMoYYlKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p3qbxKKM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AE4C606A339
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 10:32:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AE4C606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p3qbxKKM
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-67be1e468a8so592311d50.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 02:32:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796812335; cv=none;
        d=google.com; s=arc-20260327;
        b=I3Rh0Dm5IxquqAsVFs/Txnq2yNdrmTXyW0QFhHyKdi6PFtyKYI3bcNGLqEPHegqAMY
         fl9p32S/P4SY/H3kkHmWTMrFpuzRh/c1jnS/FEyzMTiyPByiw3eGpc9xHbg7cOJLFO7n
         VBVxuC5vXKFkMEog6yDWAjpom8groqoVKge1oEapzN4LmyHn7hs48VE+S4XjTx1NB91b
         xIdK0S7NIsNMl11FbcdcgH83QLsE+K8AP6UhGc16T15iVDNov++pAaEDRRrPLQEU6hem
         fwgUvbkC5YvyrSrRzBzUL+f4DphQD73farpOa3a2Ef9eMh1w9LXOoy6B+UPMEt/g/L1U
         KBhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gkN155gwbo9USeKlRR+EwHw0/JjEalP/gH5/OAEuyUY=;
        fh=8TyVp4bLmCJwy3N2TUKAPn72fA052WJG9dcPx/JOn/E=;
        b=s0AX2n1ZwaksXswxNzisq7wCwmL0l/wV3E1jtGkEMc1FEtoLKdkrBIMN85jHw2qnfx
         ZNPxuEioN9/NkLjwuj9qTPnH0+Cpz0E9sLLorKMbYio9N+xWAZwlreBHq4vJHEFyuZGZ
         V0ZPjG51CpWRu+kbhNohKCcBEOh7rTJw/lxDlYmDI+RUFMWWEBQvRGtymUqCxnVdGSME
         UPbIbFItSTstSbKpRL4BLwfvUe0X4k8DKeBQxvdwv6y5MYfpWkaMfP8OQVgMJFdspeb0
         QzJMFsK4mUT1OMLNEIuQYRveJU6Cb81EFBLsFuyi7N0xuUEe6qK2WkRylIWe3qjfaSW+
         nR9A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796812335; x=1797417135; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gkN155gwbo9USeKlRR+EwHw0/JjEalP/gH5/OAEuyUY=;
        b=p3qbxKKMDx9/BP2iG1cHZohUM4Yp9oNwHNH8VaOX97FBH9GPZLw0W8Z1OBWmWyAMfh
         rd/bkUn+88H1q9E+YyVfthdAA+Xv4gA7oRcBsI8xUnBfxYU5A3ILfeRA7AUc8noO4Rfe
         m9cWpRdzFtcG7PMtFZS7EqtNU1CR+hsK0/MPgE7LK0tGe3XD+DuAJYGBFQzK2qL59vmJ
         qUEAIJliHD8Z4Ak0CMvCYa+W4yRZ7tE3+4RTHpV2QPGQGRe4Wmo6Jzdpxcr23dHUsXKd
         EoMD9Qmd+5+YCcUdxU85EeU7/ArrxGXiAwG8eqBVk5gaoqJSSihEeRmSNZNFthlRBOwR
         Ct1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796812335; x=1797417135;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gkN155gwbo9USeKlRR+EwHw0/JjEalP/gH5/OAEuyUY=;
        b=Ll8eHDPS4xnWBldIXBHWB/JcKU0+W9T9Js91qD0ZCAZToJxOWuzDZjnlMMxhommGf5
         TJsu5lcmkpXS+v5nOGBTAhvu9IT0HGkNvvQB/1C3yWEewwSpz9pulhApEgMX+hLpFbKO
         d7UYGSIsf9JFe7ZhoGXA2qrFX+Hovf3RfcufSKu7g+EvxrShg2MlLZ6B6t5yyrcN7USo
         ujK5UpIk4Cx/RIuh0nIl1JzKSQStmW52YbDe0ohIofQctwNBEz0fomtYGMa42Tjs5qQz
         wSlvALg0R1ASryCoaZkt1ePyrGqTzgFSO+GpV2Q8UC1oNltSw463GQMxYmaefKwGShhE
         n1Ew==
X-Forwarded-Encrypted: i=1; AL+hErF7iIT/pl4KhQn2Q3SdSp6TS/GYuCVchujtm8ZRSopNdiko40z3Ng7Hg4lVZtXme0W4vN9X3mI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+45pRiWM4C9HDAPx0nDWG9keZH4SmQNepD5rJKxYYQ01LuuuLj
	Ds0LCW3lHQvWBlQ/T9ZMwjfhesi6DXtvi4f6UjOd78C/9D0O3mVQhjP4q1Xe1tec6KVWW1eDPNf
	p6lciPFX1fBCnZ7Jr4AjATa4csX6gR5k=
X-Gm-Gg: AZFdTZeZjEJ0R2tVcFRGytcvJGE5td82PyHzc35OFnsiOLTRLtGtkLldYNkWMqC2Fzb
	aYZZLJRR0iDZqe2LFW5q867snkSAJo7lItrCUk0aCIdXs2ceyOr1Uu0hZUbZAEgoy9xMzNjkFWK
	JowAUJreYyCY+YeFPGWE6QOv1/DLMsACWhMSz9TigLJTJGVFUbb6N8VDDuzPhg7ET+XYpzsYnmA
	9z5fHr2i6iCrVT+kXCuszBKNkiaQ+mFo0ApaI8Jtg9Kz7sWX2FEtu8ZdB+OQPyLhuyJpTLlYroy
	wvmyQNbwS35QnB8eUzFOAFJ5JlPNFxVqMkxI/n0VCKLi1HoX6A8S3IURI9ZJ3hOGkE5SDJj9wzh
	B1YsSn4kYDue5NDfHtpYA9peoF5yknMOt56NYdsEPjqB/Ryh+snzMQWotFQ==
X-Received: by 2002:a05:690e:11c8:b0:67d:c1e5:9094 with SMTP id
 956f58d0204a3-6802dad85fdmr929346d50.34.1796812334864; Wed, 09 Dec 2026
 02:32:14 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209062621.899997-1-K.Prabhakarr84@gmail.com> <7731AE53-4B9D-48DA-B969-C34EE5BD9393@linux.dev>
In-Reply-To: <7731AE53-4B9D-48DA-B969-C34EE5BD9393@linux.dev>
From: Prabhakar Reddy <k.prabhakarr84@gmail.com>
Date: Wed, 9 Dec 2026 16:02:02 +0530
X-Gm-Features: Aa3M54qG5CtcP_4YuYVeCTKhL3lAUNg9tdXTeMaQlQSj668npePjrSD0GDZW-d0
Message-ID: <CAPrLsA4re1ywXH+mj74yBA6szFk9zMJD9ZvOUaH57NGdmKAeZg@mail.gmail.com>
Subject: Re: [PATCH v3] vhost_task: don't wait for frozen worker in vhost_task_stop()
To: Bradley Morgan <bradley.morgan@linux.dev>
Cc: eperezma@redhat.com, jasowang@gmail.com, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mst@redhat.com, netdev@vger.kernel.org, 
	syzbot+f59eab881ec20d423ab0@syzkaller.appspotmail.com, 
	virtualization@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Bradley,

Thanks for pointing those out. I agree on both: IN_SIGNAL is a state
rather than a call, and the !stopped check should clearly explain that
vtsk->data may already be freed after an early vhost_task_stop() return.

I'll update both comments in v4.

Thanks,
Prabhakar


On Wed, Dec 9, 2026 at 1:09=E2=80=AFPM Bradley Morgan <bradley.morgan@linux=
.dev> wrote:
>
> On 9 December 2026 06:26:21 GMT, Prabhakar Reddy K
> <k.prabhakarr84@gmail.com> wrote:
> >vhost_task_stop() currently waits for the worker thread to exit by calli=
ng
> >wait_for_completion(&vtsk->exited). However, vhost_task workers run as
> >PF_USER_WORKER threads and call get_signal() when a signal or freeze
> >request is pending.
> >
> >This causes an indefinite hang in the following scenario:
> >1. A process holding a vhost_task worker (for example, KVM's
> >   kvm-nx-lpage-recovery thread) is frozen via cgroup v1 (__refrigerator=
),
> >   cgroup v2 (do_freezer_trap), or stopped via SIGSTOP (do_signal_stop).
> >2. Another unfrozen process closes the last reference to the VM/device a=
nd
> >   calls vhost_task_stop().
> >3. vhost_task_stop() sets VHOST_TASK_FLAGS_STOP and wakes the worker, bu=
t
> >   get_signal() immediately loops back into the freeze/stop trap without
> >   returning to vhost_task_fn().
> >4. complete(&vtsk->exited) is never reached, so vhost_task_stop() blocks
> >   forever in D state.
> >
> >Fix this strictly in the signal_pending() slow path by adding
> >VHOST_TASK_FLAGS_IN_SIGNAL (serialized under the existing exit_mutex) an=
d
> >reference-counting struct vhost_task with refcount_t:
> >
> >- Initialize vtsk->refcnt to 2 in vhost_task_create() (one reference for
> >  vhost_task_stop() and one for vhost_task_fn()), releasing vtsk->task
> >  and freeing vtsk via vhost_task_put() only when the last reference is
> >  dropped.
> >- Before entering get_signal(), vhost_task_fn() acquires exit_mutex. If
> >  VHOST_TASK_FLAGS_STOP is already set, it breaks out without entering
> >  get_signal(); otherwise it sets VHOST_TASK_FLAGS_IN_SIGNAL and unlocks=
.
> >- When get_signal() returns (after thaw, SIGCONT, or SIGKILL),
> >  vhost_task_fn() re-acquires exit_mutex, clears
> >  VHOST_TASK_FLAGS_IN_SIGNAL, and checks VHOST_TASK_FLAGS_STOP. If a
> >  fatal signal was received and STOP is not set, it marks
> >  VHOST_TASK_FLAGS_KILLED and invokes handle_sigkill(). If either fatal
> >  or STOP is set, it breaks out, calls complete(&vtsk->exited), drops it=
s
> >  reference via vhost_task_put(), and calls do_exit(0) without touching
> >  vtsk->data again.
> >- In vhost_task_stop(), while holding exit_mutex, check
> >  VHOST_TASK_FLAGS_IN_SIGNAL. If set, set VHOST_TASK_FLAGS_STOP, skip
> >  wake-up and wait_for_completion(&vtsk->exited), and drop its reference
> >  via vhost_task_put() after unlocking exit_mutex.
> >
> >Keeping a reference on both sides across mutex_unlock(&vtsk->exit_mutex)
> >and complete()/wait_for_completion() prevents a use-after-free if the
> >worker wakes from get_signal(), contends on exit_mutex, and exits while
> >vhost_task_stop() is still finishing __mutex_unlock_slowpath(). The
> >!signal_pending() hot path remains completely untouched.
> >
> >Reported-by: syzbot+f59eab881ec20d423ab0@syzkaller.appspotmail.com
> >Closes: https://syzkaller.appspot.com/bug?extid=3Df59eab881ec20d423ab0
> >Fixes: f9010dbdce91 ("fork, vhost: Use CLONE_THREAD to fix freezer/ps re=
gression")
> >Signed-off-by: Prabhakar Reddy K <K.Prabhakarr84@gmail.com>
> >---
> >Changes in v3:
> >- Add refcount_t refcnt (initialized to 2) and vhost_task_put() so struc=
t
> >  vhost_task stays alive until both vhost_task_stop() and vhost_task_fn(=
)
> >  finish mutex_unlock(&vtsk->exit_mutex), fixing a use-after-free in
> >  __mutex_unlock_slowpath() when the resuming worker contends on exit_mu=
tex.
> >- Verified with KASAN + Lockdep across cgroup v1/v2 freezer, SIGSTOP/SIG=
CONT,
> >  SIGSTOP/SIGKILL, ptrace, multi-CPU unlock contention races, and the sy=
zbot
> >  reproducer.
> >
> >Changes in v2:
> >- Avoid locking exit_mutex on the !signal_pending() hot path by tracking
> >  VHOST_TASK_FLAGS_IN_SIGNAL strictly around get_signal().
> > kernel/vhost_task.c | 68 +++++++++++++++++++++++++++++++++------------
> > 1 file changed, 50 insertions(+), 18 deletions(-)
> >
> >diff --git a/kernel/vhost_task.c b/kernel/vhost_task.c
> >index 3717885a5..622de71af 100644
> >--- a/kernel/vhost_task.c
> >+++ b/kernel/vhost_task.c
> >@@ -4,6 +4,7 @@
> >  */
> > #include <linux/slab.h>
> > #include <linux/completion.h>
> >+#include <linux/refcount.h>
> > #include <linux/sched/task.h>
> > #include <linux/sched/vhost_task.h>
> > #include <linux/sched/signal.h>
> >@@ -11,6 +12,7 @@
> > enum vhost_task_flags {
> >       VHOST_TASK_FLAGS_STOP,
> >       VHOST_TASK_FLAGS_KILLED,
> >+      VHOST_TASK_FLAGS_IN_SIGNAL,
> > };
> >
> > struct vhost_task {
> >@@ -20,10 +22,19 @@ struct vhost_task {
> >       struct completion exited;
> >       unsigned long flags;
> >       struct task_struct *task;
> >-      /* serialize SIGKILL and vhost_task_stop calls */
> >+      /* serialize SIGKILL, IN_SIGNAL, and vhost_task_stop calls */
>
> ???
>
> IN_SIGNAL isnt a call! its a state. e.g. serialize SIGKILL and
> stop, and guard IN_SIGNAL
>
> >       struct mutex exit_mutex;
> >+      refcount_t refcnt;
> > };
> >
> >+static void vhost_task_put(struct vhost_task *vtsk)
> >+{
> >+      if (refcount_dec_and_test(&vtsk->refcnt)) {
> >+              put_task_struct(vtsk->task);
> >+              kfree(vtsk);
> >+      }
> >+}
> >+
> > static int vhost_task_fn(void *data)
> > {
> >       struct vhost_task *vtsk =3D data;
> >@@ -33,8 +44,33 @@ static int vhost_task_fn(void *data)
> >
> >               if (signal_pending(current)) {
> >                       struct ksignal ksig;
> >+                      bool stopped, fatal;
> >+
> >+                      mutex_lock(&vtsk->exit_mutex);
> >+                      stopped =3D test_bit(VHOST_TASK_FLAGS_STOP, &vtsk=
->flags);
> >+                      if (!stopped)
> >+                              set_bit(VHOST_TASK_FLAGS_IN_SIGNAL, &vtsk=
->flags);
> >+                      mutex_unlock(&vtsk->exit_mutex);
> >+                      if (stopped)
> >+                              break;
> >
> >-                      if (get_signal(&ksig))
> >+                      fatal =3D get_signal(&ksig);
> >+
> >+                      mutex_lock(&vtsk->exit_mutex);
> >+                      clear_bit(VHOST_TASK_FLAGS_IN_SIGNAL, &vtsk->flag=
s);
> >+                      stopped =3D test_bit(VHOST_TASK_FLAGS_STOP, &vtsk=
->flags);
> >+                      if (fatal && !stopped) {
> >+                              /*
> >+                               * If a vhost_task_stop and SIGKILL race,=
 we
> >+                               * can ignore the SIGKILL. When the vhost=
 layer
> >+                               * has called vhost_task_stop it's alread=
y
> >+                               * stopped new work and flushed.
> >+                               */
> >+                              set_bit(VHOST_TASK_FLAGS_KILLED, &vtsk->f=
lags);
>
> You would be wondering why that !stopped matters, its not just
> the old race comment any more. If stop already set STOP and
> returned, worker is already freed, so handle_sigkill must not
> run, or it touches freed data. The changelog says do_exit
> without touching data again, but the code does not say why.
> Can you put that in a comment, e.g.
>
>                 /*
>                  * STOP wins over SIGKILL here, and it has to.
>                  * stop may already have returned and freed
>                  * the worker, so data must not be touched
>                  * after this point.
>                  */
>
> >+                              vtsk->handle_sigkill(vtsk->data);
> >+                      }
> >+                      mutex_unlock(&vtsk->exit_mutex);
> >+                      if (fatal || stopped)
> >                               break;
> >               }
> >
> >@@ -51,18 +87,8 @@ static int vhost_task_fn(void *data)
> >                       schedule();
> >       }
> >
> >-      mutex_lock(&vtsk->exit_mutex);
> >-      /*
> >-       * If a vhost_task_stop and SIGKILL race, we can ignore the SIGKI=
LL.
> >-       * When the vhost layer has called vhost_task_stop it's already s=
topped
> >-       * new work and flushed.
> >-       */
> >-      if (!test_bit(VHOST_TASK_FLAGS_STOP, &vtsk->flags)) {
> >-              set_bit(VHOST_TASK_FLAGS_KILLED, &vtsk->flags);
> >-              vtsk->handle_sigkill(vtsk->data);
> >-      }
> >-      mutex_unlock(&vtsk->exit_mutex);
> >       complete(&vtsk->exited);
> >+      vhost_task_put(vtsk);
> >
> >       do_exit(0);
> > }
> >@@ -88,20 +114,25 @@ EXPORT_SYMBOL_GPL(vhost_task_wake);
> >  */
> > void vhost_task_stop(struct vhost_task *vtsk)
> > {
> >+      bool in_signal;
> >+
> >       mutex_lock(&vtsk->exit_mutex);
> >+      in_signal =3D test_bit(VHOST_TASK_FLAGS_IN_SIGNAL, &vtsk->flags);
> >       if (!test_bit(VHOST_TASK_FLAGS_KILLED, &vtsk->flags)) {
> >               set_bit(VHOST_TASK_FLAGS_STOP, &vtsk->flags);
> >-              vhost_task_wake(vtsk);
> >+              if (!in_signal)
> >+                      vhost_task_wake(vtsk);
> >       }
> >       mutex_unlock(&vtsk->exit_mutex);
> >
> >       /*
> >        * Make sure vhost_task_fn is no longer accessing the vhost_task =
before
> >-       * freeing it below.
> >+       * returning, unless it is blocked in get_signal() (e.g. frozen o=
r
> >+       * stopped), in which case it will drop its ref and exit upon res=
uming.
> >        */
> >-      wait_for_completion(&vtsk->exited);
> >-      put_task_struct(vtsk->task);
> >-      kfree(vtsk);
> >+      if (!in_signal)
> >+              wait_for_completion(&vtsk->exited);
> >+      vhost_task_put(vtsk);
> > }
> > EXPORT_SYMBOL_GPL(vhost_task_stop);
> >
> >@@ -136,6 +167,7 @@ struct vhost_task *vhost_task_create(bool (*fn)(void=
 *),
> >               return ERR_PTR(-ENOMEM);
> >       init_completion(&vtsk->exited);
> >       mutex_init(&vtsk->exit_mutex);
> >+      refcount_set(&vtsk->refcnt, 2);
> >       vtsk->data =3D arg;
> >       vtsk->fn =3D fn;
> >       vtsk->handle_sigkill =3D handle_sigkill;
> >
>
> --- Thanks!
