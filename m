Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797508540;
	b=HiodCAAHZDSFT8qMfJUL314nNucfMJqbh7gmvlGeOj8TYaWyRobnuTOuMnnmjimly6t0
	 X02oirFAOaVvuhOoSV36m+mcwtWkeOy7ZGOoiOt6X3372yxqlnf59bfeSbk/h4HCSQIk/
	 k3PrTH/YFelKifxPL05N8rY0H6s7thqgQWajTaZj5Yh6/ybvXYUqnAViNDtYsyQWZxvyJ
	 aKA3MeSxGQsf1cl3OhKTazY14MgJyy1QJQ3oeGIag/U/dMPig3tsx4tNbT3mBCl28BhGo
	 4dxf1SmloutwJn7Ujbny1Ort2z0yuNk1hS7E6gGgZtNFf09aG+t1w8ntfZUO8lkrtAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508540;
	h=Received:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:From:Date:Subject:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Vf9SNoJMBOo210Rhbp6CbFIvFyeqOctM3VdHU+9x090=;
	b=XcemFbGwQT52820+SL1wLPufc0TtSiYHbWJj9yMIeIOCFsLeHH8KL5vfy9sM+5v36O8L
	 hnviKwOfyrs0ZxnURXDJoWGxSlVTaYuphybjEfAKGKqgZWWV12/pbucxfqvBxUbJZyCpo
	 /kcL+ygyQyosMqyAUINoPyKWP0t0X47TnJGQQ1LfWHV8ZDdEBCX29WBckuIYhadDvLMIC
	 Aob3QEOh8uglqPEVsboinE/YmAb2k2zXJb6yDZm5yQKZbn5cnmGTkkZdrq+f0Myz5v5Dr
	 K4EXCRpu8VP1T/asXrlokiVP0nEkH0yTSZqqwXIltpMV/axXUZ0fJ4dWQd8t/oHIh4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gXJo+fOu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A243A606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 11:55:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gXJo+fOu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797508540;
	b=R1aRcTL5B3fLtaT6MQFuK8KJXiBoDRosal3yT+p+t+QGh1dACe6SGqUbNfjk8qKBM77K
	 1HJDjxyajzf0ufpsRLvdJaccMj5vMv+UXU/sekXz+MQtVXb0VRf7k+rru+kxqr0qkwMAr
	 35gxf0rnPmr2Rvpm1zIvnwRY25DywFr0p5XPpIEKwlqqbBLlEPvcePWCpU9HcEqe59nOS
	 TC70WDBXDm/fr3UHNjDlgE1A6XiIaJwsJPsWJacrE7VltrLvlLPkHu9s8XqBq8oG8iuas
	 A2EqEheSLG+MuhKuF7uyXgoIu4n4tdsJM74OjYmAU/e3ExE9mA5VgPRKSD6bMfv7Sxw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797508540;
	h=DKIM-Signature:Received:MIME-Version:Content-Type:Message-Id:
	 X-B4-Tracking:X-Change-ID:From:Date:Subject:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Vf9SNoJMBOo210Rhbp6CbFIvFyeqOctM3VdHU+9x090=;
	b=VdKV2p64cBgX4OvVZCniZ584lE5CujjEzb0vPrNwWV17UKdKHb5ZKvlo7qOWrqis5Nsd
	 VXVqhD6TIyEH5CdqbX+bGvu1XCluB5owSYGjNJYQ9X8fGLOmVhz5yAOhBuFNVbhURkDHW
	 pUTPbalHVf5KjqWNJp7/9K14/MJEHBBwFSRaQHkXgAnxfAXU/4fxgRBfln2z8s73pskCl
	 E/BTQlYF0S+mP+oi51449ByXpbI05dautkwapzJz2Z7bY8ouq6phx+FcCjzYA9ItuiLuo
	 usLxzxlVzstrSQRfZEZWE/WatFeV7wbqEd051an61GwNEkQVkC515zNqt3gHxCIhWFQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 42FC31F00936;
	Thu, 17 Dec 2026 11:55:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797508540;
	bh=Vf9SNoJMBOo210Rhbp6CbFIvFyeqOctM3VdHU+9x090=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=gXJo+fOuEgGrlj3lYUdXPPFaD9N8IrkevJiKHifZ//qVAABkjQRsDiUZxNZH6M3C9
	 T4FttMZ1dNadTmKj6rMJ4XSOW7s6rS1tVGd/Sp9LnZ5S1wxFekWgJfYOtqCiWyH9EP
	 xrj6YIXDBgtwViNnVd7Y2kdQvfvupvzyX+tGwnTpy4P9jjMTpAgJUsn/7zdqe36qaw
	 lYYVcRmRSsCmtBiskgJmuyxS+yYcBYKvhrGWTqBM/yDcoIIYmp10QOsVOnGdBDPyO3
	 DDP6hoXnMwGw8NkE7KEvB3kHU77EsQs/FX01xNKz4gmSns8MjJD+uyw7wgNkkxjzLu
	 IsRYEcm8OuuMg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C78D054C22;
	Thu, 17 Dec 2026 11:55:38 +0000 (UTC)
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
Message-Id: <20261217-tls-close-nowait-v6-1-d07151fc657c@certik.com>
X-B4-Tracking: v=1; b=H4sIAGrKI2sC/yWMQQ7CIBBFr9LM2kkKMWC9inEBdLRjCBiGqknTu
 wu6fC//vw2ECpPAedig0IuFc2pgDgOExaU7Ic+NQY/aKK0s1igYYhbClN+OK5rjqOxJ2UmZCdr
 tWejGn1/yAokqXP9SVv+gUHusz7xrCV9cCktXQmmuOUfsHvb9C+EpecKZAAAA
