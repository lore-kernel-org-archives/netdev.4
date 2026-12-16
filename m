Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426159;
	b=PbQQJoEu/7TiQ78BmotMWb1M/F6uKRHWFknI91+ob9NHTVC5ak4KKzcb5u6k8Pj619jM
	 73pkgfpAbow4tRbDW2gXjEAJajg+i0sZAxGgOlb719n9cH4B6vwkRy76G2R7rsylaU5sZ
	 QCldHqfC8FBI8+8m5QJX8+bUomIfublMig+zHoNeMy/xV7vmZU7QvIPm0zpWhEU8ti1YT
	 UusoE3z+owlqmPMeh2Ndf7/e7xntCSd1GcQBJdrZH46kyhWS8OC5silE8+WpTTazJxaGO
	 JLulzNZHJt3p9AwXknnOszjAiAHtEeYGDDbnP9mmPCV57GMG2kPvzVp5eDGAv6um50A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426159;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZQ3p4A38R1esdKSavu/hFj8FUo3+NbssWHIb6eAzOEs=;
	b=h/sJbrgIWZbh2eUSBzZ9dkHkFWw+3LHaj0gQ9SXWvaaygSdxUDJUa64agoTLl7EtHnjs
	 6xAZkcOhf9PsNFnbS0Cgo7g1Ui/NF7HRMZZwhIkenOjuIR4D/6u8ghaAUdC4l+cnGNMZq
	 Vr10K1eTviqT+88to7o6NqRz9CsU6sBv1+rti5yiP9r9bzzNKTwSvtsk8sfd6C2M4ysaI
	 KNJWbjN9KI3gkV1SQwaMdIkB/VWRS8fg5Dk24nyxP0KHJ7GJqnN3o2cZ6dBLI5dTrd3AQ
	 Ao7kklGUaZ7P8X4U+dRH8GvRjSE1J7osBLbdGDpotzmEm7ma2ZhNte8Vi9OqrDWBWLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ossq01cp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18928606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 13:02:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ossq01cp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3F161F00936;
	Wed, 16 Dec 2026 13:02:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797426158;
	bh=ZQ3p4A38R1esdKSavu/hFj8FUo3+NbssWHIb6eAzOEs=;
	h=From:To:Cc:Subject:Date;
	b=ossq01cpE18ef6GkBGAyeULfYhbqhQEOxqB0gsu5wNON9BmTMcN49X284X+mjuv8a
	 v9vVwbqqLbHRqYQZsy2fRcUHg3Ps5Ya+aXgFZmLs7kRucnII6kgBsDGu/KPoKzt5+B
	 1/oOgB0H1srgyNCz+/IT5SRtpxxN1YL/26dHd//DHw+Rj73W503n4zRcvI/uaW3kiG
	 dUtucpTEi8r7+cRQaajPz7PEPwTOyuA5l7SAzPU3fXCKC2EaWQVIAmgZwaFu05E3/e
	 Z02ODUyzfEXz16EExrLDBWHthTCh4/9bXZSqhQnHOf207yTYzlB1dyVPtggHkKSqD6
	 3+csoJQLNqgfA==
From: Eric Dumazet <edumazet@kernel.org>
To: "David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Neal Cardwell <ncardwell@google.com>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Eric Dumazet <edumazet@kernel.org>,
	Manas <manas@hacktron.ai>
Subject: [PATCH net] tcp: do not grow skbs past sk_gso_max_size in tcp_write_xmit()
Date: Wed, 16 Dec 2026 14:02:34 +0100
Message-ID: <20261216130234.222068-1-edumazet@kernel.org>
X-Mailer: git-send-email 2.53.0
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

TCP_SKB_CB(skb)->tcp_gso_segs is a 16bit field. This is fine as long
as skbs in the write queue are not bigger than GSO_MAX_SIZE, which is
65535 * TCP_MIN_GSO_SIZE: Even if MSS shrinks to its minimal value
after the skb was built, tcp_set_skb_tso_segs() can not compute
more than 65535 segments.

tcp_sendmsg() honors this through tcp_xmit_size_goal(), and
tcp_skb_shift() has an explicit check.

However, tcp_write_xmit() can call tcp_grow_skb() to grow the skb
at the head of the write queue up to cwnd_quota * mss_now bytes,
where cwnd_quota is capped by tcp_tso_segs(). The later is only
bounded by sk_gso_max_segs: tcp_tso_autosize() returns at least
sysctl_tcp_min_tso_segs segments, and ca_ops->tso_segs() can return
anything, regardless of sk_gso_max_size.

