Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429322;
	b=y3IOR9MlNVyHdSxWxxXrRr9sots46K/iPw8tqCSU6xCJZ+dclmlbZz45wzNss7PW5z3I
	 vVgcrzT2trplHg3vfMtfLnSgp1n01TDzbCH5664T0OxS3nmY2BLnnzq+a7mPVNsUJR+aA
	 wUn4r7Tol0jOXyA3mdz7VnfStWqvolXQ2hwlBTu+imfXtWJQMIxjlBvf6/0DG+HgR2zZa
	 58rn7whDXoENbs7VyNkAo6Guq3RqVMzZ3j9gzN9Bbdz0pTGXS5QOEmWWCBZrN6gAoS5WM
	 R/2lmzG0jw163a9MJFIGuJCUFXPbh4J+oTpwb4M3U89Hvw0Uf2H6APV0sU53E7uLZEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429322;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tNnjSQPVdVMME1g3dxWgOiKpkiL8D1w9cnQE4wBKElQ=;
	b=UBsSPxBTiAGU2zA06gp33nx0tMzOFiPjs/J4ZGjuWuOFbjISny9hwFYNTZFIQkE9VLAK
	 SMYNNxtZPSIIOAKxZhymqNrOf/m6y5NHIQ87UYyFraLK6eBDXFrWRbfi8lYQY3KqOU2Ga
	 ham78D/oWLZnG6+x2GmSj6kpJQ7ukqPpUKsJhEI9jiQxIL1yoQo1KUx054q0Tm2Rn/YEf
	 KJ0nlrp0E/ByPIydvXEKawYO6Cc5pq/lzdkm+ai2FxhhI2RBJItF4Jq5KJtufyIziHfbO
	 HfGRVSKjx9moJ0EemOVG0Js7D42X8f5Q26yJMj+jYdIA4dUMYC8rJybV+KQ74Tm4mTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="N/1aeS51";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2743C606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 13:55:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N/1aeS51
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82BBB1F00936;
	Wed, 16 Dec 2026 13:55:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797429321;
	bh=tNnjSQPVdVMME1g3dxWgOiKpkiL8D1w9cnQE4wBKElQ=;
	h=From:To:Cc:Subject:Date;
	b=N/1aeS51R2TxEZDfADAfwP9R21RQL+5WYH3H4cza9YZF4gT9jGhU//kUXvUd+LVts
	 pkvTGLS4BzsRYsNcNKcrFTlvJgWnUj37WmTe80r1KegTrMvNTBaQ3urghB9BHrDUji
	 BCBXpuI68dyM6rH9dyROztV89d5tTAOmA9pmNsVq0tjFmXVTrONW4kRrPslOv5YqpK
	 Ud4Sg3LIJ2JaJk0sl1s3EBBv1gWHgRvxvkY9VDLXgsUPC1cgePjTIEu01qx9XEv2c8
	 P8bl29/28sL3urzYlCQg5ODj8VjWjWYpaJ2+IbQyAutLwmXTgzoMOyqe+VZtK+9n1T
	 rGsdqyQZZCLyA==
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
Subject: [PATCH net] tcp: do not WARN on MSG_PEEK with a huge SO_PEEK_OFF value
Date: Wed, 16 Dec 2026 14:55:17 +0100
Message-ID: <20261216135517.262000-1-edumazet@kernel.org>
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

There is no other consequence, the loop is exited and recvmsg()
returns -EAGAIN, but this is a problem for panic_on_warn=1 hosts.

Such a peek offset is beyond anything the receive queue can hold.
Only WARN for the !MSG_PEEK case, and keep leaving the loop, so that
the peek behaves like any other peek past the available data.

The report came with a reproducer, but does not state how the issue
was discovered. I ran the reproducer in a VM (virtme-ng, unmodified
kernel, no error injection): it triggers the WARN below. With the
patch, the reproducer completes without any splat, and recv() still
returns -EAGAIN. tools/testing/selftests/net/sk_so_peek_off passes
with the patch, other kernel selftests were not run.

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
 net/ipv4/tcp.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
index 80de376a9d2ef90c397636b0ccc93aa1db0ff987..d1a564884c7287e2ad8562223f853b810347ea41 100644
--- a/net/ipv4/tcp.c
+++ b/net/ipv4/tcp.c
@@ -2738,13 +2738,16 @@ static int tcp_recvmsg_locked(struct sock *sk, struct msghdr *msg, size_t len,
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
+			if (before(*seq, TCP_SKB_CB(skb)->seq)) {
+				WARN(!(flags & MSG_PEEK),
+				     "TCP recvmsg seq # bug: copied %X, seq %X, rcvnxt %X, fl %X\n",
+				     *seq, TCP_SKB_CB(skb)->seq, tp->rcv_nxt,
+				     flags);
 				break;
+			}
 
 			offset = *seq - TCP_SKB_CB(skb)->seq;
 			if (unlikely(TCP_SKB_CB(skb)->tcp_flags & TCPHDR_SYN)) {
-- 
2.53.0

