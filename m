Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796517067;
	b=2tohjjCSVlxhkxW+IjC2tQ1x46zPEt/yQNUROEFNI6TqTEaaQQ897/WvZabQAOMZrK7Q
	 at0nKpcJd7qbFKEjne1VMgot2h6HoTwNM0aQia8pzVn5nBmFNQUhFyKDlMBoFbt1fVraM
	 h0V0pV9HeqKnEgxtG0f4DSFdk0pRPVECMnviHSsvF7xs7nHCZOgfafPlu4B+DjB5AVXGW
	 vWiJ4/l2aYSolLFdT/l4TxUHR7VmiPzKk0LVDriovSQ3FyviPcqctj5Kidl1tbtcvOseE
	 7XQGgqip7NvyW0s7qWxVlroTcD6cczLlczoVkoPvqGOO/C1EgT517hWVobDhz1KiZGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796517067;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=B2f+3AUXFgDe1YZuBaZxlVzb7mKMJgN/AuLdFeGieP0=;
	b=XxEdBMLoDH9XoQp5Mi3RO/ztHQZJpkM/6XsNjc4VeGx8Cn+QiaQ7LZWFxdMfgiHD4nTV
	 q7t4+IJx5yqOqXIjyubViBVlDamtEco2+laJlRCVcrwSMWtKpmoGQRBVq+jCL3y6CWXJH
	 CyvbrqHGEpxChQKbcIwmyDQKUFGPEPiI9x3/h3fIRbfkxP8ooD6dgCf5VST9jb/mQ08gR
	 GysEsuorA4jPuLi6LhVW9QhZRJ8EqpyU8sNpU8pkxpIqA+TDPVTxWVPMhStDK1LGpiz6E
	 BEBU5XkV6yfVVkWwPvTXyKTVkkKTYtR6Gr2LnG5q1wcgUaHcwALJyTj5muGL7gn1e/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=R7pY9NZI;
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC128606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 00:31:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC128606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=R7pY9NZI
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0ac2d8225so18360125ad.3
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 16:31:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796517066; x=1797121866; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B2f+3AUXFgDe1YZuBaZxlVzb7mKMJgN/AuLdFeGieP0=;
        b=R7pY9NZIPyMNqk+9WEXQ0Lz441wuNeNMe6+QIRYojzgrAxPF4Tq/LCB1qgVqhO2+c7
         7rXZCRI9QnwkNJ1g2vGcfyZdTr7mS58NQEdlC6EWwCYPmNZjjGEyHGYXUr1gRRQ/RefS
         PU3oNv7dmbWXrCuMpji9QWr599g6UcnMs8ZJYTn7+U6nQk2yucFmpmzyBgmAJsLMvlJh
         Euq1RtxwBNc0N6kXT0kqPfMB777vgBmRYeZfrqCrfNxEFav5xWZCoSEAkfQIZ+Y3bIcp
         J/gv2jKas9yP7bxon4A0dmL+AqSVAP2zgvx7YoPM8pAAr0iWKPQXPB1gSzG8qr8+TS6n
         3v3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796517066; x=1797121866;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B2f+3AUXFgDe1YZuBaZxlVzb7mKMJgN/AuLdFeGieP0=;
        b=veNPQQWcHM4gAq9VyKa5fpHDQFcmSN9vwf2d0ZfU0qS2UoKB6qGJEQUKevLSuuTSBf
         SbC3PMKMEdAtYMODkbwj88PQ8Yp/PjqqCTyFs4KHDTpH5OmkkWcX49Cuq+Tafk05mjaK
         C/BkVsTP1WKKV0MOQA9oPV7sed/1GRNDIeNQYPnz6MAxY3SJybfKitBZIM6dMW2KshG0
         8hN+dMKNP8Ixmbvl+Svk2ZPCpkXpImcm4TzIU4cYTqb9yIDyz4qBlly8qO3mDUHdvOiH
         Ko65NNjygHNAxDu7kagHTFilCUpKFfNj1xSVyXxLSviNLgYoJzy21TF2SwUV6Ys7dAxd
         7sQg==
X-Forwarded-Encrypted: i=1; AL+hErF7hMHBKlH0T3rdymLta3zj0jToH6lYLLbFHiznLYB2gLqXA85CRBHYB4fEjWeYqxVrpr7tOoo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdutuddRW87npSi/R0CKrtYfciYZlula0UDnqy2pixY8R1Gws2
	qugoPYNOVxQXZqdtivzNspQE4jHLDlMOJifY1i+AP2/8UCpqK1lxTygcP3ckceeXZqRDwDIF3YQ
	uGC8bWQ==
X-Received: from plwg11.prod.google.com ([2002:a17:902:f74b:b0:2ef:d037:6013])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:2f83:b0:2e9:740c:36c
 with SMTP id d9443c01a7336-2f1ba1e6b64mr59002215ad.41.1796517065620; Sat, 05
 Dec 2026 16:31:05 -0800 (PST)
