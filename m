Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798540739;
	b=VrolwVkcnNm9OkVpp88FtkPEL5e8ZmDdPXhN2wqtpo3mG1Y7fHNWn7vepsOUOJ5L2ndj
	 +rG1yMs5OVWLD73JaPrHil749i+wmdFlzdWIgO19Sns2goqr+7WYqtCOwgcYT8Yskw7DQ
	 wzwT9kvgp26WIWrCW6A1BGE7k1kAm1cH8DWyN1i1GMdMMrI8zmvyZpWxAHy3cbi2Aj4Ak
	 7mG3bCraKVB/qkzkahRy//lkku8FYrzenKBbUxOyX00wdtWwIERXkGpTL5z+/sdQqCxu/
	 8nGfHM7jjywlwpepj5veyuKdJ2kDV/7n254wHxKzraufmEeC3x0+DqyTfKi8GWpVEKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798540739;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=B6/ksrnpJEHsaSmhKFjvizecq0kaGJeOqMSctADW10w=;
	b=gP7amX9FX4sOE1aOHHDKuZHCAQfV8QVtmHVdosdG1DWwojXF0UQzL2z74AgNmSr4L6yn
	 Oopth75MDgXxD8kcpD1p0hFLXUaMccMRPiPNwoGkcxiWcD4Ziw8ILiX1t1qelYzygw4tW
	 WvI4QVqCFjmiTuTnzuY5UBJQqzFipbB42QP3n0HsxJHyWlz3Tm9/38CKIRB3h173yf+E4
	 Kb2CsuHu5DQwiJ6VdytX32Y5a+HzgVM29HdRJMkSivRjaF+zy3eua8pEMVRwlYiH16XWj
	 XB/JO3HHHNXl9smIlFIzrelk+GyL7boGEIWlU0DO8/AoA0EP456WZzt/QVbyz3dZCJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="SiCv/ab7";
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30542606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 10:38:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30542606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SiCv/ab7
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cd69954c755so4718387a12.3
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 02:38:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798540738; x=1799145538; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=B6/ksrnpJEHsaSmhKFjvizecq0kaGJeOqMSctADW10w=;
        b=SiCv/ab75+JQovNGiyrBLOV2DSWo8HCJYWLqc7549OWqpdhXhXAGJe+m5+olr+XSdd
         Rwn/fBJAun3Qq6yz/k77bb2X6l8WWahyPab5te/XlOpmsuwe231e876T0HEQX4biJpHL
         uIjrYkSt/MNi/PnEyTKPyiZ8z8zZ4O4rP+qykK3Hyt5Cgspe490E81X5xVGtnUSe93TH
         wF5jZfSiv/gVLAjsDsmEI56x8/7Gips5GgnVDa+KYV8SLVHDGlPCCjYB15HMABNo6Cq4
         Ip8hPJrR1ELJN34C5l5XHzCLRK2ZPxZ3UUqCWTb6tnuQ5HXKOlpAttYRk8OVFqrkbkn7
         ed5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798540738; x=1799145538;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B6/ksrnpJEHsaSmhKFjvizecq0kaGJeOqMSctADW10w=;
        b=0Q1zXt2twfI9CDThsgQS3UNoJoCTPbFYI2OuWuaSuwtLaLiCQ5vukikXWWBhkA0bbS
         crfIoah48fOmECMFy7Tb3B+A+YzSdzHeYYf3OBvy2783mpaKFnKmkpz4JpC9AiRU5snT
         Q5zPsHZWitduNYC70C7tnWlEBcYICAFPA8E+0ajWR2RWIj3Mu5xWvPfU82y42AV0+eDq
         4Nb8SLN/mKjyy+u7L8QB7Qb10dJeK/DH19DZonjMiF+2LBcmML4RSMKTjnsMg2eyiuOM
         AjqrOYhNtF2b4vXyPAVYcW7IXjhhOdpyVaEoLmwiOkD4KFocD28w2l4Lstp6/WhwEGK6
         et7w==
X-Forwarded-Encrypted: i=1; AL+hErFFU0MU/xorH7yPAzyyp+EvmCcQ5GgMXWHeTBmCHsQblLdk4ECHL3wXzRT0ejNp9Xp0TNQFD0Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtKHfhUd/RAypZT078EKRhk/gRViSzW0uw+GynQBhI96Sdyc/X
	jTGf3WgMWK2fagD1yK8Mv9lfb+qQDqVuPWukmqI9ur2z0mAo2gNK0+bD
