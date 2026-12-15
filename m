Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797320550;
	b=arqlqxr2a5bEEhHyhJrEJycxHSnNzZxEviuPFl/krB9SOKc4oWy0UzyI0re6Zbof9TQQ
	 gr6//boamGiGBuRyjxlEC5x7IDz4bM7CNhohwRQ3J7CiumGUqtd0pcT9egIugIlnE8QhH
	 bqHwTX1phoQf4UireMwWmrbBvBBxAgopZqPlrnFYSQbt847SILEG2cdT3xlFv30+djDvI
	 KxuiZOeD106fHQgqiWPPimqcbMacvJe0VGXW2rbmYHjFzyDHHcB0iGHK0FBc1UyMqd2NW
	 8WthC45Vf5NRUkuR3p5O93n8ER5xv/G1EOI46I3yXm2v7Mpw2ICK6usLNq6hsIWGzGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320550;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=1O8jeMd2ilC+Ev0jdSqijmR5k2TV5ATCJrD4cU9aNoA=;
	b=URBnaL9a7nWhNp79RJXM2gyUnhXmS9rRZbR1N4bHfJ+8dUHjWwd17Dl18bv7xtrwmU8K
	 lMaa0UY4/MNfWqR1xtSMywy5sBs3FfXay1Ct8hlm6JdzoI5VXSQ3qABCnMGGFJEd1i2YI
	 ijhFxGvq9bp7iG9NXUfXbjn87cx0J3F7ms0/thIbQ/jMwDpzqZhr4NBDL/8U0BAokLr5f
	 Vg0rEu17yGwVGxuZCkeDKaG6w1bm/u/r102Nst0/iX691AEaenSsOKOuihIM8YEAxgabg
	 eKmpB5TxkK1FICuI4vyjwkuLQH+sSQ0xCrzhfe4VGHSscRW1PmuH7DHVmniL+Ckrjfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WGZqA59A;
	arc=none smtp.remote-ip=95.215.58.171