X-Change-ID: 20261217-tls-close-nowait-640178179169
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Thu, 17 Dec 2026 11:54:05 +0000
Subject: [PATCH net v6] tls: avoid blocking sends from workqueue context
To: netdev@vger.kernel.org
Cc: John Fastabend <john.fastabend@gmail.com>, 
 Jakub Kicinski <kuba@kernel.org>, Sabrina Dubroca <sd@queasysnail.net>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
 Simon Horman <horms@kernel.org>, Vakul Garg <vakul.garg@nxp.com>, 
 Jiayuan Chen <jiayuan.chen@linux.dev>, 
 syzbot+ca1345cca66556f3d79b@syzkaller.appspotmail.com, 
 Neal Cardwell <ncardwell@google.com>, Kuniyuki Iwashima <kuniyu@google.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797507690; l=13562;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=6tYSUXVumXqUVe0HvGUbZd16vqRZsL5/tNh6ej1L/CM=;
 b=kqGmbtKTmdmDnZ+DNxRH9tgyC+CIDASYxH5K/dSjNQCop2au2h413Hwyq0NBonylXQwXbhT2m
 Uf2zWhnmBxNBfd4+0wxCnbXibCu4uNDPTEZ6ZCUOer6oMxHXyfHNuGS
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com
Content-Transfer-Encoding: 7bit

From: Dickson Wu <dickson.wu@certik.com>

tx_work_handler() can inherit flags from a blocking send. With a peer
holding its window closed, it can sleep in sk_stream_wait_memory() while
holding the TLS TX lock. A huge finite SO_SNDTIMEO still permits that
wait. A timeout precheck could race with a later TCP read: each
tcp_sendmsg_locked() call samples the timeout again. Add MSG_DONTWAIT
whenever the worker pushes records, preserving saved MSG_EOR, MSG_MORE
and MSG_NOSIGNAL flags. If a nonblocking push gets -EAGAIN with empty
TCP queues, retry one tick later because TCP's synchronous write-space
callback runs while TLS is splicing pages. Foreground send and splice
flushes rearm the retry if they consume it and also get -EAGAIN. All TX
work queuers use system_percpu_wq, so close waits for the worker.

