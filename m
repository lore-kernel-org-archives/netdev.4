Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797097280;
	b=15mBevTA5Wezyd3lk8HffKUIpyj2ZpKL+eEkb2s7FhVguWk/FH862ukJIRdwK875w1bm
	 YRjaSvS7lnMyrmTSjqJTFxBAT6k3gBQPFwMF2zNlyFG5casHI5OkgwhkUKWY6glYcmj9H
	 Zp84pE5Q+p45+iIPkUGKG307mLiRSTqINOTEY3Kh1d1tXNEBDkaykcwM3leWuR3ianSAo
	 UmTbCFEcqeRzq28x+CFFeUNmJxtXOv2AIh5Um+ynk31ifdCMlK39Cz0SbE0eSLmeRDAtZ
	 /Gy70KRV/qicFgnAYsVFbmIct1K/SDApegFF72i6kq9/Tb8oTTswca3fyl+wOT7HBVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797097280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lJ+A/6wpl6DSsFb/naUytUdrmyGyZN/Mz5h+rBzdp3w=;
	b=KJ34VKDy6zSTca0dHWnIdadT7o59b+wIyRr8De+ZUUf7dnhOpJSheuGcp+PevDwNbRQk
	 OV3YcjdqLEDOJ2XciX/b/FCZnQYoyKhkiVNNLQh+UToqmFY3O6wlf/z+vj8+wLSWm6GGo
	 tCtRqYCZbasZrEll1QPNUIl2d7XFGR9Lk395O9MxEWXWGcadpxhzN5K1zo4lUVa1Lwlnq
	 9WaCoCU0zSmt7IGfvYz8sxTY3mRp3JjdPgZd3tRsNzoKqsc15OCrfPwU3eIuj3LcscsCG
	 0m+HK6VrN+ZS72WelijFLDEnU3ul6hg/gsN8eHajCiXBPslYbuzC1qC/WZbQ5NsKnZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=osGwiIS2;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1642606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 17:41:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1642606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=osGwiIS2
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f1a4443407so8697615ad.3
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 09:41:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797097279; x=1797702079; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lJ+A/6wpl6DSsFb/naUytUdrmyGyZN/Mz5h+rBzdp3w=;
        b=osGwiIS2+aXuyOHd73/wOWgLy9oGMfefZ1YSynTku7rNRHmWoDD8LQ0g2TpBfr6Fya
         Co6WOQPv1SZjeD+x/XCBQjur5czYErWs73agTo2b4tdoSJ4G+JZG0gEgpkG0fbgeuMbx
         ZBY47j+9s7F9iVGf/8qs8kXsdXSzhwmIsHz8v/WzWB1EVRhU6KEfV88dAXFBwG4C4LfE
         eUkCRZMgEmLQdF1SpH4zzLlBfTtqv3ItyEk6DX2cXWHL5mxXZ9YsvxHM4dbK+L05B+v9
         SBCSCoeSyIWDSHKp9Fe+w5O1kdRSMcKkVYl4cR6eIXWQ03yLKjF90qknAzrxD6PMqF/0
         W8KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797097279; x=1797702079;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lJ+A/6wpl6DSsFb/naUytUdrmyGyZN/Mz5h+rBzdp3w=;
        b=mimG2PpayU+pNkAqj8wVZOymM6FAgb7JwjDfZYMIfkO+2NDgIch8StPsXh4mCzeBTZ
         3aEjhe+nu0R7+zL2ZenzemL83WG/bKMJDENFCSfKVxEsl9GZQC6lEVjH0O4i7sAoht/v
         vmE51yEaBAuyRVfDsaW3qWUFOjduLHhRSavbKPMOQ9e2e1SxeJyYhxskejhX7kBKO3Wt
         QsxC6yQeXz+y4lJ8d+tKrekrKIhQORSYknnqKNxnSMrRV+p/vN5L4hvsdqWkRULD2dhz
         +n/qwSsCpryKh164wM7sjg+tcZHNCjU5OeAwLq2GhGk3rpQ2tb5MEHmMVExVsxoph8YY
         FjkA==
X-Forwarded-Encrypted: i=1; AL+hErEG4Npx1P2nluvo/2bD7iOnchP0g/s3O7uRwVYA6yNYYwWgmPnsnbv0wAvvy9jeGDM+6/5QJpU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrVLRZ6MyzdOEjHqDQEsVKLjmbYvq+uHj2afNLalxxIPfqaPD4
	T1CUdouHi/XtXPOp6kWK/sIY2ndRb87MGSQ9Swp0sZobaOGqlYxldKm54hYtjARA
X-Gm-Gg: AZFdTZfjrCvJLumdaSyQeszTFoYpKlf5WlO9nJNCzqR3XwH+WnkA7g/k38FaECtCQ+0
	5o9CiKiIrU6S1w3PlC9KuStVowbnOAqPROvXS+RhKfUNe/CzBbE8Z1bhv999841kmS+TGs9FGT3
	AmSqmNV/oUasQsVRJvl9IjGtsaEKzDDfbKuTQAnYII8zg8HCG8De/YjBsIRATy6fhtaiWFUc3lC
	taTYe1FNM9hCNUaq/nZAdYrYg8KLFqw5PiLFeOmXjhof23sCYTX8vl7pY+QymQovZWr3ENa/z7U
	fMdQjen1B8GE2Q/9CgACh829Wel4UxcDIKOdYmkIbN0PMa3YnMM4cXxdYFfd8r7C44r5w4jyfpm
	QcHioMfv7s+ZkUeoUDol1EeadAtFn9yBNxEQfT3I0ZENuA0I/eXpbj15KHVFSrW2UXcjEC5F779
	cCKu6DiQNkDufrm82p65TGuiE+aewcOuMF2gFZs6e2SaiPJEUeFDUWKfT95vKpeDl7i1/eHju10
	XYvo/Z8MoMLsZsVHBlxq1ovd5a9LvBVxsqrN69H/jfKGoTh91QfxpAvxmZtVJlzyRJy8AAxCynk
	63TqjfBmbRznyTAtp1wBV0NyRxavWRWbk2lyXr4A4CjJXkfObgFncOGSP8GYddm/o1Wzq+jqnGj
	emEz1afKCpyfh21fZBEVazTiUq3kMDCVa9R2XydGM/76gvOfkYjF3SoQNPySe81MJ8P6K0yhd0O
	1z3C5/EaM=