X-Gm-Gg: AZFdTZc0FJ/onTa20f3bUXy6IlpV5LzgDlEzBhM3AfWFBi2EJUUFA2CpZV13Dbf98ug
	qiqMDQb+cI2LKGb/mRBpUqeZrMKAxgHeAsjdorsi/gu5TFhkuFM70BmLX6HiqmAw20tGEMrNszl
	KLZomXMcAmz7Dtmq7FQBHWQLPDUVEai4ZAIzpmUtd4Jh3EriQQK91vPv9yx0Xe17sf0KK/kVITp
	2s+0oUwhwZuiQARI6UKbMlUeqHsUrXKIv5q+GUcbyMsv8pZKq7GShvXIpmcp8ThSLRYJm1qz6Uh
	tywS9ygXbfD1Ak+pxfZB9tytYzlF1eKYkvRue2M9t7MH4cv6FD7AOVsMpLhLjnjuc8rPnsqjYeN
	p0HAZ6NJFfgLiM6OhZb/35awdfO/wE7kNC0qdE6wFxakp3OTzeWG1zB6l//rsMjG1VBVfbKDPxl
	Nz1UnDBRum/1WRyBqNLYBCf79kTn0Kou15cIzo99XWSiHsnQI4t2JuFAFEVKnlU51AuToSGdlAD
	kjx/+Rw5L71jZyZdCu0g769kA1EHUHY1UZ2svlfdyCuSZ6hgmWGOrY5h23xN1NeLniUuKvaJvyE
	EDVnIRx/pk70uLAWJFplw1q7qGo/6QYFsgsScNR6y6M/d61E69GEHCeBzv7i7Cg+K0iL36v0nL0
	aXHEx3PcPxZxwhSPxGerK
X-Received: by 2002:a17:90a:ae15:b0:3b9:b9e6:9915 with SMTP id 98e67ed59e1d1-3bbbb7d5402mr13545393a91.54.1798540738193;
        Tue, 29 Dec 2026 02:38:58 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm48831200a91.8.2026.12.29.02.38.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 02:38:57 -0800 (PST)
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
Subject: [PATCH net v2] tipc: prevent re-arming node timer after node deletion
Date: Tue, 29 Dec 2026 18:38:51 +0800
Message-ID: <20261229103851.487726-1-zong.carry@gmail.com>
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
with an active keepalive timer.  The same orphaned timer can also occur
if tipc_node_check_dest() wins the node lock while tipc_node_timeout()
is already running on another CPU and about to delete the node in
tipc_node_cleanup(): mod_timer() returns 0 for the detached running
timer, re-queues it, and takes an extra reference.  Because the node is
no longer on tn->node_list, tipc_node_stop() misses it during network
namespace teardown; after cleanup_net() frees the namespace's
net_generic array, the orphaned timer fires in tipc_node_timeout() and
triggers a use-after-free in net_generic().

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

Add a deleted flag to struct tipc_node, protected by n->lock, set by
tipc_nl_peer_rm() (before clearing links), tipc_node_cleanup(), and
tipc_node_delete() (which also covers tipc_node_stop()).  Bail out of
tipc_node_check_dest() when deleted is set so it neither installs a link
nor touches the timer on a deleted node.