The last file reference can be dropped in delayed_fput or during task
exit. io_uring cancellation can drop it before PF_EXITING is set;
PF_POSTCOREDUMP already marks that early exit path, even without a core
dump. SQPOLL and io-wq threads have PF_IO_WORKER rather than PF_KTHREAD.
On every close with software TLS TX from a kthread, io_uring worker or
exiting task, use zero for the pending-writer wait. After pending
asynchronous encryption finishes, make one ordinary MSG_DONTWAIT attempt
to hand ready TLS records to TCP. Request abortive TCP close only if a
partial or queued encrypted TLS record must then be discarded. An
unfinalized MSG_MORE open record alone is freed as on base, and TCP can
send FIN after dropping that tail. A skipped pending writer alone does
not request a reset. Pass zero to lower TCP close in these contexts, so
positive SO_LINGER does not wait for the peer. Zero linger is also
requested when encrypted TLS data remains; TCP's close rules still
decide whether a reset is sent. Ordinary task close, hardware TLS TX and
receive-only close retain their existing behavior and timeout.

The ordinary nonblocking TLS drain can allocate TCP send memory and
enter reclaim, but does not wait for peer window or socket send memory.
It uses TCP's existing send-memory checks and adds no forced allocation
or separate reserve. TCP can still allocate a FIN or RST during its own
teardown. An abort can also discard data already queued in TCP. Ordinary
close may still discard records, including on crypto error, and then
send FIN. An io_uring synchronous completion fput in an ordinary task
can still wait in the TLS close flush while holding uring_lock and delay
the CQE. This patch does not change that path.

This bug was found and the fix prepared with AI coding tools (OpenAI
Codex agents, with review by Claude).

Reported-by: syzbot+ca1345cca66556f3d79b@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=ca1345cca66556f3d79b
Link: https://lore.kernel.org/netdev/20260227063231.168520-1-jiayuan.chen@linux.dev/
Fixes: a42055e8d2c3 ("net/tls: Add support for async encryption of records for performance")
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
Changes in v6:
- Put every software TX work retry on system_percpu_wq.
- Preserve saved record flags when adding MSG_DONTWAIT in the worker
  and rearm the empty-queue foreground send and splice retries.
- Remove the forced TCP send. In kthread, io_uring worker and exit
  software-TX closes, try one ordinary nonblocking drain and request
  abortive close only for undrained encrypted records. An open
  MSG_MORE record alone keeps base close behavior.
- Apply the context check before the pending-writer wait and pass a
  zero timeout to that wait and lower TCP close.
- Restore the ordinary-close policy for corked or unsent TLS records.
- Rebased on net/main 57f37cc793dc.

Tested on one-CPU x86_64 UML with generic KASAN over loopback at
net/main 57f37cc793dc:
- W=1 UML builds with CONFIG_TLS=y and =m completed; the latter built
  net/tls/tls.ko. The full TLS selftest passed 965/965 with no guest
  KASAN, BUG or WARNING.
- Writable task-exit, SQPOLL IORING_OP_CLOSE and io-wq IORING_OP_CLOSE
  each delivered 32,768 bytes and ended in EOF.
- With a 17-byte MSG_MORE tail, task-exit, SQPOLL and io-wq
  IORING_OP_CLOSE delivered the earlier 16,384-byte record and EOF.
- A closed-window exit accepted 32,768 bytes. The peer received 16,384
  bytes, then ECONNRESET rather than EOF; TCPAbortOnData rose by one.
- An ordinary close over a MSG_MORE-corked tail delivered the earlier
  16,384-byte record and ended in EOF.
- Exit, huge-timeout exit, worker, timeout-toggle, MSG_EOR, ordinary
  io_uring exit, SQPOLL exit, deferred fput and close-hang reproducers
  passed. The synchronous io_uring completion control kept its wait.
- Strict checkpatch at 80 columns: 0 errors, 0 warnings, 0 checks.
---
 net/tls/tls.h      |  4 ++--
 net/tls/tls_main.c | 25 ++++++++++++++++-------
 net/tls/tls_sw.c   | 49 ++++++++++++++++++++++++++++++----------------
 3 files changed, 52 insertions(+), 26 deletions(-)