X-Received: by 2002:a17:902:fd8f:b0:2e6:1828:59fa with SMTP id d9443c01a7336-2f4a92b13b3mr12259575ad.18.1797097278864;
        Sat, 12 Dec 2026 09:41:18 -0800 (PST)
Received: from localhost.localdomain ([42.119.84.11])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b9586bsm6094015ad.56.2026.12.12.09.41.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 09:41:17 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: dhowells@redhat.com,
	marc.dionne@auristor.com
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	willemb@google.com,
	netdev@vger.kernel.org,
	linux-afs@lists.infradead.org
Subject: [PATCH net RESEND 1/1] rxrpc: Fix use-after-free in afs when a call arrives on an aborted conn
Date: Sun, 13 Dec 2026 00:40:50 +0700
Message-ID: <20261212174051.127-2-ihopenre@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.3
In-Reply-To: <20261212174051.127-1-ihopenre@gmail.com>
References: <20261212174051.127-1-ihopenre@gmail.com>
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

When a DATA packet starts a new service call on a connection that has
already been aborted, rxrpc_new_incoming_call() calls
rxrpc_incoming_call(), which sees RXRPC_CONN_ABORTED and completes the
call immediately with rxrpc_set_call_completion().  That notifies the
kernel service through call->notify_rx() before the service has been told
about the call through ->notify_new_call().

For kafs, the notification queues afs_process_async_call() on an unbound
workqueue.  That fails to receive from the dead call, completes the
afs_call and drops the last ref on it.  If this runs on another CPU before
the I/O thread gets to ->notify_new_call(), afs_rx_new_call() reads and
writes the freed afs_call (call->rxcall, call->peer, call->server).

This can be triggered by anyone able to send UDP packets to the cache
manager port (7001) of a machine with kafs loaded, with no credentials:
a DATA packet to create a connection, a connection-level ABORT, then a
DATA packet on another channel of that connection.  With KASAN:

  BUG: KASAN: slab-use-after-free in afs_rx_new_call+0x33c/0x3c0
  Read of size 8 at addr ffff888003807080 by task krxrpcio/7001/91
  Call Trace:
   afs_rx_new_call
   rxrpc_new_incoming_call
   rxrpc_input_packet_on_conn
   rxrpc_input_packet
   rxrpc_io_thread
  Allocated by task 72:
   afs_alloc_call
   afs_charge_preallocation
  Freed by task 12:
   afs_free_call
   process_one_work

followed by a general protection fault in rxrpc_kernel_get_call_peer()
that kills the I/O thread.

The completion in rxrpc_incoming_call() has preceded ->notify_new_call()
since commit 5e6ef4f1017c ("rxrpc: Make the I/O thread take over the call
and local processor work"), but it only became a use-after-free when
afs_rx_new_call() started to dereference the afs_call.

Fix this by calling ->notify_new_call() before rxrpc_incoming_call()
makes the call live.  The callback only needs the call's peer, which is
set by rxrpc_alloc_incoming_call().

The bug was found and this fix was written and tested with the help of an
AI coding assistant (Claude).

Fixes: 40e8b52fe8c8 ("afs: Use the per-peer app data provided by rxrpc")
Cc: stable@vger.kernel.org
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---
 net/rxrpc/call_accept.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/net/rxrpc/call_accept.c b/net/rxrpc/call_accept.c
index 47824120f1da..8733e87c9ee7 100644
--- a/net/rxrpc/call_accept.c
+++ b/net/rxrpc/call_accept.c
@@ -389,14 +389,19 @@ bool rxrpc_new_incoming_call(struct rxrpc_local *local,
 	trace_rxrpc_receive(call, rxrpc_receive_incoming,
 			    sp->hdr.serial, sp->hdr.seq);
 
-	/* Make the call live. */
-	rxrpc_incoming_call(rx, call, skb);
-	conn = call->conn;
-
+	/* Tell a kernel service about the new call before making it live.  If
+	 * the connection has already been aborted, rxrpc_incoming_call() will
+	 * complete the call and notify the service, which may then dispose of
+	 * its own record of the call.
+	 */
 	if (rx->app_ops &&
 	    rx->app_ops->notify_new_call)
 		rx->app_ops->notify_new_call(&rx->sk, call, call->user_call_ID);
 
+	/* Make the call live. */
+	rxrpc_incoming_call(rx, call, skb);
+	conn = call->conn;
+
 	spin_lock(&conn->state_lock);
 	if (conn->state == RXRPC_CONN_SERVICE_UNSECURED) {
 		conn->state = RXRPC_CONN_SERVICE_CHALLENGING;
-- 
2.53.0

