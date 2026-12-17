Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536715;
	b=pxq/Uy6psH0P9FomaXuh23QuUuYaphup+sya4Ks4HyxCbDPOmdGb4xC53CwZ6+G2WFVB
	 uYFruM+JsIF2tTJr8+NG4AIUPolx0pKcZPAjBLScghb54hSoz/qAADGl7gf5j/ZNTzDmw
	 Qc4Vsxsi7QVOD9+B/bAFiaUrkbB8+G+qTf0NgnuSxl/QL/VGDixc0eZe0puBEzDevg4tJ
	 VR8DNu/J8kt9ckSS/9dMPLizRUjZ3BpJy/mYm43Nh8VN1JlRFKK+j6mnKjO5nsYuaod+s
	 l5vVxOjfVD5W9pJU6BrDhZ8yIwO+aoQ8204/zMhfQuW3YKtumkz6LnyxUjDd+s6PN0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CPFBYS+GcpfvtmSu0tQbJtSRUzVtyuFsiYZanA5LLeQ=;
	b=HPJaopZhkarlNR3H3yvyAGb2v+KPiTkGaPf2FrWote3+IANgJawJBOTrdQPuCJOkek1c
	 8ufiJeXC8zowmtx6C58JE0VNG7hXiVo7w40Z2/iiev0QPc099CRPwdBBjELO18+L5J4yV
	 UD5yuRev/BrfHNx5IIBNLB/g0WW0JvXEWA1t/VEy2hsqts+fR8xM/PtsO+VQvwYm+ODpb
	 2ioOzzscVdezglROxttfhejhamxh58zhYAVl3e5dqJ9Q3YjvtxEhEEEnpUTi/N4JE2Pzm
	 r3k9rdcSjfH4LgaN77isTdFRRP5O8vyi0qRPPQjkfNmr4ZeFgB9Zv8CiwnX/UBF2QcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vJ8xwDv8;
	arc=none smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96AD1606A32E
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 19:45:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96AD1606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vJ8xwDv8
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b4d6981c67so9611497b3.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 11:45:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797536713; x=1798141513; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CPFBYS+GcpfvtmSu0tQbJtSRUzVtyuFsiYZanA5LLeQ=;
        b=vJ8xwDv8UgjxzbQyw0PCi1c87OTkYw/MSoY/1MH6/ClY7RDGu9q4E7oJ1rYudwWB0o
         O8WQPHxsPN0qwO7FXQGkeVangyrskFbZNNj1eqXjsHugv/fUeneo5tKpjBRKU8kYHrfj
         +03csEGYxdDRAaAybSLdF7tcppSjo+Ng21gJoSp8M1w52+UJCOR88PwM2InYQ1o/b6Qi
         WjfU0xrfj0t4F587iMLOFSfYvamu04HAsC1gzr/LwjRenUDHsU7O3WgUEsD2XR8ZG4Eb
         q55EOd344AiAuVR7YsqmLRjSN6xoiZflSYTngAOKoGkFZaXjeGMBxcQswwTaYhPtFOys
         dXkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536713; x=1798141513;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CPFBYS+GcpfvtmSu0tQbJtSRUzVtyuFsiYZanA5LLeQ=;
        b=k0wUQxSIZZqRKwDazAJAH6IwmegypyWX8PprlmoswuO5juNDI0ABOc6Ss6Pb4rzNqE
         6wDDKyUn3b7p6q9zX/yd/rDtJYUCExISePI+wfIAtOpYK++/haf/V3yBSEB1GKSMU7BC
         BhTFlM2heKDr9ScqpRaXO/cPpOwcHLbCH0jmte0AXCYqiX4aLRdnQEyATut/GoLxeGoP
         5DkQWZ+IARb7DN+24dQxY5T79nD/U+UMspVzds7niIvaiHmIvL5luJpT1pNMNVZVHdYL
         r6eFh2cJJXmbf6qyhu+Z4M566xLRm4373rTjYVGX0ETMGvOgv7efa4/S3BQKOTyJcVvo
         k2xA==
X-Forwarded-Encrypted: i=1; AL+hErEsKHS5C1bUW/Z0e+hqCwuxOtw9cx3FEMIkzB7CREHYZaezvDE0zvo8k0neFo/UOjxKJsD5L7c=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4MAPWQpXMmjwKwPBj2atKJRAe0jkJIngQTNStex4fyB6lPnck
	DX83hcqGsW0/mTI8ziR+i+NV8w3LgaLynfGU/baj88c31TblMlSJKg6E
X-Gm-Gg: AZFdTZeFzcV9DrFRv4c5JB5zXGM3edjFUTxmq3v/iAFKweHmYPzFNNOajcTZXqC+8rE
	dY6xgmyg5F5j1IdjjLycO8aMcZZqq1F9Wx9Z5ej0C/Ls/ugrZ5O54tKqQtsZ794SZ8sXyZFQmsl
	ShnFb+pIj4q/GdjnKGSO4Uuj5RUMBCRoWabmKpgCwprW/yi1x+W3JAUB6SdIlsBZHG2NevfJUDs
	HY5hVt7P3ZrjeCLto7CX3cbKg1lOZRESEl21B4r15lUnLnwiaZs+NYGHMABAxJq7DNBduF3q8xI
	xBrimy1yf+jfZneFEEra1e88oTM0j5OwthqATd6/yBdsLg3AE7PE0Tks3FRyIrqMuafw5V3gEM2
	z+acHESvY0ha9V21gZ3UEWMkgpY+9LosCZRuc+e0S/fW2Jfgl0GrBxSd2JSeBeGhQmegInzyvtd
	JWfeamIZ8qbfdlyVhT9vxWxbbaFU4L8TtTUCzFjz8aUqQiDBbT4tFL0dysuIw9rAERPZ8latKFH
	7bjBL8fRF+rPk6ewAhFH493oihIYXhFx3AtpvEVtoOxz2zxz5N4m6xrf0GqM2nYXGyeOeW2yIc+
	THTkEHfl568AxefJXETRX5Zk6BtHHjesyqTSFs3HNhRDawadoMX2KU8ohwcCEpXyYB4z5Df0+T4
	C5VXS