diff --git a/net/tls/tls.h b/net/tls/tls.h
index 60a37bdaaa25..b06cd110a399 100644
--- a/net/tls/tls.h
+++ b/net/tls/tls.h
@@ -155,7 +155,7 @@ void tls_sw_strparser_done(struct tls_context *tls_ctx);
 int tls_sw_sendmsg(struct sock *sk, struct msghdr *msg, size_t size);
 void tls_sw_splice_eof(struct socket *sock);
 void tls_sw_cancel_work_tx(struct tls_context *tls_ctx);
-void tls_sw_release_resources_tx(struct sock *sk);
+bool tls_sw_release_resources_tx(struct sock *sk, bool no_waiter);
 void tls_sw_free_ctx_tx(struct tls_context *tls_ctx);
 void tls_sw_free_resources_rx(struct sock *sk);
 void tls_sw_release_resources_rx(struct sock *sk);
@@ -171,7 +171,7 @@ int tls_sw_read_sock(struct sock *sk, read_descriptor_t *desc,
 
 int tls_device_sendmsg(struct sock *sk, struct msghdr *msg, size_t size);
 void tls_device_splice_eof(struct socket *sock);
-int tls_tx_records(struct sock *sk, int flags);
+int tls_tx_records(struct sock *sk, int flags, int extra_flags);
 
 void tls_sw_write_space(struct sock *sk, struct tls_context *ctx);
 void tls_device_write_space(struct sock *sk, struct tls_context *ctx);
diff --git a/net/tls/tls_main.c b/net/tls/tls_main.c
index d24e86e7f42d..7ed51569f65c 100644
--- a/net/tls/tls_main.c
+++ b/net/tls/tls_main.c
@@ -333,16 +333,18 @@ void tls_ctx_free(struct sock *sk, struct tls_context *ctx)
 		kfree(ctx);
 }
 
-static void tls_sk_proto_cleanup(struct sock *sk,
-				 struct tls_context *ctx, long timeo)
+static bool tls_sk_proto_cleanup(struct sock *sk, struct tls_context *ctx,
+				 long timeo, bool no_waiter)
 {
+	bool abort = false;
+
 	if (unlikely(sk->sk_write_pending) &&
 	    !wait_on_pending_writer(sk, &timeo))
 		tls_handle_open_record(sk, 0);
 
 	/* We need these for tls_sw_fallback handling of other packets */
 	if (ctx->tx_conf == TLS_SW) {
-		tls_sw_release_resources_tx(sk);
+		abort |= tls_sw_release_resources_tx(sk, no_waiter);
 		TLS_DEC_STATS(sock_net(sk), LINUX_MIB_TLSCURRTXSW);
 	} else if (ctx->tx_conf == TLS_HW) {
 		tls_device_free_resources_tx(sk);
@@ -356,14 +358,19 @@ static void tls_sk_proto_cleanup(struct sock *sk,
 		tls_device_offload_cleanup_rx(sk);
 		TLS_DEC_STATS(sock_net(sk), LINUX_MIB_TLSCURRRXDEVICE);
 	}
+
+	return abort;
 }
 
 static void tls_sk_proto_close(struct sock *sk, long timeout)
 {
 	struct inet_connection_sock *icsk = inet_csk(sk);
 	struct tls_context *ctx = tls_get_ctx(sk);
-	long timeo = sock_sndtimeo(sk, 0);
-	bool free_ctx;
+	bool no_waiter = ctx->tx_conf == TLS_SW &&
+		(current->flags & (PF_KTHREAD | PF_IO_WORKER |
+			   PF_POSTCOREDUMP | PF_EXITING));
+	long timeo = no_waiter ? 0 : sock_sndtimeo(sk, 0);
+	bool free_ctx, abort = false;
 
 	if (ctx->tx_conf == TLS_SW)
 		tls_sw_cancel_work_tx(ctx);
@@ -372,7 +379,11 @@ static void tls_sk_proto_close(struct sock *sk, long timeout)
 	free_ctx = ctx->tx_conf != TLS_HW && ctx->rx_conf != TLS_HW;
 
 	if (ctx->tx_conf != TLS_BASE || ctx->rx_conf != TLS_BASE)
-		tls_sk_proto_cleanup(sk, ctx, timeo);
+		abort = tls_sk_proto_cleanup(sk, ctx, timeo, no_waiter);
+	if (abort) {
+		sock_set_flag(sk, SOCK_LINGER);
+		sk->sk_lingertime = 0;
+	}
 
 	write_lock_bh(&sk->sk_callback_lock);
 	if (free_ctx)
@@ -388,7 +399,7 @@ static void tls_sk_proto_close(struct sock *sk, long timeout)
 		tls_sw_strparser_done(ctx);
 	if (ctx->rx_conf == TLS_SW)
 		tls_sw_free_ctx_rx(ctx);
-	ctx->sk_proto->close(sk, timeout);
+	ctx->sk_proto->close(sk, no_waiter || abort ? 0 : timeout);
 
 	if (free_ctx)
 		tls_ctx_free(sk, ctx);
diff --git a/net/tls/tls_sw.c b/net/tls/tls_sw.c
index 5f02d03a2d9c..3ffc4c81ecdd 100644
--- a/net/tls/tls_sw.c
+++ b/net/tls/tls_sw.c
@@ -416,7 +416,7 @@ static void tls_free_open_rec(struct sock *sk)
 	}
 }
 
