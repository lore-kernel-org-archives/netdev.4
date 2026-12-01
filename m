Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.96.220.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129042;
	b=ZfrN8oKoUODiILKaCK1gk1U5bd58OjvQ/j3iAYZx0ljFF3T+A/zHKM8pQQsCIImgW53q
	 h6Z8V50STsr6OWkpoovIu73N/GxATFDhS93mpujsXCRRunXoi5G2fEskTVku7VtKI2IcV
	 1oviMGgRKvfccK8fvU78qZ5aGdpOmG/arwriBDZHnUM/gZBrTOZN3t/qlHJ5N2/zogqCm
	 M8/GK8MX7wb5YP21qsG6wLLCj+2G8w7k4Jp0ox1t43s4Q4JQ6O/7ZLEiJ3tAR9/ocKNG/
	 tm0gv2rwQtEq0YeQ3BChEYKwBiNvDttH7Bh67SQcA6KQcG+jjioutBGZ+aANSNOrNIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129042;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy;
	bh=Kh4Y17dD0ioN8GbfcBY/rPZERWWq3PuZfF1QyZD5AcI=;
	b=DB0PnV0usUjjKfzMe8ijsnQV7JSEPIMJ3lCdBWdDCWmwPdcJKJw4MXVSjrhbikYBhTex
	 rKejAdFruHmy0erwuODto8eHzFcW+ax2Xm12AAMbFSf2CdWxGtDbZ4DHPpXUtjtHjoB4X
	 BqBtghBttBr1ehIkIYa1RCmFOXflWWWpnem478aZUnIB17IjOX9qPT3hXR4+VvfY+RH11
	 U78xFgEeTn7VX9hyCboiMxscJu5xTYeHxcvFqFH7AAe1J8Rt0VUH5+7q3AciWLqw7x2Rq
	 seunjM+w/+DOOKxnn5H0nTdZj8TXSqvv4sNWxgq+XRfAAO5fkmFwiZej134dYQ2I7EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=secunet.com;
	spf=pass smtp.mailfrom=secunet.com;
	dkim=pass header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=TZwu8xw3;
	arc=none smtp.remote-ip=62.96.220.36
Received: from mx1.secunet.com (mx1.secunet.com [62.96.220.36])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0CD4606A325
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 12:44:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0CD4606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=secunet.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=secunet.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=TZwu8xw3
Received: from localhost (localhost [127.0.0.1])
	by mx1.secunet.com (Postfix) with ESMTP id E7F6720764;
	Tue,  1 Dec 2026 13:43:58 +0100 (CET)
