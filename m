Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451293;
	b=m+phtf3Cp5FoPUB6dWHHo1D2TqkRHzPRSxVth7TKX4p26n+oicCcPuGNibPkXfeeNEX2
	 iYcOrod8OugJb6LV++33JaJDz8xDrNjtp3+F8/4iDKwdh12ZvRKL+PvtyJsSaRtK7Tjw1
	 GZQFNa3yjxDEO5Of8n/qZaZOkrvMJtBTwZ3sGd83feoywwCsSxTEkY+JcfHZUcn2aNPfp
	 iyTMD5R5n/eqQnEKdHkzsjrMdSWskqdPFbwxHg01GjDXcNxBDjhFdkWpGjnvZCW46b7oJ
	 5O8cGOA/YDcR4TT+YYNB1ChN7ToUAcQ97ab+8KKpeaDCC2wo4A76hXUiS8pKymu3s2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451293;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DHADYShYt0DSQjTgWFf9dIWeQw8wDlVAK6IaotBisR4=;
	b=Y8JJW1uL54qDoIRFnjY6wAlBx6lf/dRq3AN/YVNkmyw2trsI8mM+4fk8Ctc0fsE85jHI
	 f/bR65RV8PWUX2kNjMOBKllgf9UdUmB/WR4rOVIDag3y0jMUUF5FQly096ImaLnAe8oQc
	 XNRTPxPK4bMrh5mxaTiM25Nxfpw8hfuIyYwW712uOisI04YBgX9RcL2zHIcmyQheHxgqH
	 F0KOaIFmvWmZUnBp6fN8cIhPYrwJr/UbHbT0SACpHS6vuX53oxxSDIabdwfklkeS0Nvkc
	 I7/yqYZc0erkx2p8ywDrAOjqJUegiq6Ea80VHwymHfupRMUtyxEORQkJrD6cobuVc8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bHllmk2r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 030C2606A68C
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 20:01:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bHllmk2r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68BDC1F01562;
	Wed, 16 Dec 2026 20:01:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451292;
	bh=DHADYShYt0DSQjTgWFf9dIWeQw8wDlVAK6IaotBisR4=;
	h=From:To:Cc:Subject:Date;
	b=bHllmk2rI0RGIi2MGVLKBTCEM76b69pJk/aWn7W9aD7MpT3nPG99GrCNDlJ3zbOOC
	 00170ccC5uw+RWdBgvNWSw7IbGdGsDnIr0aJmmvv0YA+93jqd1hFzKP/oH2C5by77Y
	 uPGIvtad9GwjsX5kCt7sqm8BVESbahc4ryMAloaBTIEyWn3tnnKFy6a8D+GWfs19vl
	 PiIfKrUwn3+JhEb6rFjzJ79py+nzyXcSR6WSlPCBc/H2yBZ+YKjTQHFP5PHOCoWh9e
	 7DQ9/nHIgpiC8uRJGi3Fh8FXU7gV2QplD4o0uCUOyLQMFeoSRVTI8RPQ9aErLkY3KS
	 UBnYHw9nrJf8Q==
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
Subject: [PATCH v2 net] tcp: make tcp_tso_segs() honor sk_gso_max_size
Date: Wed, 16 Dec 2026 21:01:28 +0100
Message-ID: <20261216200128.604488-1-edumazet@kernel.org>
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

Fix this in tcp_tso_segs(): lower its result so that
tso_segs * mss_now does not exceed sk_gso_max_size, with a floor
of one segment. All users of tcp_tso_segs() get the same limit
(tcp_grow_skb(), tcp_mss_split_point(), tcp_tso_should_defer(),
tcp_xmit_retransmit_queue()), and skbs stay MSS aligned.

No divide is added in the fast path: when tcp_tso_autosize() returns
bytes / mss_now, bytes was already capped by sk_gso_max_size.

Note that sk_gso_max_size is smaller than MSS on loopback with default
settings (65536 - MAX_TCP_HEADER - 1, for a 64KB MTU). tcp_tso_segs()
now returns 1 there, instead of tcp_min_tso_segs (2): We no longer
build two-MSS skbs exceeding gso_ipv4_max_size.

Also add a DEBUG_NET_WARN_ON_ONCE() in tcp_set_skb_tso_segs()
to catch other offenders.

