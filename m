Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796470150;
	b=dJo1B0dmJkedhMA05Q5ZuIUi4TWUoNfS+WZm36vDKxZ57ZA9kW5dJnGplK6A2B2NjvkG
	 6+eWI5DLpzJKYmxVxKVRF+IV3cq9PuZrZ5sSITjCbODYEDpVfy+ryXTigsGbvY31qvNPJ
	 y0/sIuXV/ueCFjxKT0Iq7f7ZFEvbr8LhNoVa08f2PzjyF3Mfxi8DbOS4pHCBmLtA5k+pp
	 dkyFk9NDh+Ia8RsyROAp6PSRXAl1wPLaqqPfYMH5W24FlIamDdwnvlst06Wl6pGU0DK1d
	 XvcOIBZq3vzsm2YVRzi2WUxEvB1EgJl+hckh1miX5Qp0DEaPttBr85rvzvDlVsKGXvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796470150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=8uUY2ZRtbrjpSPlE3WOBef8ofDAY5ijh7Nw7MZgfs/U=;
	b=OiSEGi0E87DE/0kDItw4UNr+qiYNb+55qkb6SaD3mHoYsoReDwiBE20d+5B8TDTZ+svw
	 KY5v58qF2YClpPpV/cRGs6r5+0bwpg9UlEI32HRFhhk/zCz5nNJPiF5rhbTQkcoAIE0+E
	 NZHPUWkomhcFBnjjmRjl/CnODhxJCP3vm85hnxrdHU9k7HxVdzEh0H6h8hAQKQ/mOOEw7
	 rDN8534c4h17By2JgOBfR3IXIGP7JOGdLogyoUgTnyYPSgU5hTDnbIkut1o8RfAJoRDPD
	 CP0O5EsmQvCXawG3ZkU3NNoalb6bId3TF6Vcg6zV3Wxux8Kpyub/thD+9VG+Q/7IZDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=c44iu0oO;
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86C17606A322
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 11:29:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86C17606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=c44iu0oO
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f14314e32eso13314355ad.1
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 03:29:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796470150; x=1797074950; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8uUY2ZRtbrjpSPlE3WOBef8ofDAY5ijh7Nw7MZgfs/U=;
        b=c44iu0oOI3phxxzkHaXz5ID74ewze0vOAL6Q+I+4TmL4uF3lmAXloYllNf4KyZa1K/
         VTGkLeWV39rJ0l3Qx8SVN8kUdacuZv2bvD7VeFsi9ME4FtUzrMOLdC1GixsxdSSBP4kj
         agCXpEEVEppLB975CFckDAeH5fo6sKJ6AIoMjK/hP2x3lyPZ7J9CYWe/X/HoOUysZ4Bo
         HKYeu1/J0s2jOweozenCGNz0N4/46XTvfeqlV/rXd1C8ZG4gVKz4xYJ+nyTCg+JOd9g6
         1dra1e8+4PMr9ncCsmgh3K/C8F4z9o8bL9Q6vE0TvB0aUUuZz8a9VepY3NEtRJxRwAF0
         dbog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796470150; x=1797074950;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8uUY2ZRtbrjpSPlE3WOBef8ofDAY5ijh7Nw7MZgfs/U=;
        b=ecgZt7Xqe7mPyqdFvhKIF0kZsR8uEFv2S8Iusq8i/qYTGLNXakfglG3wKocpugU46J
         q7wpbTFAwPfQsr/GvDJfaHv2tOeYnsXI3+pr7z7cE8zY6gxJS9temcUh2L5oIqCH4NIS
         tMY+hE3l57U2su/DmF3eDp6jxDO7yXm1br5QZRCBrz2Lbq1qs2wrFYhHbg1PTopH2AFu
         vKjKsbuJ6J24+HRvR1XXTmdV3etUmRVZYGNP8n9drhzSHMhgdPnXNz928+eUm2UKNluF
         xYN61qu7rZweQQ+LM8aTavzBAiW0iNwRufEUM/U5MJbqd+c15+QmBPNvN0BsMbcfGovU
         Y7dQ==
X-Forwarded-Encrypted: i=1; AL+hErG4llXRbQClKOLgktOfkwtZQvB8dI0FQYFsk7y+kqETgwR06aDuVxyEXoqb6Hs8dFXX8syStho=@vger.kernel.org
X-Gm-Message-State: AB4q+uEOCX7x8sT4VX5TCE5YZureMdRzEo9qVsY9KQsrYpuNMnZvFNS9
	u0Wpj1z6JbRyGiIHmINL04oXXI5LxXIg4yx3PYoPc6lDycr2ly5zmYQ0oi/x8Ew9xiN+ImHDTst
	lbqEt2Q==
X-Received: from plblc15.prod.google.com ([2002:a17:902:fa8f:b0:2f0:b53b:eaa2])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:1a2d:b0:2e8:1929:c8e4
 with SMTP id d9443c01a7336-2f1ba24f434mr44608365ad.60.1796470149402; Sat, 05
 Dec 2026 03:29:09 -0800 (PST)
Date: Sat,  5 Dec 2026 20:28:54 +0900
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
Message-ID: <20261205112906.1410872-1-kuniyu@google.com>
Subject: [PATCH v1 net] tcp: Don't queue skb to listener's backlog.
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, Kuniyuki Iwashima <kuniyu@google.com>, 
	Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

