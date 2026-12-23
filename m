Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797992085;
	b=tI8rBIguQJ/XMNyHbJSDurOdVnrN+jPA9hrJTjIQ8DNSZbThO3X76cc1dxjp2oOgubpV
	 1H8tE1NSoViOs40bBxWE10bgqr8resCVDz3QbNMk1BQUXc8OKiF2e9sWx6Krwf/i1qJVB
	 JpFCX1e09iWaR6w85POK+U26X6Ystj1pqmkjxzrWLpTQyJfSOCu/g4DRry6Gpl297Xwgy
	 cwL17ACPz/CQKlkiEdE2ALs6N5k/nFgRRK4DW9Rz402a1hVFWZ43CQNNOSu1ElBcz+oDa
	 KFnFUxEL4e8T+UWiHfL9gfzvrUGOrusIwnNVpDKH9D7TOYB/rv7s3ngpB1kP5AcKxTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797992085;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3tKpYRSOQiq6e7T5I0uTB6QY6gsLTE7AJBwAqi1gXg8=;
	b=FJ7gPavzNbkaW/0yE/N6oHx62SKDnPizGnjr6f8NWmmeiVDNxsRszC+qGOSVk/cafkir
	 jE1MzxV/fO5KnrD98gpeuil/bDzQZXgo2Bz4TrBwd0FePsnepptin3OYvPR1JpMHDbzva
	 vvi0j7rFX4N8v+G9AdrnITQS1GofFZWZNQxMcrsRlrUMeE9qTO/qFTLV/vQvWlnzS5PLI
	 x7VvSa82sx5aFy+GwzBKsdy70L5iTDiu/W0WCm42mDXccJP5r2qxsJ5mTG7CghdF2NeM5
	 HRWk/HPhqgUVqgXQLxJfZtZe7cyfsAvZbjHGSgjajlSdPJHFGIYe3nxgt6MapoIRjCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i+E1TzJE;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75F03606A339
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 02:14:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75F03606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i+E1TzJE
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8d1aec63541so596127b3a.3
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 18:14:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797992085; x=1798596885; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3tKpYRSOQiq6e7T5I0uTB6QY6gsLTE7AJBwAqi1gXg8=;
        b=i+E1TzJE0JPl5tbxVmgDKjxsuAe7oWw2qOZT2IL7DaPcvolt88NB8pkXRUxTQ6AuYV
         V8QQTuRx29pzUYar8d8UlI3NNVo5lBaXf5pw+CKDf2vx1xqbCOPIiZj1B3H5oh9++M5M
         y6HjrRXj84Hkufnqhf4Hi857uoE4/N4hRg7xv3F+rPRlK5CV9b97nBuBez1edQbEvWGJ
         ydvfk1MCUw4cfaaHjML3QgqW33pyQNBbdQrAFrKvpyFQpu+bFhMfBVvDrG6jmrqMUDWV
         o/GYXciOwwcRymYObXDlcdWbC9Sdp3WrEMsABk234aC67846Pq3mztIQU2fCuwMIwCWT
         LQlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797992085; x=1798596885;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3tKpYRSOQiq6e7T5I0uTB6QY6gsLTE7AJBwAqi1gXg8=;
        b=jj9CWxbu7v6ADnU/CT4hGKvfquNts2GJ41WaVutmBqZG58u6K0nt1fo9msOgjdkhxv
         AGIosWpQ3YHOocmlNffqR4VnmhH+EC8cJ+2A+mF+ameSLwC8Bo2LrqkqW/H4hN7rWoDA
         gtKaLqHXt90Pr3BfHarbTTM6vxWf/vM0u8p+zad/qCWfrpbKeBPTkfT/fQ5N0w4y6YW8
         rstvPJkpMxV/MjfUkB5zS8nDO++gxY4+pzyC64O+mTwvPALAKTIK+KhEFXDoUbo3K/c2
         QQL3b+CxNkUbw+5vipgxkxVQtco5FDaz7HA/bHfGtz2YJHhL+GKTM3kxLomA+xKjSIIn
         M6Qw==
X-Forwarded-Encrypted: i=1; AL+hErFRNv2Y+fQwSP8daRBLjryWEeMf4erg+fsHSl2Zgk29wJA5WY+CsZXtN40SpHTU1Eo/Njdz3JU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7JeRP39tB8Srrn3Yi4J3tyMqHbcEx9d2kIjIERRzXJ9ymYlVw
	UjRo+wmpLhcoWieNPIHkfPGB5P/KH43Z1ofOta1lL2Yg9rAEXFxySB3a
