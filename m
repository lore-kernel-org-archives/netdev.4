Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619372;
	b=xMo4oOH4/AEbgpsxWn4WTZ0fP5ZAcCM4l35H1HYr1oB15PeHh0vmDqDvaGrXzgZCOYH5
	 +H9H1UtH5dR3EIWeTDhbUDotHMWTgxHc2olVc5pQ/SGMJjKSVJYoWqxbN9qJi+JuR8SsY
	 HpPelT8oGZ7ySFc3/iWmPQIUOBRj2UogjFA5TRbwxNLTGaWvXwLAJyUwbDaoUstiyPSNg
	 7dtFAb9fcng5LK/mqMT6UQKRIUNyRJ2JG2X9oRaH4bLXNk8LPgyuNWmWAkvxRsUmyzMv9
	 YQ5AZ+0a7YjFYUnNkXCCcHrVTDNNRWOR9EH3jhXJa6rZeXZjA2nCC/FgkG6wUa5thUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619372;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OZjhVRrvdQ0WYGZ5YUZkRV1NPGrBKHDgHJnzgOw9t3I=;
	b=P0qFho+rG404yZYvbBKoVFEhMr774zyNOpc8p+LdN/yqylPSVqyoIbBr6i0lobHtU6Tw
	 YwMjHvP4/MoLirQWiuOvg/9K5orliuqq1q6bz3ug9D/s0VGjZkOeHddsOZ12Wf7QCpR4X
	 tTjMcq3bZe8FSrUnDahLlnIPFlbU0cf3bnt9sOQmIqTyhRN/NOB4/RLVqdfzXBng8Rn5N
	 YxLdqEQYGTldonNUq/JRkBCDEEAT9TMFYntUoVY000hQOCcB/Kfzbpd1OUr7k8MJVj0MS
	 n+LAoW9qPRSkF/MzIndgsgJFZAjs3DKnO/y2L+XqMkAEk7xq8kQb1FU7yuK1xV0+PAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="y/Lq/vkf";
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67EB4606A683
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 08:29:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67EB4606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y/Lq/vkf
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce4b60621f4so306447a12.2
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 00:29:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619372; x=1799224172; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OZjhVRrvdQ0WYGZ5YUZkRV1NPGrBKHDgHJnzgOw9t3I=;
        b=y/Lq/vkf2uuB2/4QPuNkfPsu73bFyvTJgxiXm4Ed0mhWwe7ZXj84rw5auFBZjClu38
         6NbPC5EQVjb2H8Vf3XYQI4tjXrGlIHTmaPBRw2vUPF0euJi0lhQcez4D2K1/pbKgICoX
         7L9B2J55vM0hWC5rl0E5TxdD19kZXbqE/3Rb2n9nXR8tGeP1Ht2L5HWN3d3cuxJCpG0M
         SlPU5VL8pYvi3tA0GuDyPSUI6JaJTLCBefX1WXzIHmTBI37F46ObC3E6BhVpIKyZb6pY
         h56wUy9DqZyG3cVJEoxMfoitxsZji9lGY/kKw2Og6XIugM8Bt5p3CBI2PsedihakzaxC
         pEJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619372; x=1799224172;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OZjhVRrvdQ0WYGZ5YUZkRV1NPGrBKHDgHJnzgOw9t3I=;
        b=hCXDYLlE8cAsuy91I7M2Xs7j/3iCeGfsJ+43zYoH0r8YlG2KsDcCfnDe5DeZ5L/UBm
         OFIu1mwj3rK32eI5K4x4XKIY26kYDhhQsPzs3aObg+bsMNU5gbjvAZyvyL/ut6Bhu5/W
         Jj2s/tS5OqWaVQedLQFfWNHRMkERsh2Ox8i/lDS1/e3t7alvwtPx8H1xCR+I7caGlfRx
         FP72FzyUPRX7JVgTyKCLwH1RFIQGvofQKpVw4IwnZIlucYREYY4YDXKei1khtJGG/KaN
         XdOBo0jDD9hI8QGJ5oayI2RdGaIfEXYjiQsQlkJn15uWJHjLGPzdP6TcTe231XQjFMm2
         A8aQ==
