Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590219;
	b=rCRxY1OJzzQ7FHFEwlOXFlKB1s4AVICDo9Jjax4cx0X7ZyA7JsMkRLnbgSjg3qb3dL5B
	 ZoTBI4S7wUzxPcHdGYLc76HLKR4rpXLzJo9Xzy22K1yFXxBg1SV7xYTC7ftW3Q1gw192m
	 YLOSg6q2lPfPyFjnZSN2mA8XRWqpc7+aLzwlxQZ2ZV/Ji74f520pfBTFbSxKqAiuy8vlL
	 amiiLNEPHmzaqVjY6QElAsJJgXzZ8L8E1JCbPNV7BvXZECIeBA+oWzS2YpUQKMut+aCtv
	 IPnyvrZbVZGKg437W5M1dh8pmDYWNbzLQEit+EvxfYw+BhT2Y/KvG8j+VVAC6wNmQpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590219;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=P7VHwAjfljWTy48tHmH/hTutYBISbR+0mu8IleNaOac=;
	b=mTEEMmjti2ROYaLJS7ZQOftri1D+aC7Enyav/Ls7cwM6r9pijC93xY3DoUZlw7E96aCy
	 4pS4X4Z7nzPwZw9H8/wP/tFTX/oA5Z9o4/iz5YWwgAqTuia9pRdjUM65jQJoty2uZ2Nsy
	 djTHz6NDiBChw54p8PdWaV0ArVPxSWuyWV7FueuLn5k2x42Wd2g0jDEH28TPRrvWentBU
	 K089HFmZZ+aPk3sj3Qg43O8djLGzDC31cVV2CHKQZhgC2hu0TUTlK072S8S2oxqQPCDKv
	 ntCoKdv85PGhkDPmLmkDtTNlabc572DfNNW/Iis3b2kdyC+G1hSZGS7OEOKht5Czm5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ta/dFEAu";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20C0D606A32E
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:36:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ta/dFEAu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 557F21F000DB;
	Fri, 18 Dec 2026 10:36:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797590219;
	bh=P7VHwAjfljWTy48tHmH/hTutYBISbR+0mu8IleNaOac=;
	h=From:To:Cc:Subject:Date;
	b=Ta/dFEAuDwGPco7hsz+H/y4SI5qRnRVN6oYdN2c4crfoDdgYVEmtkp7IJ9JAm/jJO
	 XIHjPR9WijqUlq0eaOJwDHRJ+JhT/vOqAHKAk57KqUM5qR2bGTYx/WkMnsd7gl1NAA
	 q1Sq4WSeocWu7UWlz5/ZVOu+gbchxs868ZJ9wdJBanWnPYro8Y0K0s9g0haoicTu6q
	 HnAHFfHFZlQEFuGcW81DFY57ST4i1v2W8YYuE7I13JglfHdt8M/xRTbjvCaV21vZ7v
	 uDvCV5CJ9uJnMWNsFLBqGiLhlQPLrS2N/3J96ScpJ3Gw8oo9tc9Kiyll2a9U5nRiO1
	 oIwqlt8OAznag==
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
Subject: [PATCH v2 net] tcp: do not WARN on MSG_PEEK with a huge SO_PEEK_OFF value
Date: Fri, 18 Dec 2026 11:36:53 +0100
Message-ID: <20261218103653.1015874-1-edumazet@kernel.org>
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

sk_set_peek_off() accepts any int, and tcp_recvmsg_locked() computes

	peek_seq = tp->copied_seq + peek_offset;

When the skb at the head of the receive queue has been partially
consumed, tp->copied_seq is after TCP_SKB_CB(skb)->seq. With
sk_peek_off set to INT_MAX, peek_seq can then be 2^31 or more
ahead of TCP_SKB_CB(skb)->seq, and before(*seq, TCP_SKB_CB(skb)->seq)
is true. An unprivileged user can thus trigger the
"TCP recvmsg seq # bug" WARN() [1]:

	send(c, "AB", 2, 0);
	recv(s, buf, 1, 0);
	off = 0x7fffffff;
	setsockopt(s, SOL_SOCKET, SO_PEEK_OFF, &off, sizeof(off));
	recv(s, buf, 1, MSG_PEEK | MSG_DONTWAIT);

This is a problem for panic_on_warn=1 hosts.