Shut down n->timer permanently on deletion using timer_shutdown_sync()
in tipc_node_delete() and non-sync timer_shutdown() in
tipc_node_cleanup() (which runs from the timer's own callback).  In
tipc_node_check_dest(), replace the mod_timer() + tipc_node_get() pair
with mod_timer_pending(&n->timer, intv): tipc_node_create() already
arms n->timer with its single timer reference before publishing the
node, so for any non-deleted node the timer is either pending or
currently running in tipc_node_timeout().  Using mod_timer_pending()
shortens a pending timer without re-queueing a running timer or taking
a duplicate timer reference; reading n->link_cnt under
tipc_node_read_lock(n) in tipc_node_timeout() allows a link added
before the loop to be seen when recalculating keepalive_intv.

Fixes: b34040227be7 ("tipc: add peer removal functionality")
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
Changes since v1:
- Call timer_shutdown(&peer->timer) in tipc_node_cleanup() and replace
  if (!mod_timer(&n->timer, intv)) tipc_node_get(n) in
  tipc_node_check_dest() with mod_timer_pending(&n->timer, intv) to
  close the tipc_node_cleanup() orphaned-timer race and avoid taking a
  duplicate timer reference when tipc_node_timeout() is running.
- Read n->link_cnt under tipc_node_read_lock(n) in tipc_node_timeout().
- Clarify the @deleted kernel-doc description in struct tipc_node.
- Drop Cc: stable until the fix has been run against the reproducer.
- Rebased onto netdev/net main (a786e9f71866).

Note: the separate pre-existing UDP bearer teardown race in
tipc_udp_disable() / tipc_net_stop() is outside the scope of this patch.

v1: https://lore.kernel.org/netdev/20261223021437.1864601-1-zong.carry@gmail.com/
Earlier related thread:
https://lore.kernel.org/netdev/20260714070611.1700456-1-david.lee@trailofbits.com/

 net/tipc/node.c | 21 ++++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/net/tipc/node.c b/net/tipc/node.c
index d066fd95c..e30354d14 100644
--- a/net/tipc/node.c
+++ b/net/tipc/node.c
@@ -92,6 +92,7 @@ struct tipc_bclink_entry {
  * @action_flags: bit mask of different types of node actions
  * @state: connectivity state vs peer node
  * @preliminary: a preliminary node or not
+ * @deleted: node is being, or has been, deleted (protected by @lock)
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
 
@@ -773,9 +778,12 @@ static bool tipc_node_cleanup(struct tipc_node *peer)
 
 	tipc_node_write_lock(peer);
 
-	if (!node_is_up(peer) && time_after(jiffies, peer->delete_at)) {
+	if (!peer->deleted && !node_is_up(peer) &&
+	    time_after(jiffies, peer->delete_at)) {
+		peer->deleted = true;
 		tipc_node_clear_links(peer);
 		tipc_node_delete_from_list(peer);
+		timer_shutdown(&peer->timer);
 		deleted = true;
 	}
 	tipc_node_write_unlock(peer);
@@ -803,8 +811,8 @@ static void tipc_node_timeout(struct timer_list *t)
 	struct tipc_node *n = timer_container_of(n, t, timer);
 	struct tipc_link_entry *le;
 	struct sk_buff_head xmitq;
-	int remains = n->link_cnt;
 	int bearer_id;
+	int remains;
 	int rc = 0;
 
 	trace_tipc_node_timeout(n, false, " ");
@@ -825,6 +833,7 @@ static void tipc_node_timeout(struct timer_list *t)
 	 */
 	tipc_node_read_lock(n);
 	n->keepalive_intv = 10000;
+	remains = n->link_cnt;
 	tipc_node_read_unlock(n);
 	for (bearer_id = 0; remains && (bearer_id < MAX_BEARERS); bearer_id++) {
 		tipc_node_read_lock(n);
@@ -1198,6 +1207,8 @@ void tipc_node_check_dest(struct net *net, u32 addr,
 		return;
 
 	tipc_node_write_lock(n);
+	if (unlikely(n->deleted))
+		goto exit;
 
 	le = &n->links[b->identity];
 
@@ -1303,8 +1314,7 @@ void tipc_node_check_dest(struct net *net, u32 addr,
 		tipc_node_calculate_timer(n, l);
 		if (n->link_cnt == 1) {
 			intv = jiffies + msecs_to_jiffies(n->keepalive_intv);
-			if (!mod_timer(&n->timer, intv))
-				tipc_node_get(n);
+			mod_timer_pending(&n->timer, intv);
 		}
 	}
 	memcpy(&le->maddr, maddr, sizeof(*maddr));
@@ -2315,6 +2325,7 @@ int tipc_nl_peer_rm(struct sk_buff *skb, struct genl_info *info)
 		goto err_out;
 	}
 
+	peer->deleted = true;
 	tipc_node_clear_links(peer);
 	tipc_node_write_unlock(peer);
 	tipc_node_delete(peer);

base-commit: a786e9f71866ac875e994e166e555e1da57042c4
-- 
2.49.0