X-Gm-Gg: AZFdTZeYiWUsNg5lT7+zHbusDk3iVXcI/uqNer2CchV3pe5BqUeT61GKkN101ANzAPk
	ir3X8TEYG1OMO6gJtpSIkWNAnSBROVM7RpvC6fTq8ElmcqK9BU7r22mMfjXTxmhBXfP1A4+uP8o
	oFr+v/mL813F7xfk7gjwuuA/qIrx2HPCZYFloMy5YxlJqx6k6nyA6Or3MpmT7dz6OGCBqOUxAMI
	lkjQFsK08YxBDWelUpncmpia+I1KWtztQl2A8x/BEpU98t5fCZfPCGeTgwYxHZWCNvXSgopiSPr
	ppUOtN3WQ6UvaCRrYst3K9IhIUzW3zypOVLFkIktlOGUc6ksDzLlI9CAJ9EGw0WbhiFB1hz2j8c
	sHO3uDJan3OFdfKa7MZDL3hwJ3isNM0+6aDSw2F6cghNqx3Lubc5aWEzeisktiHwjd7N63zpxpN
	aUYtij2GGKJ7dLyL8DdCAbFVNtI00j9vzjGHeODUrCTJ/cxWZWNGtVsmNKTvPpbUfCPleEEoJBh
	hSDcEYbg5LtA4sUu/k6VIDCo6HcTjD7L2Ah07xm3JemSZtAaHqlA61CDDq7ntNnHF0ZFXdMKe6d
	SOlHecoAEAzFmTZ39w+gsDG8D0ByaMhypnVfVj3ggxr+yQa9zKO7+CppBHtuXlKZX9F9PqB1r70
	J
X-Received: by 2002:a17:90b:41:b0:3b9:c48c:d8b8 with SMTP id 98e67ed59e1d1-3bbbadf559dmr3111637a91.0.1797992084580;
        Tue, 22 Dec 2026 18:14:44 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b244sm9486923b3a.12.2026.12.22.18.14.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 18:14:44 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Jon Maloy <jmaloy@redhat.com>,
	Tung Quang Nguyen <tung.quang.nguyen@est.tech>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	tipc-discussion@lists.sourceforge.net,
	David Lee <david.lee@trailofbits.com>,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH net] tipc: prevent re-arming node timer after node deletion
Date: Wed, 23 Dec 2026 10:14:37 +0800
Message-ID: <20261223021437.1864601-1-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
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

tipc_node_check_dest() gets its node from tipc_node_create(), which
returns an existing or a newly created node with a reference held,
after tn->node_list_lock has been released.  Before
tipc_node_check_dest() takes tipc_node_write_lock(n), the node can be
unlinked from tn->node_list and tn->node_htable by a concurrent
TIPC_NL_PEER_REMOVE (tipc_nl_peer_rm(), via tipc_node_delete()) or, for
a node that has been down for longer than NODE_CLEANUP_AFTER, by
tipc_node_cleanup() from the node timer.

When tipc_node_check_dest() subsequently acquires tipc_node_write_lock(n),
it does not verify whether the node was already deleted.  It installs a
new link (incrementing n->link_cnt from 0 to 1) and calls
mod_timer(&n->timer, intv) + tipc_node_get(n), leaving an unlisted node
with an active keepalive timer.  Because the node is no longer on
tn->node_list, tipc_node_stop() misses it during network namespace
teardown; after cleanup_net() frees the namespace's net_generic array,
the orphaned timer fires in tipc_node_timeout() and triggers a
use-after-free in net_generic().

The race was found by automated analysis of the node deletion paths
and then reproduced with KASAN on v7.4-rc5+ (d14d00a5fea1).  The test
kernel carried out-of-tree tracing hooks that were built in but
disabled at runtime and do not touch net/tipc; reproducing the bug did
not need delay injection, a helper module, or fault injection.  The
reproducer sends peer discovery frames over a veth L2 bearer while
TIPC_NL_PEER_REMOVE runs, in a network namespace that is then torn
down:

  BUG: KASAN: slab-use-after-free in net_generic+0x13a/0x240
  Read of size 8 at addr ff110000109408e8 by task swapper/0/0
  Call Trace:
   <IRQ>
   net_generic+0x13a/0x240
   tipc_node_timeout+0x20a/0xd90
   call_timer_fn+0x18f/0x550
   __run_timer_base+0x657/0x920
   </IRQ>
  Freed by task 53:
   kfree+0x13c/0x500
   net_passive_dec+0xcc/0x2a0
   cleanup_net+0x9dd/0xa80