X-Forwarded-Encrypted: i=1; AL+hErEk8GtSDIzLop/XQ/FGRP34d2Yc03VAE5LjSQqYCq3XK/0Z6dQfJkBDcGvmSKFrg05XGj8TB4c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEihL3tRwEHe0qxE6laF/HcG04iowDRtZ0Jr83WHqCmo3Et3uE
	X48/6m2cxj9LoPzSDjVPdOWfNz+i02G280I6MAhaKIojRzNINOxMiwuf
X-Gm-Gg: AZFdTZdrEmixZLoBCdZ4bC7OdZNTFy1AsGSDq9AdeczMV0s5jeExpRb5KAiB6E2bNst
	EX1/+fn4TNVMpDHD7xILwmdtD2iemM1QP3hV4QKVqJBObvoB2SbASV2VK9JQSqdkmcxWlSZzVdS
	buqhj0kViwmdjQBz8caB+CGDCt14NDujPEcgmiadLQNEzowvubC/iHycSEq8FlJtoNwdgwSzDFv
	4qgGgF6uCWSu6N/nrRXPFyykhQEqScLKJNWeVPOySEPOoDvoE8P9W9AE/GjgV2rs5HNZpKzyZqH
	AdgAIb5CSx4L5M47gaBNesMlCb5LpESb5vGKcCA5EOCi61yyDV3qmnfjj6bY75D+t+0SxbHFZCL
	AWcckEZi6bFocjVA3KcfKhPC5mKjbINoPp99L63IGy+030foZKFL4XcwNK+WsKMegzkK1V7exMt
	MNVVue6+iRw/TwCfYjH10RRszKFH/uwWhuG7qxUnoZVgb5rYTLjHyJs1532YUhIKhv8jsm14b5w
	J682NmSZiqf44+WWQTL0MaZG6yf74S1NvtsY9MeStn6dmAhYL4w5oYhTA8Z0YvAouZz19tmkvt+
	+OaSlIYoTzJdrGTXbsHKEFF4oqBHwOe6FupJuZxNg8yqUVhHNXJOPl8LruldFl6ihFoj+hQfF/5
	fOjbZcfpk
X-Received: by 2002:a17:90a:d2d0:b0:3bc:74d:bab5 with SMTP id 98e67ed59e1d1-3bc074dbc70mr13989137a91.60.1798619371480;
        Wed, 30 Dec 2026 00:29:31 -0800 (PST)
Received: from localhost.localdomain ([182.69.132.232])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd376a0c2sm42059416a91.13.2026.12.30.00.29.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 00:29:31 -0800 (PST)
From: Arnav Garg <gargarnav2007@gmail.com>
To: sgarzare@osdev.it,
	bobbyeshleman@meta.com
Cc: mhal@rbox.co,
	decui@microsoft.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	stable@vger.kernel.org,
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev,
	linux-hyperv@vger.kernel.org
Subject: [PATCH net] vsock: drop the transport of a failed connect() in listen()
Date: Wed, 30 Dec 2026 13:59:15 +0530
Message-ID: <20261230082915.47911-1-gargarnav2007@gmail.com>
X-Mailer: git-send-email 2.50.1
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

If connect() fails, the socket goes back to SS_UNCONNECTED but hangs on to
its transport. listen() is fine with that, so you can end up with a
listener that has vsk->transport and vsk->trans set.

The virtio receive path doesn't expect that. It skips the transport check
for TCP_LISTEN, and virtio_transport_space_update() uses vsk->trans as a
struct virtio_vsock_sock as long as it isn't NULL. If the failed connect()
went over virtio too, no harm done. But on a Hyper-V guest vsk->trans is a
struct hvsock, so a loopback connection to the listener takes tx_lock on
top of hvsock::vm_srv_id. That starts with the local port, so the lock
looks taken and the CPU gets stuck. Any local user can hang the guest.

Drop the old transport in listen(), same as connect() already does when it
switches to a different one. listen() after a failed connect() still works.