After the WARN(), the walk of the receive queue is aborted with @last
pointing to the head skb. A non blocking recvmsg() returns -EAGAIN,
but a blocking one calls sk_wait_data(sk, &timeo, last), which waits
for skb_peek_tail(&sk->sk_receive_queue) != last. If the receive queue
holds more than one skb, this condition is already true:
sk_wait_data() returns immediately without sleeping nor updating
@timeo, and tcp_recvmsg_locked() loops, with one WARN() per iteration,
until a signal is delivered, ignoring SO_RCVTIMEO.

Such a peek offset is beyond anything the receive queue can hold.
For MSG_PEEK, do not WARN and keep walking the receive queue, so that
@last is the tail of the queue when the walk ends, and the peek
behaves like any other peek past the available data.

The report came with a reproducer, but does not state how the issue
was discovered. The blocking case was pointed out by the Sashiko AI
review of v1. All tests were run in a VM (virtme-ng, unmodified
kernel, no error injection).

Without the patch, the reproducer triggers the WARN below. With the
patch, it completes without any splat, and recv() still returns
-EAGAIN.

For the blocking case, I queued 8 * 64KB in the receive queue,
consumed one byte, set SO_PEEK_OFF to INT_MAX and SO_RCVTIMEO to one
second, then called a blocking recv(MSG_PEEK). Without the patch,
recv() spins in the kernel (639 WARN in 5 seconds, 4.97s of system
time) until SIGALRM is delivered. With the patch, recv() returns
-EAGAIN after one second, with no system time consumed.

tools/testing/selftests/net/sk_so_peek_off passes with the patch,
other kernel selftests were not run.

[1]
TCP recvmsg seq # bug: copied 928B3BB5, seq 128B3BB5, rcvnxt 128B3BB7, fl 42
WARNING: net/ipv4/tcp.c:2743 at tcp_recvmsg_locked+0x17f/0xab0, CPU#4: K-032/885
CPU: 4 UID: 1000 PID: 885 Comm: K-032 Tainted: G            E       7.4.0-rc6+ #4798 PREEMPTLAZY
RIP: 0010:tcp_recvmsg_locked+0x18a/0xab0
Call Trace:
 <TASK>
 tcp_recvmsg+0x70/0x1d0
 sock_recvmsg+0x97/0xa0
 __sys_recvfrom+0x103/0x190
 __x64_sys_recvfrom+0x24/0x30
 do_syscall_64+0x91/0x550
 entry_SYSCALL_64_after_hwframe+0x76/0x7e
 </TASK>

Fixes: 05ea491641d3 ("tcp: add support for SO_PEEK_OFF socket option")
Reported-by: Manas <manas@hacktron.ai>
Signed-off-by: Eric Dumazet <edumazet@kernel.org>
---
v2:
  - For MSG_PEEK, keep walking the receive queue instead of leaving the
    loop at the head skb, to fix a blocking recv() spinning in
    tcp_recvmsg_locked() (Sashiko)
  - Update the commit message and testing statement accordingly
v1: https://lore.kernel.org/netdev/20261216135517.262000-1-edumazet@kernel.org/
---
 net/ipv4/tcp.c | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
index f4a0afa862ba9c99569bf239db14146cfa117ea1..d5b0070bfd449db51a967add05268b20821587f0 100644
--- a/net/ipv4/tcp.c
+++ b/net/ipv4/tcp.c
@@ -2746,13 +2746,20 @@ static int tcp_recvmsg_locked(struct sock *sk, struct msghdr *msg, size_t len,
 		skb_queue_walk(&sk->sk_receive_queue, skb) {
 			last = skb;
 			/* Now that we have two receive queues this
-			 * shouldn't happen.
+			 * shouldn't happen, unless MSG_PEEK is used
+			 * with a huge sk_peek_off.
 			 */
-			if (WARN(before(*seq, TCP_SKB_CB(skb)->seq),
-				 "TCP recvmsg seq # bug: copied %X, seq %X, rcvnxt %X, fl %X\n",
-				 *seq, TCP_SKB_CB(skb)->seq, tp->rcv_nxt,
-				 flags))
+			if (unlikely(before(*seq, TCP_SKB_CB(skb)->seq))) {
+				/* Keep walking so that @last is the tail,
+				 * as sk_wait_data() expects.
+				 */
+				if (flags & MSG_PEEK)
+					continue;
+				WARN(1, "TCP recvmsg seq # bug: copied %X, seq %X, rcvnxt %X, fl %X\n",
+				     *seq, TCP_SKB_CB(skb)->seq, tp->rcv_nxt,
+				     flags);
 				break;
+			}
 
 			offset = *seq - TCP_SKB_CB(skb)->seq;
 			if (unlikely(TCP_SKB_CB(skb)->tcp_flags & TCPHDR_SYN)) {
-- 
2.53.0

