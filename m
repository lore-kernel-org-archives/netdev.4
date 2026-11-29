Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795966576;
	b=4PK8jvBuwUBJoAjiJ4gt44By34m//L57OS2UwBYJWrfJIVvQVP90OnWtJxY7mWiprsxM
	 7dMIT3fg8F5P7z3L2Q1PVz7Pmm9TBDfRTFyuUdL+nBXSnn2a2uHsbFHBdMtBSRld5wYDc
	 b7bLW+eWNOykWqu5491PdjIayK0XjJ6FaRkj6vF98dUrHnYXjTefLHDvkQga7mEaZEKLU
	 KLP34i3qcvHVt9Wdd9CWfcjRJAyp2hS0MqV04VEb5ZSQwmVbYds9upgh1FskSPdqYInon
	 /ra6a4vShS8o79QK+5XITCXrp9QzhnxlrGfwjwvlxC3GFnNL1WsEhtkWWs7dv8lblgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795966576;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-MBO-RS-ID:X-MBO-RS-META;
	bh=HhG13UFqJt5140reDpFBhiqtIeS0d3DyTU9meLawXxE=;
	b=kEGDBT6lCXiK4BI1IKbIkmqb8R0sgy7xTMftXb9cJnFJXDCY1ussS/dKKQtfr5AwMLEe
	 c+rtxIYSr7maUyDYAgqNx/c95KkqpIURAOXR7YLjQedsyJmFnYEaxrgeVgUDc/JKT6rkv
	 I3LHWcQMNgIaUUPCzOJKMksyggR+RcCyCyOXN+pZWps6widz0yEjxqgwrt+eg2zMZW5ZK
	 F0iOWMEGt+qHbsWDbuZ6JkwLaXazF6m7wEDPHP/UBpgVNpFDUXYR4l/+PQSrFWCamGKnK
	 XtCNd1v+i08f9NNYkG+Y6xaGp1eGNEjkOknJ7rI/nwKoJSPwegSRXPaPDWRTnNu5vng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=q4u5LxMk;
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D86B8606A327
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 15:36:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D86B8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=q4u5LxMk
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jcrpZ1sJJz8vZH;
	Sun, 29 Nov 2026 16:36:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1795966566;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=HhG13UFqJt5140reDpFBhiqtIeS0d3DyTU9meLawXxE=;
	b=q4u5LxMkJq7VOyRshVj5CdNHRJtRRlmp5JQOjQt7cNb6vc0olPPrAHkKGBHWDamfTkJBVj
	m7vngGbAg0sd99KGsyZsIYa7TiHXV4gMy/Cd4VPaHsm6459Gmu9Pgg5HVvrarnwvh17XDC
	+L+kmP5HYdttdHGcuiKSouKPiQs5SZTEF0lLKd6Q3gTXoLdZRa2Yal2GlQdY8F98P2vN+M
	P4gwJZ2ZctiS0gxzF/csLShJ7822WugRIxhu2lDctqUFEQ/IdMRC42RfJXehHl6nUO/nYE
	IOiyqvfab/3xL6HsAZ9u1kFz6PF5Y+Go8OgS4Q30UimpcHUPvxCKQrKiTh5/wQ==
From: Oancea Catalin <john3@mailbox.org>
To: David Howells <dhowells@redhat.com>,
	Marc Dionne <marc.dionne@auristor.com>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	linux-afs@lists.infradead.org,
	netdev@vger.kernel.org,
	security@kernel.org
Subject: [PATCH net] rxrpc: Fix use-after-free of the UDP socket by queued error packets
Date: Sun, 29 Nov 2026 17:36:04 +0200
Message-ID: <20261129153604.15390-1-john3@mailbox.org>
X-Mailer: git-send-email 2.56.1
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
X-MBO-RS-ID: b7f600bbc364ce56117
X-MBO-RS-META: mjpa8rr5i33pd3rqcpp174dhewtjrfwj

