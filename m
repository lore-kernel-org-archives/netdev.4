Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796630517;
	b=wJDS1GeucTvZw/eEh+nKsvvKDGmWmDEa5dq9UD0UFrsaWzcU0/2OmoRnc8ep6H5sH8ZN
	 qWST+sPC+n3iUbWMAJVb5BgOUO0zuObh0GMhzDIodNnzQwgzSHHZ3IS1d4cPZbkdakivs
	 wTVKOT2+pIMlZ6ghQKI+ui1w86d8U0sbOwug2Lmo4Jd0kKtNe2vQBNaqSU9+XcTo4fT1e
	 dPsgjJf8bkHwlHUXG/YpUoYwfzjTaKm502J4cmu7FxYjWrPjSyudz1RvwtBBoqFELCeP1
	 ko9WvONHALur7XxHEJaHT2y6S6EchRAvm496TQ7f8CErD88Or4KPgY7xBam79IK96sw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630517;
	h=Received:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:From:Date:Subject:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=51zzv1KHcOSh7jLpa+B4nsfn3qSv/HWy0cirIlarikg=;
	b=lbsFq3lruEyqiXJ1uXdBB2RU0efVHLtEu7fo67kLLrSc6MEVrN0LNizqId0DpnlrUBdz
	 Az1QCzu84ezakFZlH+4v9+xw32rmxxiW1h2hjse/HLC8MAMdtTz9pyUv6QASUSK2SRBIz
	 l/kYPqAp7RdB6LxW7ZW+dHkub5IeMw2QzCrx44PmNPleNXqNOKYe2buWn61E+ucSrmHyq
	 g32j+tu0eJ+3+xdAB1pTt2/UzGa5eE+Mw+VvoTDNJc8bhsslFz0dPhEinDOCgeZUKQLHS
	 TyDq6lz3lKYv9iDv57Mi0RLBpRaT8JK7EJsNzcVGroMsTJDSL/3eCvus7sCuoxWLaJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WCVnlUzo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F07D606A321
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 08:01:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WCVnlUzo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796630516;
	b=wujBRJykHeuIXXol/WLuzDtwDPBQe5jPmOMqqEu3jSB0Zj/UiTVaLTsjJ9gbz1O1O1a0
	 TwicIoGDF1udpCNXVgLyTFwEwIS5ZAvucKZ2dc+VY6OrEiPIWo12p4L7cGhG+tote4kLu
	 XozzLjflRZ94XS3r7TY4gSeKroNi91R2ZD2BIluTirHOq4YBxh0nUoQY5DxCoWexdDrMJ
	 JhJwKPluvrOr43WVvk/Zk34mF4FWlceNK1zgCH1JHKrvm4gCVI+A8prpXYlu24sPyHnYK
	 8UqrXPE4hWJ8XWp5eaIB/RzPDu0apjR6aKq03HG6Q1zThbIPcDTCdc1928Gk7UklQZA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796630516;
	h=DKIM-Signature:Received:MIME-Version:Content-Type:Message-Id:
	 X-B4-Tracking:X-Change-ID:From:Date:Subject:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=51zzv1KHcOSh7jLpa+B4nsfn3qSv/HWy0cirIlarikg=;
	b=hC2oYvApnHaMRV0Dp7K+r7O2LdWLJ4+EL+oXJgqOOS+mWHZc45V577GEXjGT6tmkg+Wk
	 AE+4HtF1vst4vE4gIFQw/FNIskc7VYTb9t2vUnZZ4sCowXZ4cegThTxSL8uxjBNqW1Xy5
	 40ZxTgPZQy+lGw9ziVZkBmJZ6ePsZn5L9R4EsVnsI8J9OjkG3CvqrJoUX1BYNDrHpIwUn
	 v4FoZFddfGrziRdEpMyHbZ1zLnIa0sV8c/HvXFB8Syuh1RvuM6B6vmSSYD1jxfGtF39oB
	 bSAjwkYDYgyZTW6INPtACdFqpvHk25WjuODdm0UYVEUaPagLJ2tCRHSP2hqRChUzZqw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1D3D51F00A10;
	Mon,  7 Dec 2026 08:01:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796630516;
	bh=51zzv1KHcOSh7jLpa+B4nsfn3qSv/HWy0cirIlarikg=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=WCVnlUzobcpvMp7UA3lBToOSQvPB2WkcwC5KupElL5TYhj6KwMhhdipXwUvZmFoU+
	 ZJiNgQgSmvq93VlNP13XtlWWHPWj5QIE45eQZ9Ao/k27PMBXWSdsEEVrMRPphVrdnI
	 T4LREWX1toKeDAxY5cFU2Fr0dmvhd4BpmqQ8j02Af203Oq+qBoGDdvRGrHkN21p8DT
	 4PVSRE3vZEof9IghqrHp5dIAHQAlBN5akkC418M8z6QJPwvTfnuQbWb8uEz6PQag1o
	 jrCZCbNnJM5G9Gb46ErOPBstgh1IqbWW/d2dzSlmlMIPL52PTrDC/hLRxImdT/GIvw
	 3pNoSCWVOMMmw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A041E50B64;
	Mon,  7 Dec 2026 08:01:55 +0000 (UTC)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261207-ktls-close-v3-v3-1-45861e42ea9f@certik.com>