Fixes: c0cfa2d8a788 ("vsock: add multi-transports support")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Arnav Garg <gargarnav2007@gmail.com>
---
I hit this on a plain Ubuntu 24.04 VM on Azure (7.0.0-1027-azure). One CPU
gets stuck in __pv_queued_spin_lock_slowpath(), under
virtio_transport_recv_pkt(), and about 30 seconds later the VM is off the
network. hv_sock and vsock_loopback weren't loaded beforehand, opening an
AF_VSOCK socket as a normal user pulled both in.

I haven't run the fix on Hyper-V yet, only on mainline, with a small fake
G2H transport that copies struct hvsock and hv_sock's init/connect. The
crash is gone there, vsock_test over loopback gives the same results as
before, and KASAN and lockdep are quiet. VMCI looks like it has the same
problem, but that's just from reading the code.

Michal's "vsock: enforce no-transport invariant for TCP_LISTEN sockets"
from September would have closed this too. This one is smaller, and doesn't
break listen() after a failed connect().

I used Claude for a lot of this (finding it, the patch, testing). I have a
reproducer and will send it to the maintainers off-list.

 net/vmw_vsock/af_vsock.c | 51 +++++++++++++++++++++++++---------------
 1 file changed, 32 insertions(+), 19 deletions(-)

diff --git a/net/vmw_vsock/af_vsock.c b/net/vmw_vsock/af_vsock.c
index 4d37980..6455707 100644
--- a/net/vmw_vsock/af_vsock.c
+++ b/net/vmw_vsock/af_vsock.c
@@ -575,6 +575,27 @@ static void vsock_deassign_transport(struct vsock_sock *vsk)
 	vsk->transport = NULL;
 }
 
+/* Drop the transport left by an earlier connect() so the socket can be reused.
+ * The binding is kept. Must be called with the sock lock held.
+ */
+static void vsock_drop_transport(struct vsock_sock *vsk)
+{
+	struct sock *sk = sk_vsock(vsk);
+
+	if (!vsk->transport)
+		return;
+
+	vsk->transport->release(vsk);
+	vsock_deassign_transport(vsk);
+
+	/* transport's release() and destruct() can touch some socket state,
+	 * let's reset these fields to have a clean state.
+	 */
+	sock_reset_flag(sk, SOCK_DONE);
+	sk->sk_state = TCP_CLOSE;
+	WRITE_ONCE(vsk->peer_shutdown, 0);
+}
+
 /* Assign a transport to a socket and call the .init transport callback.
  *
  * Note: for connection oriented socket this must be called when vsk->remote_addr
@@ -663,25 +684,11 @@ int vsock_assign_transport(struct vsock_sock *vsk, struct vsock_sock *psk)
 	 */
 	mutex_unlock(&vsock_register_mutex);
 
-	if (vsk->transport) {
-		/* transport->release() must be called with sock lock acquired.
-		 * This path can only be taken during vsock_connect(), where we
-		 * have already held the sock lock. In the other cases, this
-		 * function is called on a new socket which is not assigned to
-		 * any transport.
-		 */
-		vsk->transport->release(vsk);
-		vsock_deassign_transport(vsk);
-
-		/* transport's release() and destruct() can touch some socket
-		 * state, since we are reassigning the socket to a new transport
-		 * during vsock_connect(), let's reset these fields to have a
-		 * clean state.
-		 */
-		sock_reset_flag(sk, SOCK_DONE);
-		sk->sk_state = TCP_CLOSE;
-		WRITE_ONCE(vsk->peer_shutdown, 0);
-	}
+	/* This path can only be taken during vsock_connect(), where we have
+	 * already held the sock lock. In the other cases, this function is
+	 * called on a new socket which is not assigned to any transport.
+	 */
+	vsock_drop_transport(vsk);
 
 	if (sk->sk_type == SOCK_SEQPACKET) {
 		if (!new_transport->seqpacket_allow ||
@@ -1994,6 +2001,12 @@ static int vsock_listen(struct socket *sock, int backlog)
 		goto out;
 	}
 
+	/* A failed connect() leaves its transport assigned. Listeners must not
+	 * have one: packets for them can arrive from any transport, which would
+	 * then misinterpret vsk->trans.
+	 */
+	vsock_drop_transport(vsk);
+
 	sk->sk_max_ack_backlog = backlog;
 	sk->sk_state = TCP_LISTEN;
 
-- 
2.50.1 (Apple Git-155)