When a local endpoint is destroyed, an ICMP error packet that rxrpc
took from the endpoint's UDP socket can be freed after that socket.
The socket is then destroyed with receive memory still charged, and
the packet's destructor writes to the freed socket:

  WARNING: net/ipv4/af_inet.c:159 at inet_sock_destruct+0x644/0x810
   __sk_destruct
   rcu_core

  BUG: KASAN: slab-use-after-free in sock_rmem_free+0x6b/0x90
  Write of size 4 at addr ffff888008758980 by task krxrpcio/20001
   sock_rmem_free
   skb_release_head_state
   consume_skb
   rxrpc_purge_queue
   rxrpc_destroy_local
   rxrpc_io_thread

  Freed by task 98411:
   kmem_cache_free
   __sk_destruct
   rcu_core

An unprivileged local user can trigger this with AF_RXRPC and UDP
sockets alone.

sock_queue_err_skb() puts an error packet on sk->sk_error_queue with
skb->sk set, sock_rmem_free() as its destructor and its truesize added
to sk->sk_rmem_alloc. It takes no reference on the socket, because the
socket purges that queue itself when it is destroyed.
rxrpc_error_report() dequeues these packets and queues them on
local->rx_queue for the I/O thread without changing their ownership,
so they end up on a queue the socket does not know about.

rxrpc_destroy_local() releases the UDP socket and only then purges
local->rx_queue. The socket is freed one RCU grace period after the
release. An error packet that arrived after the I/O thread's last pass
over the queue is still on it, and if the grace period ends before the
purge frees that packet, sock_rmem_free() subtracts from sk_rmem_alloc
in a socket that is gone.

Orphan the packet when it is taken off the socket's error queue.
rxrpc_input_error() only uses the packet's contents.

The warning was hit once by a local syzkaller instance. The cause was
found by reading the code and confirmed with a C reproducer that runs
as an ordinary user without any capability or namespace, on unmodified
kernels and without error injection. It gives both reports above on
v7.4-rc4-1054-g4f069ab1ec24 with KASAN. On kernels built without KASAN
and lockdep it gives the warning on that commit, on v6.12.107 and on
v6.2, and with slab poisoning for the UDP cache the first two also
report the overwritten poison. It does not trigger on v6.1 or on the
parent of the commit named below. With this patch, which applies
unchanged to v6.12.107 and v6.2, it no longer triggers on any of the
three, and ICMP errors still fail the calls they belong to. There are
no rxrpc selftests to run. The reproducer is available on request.

An AI coding assistant (Claude Code) was used in the analysis and in
writing the reproducer and the patch.

Fixes: ff7348254e70 ("rxrpc: Move error processing into the local endpoint I/O thread")
Cc: stable@vger.kernel.org
Signed-off-by: Oancea Catalin <john3@mailbox.org>
---
Notes for reviewers, not for the changelog:

Where it reproduces. KVM guests (QEMU, x86-64; 2 vCPUs for the KASAN
kernel, 4 for the others), fresh boot per run, reproducer run as uid 65534.
"namespace" means inside a new user and network namespace with forged ICMP
errors from a raw socket; "plain" means no namespace and no capability,
with real host-unreachable errors.

  kernel                               namespace   plain    with this patch
  v7.4-rc4-1054-g4f069ab1ec24, KASAN   2 of 4      4 of 4   0 of 3, 0 of 2
  the same commit, no KASAN/lockdep    4 of 4      3 of 3   0 of 4, 0 of 2
  v6.12.107, Debian 13's config        4 of 4      3 of 3   0 of 4, 0 of 2
  v6.2                                 5 of 6      1 of 6   0 of 4, 0 of 2
  ff7348254e70 (the Fixes commit)      3 of 3      1 of 1
  446b3e14525b (its parent)            0 of 3      0 of 1
  v6.1                                 0 of 3      0 of 1

The KASAN kernel is my syzkaller config (lockdep, PREEMPT_LAZY, HZ=1000).
The others are built without KASAN, lockdep and the other debug options,
with PREEMPT_DYNAMIC and HZ=250. The v6.12.107 build uses the config file
of Debian 13's 6.12.107 kernel with AF_RXRPC, the boot drivers and three
filesystems my test image mounts built in; it is not Debian's binary.
Without KASAN a hit is the inet_sock_destruct() warning. Booted with
slub_debug=FZP,UDP, the non-KASAN mainline and v6.12.107 kernels also
report "BUG UDP: Object corrupt" with the poison overwritten at offset 0xc0
of a freed object, which is sk_rmem_alloc. On v6.2 the plain run needed
100000 idle connections instead of 60000; that is the one hit in six.