-int tls_tx_records(struct sock *sk, int flags)
+int tls_tx_records(struct sock *sk, int flags, int extra_flags)
 {
 	struct tls_context *tls_ctx = tls_get_ctx(sk);
 	struct tls_sw_context_tx *ctx = tls_sw_ctx_tx(tls_ctx);
@@ -428,10 +428,8 @@ int tls_tx_records(struct sock *sk, int flags)
 		rec = list_first_entry(&ctx->tx_list,
 				       struct tls_rec, list);
 
-		if (flags == -1)
-			tx_flags = rec->tx_flags;
-		else
-			tx_flags = flags;
+		tx_flags = flags == -1 ? rec->tx_flags : flags;
+		tx_flags |= extra_flags;
 
 		rc = tls_push_partial_record(sk, tls_ctx, tx_flags);
 		if (rc)
@@ -449,10 +447,8 @@ int tls_tx_records(struct sock *sk, int flags)
 	list_for_each_entry_safe(rec, tmp, &ctx->tx_list, list) {
 		/* Pairs with smp_store_release() in tls_encrypt_done() */
 		if (smp_load_acquire(&rec->tx_ready)) {
-			if (flags == -1)
-				tx_flags = rec->tx_flags;
-			else
-				tx_flags = flags;
+			tx_flags = flags == -1 ? rec->tx_flags : flags;
+			tx_flags |= extra_flags;
 
 			msg_en = &rec->msg_encrypted;
 			rc = tls_push_sg(sk, tls_ctx,
@@ -476,6 +472,19 @@ int tls_tx_records(struct sock *sk, int flags)
 	return rc;
 }
 
+static void tls_sw_tx_records_retry(struct sock *sk,
+				    struct tls_sw_context_tx *ctx,
+				    int flags, int extra_flags)
+{
+	int ret = tls_tx_records(sk, flags, extra_flags);
+
+	if (ret != -EAGAIN || !tcp_rtx_and_write_queues_empty(sk))
+		return;
+
+	set_bit(BIT_TX_SCHEDULED, &ctx->tx_bitmask);
+	mod_delayed_work(system_percpu_wq, &ctx->tx_work.work, 1);
+}
+
 static void tls_encrypt_done(void *data, int err)
 {
 	struct tls_sw_context_tx *ctx;
@@ -713,7 +722,7 @@ static int tls_push_record(struct sock *sk, int flags,
 		return rc;
 	}
 
-	return tls_tx_records(sk, flags);
+	return tls_tx_records(sk, flags, 0);
 }
 
 static int bpf_exec_tx_verdict(struct sk_msg *msg, struct sock *sk,
@@ -917,7 +926,8 @@ static int tls_sw_sendmsg_locked(struct sock *sk, struct msghdr *msg,
 			/* Transmit if any encryptions have completed */
 			if (test_and_clear_bit(BIT_TX_SCHEDULED, &ctx->tx_bitmask)) {
 				cancel_delayed_work(&ctx->tx_work.work);
-				tls_tx_records(sk, msg->msg_flags);
+				tls_sw_tx_records_retry(sk, ctx,
+							msg->msg_flags, 0);
 			}
 
 			continue;
@@ -977,7 +987,8 @@ static int tls_sw_sendmsg_locked(struct sock *sk, struct msghdr *msg,
 			/* Transmit if any encryptions have completed */
 			if (test_and_clear_bit(BIT_TX_SCHEDULED, &ctx->tx_bitmask)) {
 				cancel_delayed_work(&ctx->tx_work.work);
-				tls_tx_records(sk, msg->msg_flags);
+				tls_sw_tx_records_retry(sk, ctx,
+							msg->msg_flags, 0);
 			}
 		}
 
@@ -1015,7 +1026,7 @@ static int tls_sw_sendmsg_locked(struct sock *sk, struct msghdr *msg,
 	/* Transmit if any encryptions have completed */
 	if (test_and_clear_bit(BIT_TX_SCHEDULED, &ctx->tx_bitmask)) {
 		cancel_delayed_work(&ctx->tx_work.work);
-		tls_tx_records(sk, msg->msg_flags);
+		tls_sw_tx_records_retry(sk, ctx, msg->msg_flags, 0);
 	}
 
 end:
@@ -1096,7 +1107,7 @@ void tls_sw_splice_eof(struct socket *sock)
 	/* Transmit if any encryptions have completed */
 	if (test_and_clear_bit(BIT_TX_SCHEDULED, &ctx->tx_bitmask)) {
 		cancel_delayed_work(&ctx->tx_work.work);
-		tls_tx_records(sk, 0);
+		tls_sw_tx_records_retry(sk, ctx, 0, 0);
 	}
 
 unlock:
@@ -2332,16 +2343,19 @@ void tls_sw_cancel_work_tx(struct tls_context *tls_ctx)
 	disable_delayed_work_sync(&ctx->tx_work.work);
 }
 
-void tls_sw_release_resources_tx(struct sock *sk)
+bool tls_sw_release_resources_tx(struct sock *sk, bool no_waiter)
 {
 	struct tls_context *tls_ctx = tls_get_ctx(sk);
 	struct tls_sw_context_tx *ctx = tls_sw_ctx_tx(tls_ctx);
 	struct tls_rec *rec, *tmp;
+	bool incomplete;
 
 	/* Wait for any pending async encryptions to complete */
 	tls_encrypt_async_wait(ctx);
 
-	tls_tx_records(sk, -1);
+	tls_tx_records(sk, -1, no_waiter ? MSG_DONTWAIT : 0);
+	incomplete = no_waiter && (tls_ctx->partially_sent_record ||
+		!list_empty(&ctx->tx_list));
 
 	/* Free up un-sent records in tx_list. First, free
 	 * the partially sent record if any at head of tx_list.
@@ -2364,6 +2378,7 @@ void tls_sw_release_resources_tx(struct sock *sk)
 
 	crypto_free_aead(ctx->aead_send);
 	tls_free_open_rec(sk);
+	return incomplete;
 }
 
 void tls_sw_free_ctx_tx(struct tls_context *tls_ctx)
@@ -2442,7 +2457,7 @@ static void tx_work_handler(struct work_struct *work)
 
 	if (mutex_trylock(&tls_ctx->tx_lock)) {
 		lock_sock(sk);
-		tls_tx_records(sk, -1);
+		tls_sw_tx_records_retry(sk, ctx, -1, MSG_DONTWAIT);
 		release_sock(sk);
 		mutex_unlock(&tls_ctx->tx_lock);
 	} else if (!test_and_set_bit(BIT_TX_SCHEDULED, &ctx->tx_bitmask)) {
-- 
2.43.0