X-B4-Tracking: v=1; b=H4sIADZnFmsC/yWMywrCMBBFf6XM2oE81KK/Ii7yGG00JJKJRSj99
 yZ1eQ/3nAWYSiCG67BAoTlwyKkNfRjATSY9CYNvG5RQZ6nEiO8aGV3MTDhr9BcpRqvl6WgsNOd
 T6BF+e+8GiSrc/5C/9kWu9lK/WdN0W0xyU0dMydecI3YO67oBXZYs/JYAAAA=
X-Change-ID: 20261207-ktls-close-v3-d9107b3154ab
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Mon, 07 Dec 2026 07:55:00 +0000
Subject: [PATCH net v3] tls: avoid blocking sends from workqueue context
To: netdev@vger.kernel.org
Cc: John Fastabend <john.fastabend@gmail.com>, 
 Jakub Kicinski <kuba@kernel.org>, Sabrina Dubroca <sd@queasysnail.net>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
 Simon Horman <horms@kernel.org>, Vakul Garg <vakul.garg@nxp.com>, 
 Jiayuan Chen <jiayuan.chen@linux.dev>, 
 syzbot+ca1345cca66556f3d79b@syzkaller.appspotmail.com, security@kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796630326; l=7115;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=GRhYDDFpuNZH/DFdYbfQYhsJT7o6pKx8XnWFO27o3JM=;
 b=+AOGyLkd180j905LO+14o80plX6bNp9q0De4h3eK9BovRWVgTS0D9uOVw4I1qP8z8WG3IyRep
 Q6osj2EqVS4Ad/DuieGpEd+J3NANgNDqwn3Z6T8wQcZRrGI+CpoULdI
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com
Content-Transfer-Encoding: 7bit

From: Dickson Wu <dickson.wu@certik.com>

tx_work_handler() calls tls_tx_records(sk, -1), so each record is
pushed with the flags of the sendmsg() call that created it. When a
blocking send returns early and leaves a partially sent record, the
work handler pushes the rest with blocking flags. If sk_sndtimeo is
infinite (the default, or an SO_SNDTIMEO cleared after the partial
send) and the peer keeps its window closed, the worker sleeps in
sk_stream_wait_memory() with no bound. tls_sk_proto_close() then waits
for it in disable_delayed_work_sync(), so the closing task sits in D
state and ignores SIGKILL.

Each such socket holds a system_wq worker. With the tls module loaded,
an unprivileged local user can occupy all events workers on a CPU this
way (1024 on a one-CPU test guest), which stalls
schedule_on_each_cpu() callers.

Pass MSG_DONTWAIT from the work handler. On -EAGAIN the record stays on
tx_list and tls_sw_write_space() schedules the work again when TCP has
room. One case has no such callback: when the TCP write and retransmit
queues are empty, tcp_sendmsg_locked() calls sk_write_space before it
returns, while splicing_pages is still set, so tls_write_space() skips
tls_sw_write_space(). In that case the handler requeues itself one
tick later.

The close flush can block the same way. tls_sw_release_resources_tx()
usually runs in a live task calling close(), where a signal ends the
wait. Two callers have no such signal. The last fput can run from
delayed_fput, for example when AF_UNIX garbage collection frees an
SCM_RIGHTS cycle, and then a kworker blocks in sk_stream_wait_memory()
and holds up every later delayed fput. An exiting task closes its files
in exit_files() after exit_signals() has set PF_EXITING, and no signal
can wake it after that, so a task that calls exit_group() or takes a
thread-directed SIGKILL with a partial record queued stays in do_exit()
until the peer opens its window or resets. Use MSG_DONTWAIT for the
close flush when the task is a kthread or is exiting, as inet_release()
does for SO_LINGER. Records it cannot push are freed with the rest of
tx_list, as they are when a signal interrupts the flush in a live task.
A close() from a live user task keeps the blocking flush. In-kernel TLS
users (sunrpc, nvme-tcp) call kernel_sock_shutdown() before the release
on their normal teardown paths, so the flush has nothing it can send
there either way.

The worker no longer applies the saved per-record flags, such as
MSG_MORE or MSG_NOSIGNAL, which belong to a sendmsg() call that has
already returned.

Jiayuan Chen proposed MSG_DONTWAIT for the worker earlier with a new
extra_flags argument to tls_tx_records() (Link below). This version
needs no new argument.