The report came with a reproducer, but does not state how the issue
was discovered. I ran the reproducer in a VM (virtme-ng, unmodified
kernel, no error injection): without the tcp_tso_segs() change, it
triggers the new DEBUG_NET_WARN_ON_ONCE() then the BUG below. With
the full patch, the reproducer completes without any splat.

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
v2: Move the limit from tcp_write_xmit() to tcp_tso_segs() (Neal).
    v1 could cap the tcp_grow_skb() target below one MSS (loopback),
    and build skbs that were not MSS aligned.
    Warn if skb->len exceeds GSO_MAX_SIZE in tcp_set_skb_tso_segs().
    Changed the title, updated the tso_segs() comment in tcp.h.
v1: https://lore.kernel.org/netdev/20261216130234.222068-1-edumazet@kernel.org/
---
 include/net/tcp.h     |  4 +++-
 net/ipv4/tcp_output.c | 16 +++++++++++++++-
 2 files changed, 18 insertions(+), 2 deletions(-)

diff --git a/include/net/tcp.h b/include/net/tcp.h
index c5348b358290f10d3e081af175e355de5b16f652..d08e3092651017f327236f3bc6bba397e761e6fe 100644
--- a/include/net/tcp.h
+++ b/include/net/tcp.h
@@ -1412,7 +1412,9 @@ struct tcp_congestion_ops {
 	 *
 	 * If provided, this callback supplies the TSO segment target count
 	 * instead of using tcp_tso_autosize(). The returned value is
-	 * subsequently clamped to [1, sk->sk_gso_max_segs] by the caller.
+	 * subsequently clamped to [1, sk->sk_gso_max_segs] by the caller,
+	 * then lowered if needed so that tso_segs * mss_now does not exceed
+	 * sk->sk_gso_max_size.
 	 *
 	 * For the kernel callback path, mss_now originates from
 	 * tcp_current_mss() and should never be zero.
diff --git a/net/ipv4/tcp_output.c b/net/ipv4/tcp_output.c
index aebf26a86863b0d3cb33e4d09d3f5491c4046fa2..f65637f6be5662518676491990ba580441fcd3c2 100644
--- a/net/ipv4/tcp_output.c
+++ b/net/ipv4/tcp_output.c
@@ -1824,6 +1824,8 @@ static int tcp_set_skb_tso_segs(struct sk_buff *skb, unsigned int mss_now)
 	}
 	TCP_SKB_CB(skb)->tcp_gso_size = mss_now;
 	tso_segs = DIV_ROUND_UP(skb->len, mss_now);
+	/* TCP_SKB_CB(skb)->tcp_gso_segs is 16 bits. */
+	DEBUG_NET_WARN_ON_ONCE(skb->len > GSO_MAX_SIZE || tso_segs > U16_MAX);
 	tcp_skb_pcount_set(skb, tso_segs);
 	return tso_segs;
 }
@@ -2347,7 +2349,19 @@ static u32 tcp_tso_segs(struct sock *sk, unsigned int mss_now)
 			ca_ops->tso_segs(sk, mss_now) :
 			tcp_tso_autosize(sk, mss_now,
 					 READ_ONCE(sock_net(sk)->ipv4.sysctl_tcp_min_tso_segs));
-	return clamp_t(u32, tso_segs, 1, sk->sk_gso_max_segs);
+	tso_segs = clamp_t(u32, tso_segs, 1, sk->sk_gso_max_segs);
+
+	/* tcp_min_tso_segs or ca_ops->tso_segs() can ask for more than
+	 * sk_gso_max_size bytes. Do not let callers build such skbs:
+	 * GSO_MAX_SIZE is 65535 * TCP_MIN_GSO_SIZE, so that tcp_gso_segs
+	 * (16 bits) can not overflow if MSS shrinks later.
+	 * Note: tso_segs * mss_now can not overflow, both fit in 16 bits.
+	 */
+	if (unlikely(tso_segs > 1 &&
+		     tso_segs * mss_now > sk->sk_gso_max_size))
+		tso_segs = max(sk->sk_gso_max_size / mss_now, 1U);
+
+	return tso_segs;
 }
 
 /* Returns the portion of skb which can be sent right away */
-- 
2.53.0

