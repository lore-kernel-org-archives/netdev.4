Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354484;
	b=fV9fBFPOaKCzByerH3rmY8RoMJ95ciPGUHftrk84FhNwHiF0cPk+IT9RyFYICMXiFnHh
	 Y5vf6HnpUZCElm3T8HaD3nw0JSvHWeJ1mE3TJFG68/+UdEuDUU8bBMsDuzgFC7r5OJ+d2
	 B/vJCNZ3tScNXVq13wy+sYyp+eBeRYBakzvMTyR1om9+y3leZGCtpf455fAhd7SNs2XvV
	 1kjC6ObnHwNeZ3KYPNKfyw1xd2U+L0hNwN0R1TOWf3QgEiaj9SHLwN7exiekP2/8Ba3I8
	 5P5kN2ncD7Qd2pVPtiBKOhkSSm4NNdBlbJHnoKyHYupZz1H8q1RX4FB5aIn10KVgPeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354484;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0THS3l+1Dx1rR07ByS707/MzwufnskWKQ0wzIec3c9A=;
	b=RNAfkN5rlTAub+IzNlIrVNicEMthaZxBHUNj1k6o+5L9HeqZWsIjU2Fbue4WUg/AYRGV
	 81gMsGBV5V1LIIViy9E3V/Xt8LcIspwhVxmdb80pOHvlO2bKo9HaZWdZqycW8oYnmbdBT
	 gRGRLnf/j1wgEwxK4EhRRf7srr3CpZLzJ70yYMjqqLsHZg8+zN2SqXo8D4b/ZSlnNhk3o
	 41bd4gTbuanOg7rLV2xYzejMJukDFzQJLIECDzaWl/9JgQuqcZ0RQ17fE0QVFQFZcfOyB
	 Zf1gBSyUFTsbzis4b/xbvMWJimFcdr6YcPwrrFtXoIdn+ZsORbcwtUByWf9z4VV3q8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hMEIOGAQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D321E606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 17:08:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hMEIOGAQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 805E81F00936;
	Tue, 15 Dec 2026 17:08:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797354484;
	bh=0THS3l+1Dx1rR07ByS707/MzwufnskWKQ0wzIec3c9A=;
	h=From:To:Cc:Subject:Date;
	b=hMEIOGAQW+5GnKRgD/LxIDx2vzCr6haNWM2wPDIyHSkPdyXX85Ks/6//Mg5M3ujyM
	 n3o75+XJVOuYPl96sVmPhauD/8fMrpJPY/P19l0c148pTiToows4wo/sME50kSAFmn
	 E1HO2n21ZBXnZ2VkMjQlm/pMKUCIzTUca3ni+zBFUajyXzVBpn+Tqd5oMHweCFwtCw
	 RHlj9LqVQ2ZD+SQ/rQ5a+VeMjD2fE367Yajy0JFDC51l7dCIT1dYNNg2WQwvEBqkl2
	 nk9L4nTGGKeKCs7lgtXg1J+tyxkY/vyOK+Th0WH9p+4Mohmb8gvYe9S6cNEt7U5cMc
	 gGRaH3p432GKQ==
From: Sasha Levin <sashal@kernel.org>
To: Jon Maloy <jmaloy@redhat.com>,
	Tung Quang Nguyen <tung.quang.nguyen@est.tech>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Ying Xue <ying.xue@windriver.com>,
	netdev@vger.kernel.org,
	tipc-discussion@lists.sourceforge.net
Subject: [PATCH net] tipc: drop tunnel messages received on the broadcast link
Date: Tue, 15 Dec 2026 12:08:01 -0500
Message-ID: <20261215170802.852106-1-sashal@kernel.org>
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

tipc_bcast_rcv() calls tipc_link_rcv() on the broadcast receive link with
the broadcast lock held. tipc_link_rcv() hands a TUNNEL_PROTOCOL message
to tipc_link_tnl_rcv() whatever the link is. An inner message that
tipc_data_input() does not take goes on to tipc_link_input(), and the
BCAST_PROTOCOL branch there takes the broadcast lock again:

  tipc_bcast_rcv()                tipc_bcast_lock(net)
    tipc_link_rcv()
      tipc_link_tnl_rcv()
        tipc_link_input()         tipc_bcast_lock(l->net)

Both are the bclock of the same netns, so the receiving CPU spins on a
lock it already holds, in softirq context.

Tunnel messages belong to link failover and synchronisation and are only
ever sent on unicast links, so a peer that follows the protocol does not
send one on the broadcast link. Drop them in tipc_bcast_rcv() before the
lock is taken.

A peer can reach this with a single crafted broadcast-link
TUNNEL_PROTOCOL/FAILOVER packet wrapping a BCAST_PROTOCOL message.
Reproduced on v7.4-rc7 with CONFIG_PROVE_LOCKING by connecting two TIPC
nodes over a UDP bearer and, once the broadcast link was up, sending such a
packet to the peer:

  WARNING: possible recursive locking detected
  7.4.0-rc7 #4 Not tainted
  --------------------------------------------
  python3/230 is trying to acquire lock:
  ffff8880049f9100 (&tipc_net(net)->bclock){+.-.}-{3:3}, at: tipc_link_input+0x317/0x850
  but task is already holding lock:
  ffff8880049f9100 (&tipc_net(net)->bclock){+.-.}-{3:3}, at: tipc_bcast_rcv+0x2d4/0x470

   Possible unsafe locking scenario:
         CPU0
         ----
    lock(&tipc_net(net)->bclock);
    lock(&tipc_net(net)->bclock);

   *** DEADLOCK ***

  Call Trace:
   <IRQ>
   _raw_spin_lock_bh+0x33/0x40
   tipc_link_input+0x317/0x850
   tipc_link_rcv+0x1625/0x2b40
   tipc_bcast_rcv+0x31b/0x470
   tipc_node_bc_rcv+0x1f2/0x4e0
   tipc_rcv+0xa95/0x1170
   tipc_udp_recv+0x3c1/0x740
   udp_queue_rcv_one_skb+0x634/0xc20
   udp_unicast_rcv_skb+0x359/0x440
   ip_protocol_deliver_rcu+0x212/0x400
   ip_local_deliver_finish+0x365/0x5c0
   ip_local_deliver+0x187/0x4a0
   ip_rcv+0x41c/0x4a0
   __netif_receive_skb_one_core+0x14e/0x1b0
   process_backlog+0x3cd/0x11f0
   __napi_poll+0xa6/0x520
   net_rx_action+0x9ab/0xfe0
   handle_softirqs+0x1fa/0x840
   do_softirq+0x41/0x90
   </IRQ>

Found with slockdep.

Fixes: 526669866140 ("tipc: let broadcast packet reception use new link receive function")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/tipc/bcast.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/tipc/bcast.c b/net/tipc/bcast.c
index d95b3c62a2c94..66bdbf1c77557 100644
--- a/net/tipc/bcast.c
+++ b/net/tipc/bcast.c
@@ -443,7 +443,8 @@ int tipc_bcast_rcv(struct net *net, struct tipc_link *l, struct sk_buff *skb)
 
 	__skb_queue_head_init(&xmitq);
 
-	if (msg_mc_netid(hdr) != tipc_netid(net) || !tipc_link_is_up(l)) {
+	if (msg_mc_netid(hdr) != tipc_netid(net) || !tipc_link_is_up(l) ||
+	    msg_user(hdr) == TUNNEL_PROTOCOL) {
 		kfree_skb(skb);
 		return 0;
 	}
-- 
2.53.0