X-Virus-Scanned: by secunet
Received: from mx1.secunet.com ([127.0.0.1])
 by localhost (mx1.secunet.com [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id 0Zxi34TzK1j9; Tue,  1 Dec 2026 13:43:58 +0100 (CET)
Received: from EXCH-01.secunet.de (rl1.secunet.de [10.32.0.231])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by mx1.secunet.com (Postfix) with ESMTPS id E364E2069C;
	Tue,  1 Dec 2026 13:43:57 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 mx1.secunet.com E364E2069C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=secunet.com;
	s=202301; t=1796129037;
	bh=Kh4Y17dD0ioN8GbfcBY/rPZERWWq3PuZfF1QyZD5AcI=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:From;
	b=TZwu8xw313TAt+Bh1EwP8xNBjECeYuX00gUAt/SciPZWGLCqEJlFLvYXv16FoQgqj
	 9NeWlamyKCAgi/UNTLw7K4zy5XaxnhyjtgYK5go/eXjivHV/po0UgWRNIeq26+vIHe
	 dTX7DMKaU8D2o+1Jeg8NdV+Jbt/IVTl/e2t+KjLfi0Odv9el77R2IPqANbpr0FqlLD
	 kL7DxWq9MEb6RorE+JSG0YFffWdyXNTqn4dvXJhqZSXE+Gti4dpi+/o424Edbby5yv
	 TNz8+TLrM/XIlhQj58y9iJ/f87joqLksUs+ThXA3MuaP1vblQ3no8ExUNRgn8p4xX3
	 lzfd74GQzCcYw==
Received: from gauss4 (10.182.7.102) by EXCH-01.secunet.de (10.32.0.171) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.49; Tue, 1 Dec
 2026 13:43:57 +0100
Received: (nullmailer pid 1165842 invoked by uid 1000);
	Tue, 01 Dec 2026 12:43:56 -0000
From: Steffen Klassert <steffen.klassert@secunet.com>
To: David Miller <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>
CC: Herbert Xu <herbert@gondor.apana.org.au>, Steffen Klassert
	<steffen.klassert@secunet.com>, <netdev@vger.kernel.org>
Subject: [PATCH 22/22] xfrm: Serialize offload stats updates with x->lock
Date: Tue, 1 Dec 2026 13:41:48 +0100
Message-ID: <20261201124252.1163254-23-steffen.klassert@secunet.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201124252.1163254-1-steffen.klassert@secunet.com>
References: <20261201124252.1163254-1-steffen.klassert@secunet.com>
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
Content-Type: text/plain
X-ClientProxiedBy: EXCH-02.secunet.de (10.32.0.172) To EXCH-01.secunet.de
 (10.32.0.171)

From: Jianbo Liu <jianbol@nvidia.com>

xfrm_dev_state_update_stats() calls into the driver, which adds to
x->curlft and x->stats what the device counted since the last call.
Callers use different locks, so two of them can refresh the same
state at once and count the same packets twice, and a dump can copy
the counters while another caller updates them.

Serialize all device stats refreshes with x->lock and assert it in
xfrm_dev_state_update_stats(). Build the SA message of a netlink
dump, get or notification under the same lock.

The SA dump and xfrm_state_update_stats() walk the states under
xfrm_state_lock, where x->lock cannot be taken: the lock order is
x->lock, then xfrm_state_lock. Add xfrm_state_walk_batch(), which
takes references on at most 32 states per xfrm_state_lock hold, and
handle each state under x->lock after the list lock is dropped.
States rejected by the dump filter count against the 32, so a filter
that matches few states cannot keep the list lock held over the whole
list. xfrm_state_walk() cannot give this bound: it calls back only
for states that pass the filter. Walk markers and states being
deleted do not count, so a call always covers 32 states or reaches
the end of the list.

Keep the refresh right before each state is copied, so every part of
a multi-part dump still has current counters. When a state does not
fit into the skb, put the walk marker back in front of it and drop
the references, so no state stays referenced between two dump calls.
If the state was unlinked meanwhile, skip it and go on.

copy_to_user_state() cannot take x->lock itself: build_expire() calls
it with the lock held. Move the refresh out of it and let each caller
refresh under x->lock. PF_KEY never refreshed and does not change.

Fixes: c9fa320b00cf ("xfrm: copy_to_user_state fetch offloaded SA packets/bytes statistics")
Fixes: f9f221c98fd8 ("xfrm: get global statistics from the offloaded device")
Signed-off-by: Jianbo Liu <jianbol@nvidia.com>
Reviewed-by: Carolina Jubran <cjubran@nvidia.com>
Signed-off-by: Steffen Klassert <steffen.klassert@secunet.com>
---
 include/net/xfrm.h    | 12 ++++++
 net/xfrm/xfrm_state.c | 87 +++++++++++++++++++++++++++++++++++++++----
 net/xfrm/xfrm_user.c  | 45 ++++++++++++++++++++--
 3 files changed, 133 insertions(+), 11 deletions(-)

diff --git a/include/net/xfrm.h b/include/net/xfrm.h
index cd37aa69c9ac..47aae21ea1cb 100644
--- a/include/net/xfrm.h
+++ b/include/net/xfrm.h
@@ -130,6 +130,13 @@ struct xfrm_state_walk {
 	struct xfrm_address_filter *filter;
 };
 
+#define XFRM_STATE_WALK_BATCH_SIZE	32
+
+struct xfrm_state_walk_batch {
+	struct xfrm_state	*states[XFRM_STATE_WALK_BATCH_SIZE];
+	unsigned int		count;
+};
+
 enum {
 	XFRM_DEV_OFFLOAD_IN = 1,
 	XFRM_DEV_OFFLOAD_OUT,
@@ -1716,6 +1723,9 @@ void xfrm_state_walk_init(struct xfrm_state_walk *walk, u8 proto,
 			  struct xfrm_address_filter *filter);
 int xfrm_state_walk(struct net *net, struct xfrm_state_walk *walk,
 		    int (*func)(struct xfrm_state *, int, void*), void *);
+bool xfrm_state_walk_batch(struct net *net, struct xfrm_state_walk *walk,
+			   struct xfrm_state_walk_batch *batch);
+bool xfrm_state_walk_rewind(struct xfrm_state_walk *walk, struct xfrm_state *x);
 void xfrm_state_walk_done(struct xfrm_state_walk *walk, struct net *net);
 struct xfrm_state *xfrm_state_alloc(struct net *net);
 void xfrm_state_free(struct xfrm_state *x);
@@ -1740,6 +1750,8 @@ static inline void xfrm_dev_state_update_stats(struct xfrm_state *x)
 	struct xfrm_dev_offload *xdo = &x->xso;
 	struct net_device *dev = READ_ONCE(xdo->dev);
 
+	lockdep_assert_held(&x->lock);
+
 	if (dev && dev->xfrmdev_ops &&
 	    dev->xfrmdev_ops->xdo_dev_state_update_stats)
 		dev->xfrmdev_ops->xdo_dev_state_update_stats(x);
diff --git a/net/xfrm/xfrm_state.c b/net/xfrm/xfrm_state.c
index d48c88f2df64..d7b00be32203 100644
--- a/net/xfrm/xfrm_state.c
+++ b/net/xfrm/xfrm_state.c
@@ -2405,15 +2405,28 @@ EXPORT_SYMBOL(xfrm_state_check_expire);
 
 void xfrm_state_update_stats(struct net *net)
 {
+	struct xfrm_state_walk_batch batch;
+	struct xfrm_state_walk walk;
 	struct xfrm_state *x;
-	int i;
+	unsigned int i;
+	bool done;
 
-	spin_lock_bh(&net->xfrm.xfrm_state_lock);
-	for (i = 0; i <= net->xfrm.state_hmask; i++) {
-		hlist_for_each_entry(x, xfrm_state_deref_prot(net->xfrm.state_bydst, net) + i, bydst)
-			xfrm_dev_state_update_stats(x);
-	}
-	spin_unlock_bh(&net->xfrm.xfrm_state_lock);
+	xfrm_state_walk_init(&walk, 0, NULL);
+	do {
+		done = xfrm_state_walk_batch(net, &walk, &batch);
+		for (i = 0; i < batch.count; i++) {
+			x = batch.states[i];
+			if (READ_ONCE(x->xso.dev)) {
+				spin_lock_bh(&x->lock);
+				if (x->km.state != XFRM_STATE_DEAD)
+					xfrm_dev_state_update_stats(x);
+				spin_unlock_bh(&x->lock);
+			}
+			xfrm_state_put(x);
+		}
+		cond_resched();
+	} while (!done);
+	xfrm_state_walk_done(&walk, net);
 }
 
 struct xfrm_state *
@@ -2837,6 +2850,66 @@ int xfrm_state_walk(struct net *net, struct xfrm_state_walk *walk,
 }
 EXPORT_SYMBOL(xfrm_state_walk);
 
+bool xfrm_state_walk_batch(struct net *net, struct xfrm_state_walk *walk,
+			   struct xfrm_state_walk_batch *batch)
+{
+	struct xfrm_state_walk *x;
+	struct xfrm_state *state;
+	unsigned int visited = 0;
+	bool done = true;
+
+	batch->count = 0;
+	if (walk->seq != 0 && list_empty(&walk->all))
+		return true;
+
+	spin_lock_bh(&net->xfrm.xfrm_state_lock);
+	if (list_empty(&walk->all))
+		x = list_first_entry(&net->xfrm.state_all,
+				     struct xfrm_state_walk, all);
+	else
+		x = list_first_entry(&walk->all, struct xfrm_state_walk, all);
+	list_for_each_entry_from(x, &net->xfrm.state_all, all) {
+		/* Callers recheck state under x->lock before processing. */
+		if (data_race(READ_ONCE(x->state)) == XFRM_STATE_DEAD)
+			continue;
+		if (visited++ == ARRAY_SIZE(batch->states)) {
+			list_move_tail(&walk->all, &x->all);
+			done = false;
+			goto out;
+		}
+		state = container_of(x, struct xfrm_state, km);
+		if (!xfrm_id_proto_match(state->id.proto, walk->proto))
+			continue;
+		if (!__xfrm_state_filter_match(state, walk->filter))
+			continue;
+		xfrm_state_hold(state);
+		batch->states[batch->count++] = state;
+	}
+	list_del_init(&walk->all);
+out:
+	walk->seq = 1;
+	spin_unlock_bh(&net->xfrm.xfrm_state_lock);
+	return done;
+}
+EXPORT_SYMBOL(xfrm_state_walk_batch);
+
+bool xfrm_state_walk_rewind(struct xfrm_state_walk *walk, struct xfrm_state *x)
+{
+	struct net *net = xs_net(x);
+	bool linked;
+
+	lockdep_assert_held(&x->lock);
+
+	spin_lock(&net->xfrm.xfrm_state_lock);
+	linked = !hlist_unhashed(&x->bydst);
+	if (linked)
+		list_move_tail(&walk->all, &x->km.all);
+	spin_unlock(&net->xfrm.xfrm_state_lock);
+
+	return linked;
+}
+EXPORT_SYMBOL(xfrm_state_walk_rewind);
+
 void xfrm_state_walk_init(struct xfrm_state_walk *walk, u8 proto,
 			  struct xfrm_address_filter *filter)
 {
diff --git a/net/xfrm/xfrm_user.c b/net/xfrm/xfrm_user.c
index 217f65faa2bd..94f73349d22d 100644
--- a/net/xfrm/xfrm_user.c
+++ b/net/xfrm/xfrm_user.c
@@ -1181,8 +1181,6 @@ static void copy_to_user_state(struct xfrm_state *x, struct xfrm_usersa_info *p)
 	memcpy(&p->id, &x->id, sizeof(p->id));
 	memcpy(&p->sel, &x->sel, sizeof(p->sel));
 	memcpy(&p->lft, &x->lft, sizeof(p->lft));
-	if (x->xso.dev)
-		xfrm_dev_state_update_stats(x);
 	memcpy(&p->curlft, &x->curlft, sizeof(p->curlft));
 	put_unaligned(x->stats.replay_window, &p->stats.replay_window);
 	put_unaligned(x->stats.replay, &p->stats.replay);
@@ -1566,11 +1564,34 @@ static int xfrm_dump_sa_done(struct netlink_callback *cb)
 	return 0;
 }
 
+static int refresh_and_dump_state(struct xfrm_state_walk *walk,
+				  struct xfrm_state *x,
+				  struct xfrm_dump_info *info)
+{
+	int err = 0;
+
+	spin_lock_bh(&x->lock);
+	if (x->km.state != XFRM_STATE_DEAD) {
+		xfrm_dev_state_update_stats(x);
+		err = dump_one_state(x, 0, info);
+		if (err && !xfrm_state_walk_rewind(walk, x))
+			err = 0;
+	}
+	spin_unlock_bh(&x->lock);
+
+	return err;
+}
+
 static int xfrm_dump_sa(struct sk_buff *skb, struct netlink_callback *cb)
 {
 	struct net *net = sock_net(skb->sk);
 	struct xfrm_state_walk *walk = (struct xfrm_state_walk *) &cb->args[1];
+	struct xfrm_state_walk_batch batch;
 	struct xfrm_dump_info info;
+	struct xfrm_state *x;
+	unsigned int i;
+	int err = 0;
+	bool done;
 
 	BUILD_BUG_ON(sizeof(struct xfrm_state_walk) >
 		     sizeof(cb->args) - sizeof(cb->args[0]));
@@ -1584,7 +1605,6 @@ static int xfrm_dump_sa(struct sk_buff *skb, struct netlink_callback *cb)
 		struct nlattr *attrs[XFRMA_MAX+1];
 		struct xfrm_address_filter *filter = NULL;
 		u8 proto = 0;
-		int err;
 
 		err = nlmsg_parse_deprecated(cb->nlh, 0, attrs, XFRMA_MAX,
 					     xfrma_policy, cb->extack);
@@ -1614,7 +1634,16 @@ static int xfrm_dump_sa(struct sk_buff *skb, struct netlink_callback *cb)
 		cb->args[0] = 1;
 	}
 
-	(void) xfrm_state_walk(net, walk, dump_one_state, &info);
+	do {
+		done = xfrm_state_walk_batch(net, walk, &batch);
+		for (i = 0; i < batch.count; i++) {
+			x = batch.states[i];
+			if (!err)
+				err = refresh_and_dump_state(walk, x, &info);
+			xfrm_state_put(x);
+		}
+		cond_resched();
+	} while (!done && !err);
 
 	return skb->len;
 }
@@ -1635,7 +1664,10 @@ static struct sk_buff *xfrm_state_netlink(struct sk_buff *in_skb,
 	info.nlmsg_seq = seq;
 	info.nlmsg_flags = 0;
 
+	spin_lock_bh(&x->lock);
+	xfrm_dev_state_update_stats(x);
 	err = dump_one_state(x, 0, &info);
+	spin_unlock_bh(&x->lock);
 	if (err) {
 		kfree_skb(skb);
 		return ERR_PTR(err);
@@ -3973,6 +4005,8 @@ static int build_expire(struct sk_buff *skb, struct xfrm_state *x, const struct
 	struct nlmsghdr *nlh;
 	int err;
 
+	xfrm_dev_state_update_stats(x);
+
 	nlh = nlmsg_put(skb, c->portid, 0, XFRM_MSG_EXPIRE, sizeof(*ue), 0);
 	if (nlh == NULL)
 		return -EMSGSIZE;
@@ -4170,7 +4204,10 @@ static int xfrm_notify_sa(struct xfrm_state *x, const struct km_event *c)
 
 		p = nla_data(attr);
 	}
+	spin_lock_bh(&x->lock);
+	xfrm_dev_state_update_stats(x);
 	err = copy_to_user_state_extra(x, p, skb);
+	spin_unlock_bh(&x->lock);
 	if (err)
 		goto out_free_skb;
 
-- 
2.53.0