Date: Sun,  6 Dec 2026 09:30:46 +0900
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206003057.947812-1-kuniyu@google.com>
Subject: [PATCH v1 net] tcp: Initialise sk->sk_user_frags with XA_FLAGS_LOCK_BH.
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, Mina Almasry <almasrymina@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

tcp_xa_pool_refill() calls __xa_alloc() with GFP_KERNEL under
xa_lock_bh(&sk->sk_user_frags), and the same applies to
__xa_cmpxchg() in tcp_xa_pool_commit_locked().

When __xa_alloc() or __xa_cmpxchg() reaches __xas_nomem(),
gfpflags_allow_blocking() returns true.

Then, the lock is released with xas_unlock_type(), and memory is
allocated with kmem_cache_alloc_lru(), which may sleep.

However, sk->sk_user_frags is not initialised with XA_FLAGS_LOCK_BH,
so xas_unlock_type() does not enable BH, resulting in the splat
below. [0]

Let's initialise sk->sk_user_frags with XA_FLAGS_LOCK_BH.

[0]:
BUG: sleeping function called from invalid context at include/linux/sched/mm.h:322
in_atomic(): 1, irqs_disabled(): 0, non_block: 0, pid: 9368, name: ncdevmem
preempt_count: 200, expected: 0
CPU: 194 UID: 0 PID: 9368 Comm: ncdevmem Tainted: G S                  7.4.0-rc5-00307-ge9d78fc6741a #1 PREEMPTLAZY
Tainted: [S]=CPU_OUT_OF_SPEC
Hardware name: Google, BIOS 0.20260724.3-6 09/11/2026
Call Trace:
 <TASK>
 dump_stack_lvl (lib/dump_stack.c:120)
 __might_resched (kernel/sched/core.c:9250)
 kmem_cache_alloc_lru_noprof (include/linux/sched/mm.h:322 mm/slub.c:4673 mm/slub.c:5011 mm/slub.c:5066)
 __xas_nomem (lib/xarray.c:341)
 __xa_alloc (lib/xarray.c:2013)
 tcp_recvmsg_locked (net/ipv4/tcp.c:2496)
 tcp_recvmsg (net/ipv4/tcp.c:2957)
 sock_recvmsg (net/socket.c:1154)
 ____sys_recvmsg (net/socket.c:2933)
 ___sys_recvmsg (net/socket.c:2978)
 __x64_sys_recvmsg (net/socket.c:3011)
 do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
 entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
RIP: 0033:0x473802
Code: 18 41 8b 93 08 03 00 00 59 5e 48 83 f8 fc 75 1a 83 e2 39 83 fa 08 75 12 e8 1b ff ff ff 0f 1f 00 49 89 ca 48 8b 44 24 20 0f 05 <48> 83 c4 18 c3 66 0f 1f 84 00 00 00 00 00 48 83 ec 10 ff 74 24 18
RSP: 002b:00007ffe52c85930 EFLAGS: 00000202 ORIG_RAX: 000000000000002f
RAX: ffffffffffffffda RBX: 0000000000000000 RCX: 0000000000473802
RDX: 0000000002000000 RSI: 00007ffe52c85a50 RDI: 0000000000000008
RBP: 0000000000000000 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000202 R12: 0000000000000000
R13: 00007f6f13cde010 R14: 0000000000000007 R15: 00000000004d9480
 </TASK>

Fixes: 8f0b3cc9a4c1 ("tcp: RX path for devmem TCP")
Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
---
Found by LLM
---
 net/ipv4/tcp.c           | 2 +-
 net/ipv4/tcp_minisocks.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
index 80de376a9d2e..0754e31a545d 100644
--- a/net/ipv4/tcp.c
+++ b/net/ipv4/tcp.c
@@ -476,7 +476,7 @@ void tcp_init_sock(struct sock *sk)
 
 	set_bit(SOCK_SUPPORT_ZC, &sk->sk_socket->flags);
 	sk_sockets_allocated_inc(sk);
-	xa_init_flags(&sk->sk_user_frags, XA_FLAGS_ALLOC1);
+	xa_init_flags(&sk->sk_user_frags, XA_FLAGS_ALLOC1 | XA_FLAGS_LOCK_BH);
 }
 
 static void tcp_tx_timestamp(struct sock *sk, struct sockcm_cookie *sockc)
diff --git a/net/ipv4/tcp_minisocks.c b/net/ipv4/tcp_minisocks.c
index 934012cdac27..6dc8b924d5e9 100644
--- a/net/ipv4/tcp_minisocks.c
+++ b/net/ipv4/tcp_minisocks.c
@@ -665,7 +665,7 @@ struct sock *tcp_create_openreq_child(const struct sock *sk,
 
 	__TCP_INC_STATS(sock_net(sk), TCP_MIB_PASSIVEOPENS);
 
-	xa_init_flags(&newsk->sk_user_frags, XA_FLAGS_ALLOC1);
+	xa_init_flags(&newsk->sk_user_frags, XA_FLAGS_ALLOC1 | XA_FLAGS_LOCK_BH);
 
 	return newsk;
 }
-- 
2.56.1.915.g69d5ec7298-goog