X-Received: by 2002:a05:690e:488d:10b0:67c:cab:bd76 with SMTP id 956f58d0204a3-680bd5abe0emr1099064d50.72.1797536713420;
        Thu, 17 Dec 2026 11:45:13 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:f365:831f:ac17:62b6:1ba4:2d47])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68095361c8bsm3617913d50.5.2026.12.17.11.45.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:45:13 -0800 (PST)
From: Matthew McKeever <matthewmckeever767@gmail.com>
To: matttbe@kernel.org,
	martineau@kernel.org,
	geliang@kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	dcaratti@redhat.com,
	netdev@vger.kernel.org,
	mptcp@lists.linux.dev
Subject: [PATCH mptcp-net] mptcp: diag: do not dump a released subflow context
Date: Thu, 17 Dec 2026 14:45:00 -0500
Message-ID: <20261217194500.1004935-1-matthewmckeever767@gmail.com>
X-Mailer: git-send-email 2.43.0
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

inet_diag holds a reference on the subflow socket and fills its reply
outside the hash lock. tcp_diag_get_aux() samples icsk_ulp_ops, then
calls subflow_get_info(), which looks the subflow context up through
icsk_ulp_data under RCU.

The subflow can be closed in between. tcp_cleanup_ulp() then calls
subflow_ulp_release(), which releases the context with kfree_rcu() but
leaves icsk_ulp_data pointing to it. If a grace period elapses before
subflow_get_info() takes the RCU read lock, it reads the freed context
and copies its content to the diag reply:

  BUG: KASAN: slab-use-after-free in subflow_get_info+0x5ff/0x860
  Read of size 1 at addr ffff888003cc9864 by task poc_mptcp_diag/84
  Call Trace:
   subflow_get_info+0x5ff/0x860
   tcp_diag_get_aux+0x194/0x6e0
   inet_sk_diag_fill+0xa65/0x16c0
   sk_diag_fill+0xb8/0xf70
   tcp_diag_dump+0x120e/0x19b0
   __inet_diag_dump+0x15b/0x290
   netlink_dump+0x491/0x11a0
  Freed by task 0:
   rcu_free_sheaf+0x1a/0xf0
   rcu_core+0x549/0x17d0
  Last potentially related work creation:
   kvfree_call_rcu+0x1dc/0x390
   subflow_ulp_release+0x2a8/0x330
   tcp_cleanup_ulp+0x6f/0x130
   tcp_v4_destroy_sock+0x10b/0x440
   inet_csk_destroy_sock+0x15c/0x320
   __tcp_close+0x9d2/0xdc0
   __mptcp_close_ssk+0x372/0x1540

icsk_ulp_data cannot simply be cleared when the context is released:
the context of a listener is also used by the receive path under RCU,
without the socket lock and without a NULL check.

tcp_cleanup_ulp() resets icsk_ulp_ops right after having called
->release(), with the subflow socket lock held, and the other paths
releasing the context either clear icsk_ulp_data or run after
icsk_ulp_ops has been reset. subflow_get_info() already takes this
lock, so check icsk_ulp_ops there: once the lock is held, a NULL
icsk_ulp_ops means the context has been released and must not be
dumped.

Fixes: 5147dfb50832 ("mptcp: allow dumping subflow context to userspace")
Cc: stable@vger.kernel.org
Suggested-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Signed-off-by: Matthew McKeever <matthewmckeever767@gmail.com>
---
Notes:
 - Based on v7.4-rc7 (db76e4b3b62c).
 - A previous version, sent privately, cleared icsk_ulp_data in the
   release paths; it crashed in subflow_data_ready() when a listener
   was closed. This version only touches the diag code.
 - Tested with KASAN on rc7. To make the window observable, an
   msleep(50) was added in tcp_diag_get_aux() between reading
   icsk_ulp_ops and calling tcp_diag_put_ulp(), for the test only:
     rc7 + msleep, 20s:        649 KASAN reports
     rc7 + msleep + patch:     0 reports
     rc7 + patch, no msleep:   0 reports, subflow info still dumped
     rc7 + patch, listeners closed right after accept() while the
     client adds subflows, with parallel diag dumps, 120s: no crash
     (1.3M connections, 830k MP_JOIN SYN received)
 - mptcp-upstream-virtme-docker, auto-normal, rc7 + patch: the MPTCP
   selftests and KUnit tests pass.

 net/mptcp/diag.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/net/mptcp/diag.c b/net/mptcp/diag.c
index 70cf9ebce833..8edcaac0a680 100644
--- a/net/mptcp/diag.c
+++ b/net/mptcp/diag.c
@@ -30,7 +30,10 @@ static int subflow_get_info(struct sock *sk, struct sk_buff *skb, bool net_admin
 	slow = lock_sock_fast(sk);
 	rcu_read_lock();
 	sf = rcu_dereference(inet_csk(sk)->icsk_ulp_data);
-	if (!sf) {
+	/* icsk_ulp_data is not always cleared when the context is released,
+	 * but icsk_ulp_ops is, with the subflow lock held.
+	 */
+	if (!sf || !inet_csk(sk)->icsk_ulp_ops) {
 		err = 0;
 		goto nla_failure;
 	}
-- 
2.43.0