Received: from mta1.migadu.com (out-171.mta1.migadu.com [95.215.58.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 960CE606A31F
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 07:42:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 960CE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WGZqA59A
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=gRBYPgYzMn9vzk1Bq8tJkNTLn8n3eyFsAys3xNmAKKo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797320547; v=1; x=1797925347;
 b=WGZqA59AFkvtRZmHof4A/XJ1rD5XpetvQnDEra6uVSlvg6/E061NXscgdL8vNiUwlxLa4nEB
 nh9lQMS/2Bt87J6Mj8JT2AnwFx1/YMQS2C6i5csWAcjxzRAx3eh41jEF7ESg53NncaDymZEyHHT
 r7jrjtMZtC10P6Td8+9TR48o=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a71482f2569f55e5;
	Tue, 15 Dec 2026 07:42:27 +0000
X-Mizu-Trace-ID: a71482f2569f55e5
X-Migadu-Flow: FLOW_OUT
From: Jiayuan Chen <jiayuan.chen@linux.dev>
To: netdev@vger.kernel.org,
	idosch@nvidia.com,
	dsahern@kernel.org
Cc: Jiayuan Chen <jiayuan.chen@linux.dev>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>
Subject: [PATCH net v1 1/2] ipv6: fix IPv6 route being linked to an IPv4 nexthop
Date: Tue, 15 Dec 2026 15:42:14 +0800
Message-ID: <20261215074219.196856-1-jiayuan.chen@linux.dev>
X-Mailer: git-send-email 2.43.0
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

syzbot reported crashes which are consistent with this race [1] [2].

Since RTM_NEWROUTE does not hold RTNL anymore, a nexthop can be replaced
with an IPv4 one after the route checked it and before the route is
linked to it:

  CPU0 (RTM_NEWROUTE)                 CPU1 (RTM_NEWNEXTHOP, replace)

  ip6_route_info_create_nh()
    fib6_check_nexthop(nh) // IPv6
    rt->nh = nh
                                      rtnl_net_lock()
                                      replace_nexthop()
                                        fib6_check_nh_list()
                                          // old->f6i_list is empty
                                        replace_nexthop_single()
                                          old->nh_info = newi // IPv4
                                      rtnl_net_unlock()
  fib6_add_rt2node_nh()
    spin_lock(&nh->lock)
    list_add(&rt->nh_list, &nh->f6i_list)
    spin_unlock(&nh->lock)

The routes are linked either to the replaced nexthop or to the groups it
is a member of, and each of them has its own nh->lock, so there is no
single lock to hold from the f6i_list check to the nh_info update.

Add a no_v6 flag to struct nexthop instead. fib6_check_nh_list() sets it
under nh->lock when no IPv6 route is linked and the new nexthop can't be
used by IPv6, and fib6_add_rt2node_nh() rejects the route when it is set.

The flag is cleared once replace_nexthop() is done, so
fib6_add_rt2node_nh() also checks the nexthop again under nh->lock.

An empty f6i_list does not mean that no IPv6 route is using the nexthop
either. A route being deleted is unlinked from f6i_list first, and its
nexthop is still read for the notification:

  CPU0 (RTM_DELROUTE)                 CPU1 (RTM_NEWNEXTHOP, replace)

  spin_lock_bh(&table->tb6_lock)
  fib6_del_route()
    fib6_purge_rt()
      spin_lock(&nh->lock)
      list_del_init(&rt->nh_list)
      spin_unlock(&nh->lock)
                                      rtnl_net_lock()
                                      replace_nexthop()
                                        fib6_check_nh_list()
                                          // old->f6i_list is empty
                                        replace_nexthop_single()
                                          old->nh_info = newi // IPv4
                                      rtnl_net_unlock()
    inet6_rt_del_notify()
      rt6_fill_node()
        rt6_fill_node_nexthop()
          nexthop_fib6_nh(nh) // NULL
          fib_nexthop_info()  // NULL deref
  spin_unlock_bh(&table->tb6_lock)

No new route can be linked once no_v6 is set, so call synchronize_net()
after that and before the nexthop is replaced, to wait for the routes
which were just unlinked.

no_v6 is set for the whole replace, so an IPv6 route added while it is
set is rejected with -EINVAL, even if the replace later fails and leaves
the nexthop IPv6. This is transient and the route can be re-added.

[1] https://syzkaller.appspot.com/bug?id=e17283eb2f8dcf3dd9b47fe6f67a95f71faadad0
[2] https://syzkaller.appspot.com/bug?id=fe3672b290333aced7f4fbf0d3af5dbe7a933878

Fixes: bd11ff421d36 ("ipv6: Get rid of RTNL for SIOCDELRT and RTM_DELROUTE.")
Fixes: 169fd62799e8 ("ipv6: Get rid of RTNL for SIOCADDRT and RTM_NEWROUTE.")
Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
---
 include/net/nexthop.h |  3 ++-
 net/ipv4/nexthop.c    | 34 ++++++++++++++++++++++++++++++++--
 net/ipv6/ip6_fib.c    | 10 +++++++++-
 3 files changed, 43 insertions(+), 4 deletions(-)

diff --git a/include/net/nexthop.h b/include/net/nexthop.h
index f86c115074d7..eabc41270643 100644
--- a/include/net/nexthop.h
+++ b/include/net/nexthop.h
@@ -155,7 +155,8 @@ struct nexthop {
 	u8			nh_flags;
 	bool			is_group;
 	bool			dead;
-	spinlock_t		lock;       /* protect dead and f6i_list */
+	bool			no_v6;      /* being replaced, not for v6 */
+	spinlock_t		lock;       /* protect dead, no_v6, f6i_list */
 
 	refcount_t		refcnt;
 	struct rcu_head		rcu;
diff --git a/net/ipv4/nexthop.c b/net/ipv4/nexthop.c
index 42e55b5a755e..5302df950f2a 100644
--- a/net/ipv4/nexthop.c
+++ b/net/ipv4/nexthop.c
@@ -1599,6 +1599,10 @@ EXPORT_SYMBOL_GPL(fib6_check_nexthop);
 
 /* if existing nexthop has ipv6 routes linked to it, need
  * to verify this new spec works with ipv6
+ *
+ * Not stateless: if no ipv6 route is linked and the new spec does not
+ * work with ipv6, old->no_v6 is set to keep new routes away. The caller
+ * must clear it with nexthop_clear_no_v6() once the replace is done.
  */
 static int fib6_check_nh_list(struct nexthop *old, struct nexthop *new,
 			      struct netlink_ext_ack *extack)
@@ -1606,10 +1610,13 @@ static int fib6_check_nh_list(struct nexthop *old, struct nexthop *new,
 	struct fib6_info *f6i;
 	int err = 0;
 
-	if (list_empty(&old->f6i_list))
+	spin_lock_bh(&old->lock);
+	if (list_empty(&old->f6i_list)) {
+		old->no_v6 = !!fib6_check_nexthop(new, NULL, NULL);
+		spin_unlock_bh(&old->lock);
 		return 0;
+	}
 
-	spin_lock_bh(&old->lock);
 	list_for_each_entry(f6i, &old->f6i_list, nh_list) {
 		err = check_src_addr(&f6i->fib6_src.addr, extack);
 		if (err)
@@ -1623,6 +1630,13 @@ static int fib6_check_nh_list(struct nexthop *old, struct nexthop *new,
 	return fib6_check_nexthop(new, NULL, extack);
 }
 
+static void nexthop_clear_no_v6(struct nexthop *nh)
+{
+	spin_lock_bh(&nh->lock);
+	nh->no_v6 = false;
+	spin_unlock_bh(&nh->lock);
+}
+
 static int nexthop_check_scope(struct nh_info *nhi, u8 scope,
 			       struct netlink_ext_ack *extack)
 {
@@ -2617,6 +2631,14 @@ static int replace_nexthop(struct net *net, struct nexthop *old,
 			return err;
 	}
 
+	/* An IPv6 route unlinked from f6i_list may still be in use, e.g. for
+	 * the delete notification. Wait for it before 'old' can no longer be
+	 * used by IPv6.
+	 */
+	if (!fib6_check_nexthop(old, NULL, NULL) &&
+	    fib6_check_nexthop(new, NULL, NULL))
+		synchronize_net();
+
 	if (old->is_group)
 		err = replace_nexthop_grp(net, old, new, cfg, extack);
 	else
@@ -2660,7 +2682,15 @@ static int insert_nexthop(struct net *net, struct nexthop *new_nh,
 		} else if (new_id > nh->id) {
 			pp = &next->rb_right;
 		} else if (replace) {
+			struct nh_grp_entry *nhge;
+
 			rc = replace_nexthop(net, nh, new_nh, cfg, extack);
+
+			/* see fib6_check_nh_list() */
+			nexthop_clear_no_v6(nh);
+			list_for_each_entry(nhge, &nh->grp_list, nh_list)
+				nexthop_clear_no_v6(nhge->nh_parent);
+
 			if (!rc) {
 				new_nh = nh; /* send notification with old nh */
 				replace_notify = 1;
diff --git a/net/ipv6/ip6_fib.c b/net/ipv6/ip6_fib.c
index 7a13e813ea44..94ec4caa9d88 100644
--- a/net/ipv6/ip6_fib.c
+++ b/net/ipv6/ip6_fib.c
@@ -1405,8 +1405,16 @@ static int fib6_add_rt2node_nh(struct fib6_node *fn, struct fib6_info *rt,
 	if (rt->nh->dead) {
 		NL_SET_ERR_MSG(extack, "Nexthop has been deleted");
 		err = -EINVAL;
+	} else if (rt->nh->no_v6) {
+		NL_SET_ERR_MSG(extack, "Nexthop is being replaced");
+		err = -EINVAL;
 	} else {
-		err = fib6_add_rt2node(fn, rt, info, extack, purge_list);
+		/* The nexthop may have been replaced since it was checked. */
+		rcu_read_lock();
+		err = fib6_check_nexthop(rt->nh, NULL, extack);
+		rcu_read_unlock();
+		if (!err)
+			err = fib6_add_rt2node(fn, rt, info, extack, purge_list);
 		if (!err)
 			list_add(&rt->nh_list, &rt->nh->f6i_list);
 	}
-- 
2.43.0