When SYN processing races with shutdown() for a listener
transitioning to TCP_CLOSE followed by listen(), skb could be
put into the backlog and processed later.

Since the cited commit, tcp_add_backlog() calls tcp_cleanup_skb()
and strips skb_dst(skb) to avoid costly refcounting.

However, icsk->icsk_af_ops->conn_request() requires skb_dst()
for broadcast/multicast checks, triggering NULL ptr deref below. [0]

Let's drop skb for (ex-)listener in tcp_add_backlog().

Note that the listener is not designed to use backlog (e.g.
rcu_dereference() in tcp_v[46]_cookie_check()) so we cannot
drop skb in ->conn_request() by checking !skb_dst(skb).

We can remove RCU/BH protection around ->conn_request() later
in net-next, which was added by commit 449809a66c1d ("tcp/dccp:
block BH for SYN processing") and commit 1ad98e9d1bdf ("tcp/dccp:
fix lockdep issue when SYN is backlogged").

[0]:
Oops: general protection fault, probably for non-canonical address 0xdffffc000000001b: 0000 [#1] SMP KASAN NOPTI
KASAN: null-ptr-deref in range [0x00000000000000d8-0x00000000000000df]
CPU: 24 UID: 0 PID: 972 Comm: a Not tainted 7.4.0-rc5-00307-ge9d78fc6741a #11 PREEMPT(lazy)
Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.17.0-debian-1.17.0-1 04/01/2014
RIP: 0010:tcp_v6_conn_request (./include/net/ip6_route.h:276)
Code: 89 f8 48 c1 e8 03 42 80 3c 20 00 74 08 4c 89 ff e8 a3 bf b5 fd 4d 8b 3f 49 83 e7 fe 49 81 c7 d8 00 00 00 4c 89 f8 48 c1 e8 03 <42> 0f b6 04 20 84 c0 0f 85 ea 01 00 00 41 83 3f 00 78 4f 4c 8d b3
RSP: 0018:ffff88811320fcc0 EFLAGS: 00010206
RAX: 000000000000001b RBX: ffff8881145e1f80 RCX: dffffc0000000000
RDX: ffff8881105e2b64 RSI: ffff888110528368 RDI: ffff8881145e1f80
RBP: ffff8881145e1f92 R08: ffff8881145e2057 R09: 0000000000000000
R10: ffff8881145e2048 R11: ffffffff83ddfdd0 R12: dffffc0000000000
R13: ffff8881105e2a40 R14: ffff888110528368 R15: 00000000000000d8
FS:  00007f7edb9c16c0(0000) GS:ffff888193398000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007f7edb9c0f78 CR3: 000000010be3a002 CR4: 0000000000370ef0
Call Trace:
 <TASK>
 tcp_rcv_state_process (net/ipv4/tcp_input.c:7292)
 tcp_v6_do_rcv (net/ipv6/tcp_ipv6.c:1656)
 __release_sock (./include/net/sock.h:1195)
 release_sock (net/core/sock.c:3946)
 inet_listen (net/ipv4/af_inet.c:251)
 __x64_sys_listen (net/socket.c:2001)
 do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
 entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
RIP: 0033:0x7f7edcac05eb
Code: 14 25 28 00 00 00 75 0c 48 81 c4 a0 00 00 00 5b 41 5c 5d c3 e8 56 b2 00 00 66 0f 1f 44 00 00 f3 0f 1e fa b8 32 00 00 00 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 8b 0d dd 77 0f 00 f7 d8 64 89 01 48
RSP: 002b:00007f7edb9c0de8 EFLAGS: 00000246 ORIG_RAX: 0000000000000032
RAX: ffffffffffffffda RBX: 00007f7edb9c1ce4 RCX: 00007f7edcac05eb
RDX: 000000000000002a RSI: 0000000000000080 RDI: 0000000000000006
RBP: 00007f7edb9c0e50 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000021
R13: 00007ffcacd6f3a0 R14: 0000000000000000 R15: 00007ffcacd6f4a7
 </TASK>
Modules linked in:

Fixes: ade9628ed049 ("tcp: drop dst in tcp_add_backlog()")
Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
---
Found by LLM
---
 net/ipv4/tcp_ipv4.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/net/ipv4/tcp_ipv4.c b/net/ipv4/tcp_ipv4.c
index 8aa52376cf0a..b32609989d2a 100644
--- a/net/ipv4/tcp_ipv4.c
+++ b/net/ipv4/tcp_ipv4.c
@@ -1931,6 +1931,11 @@ enum skb_drop_reason tcp_add_backlog(struct sock *sk, struct sk_buff *skb)
 
 	tcp_cleanup_skb(skb);
 
+	if (unlikely((1 << sk->sk_state) & (TCPF_LISTEN | TCPF_CLOSE))) {
+		bh_unlock_sock(sk);
+		return SKB_DROP_REASON_TCP_CLOSE;
+	}
+
 	if (unlikely(tcp_checksum_complete(skb))) {
 		bh_unlock_sock(sk);
 		trace_tcp_bad_csum(skb);
-- 
2.56.1.915.g69d5ec7298-goog