With a big MSS (loopback) and tcp_min_tso_segs set to 10, the head skb
can thus grow to 524288 bytes. If MSS is then lowered to 8 bytes
(TCP_REPAIR_OPTIONS setting mss_clamp to 48, timestamps and three
SACK blocks), tcp_set_skb_tso_segs() computes 65536 segments and
stores zero in tcp_gso_segs. The next tcp_write_xmit() then hits
BUG_ON(tcp_skb_pcount(skb) <= 1) in tcp_tso_should_defer(). [1]

All of this can be done from an unprivileged user namespace,
tcp_min_tso_segs being a per netns sysctl.

Even without the overflow, such skbs exceed the device gso_max_size
(or gso_ipv4_max_size) and have to be segmented in software.

Cap the size tcp_write_xmit() wants to reach to sk_gso_max_size.
This is only done if more than one segment is wanted, because
sk_gso_max_size is not set for sockets that can not use GSO.

Also add a DEBUG_NET_WARN_ON_ONCE() in tcp_set_skb_tso_segs()
to catch other offenders.

The report came with a reproducer, but does not state how the issue
was discovered. I ran the reproducer in a VM (virtme-ng, unmodified
kernel, no error injection): without the tcp_write_xmit() change, it
triggers the new DEBUG_NET_WARN_ON_ONCE() then the BUG below. With
the full patch, the reproducer completes without any splat.
Kernel selftests were not run.

[1]
kernel BUG at net/ipv4/tcp_output.c:2545!
Oops: invalid opcode: 0000 [#1] SMP NOPTI
CPU: 5 UID: 1000 PID: 880 Comm: poc Tainted: G        W           7.4.0-rc6+ #4797 PREEMPTLAZY
RIP: 0010:tcp_write_xmit+0xee2/0x19c0
Call Trace:
 <TASK>
 __tcp_push_pending_frames+0x37/0xd0
 do_tcp_setsockopt+0xd8f/0xee0
 do_sock_setsockopt+0xc2/0x1c0
 __sys_setsockopt+0x8f/0x100
 __x64_sys_setsockopt+0x1f/0x30
 do_syscall_64+0x91/0x550
 entry_SYSCALL_64_after_hwframe+0x76/0x7e
 </TASK>

Fixes: 8ee602c63520 ("tcp: try to send bigger TSO packets")
Reported-by: Manas <manas@hacktron.ai>
Signed-off-by: Eric Dumazet <edumazet@kernel.org>
---
 net/ipv4/tcp_output.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/net/ipv4/tcp_output.c b/net/ipv4/tcp_output.c
index aebf26a86863b0d3cb33e4d09d3f5491c4046fa2..a69dd5bb8cfd277478232e48e502ce06d84a7528 100644
--- a/net/ipv4/tcp_output.c
+++ b/net/ipv4/tcp_output.c
@@ -1824,6 +1824,8 @@ static int tcp_set_skb_tso_segs(struct sk_buff *skb, unsigned int mss_now)
 	}
 	TCP_SKB_CB(skb)->tcp_gso_size = mss_now;
 	tso_segs = DIV_ROUND_UP(skb->len, mss_now);
+	/* TCP_SKB_CB(skb)->tcp_gso_segs is 16 bits. */
+	DEBUG_NET_WARN_ON_ONCE(tso_segs > U16_MAX);
 	tcp_skb_pcount_set(skb, tso_segs);
 	return tso_segs;
 }
@@ -3084,7 +3086,15 @@ static bool tcp_write_xmit(struct sock *sk, unsigned int mss_now, int nonagle,
 				break;
 		}
 		cwnd_quota = min(cwnd_quota, max_segs);
-		missing_bytes = cwnd_quota * mss_now - skb->len;
+		limit = cwnd_quota * mss_now;
+		/* tcp_min_tso_segs or ca_ops->tso_segs() can ask for more
+		 * than sk_gso_max_size bytes. Do not build such skbs:
+		 * GSO_MAX_SIZE is 65535 * TCP_MIN_GSO_SIZE, so that
+		 * tcp_gso_segs (16 bits) can not overflow if MSS shrinks.
+		 */
+		if (cwnd_quota > 1)
+			limit = min(limit, sk->sk_gso_max_size);
+		missing_bytes = limit - skb->len;
 		if (missing_bytes > 0)
 			tcp_grow_skb(sk, skb, missing_bytes);
 
-- 
2.53.0