Add a deleted flag to struct tipc_node.  It is set under the node write
lock by tipc_nl_peer_rm() (before the links are cleared), by
tipc_node_cleanup(), and by tipc_node_delete(), which also covers
tipc_node_stop().  tipc_node_check_dest() bails out when the flag is
set, so it neither installs a link on nor re-arms the timer of a node
that has already been unlinked.

Also use timer_shutdown_sync() instead of timer_delete_sync() in
tipc_node_delete(), so nothing can re-arm n->timer once the node is
deleted.  On its own this would leak a node reference: mod_timer() on
a shut-down timer returns 0, and tipc_node_check_dest() would then take
a timer reference that is never dropped.  The deleted check runs
before that mod_timer() call, under the same node lock that
tipc_node_delete() holds when it sets the flag, which rules this out.

Compile-tested on v7.4-rc5+ (d14d00a5fea1) with CONFIG_TIPC=y, KASAN,
and W=1 -Werror; the fix itself was not runtime-tested against the
reproducer or kernel selftests.

Fixes: b34040227be7 ("tipc: add peer removal functionality")
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
An earlier patch for the same re-arm, which only switched to
timer_shutdown_sync(), stalled on the reference leak described above:
https://lore.kernel.org/netdev/20260714070611.1700456-1-david.lee@trailofbits.com/
This version adds the deleted flag so tipc_node_check_dest() never
reaches mod_timer() on a deleted node.

The reproducer (a small C program using a veth pair and raw L2 frames)
is available on request.

 net/tipc/node.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/net/tipc/node.c b/net/tipc/node.c
index d066fd95c..11f36781b 100644
--- a/net/tipc/node.c
+++ b/net/tipc/node.c
@@ -92,6 +92,7 @@ struct tipc_bclink_entry {
  * @action_flags: bit mask of different types of node actions
  * @state: connectivity state vs peer node
  * @preliminary: a preliminary node or not
+ * @deleted: node has been deleted from node list
  * @failover_sent: failover sent or not
  * @sync_point: sequence number where synch/failover is finished
  * @list: links to adjacent nodes in sorted list of cluster's nodes
@@ -125,6 +126,7 @@ struct tipc_node {
 	struct list_head list;
 	int state;
 	bool preliminary;
+	bool deleted;
 	bool failover_sent;
 	u16 sync_point;
 	int link_cnt;
@@ -636,9 +638,12 @@ static void tipc_node_delete_from_list(struct tipc_node *node)
 static void tipc_node_delete(struct tipc_node *node)
 {
 	trace_tipc_node_delete(node, true, " ");
+	tipc_node_write_lock(node);
+	node->deleted = true;
+	tipc_node_write_unlock_fast(node);
 	tipc_node_delete_from_list(node);
 
-	timer_delete_sync(&node->timer);
+	timer_shutdown_sync(&node->timer);
 	tipc_node_put(node);
 }
 
@@ -773,7 +778,9 @@ static bool tipc_node_cleanup(struct tipc_node *peer)
 
 	tipc_node_write_lock(peer);
 
-	if (!node_is_up(peer) && time_after(jiffies, peer->delete_at)) {
+	if (!peer->deleted && !node_is_up(peer) &&
+	    time_after(jiffies, peer->delete_at)) {
+		peer->deleted = true;
 		tipc_node_clear_links(peer);
 		tipc_node_delete_from_list(peer);
 		deleted = true;
@@ -1198,6 +1205,8 @@ void tipc_node_check_dest(struct net *net, u32 addr,
 		return;
 
 	tipc_node_write_lock(n);
+	if (unlikely(n->deleted))
+		goto exit;
 
 	le = &n->links[b->identity];
 
@@ -2315,6 +2324,7 @@ int tipc_nl_peer_rm(struct sk_buff *skb, struct genl_info *info)
 		goto err_out;
 	}
 
+	peer->deleted = true;
 	tipc_node_clear_links(peer);
 	tipc_node_write_unlock(peer);
 	tipc_node_delete(peer);

base-commit: 3c6ab409dff7480e596f2d1e1e5e29bd583e2d26
-- 
2.49.0