Reported-by: syzbot+ca1345cca66556f3d79b@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=ca1345cca66556f3d79b
Link: https://lore.kernel.org/netdev/20260227063231.168520-1-jiayuan.chen@linux.dev/
Fixes: a42055e8d2c3 ("net/tls: Add support for async encryption of records for performance")
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
Changes in v3:
- Also use MSG_DONTWAIT for the close flush when the task is exiting
  (PF_EXITING). v2 kept it blocking there, and exit_group() or a
  thread-directed SIGKILL left the task in do_exit() (Willem de Bruijn).
- Rebased on net/main 229a3df3965f.
- v2: https://lore.kernel.org/r/20261128-ktls-close-v2a-v2-1-68a955cbbbcb@certik.com

Changes in v2:
- Also use MSG_DONTWAIT for the close flush when it runs in a kthread.
  v1 left it blocking, and a delayed_fput kworker could still hang
  there (Sashiko review).
- Requeue the work one tick later after -EAGAIN with empty TCP queues,
  where tls_write_space() skips the TLS callback (Sashiko review).
- Say that the worker wait is unbounded only with an infinite
  sk_sndtimeo.
- v1: https://lore.kernel.org/r/20261127-ktls-close-c-v1-1-1470bb718a8d@certik.com

Tested on one-CPU x86_64 UML with KASAN at net/main 229a3df3965f, as
uid 1000 with no capabilities or namespaces, over loopback:
- Exit close: a 256 KiB send to a peer with a closed window is cut
  short, then the task that owns the last fd calls exit_group(), or is
  hit with tgkill(SIGKILL) while blocked in the send. Stock and v2 stay
  in do_exit() under tls_sw_release_resources_tx() and
  sk_stream_wait_memory(), and a second SIGKILL does not end them. v3:
  the task is reaped in 1 ms (exit_group) and 11 ms (SIGKILL). A
  process-directed kill(pid, SIGKILL) does not hang on stock: the shared
  SIGKILL stays pending and interrupts the flush.
- Deferred fput through an AF_UNIX SCM_RIGHTS cycle: no blocked close
  worker.
- The v1 close-hang test: a live closer stays in S state in the normal
  close flush and SIGKILL ends it.
- 1900 kTLS pairs, each with a partial send under a 20 ms SO_SNDTIMEO
  that is then reset to infinite, 30 s hold: 0 busy events workers,
  /proc/sys/vm/stat_refresh writes 11-12 ms throughout.
- Controls: an ordinary close delivered all 32768 accepted bytes; with
  the sender idle after the worker got -EAGAIN, a slow reader still got
  all 32768 bytes; an uninterrupted send delivered all 262144 bytes.
- No KASAN, BUG or WARNING in any run.

Not covered: I found the empty-queue requeue gap by reading the code
and did not hit it at runtime, since UML here has only synchronous
crypto. If TCP memory stays exhausted while both queues are empty, the
worker retries once per tick until memory frees up. Async crypto and
device offload were not exercised.

This was found and the fix prepared with AI coding tools (OpenAI Codex
agents, with review by Claude). I went over the analysis, the review
and the patch before signing off.

 net/tls/tls_sw.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/net/tls/tls_sw.c b/net/tls/tls_sw.c
index efff7a02aef2..93e317eb743c 100644
--- a/net/tls/tls_sw.c
+++ b/net/tls/tls_sw.c
@@ -2338,7 +2338,8 @@ void tls_sw_release_resources_tx(struct sock *sk)
 	/* Wait for any pending async encryptions to complete */
 	tls_encrypt_async_wait(ctx);
 
-	tls_tx_records(sk, -1);
+	tls_tx_records(sk, current->flags & (PF_KTHREAD | PF_EXITING) ?
+		       MSG_DONTWAIT : -1);
 
 	/* Free up un-sent records in tx_list. First, free
 	 * the partially sent record if any at head of tx_list.
@@ -2438,10 +2439,17 @@ static void tx_work_handler(struct work_struct *work)
 		return;
 
 	if (mutex_trylock(&tls_ctx->tx_lock)) {
+		bool retry;
+		int ret;
+
 		lock_sock(sk);
-		tls_tx_records(sk, -1);
+		ret = tls_tx_records(sk, MSG_DONTWAIT);
+		retry = ret == -EAGAIN && tcp_rtx_and_write_queues_empty(sk);
 		release_sock(sk);
 		mutex_unlock(&tls_ctx->tx_lock);
+		if (retry &&
+		    !test_and_set_bit(BIT_TX_SCHEDULED, &ctx->tx_bitmask))
+			schedule_delayed_work(&ctx->tx_work.work, 1);
 	} else if (!test_and_set_bit(BIT_TX_SCHEDULED, &ctx->tx_bitmask)) {
 		/* Someone is holding the tx_lock, they will likely run Tx
 		 * and cancel the work on their way out of the lock section.
-- 
2.43.0


