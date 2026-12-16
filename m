Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797450261;
	b=h+G/Ot1zmF9qI8Yt/KdE3dNDZGA6kfrzEmTDVap3svOjDlMHzoPExjikRicfkH0SEtXS
	 1Wv2G85stLUOvLL7i9hA0JEDJjqGrRWBaCEyU87C3suRAOz2udTdBr//yMQxh2jzVPJVb
	 434FB4lCDnRTnNLzQmkbU+d5h7CFahfjBSRoUfzfpmfkNGfc3tGH1JTVJ+VUr9okugVql
	 xd8I4gzCUyCzzUTq5/wsVDdkJnRpSUNItDJOiyHI28TvaYGctTbFkIh7v6w9bJ8zF4Cki
	 jbMDPg/FoZvLZtJtvExDdBdBgj1TkGKZ2pzvCXPpzJYcPRpw7eYJBnz07bjpnJ0PUAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797450261;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+V5pnDi9UzervqBbuK4NrO9pmjgsX20q1Lf/5+gjFZ8=;
	b=4vn89M2iwfDMDjvLAjFSz6B8g8hVbTLVL+IZG1lrzODqeQlGgJ5/8HsWC4y3kXOQGv2Q
	 65bBRmlzDf8misHLsIvAnVOfCaB7utadn5/lWP9F86mPX++N+5De+QizRD/FsA0DHbHl5
	 KLUYLutQsqOCs3SPCkfc88Ysw1EdIu1pZ6+D7Lz0TgK70moDgU6oYDLW7hd5tJBOm7S9W
	 DMCqqMd2dvBHBUC6jbE2j6pzdRExKY0Fhh0ebgCiAqeo2I/bFpuSsC5VHwqaC6bQXuoEW
	 uhUtitDLKOYGJ35v4jSl4mv2t1pbQRnRTHHLh0luFv4tM0zM1CQ0Eioje3JkbYjA5Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fzNPH9H0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B45F606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 19:44:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fzNPH9H0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0B711F00936;
	Wed, 16 Dec 2026 19:44:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797450261;
	bh=+V5pnDi9UzervqBbuK4NrO9pmjgsX20q1Lf/5+gjFZ8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fzNPH9H0YT7k9Udx5ETQcJdXjbuMaWOYpy58zZ/73O+DyRN5OaZq93frhwFN7sxFC
	 sQKRluW5cYmwL+hV7krq4VAj7VV1NB3+GbkoDiaG1RtGpWTQKGSCOhqEVx1Bt8SBiN
	 fZdscECX3tDO+lYbTnfSO3yLuJ8nmsToq8ZZcs59/iHQRSsxGV/0sKg7WGfC+4kWPo
	 hmzZ6O2vJ1Blhx/+BUKWFjuaw5w/jX7BcsRUWhRC/+Eblz7pJSNoV4ogyKF/4e0aJf
	 g9Rv/5ta9dpDEi38Kdh90cs++UKNuMDnkuL7iW/U1qb9bQjd2ypLBiC4apBTzXv86D
	 7IapiYw58LFNA==
From: Eric Dumazet <edumazet@kernel.org>
To: "David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Manas <manas@hacktron.ai>
Subject: [PATCH net 1/2] nexthop: fix race between nexthop replace and IPv6 route add
Date: Wed, 16 Dec 2026 20:44:11 +0100
Message-ID: <20261216194412.603152-2-edumazet@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216194412.603152-1-edumazet@kernel.org>
References: <20261216194412.603152-1-edumazet@kernel.org>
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

Since IPv6 route additions no longer hold RTNL, an IPv6 route can be
linked to a nexthop that is concurrently replaced by an IPv4 one:

CPU0 (RTM_NEWROUTE, RCU only)        CPU1 (RTM_NEWNEXTHOP replace, RTNL)
ip6_route_info_create_nh()
  fib6_check_nexthop() : AF_INET6, ok
                                     replace_nexthop()
                                       fib6_check_nh_list()
                                         old->f6i_list is empty, ok
                                       replace_nexthop_single()
                                         old->nh_info = IPv4 nh_info
fib6_add()
  fib6_add_rt2node_nh()
    only checks nh->dead, links route

The same race exists when a nexthop group is replaced, or when a
group member is replaced.

nexthop_fib6_nh() then returns NULL, which is dereferenced by
rt6_fill_node_nexthop() as soon as the route is notified:

Oops: general protection fault, probably for non-canonical address 0xdffffc0000000002: 0000 [#1] SMP KASAN NOPTI
KASAN: null-ptr-deref in range [0x0000000000000010-0x0000000000000017]
RIP: 0010:fib_nexthop_info+0x8c/0x8e0
Call Trace:
 rt6_fill_node+0x1a6d/0x2650
 __inet6_rt_notify+0x127/0x290
 fib6_add_rt2node+0x1e1c/0x3ad0
 fib6_add+0x5cb/0x1d40
 ip6_route_add+0xd5/0x1a0
 inet6_rtm_newroute+0xf5/0x100
 rtnetlink_rcv_msg+0x7d1/0xc10
 netlink_rcv_skb+0x13f/0x3d0
 netlink_unicast+0x642/0x9e0
 netlink_sendmsg+0x7d3/0xf00
 __sys_sendto+0x39f/0x400

Holding nh->lock for the whole replace is not possible, as nexthop
notifiers can sleep.

Instead, fib6_check_nh_list() now runs under nh->lock, and if no IPv6
route uses the nexthop and the new one is not suitable for IPv6, it
sets a new nh->v6_blocked flag, on the replaced nexthop and on the
groups using it. replace_nexthop() clears these flags on exit, after
the new definition has been published.

fib6_add_rt2node_nh() refuses to link a route to a blocked nexthop,
and checks again the nexthop with fib6_check_nexthop() under nh->lock.

The issue was reported with a reproducer; the report does not state
how it was discovered. The reproducer runs as an unprivileged user in
a new user and network namespace: one thread adds an IPv6 route using
nexthop id 42 while another thread replaces nexthop 42 with an IPv4
nexthop. No kernel modification is needed, the crash happens within
a few iterations on a 4 vCPU KASAN guest.

With this patch, the reproducer completes 30000 iterations without
issue on KASAN and PROVE_LOCKING/PROVE_RCU kernels, and all tests of
tools/testing/selftests/net/fib_nexthops.sh pass, including the
torture tests.

Fixes: 169fd62799e8 ("ipv6: Get rid of RTNL for SIOCADDRT and RTM_NEWROUTE.")
Reported-by: Manas <manas@hacktron.ai>
Cc: Kuniyuki Iwashima <kuniyu@google.com>
Cc: David Ahern <dsahern@kernel.org>
Cc: Ido Schimmel <idosch@nvidia.com>
Signed-off-by: Eric Dumazet <edumazet@kernel.org>
---
 include/net/nexthop.h |  3 ++-
 net/ipv4/nexthop.c    | 43 +++++++++++++++++++++++++++++++++----------
 net/ipv6/ip6_fib.c    | 24 ++++++++++++++++++++----
 3 files changed, 55 insertions(+), 15 deletions(-)

diff --git a/include/net/nexthop.h b/include/net/nexthop.h
index f86c115074d7ab991fe3f57b2963252eaa8841d1..9fd989e9538bc7ae3ab1e81b0b92abb7dbef3c52 100644
--- a/include/net/nexthop.h
+++ b/include/net/nexthop.h
@@ -155,7 +155,8 @@ struct nexthop {
 	u8			nh_flags;
 	bool			is_group;
 	bool			dead;
-	spinlock_t		lock;       /* protect dead and f6i_list */
+	bool			v6_blocked; /* being replaced, unfit for IPv6 */
+	spinlock_t		lock;       /* protect dead, v6_blocked, f6i_list */
 
 	refcount_t		refcnt;
 	struct rcu_head		rcu;
diff --git a/net/ipv4/nexthop.c b/net/ipv4/nexthop.c
index 42e55b5a755ee5aa3559462858f84fdbaa6a9a3a..3297231dafe2c6103ab4b4e7afd7d8faf7aa0952 100644
--- a/net/ipv4/nexthop.c
+++ b/net/ipv4/nexthop.c
@@ -1603,24 +1603,38 @@ EXPORT_SYMBOL_GPL(fib6_check_nexthop);
 static int fib6_check_nh_list(struct nexthop *old, struct nexthop *new,
 			      struct netlink_ext_ack *extack)
 {
+	bool v6_ok = !fib6_check_nexthop(new, NULL, NULL);
 	struct fib6_info *f6i;
 	int err = 0;
 
-	if (list_empty(&old->f6i_list))
-		return 0;
-
 	spin_lock_bh(&old->lock);
+	if (list_empty(&old->f6i_list)) {
+		/* IPv6 routes are added without RTNL. If @new can not
+		 * be used by IPv6, prevent fib6_add() from linking a
+		 * route to @old until replace_nexthop() completes.
+		 */
+		old->v6_blocked = !v6_ok;
+		goto unlock;
+	}
+
 	list_for_each_entry(f6i, &old->f6i_list, nh_list) {
 		err = check_src_addr(&f6i->fib6_src.addr, extack);
 		if (err)
 			break;
 	}
+	if (!err && !v6_ok)
+		err = fib6_check_nexthop(new, NULL, extack);
+unlock:
 	spin_unlock_bh(&old->lock);
 
-	if (err)
-		return err;
+	return err;
+}
 
-	return fib6_check_nexthop(new, NULL, extack);
+static void fib6_unblock_nh(struct nexthop *nh)
+{
+	spin_lock_bh(&nh->lock);
+	nh->v6_blocked = false;
+	spin_unlock_bh(&nh->lock);
 }
 
 static int nexthop_check_scope(struct nh_info *nhi, u8 scope,
@@ -2590,7 +2604,7 @@ static int replace_nexthop(struct net *net, struct nexthop *old,
 
 	err = fib6_check_nh_list(old, new, extack);
 	if (err)
-		return err;
+		goto out;
 
 	if (!new->is_group) {
 		struct nh_info *nhi = rtnl_dereference(new->nh_info);
@@ -2605,16 +2619,17 @@ static int replace_nexthop(struct net *net, struct nexthop *old,
 		if (new_is_reject &&
 		    nexthop_num_path(nhge->nh_parent) > 1) {
 			NL_SET_ERR_MSG(extack, "Blackhole nexthop can not be a member of a group with more than one path");
-			return -EINVAL;
+			err = -EINVAL;
+			goto out;
 		}
 
 		err = fib_check_nh_list(nhge->nh_parent, new, extack);
 		if (err)
-			return err;
+			goto out;
 
 		err = fib6_check_nh_list(nhge->nh_parent, new, extack);
 		if (err)
-			return err;
+			goto out;
 	}
 
 	if (old->is_group)
@@ -2629,6 +2644,14 @@ static int replace_nexthop(struct net *net, struct nexthop *old,
 		nexthop_put(new);
 	}
 
+out:
+	/* Unblock after the swap, so that fib6_add() sees the new
+	 * nexthop definition once it can link routes again.
+	 */
+	fib6_unblock_nh(old);
+	list_for_each_entry(nhge, &old->grp_list, nh_list)
+		fib6_unblock_nh(nhge->nh_parent);
+
 	return err;
 }
 
diff --git a/net/ipv6/ip6_fib.c b/net/ipv6/ip6_fib.c
index 79490c86bb9f90aae2f896660c079aea4d7e013c..220c750c51f0e717a851937ed8743a9c59554750 100644
--- a/net/ipv6/ip6_fib.c
+++ b/net/ipv6/ip6_fib.c
@@ -1403,12 +1403,28 @@ static int fib6_add_rt2node_nh(struct fib6_node *fn, struct fib6_info *rt,
 	if (rt->nh->dead) {
 		NL_SET_ERR_MSG(extack, "Nexthop has been deleted");
 		err = -EINVAL;
-	} else {
-		err = fib6_add_rt2node(fn, rt, info, extack, purge_list);
-		if (!err)
-			list_add(&rt->nh_list, &rt->nh->f6i_list);
+		goto unlock;
 	}
 
+	if (rt->nh->v6_blocked) {
+		NL_SET_ERR_MSG(extack, "Nexthop is being replaced by one IPv6 routes can not use");
+		err = -EINVAL;
+		goto unlock;
+	}
+
+	/* The nexthop may have been replaced since
+	 * ip6_route_info_create_nh() checked it.
+	 */
+	rcu_read_lock();
+	err = fib6_check_nexthop(rt->nh, NULL, extack);
+	rcu_read_unlock();
+	if (err)
+		goto unlock;
+
+	err = fib6_add_rt2node(fn, rt, info, extack, purge_list);
+	if (!err)
+		list_add(&rt->nh_list, &rt->nh->f6i_list);
+unlock:
 	spin_unlock(&rt->nh->lock);
 
 	return err;
-- 
2.53.0