With the patch the console shows no other warning in any run, calls to an
address that does not answer ARP still fail when the kernel reports the
host unreachable, and in a traced run all 86 error packets taken from the
socket reached rxrpc_input_error(). net/rxrpc/ builds with W=1 under
allmodconfig and allyesconfig without warnings. net/main (28a371228d4e)
has the same net/rxrpc/io_thread.c; I did not build or run that tree.

About the reproducer. It uses AF_RXRPC and UDP sockets only, preempts
nothing and needs no special scheduling. It is not attached, as
security-bugs.rst asks when AI assistance was used. I will send it, with
a description of how it gets the timing, on request.

What the write does. It subtracts the packet's truesize from 32 bits at
offset 0xc0 of the freed object, once per leftover error packet. The UDP
socket cache can be merged with caches of other object types, so the slot
is not necessarily reused by a socket. I have not attempted to exploit
this. I can share what I looked at on request.

Not verified:
- a remote trigger. The ICMP errors and the datagrams that make the purge
  long can come from another host, but the endpoint is only torn down by
  a local event (its last socket is closed, or its network namespace
  goes away). Nothing was tested over a network;
- an IPv6 endpoint. From reading, it takes the same path through
  ipv6_icmp_error();
- releases other than the ones in the table, and any distribution's own
  kernel binary;
- a second way for such a packet to miss the purge, from reading only:
  rxrpc_error_report() can fetch local just before rxrpc_destroy_local()
  clears sk_user_data and queue the packet after the purge. With this
  patch that packet no longer refers to the socket, but it is leaked.
  rxrpc_encap_rcv() has the same race for data packets. I have not
  reproduced that and this patch does not address it.

Things I weighed:
- With this patch, error packets waiting on local->rx_queue are no longer
  limited by the UDP socket's receive buffer. Until now
  sock_queue_err_skb() refused new ones while about sk_rcvbuf worth were
  outstanding. Data packets on that queue are not limited today either.
- The alternative is to keep the ownership and release the socket last:
  clear sk_user_data, synchronize_rcu(), purge the queues, then
  sock_release(). The pending "rxrpc: account encapsulated packets to UDP
  socket" (v10 at
  https://lore.kernel.org/all/63366fc0b98125b0e3581979770b30c19871f2b5.1792168462.git.zihanx@nebusec.ai/)
  reorders the teardown that way for the packets it starts to charge. That
  puts a grace period into every endpoint teardown, so I chose the smaller
  change. If you prefer the reordering as the fix for this as well, I can
  respin.

Trigger conditions: CONFIG_AF_RXRPC. No capability, no sysctl, no device.
The plain variant also needs a directly connected IPv4 subnet with an
address that does not answer ARP. I know of no mitigation other than not
having AF_RXRPC available.

I can send the kernel configs and the full logs.

 net/rxrpc/io_thread.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/rxrpc/io_thread.c b/net/rxrpc/io_thread.c
index dc5184a2fa9d..a6f3d9d23839 100644
--- a/net/rxrpc/io_thread.c
+++ b/net/rxrpc/io_thread.c
@@ -73,6 +73,10 @@ void rxrpc_error_report(struct sock *sk)
 	}
 
 	while ((skb = skb_dequeue(&sk->sk_error_queue))) {
+		/* The packet leaves the UDP socket's queue and may outlive the
+		 * socket, so it must not stay charged to it.
+		 */
+		skb_orphan(skb);
 		skb->mark = RXRPC_SKB_MARK_ERROR;
 		rxrpc_new_skb(skb, rxrpc_skb_new_error_report);
 		skb_queue_tail(&local->rx_queue, skb);

base-commit: 4f069ab1ec243e6b60dc438772905855c60774e8
-- 
2.56.1

