Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907195;
	b=Y5g7miLNCGabnfgsGIBvhGbw683UAq+D+/E+GgUUlMelK1dlxkPcoBbE/gBPMMcm+9MQ
	 2eaclxDrm5InXhtDORSjKn3M7lsdGcc6u7Lx7mxeodOLC03s9n306ePcbhsJ1ZjXPfS5k
	 rWmezZwjjSdvq471WUI2HEoIcj5gSsT0asvUVUj7kre2M2/cY40CdYLnaJyiM+llK3ps9
	 JZun7IGJp8AAk7JHDWLC5s49K4usc1o7vXQCNPvKQdIL8tXPeVJNe+bMwt317h9d3KrND
	 guyr5cIUExsLnFNDE1a71S0q1N+u6R2oe73i0IeAEOEqpQhQsFsI1TKTTaDiwUefhgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907195;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=fzgiCWXn1DUgIFNka3nj8WCObHTw6NO+7B99r/nMWwI=;
	b=uKlDBV2yjflkfnWpGhetLTC9GOu6nertjkjuWzXpggxehENrCHk8y9YVdBjdFnsgaE+O
	 LTZaI4IsJtBQRDfkoNXdgbdpNf83ZLI7YOlC76viHKDYQ76X9xHtoRbBUBNujODxwObmb
	 KneKgJEq7WcrBxKJksVcY6X38zNKc71+ESqvyOmiISZOD/B63A1Sh2qZHaf05srdnGjEG
	 opf0I7DcIVyvrhAu40LD+wk6vtJkSavQSavhwN2Unl8rlV01QopIKrJh/YVQ/IkYvglWA
	 OXWptKIFQe2PZS6EhL9ZdXwUj1Ye42wQDdHFFyNzEafd6YfB4NkFmnlQN0FWXxIudZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OdYWNswb;
	arc=none smtp.remote-ip=95.215.58.155
Received: from mta1.migadu.com (out-155.mta1.migadu.com [95.215.58.155])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94D76606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 02:39:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94D76606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OdYWNswb
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=upzUD7UcG4qo6WoCmdu5Y2xWoLUeolOdXCQv01OsdsE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797907192; v=1; x=1798511992;
 b=OdYWNswbeJ/zGvN/sUscQsVn8SDJCS6QLwXhL+jNcBlswhEhIyOhAU5rtD/71se5UW7HgW4d
 icFQpg55tNYUZo346DMMOCOZ8+lhlvpZJKlR4CIS22WtI1gi6FcRL/vJTiYR/RD7dax+DsRyrt+
 U09AOPB4uqjW+YqXrpDXeWbM=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ec85a48afa80227d;
	Tue, 22 Dec 2026 02:39:52 +0000
X-Mizu-Trace-ID: ec85a48afa80227d
X-Migadu-Flow: FLOW_OUT
From: Jiayuan Chen <jiayuan.chen@linux.dev>
To: netdev@vger.kernel.org,
	idosch@nvidia.com
Cc: Jiayuan Chen <jiayuan.chen@linux.dev>,
	David Ahern <dsahern@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>
Subject: [PATCH net v3 1/2] ipv6: fix IPv6 route being linked to an IPv4 nexthop
Date: Tue, 22 Dec 2026 10:39:38 +0800
Message-ID: <20261222023941.117998-1-jiayuan.chen@linux.dev>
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

syzbot reported crashes consistent with this race [1] [2].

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
    list_add(&rt->nh_list, &nh->f6i_list)

The IPv6 route then points at an IPv4 nexthop, and a later lookup calls
nexthop_fib6_nh() which returns NULL, leading to a NULL deref.

nexthop replace runs under RTNL. Take RTNL too when adding an IPv6 route
with a nexthop id, so the two are serialized: either replace sees the
route in f6i_list and is rejected, or the route sees the replaced
nexthop and is rejected.

Routes without a nexthop id stay lockless.

[1] https://syzkaller.appspot.com/bug?id=e17283eb2f8dcf3dd9b47fe6f67a95f71faadad0
[2] https://syzkaller.appspot.com/bug?id=fe3672b290333aced7f4fbf0d3af5dbe7a933878

Fixes: 169fd62799e8 ("ipv6: Get rid of RTNL for SIOCADDRT and RTM_NEWROUTE.")
Suggested-by: Ido Schimmel <idosch@nvidia.com>
Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
---
v1: https://lore.kernel.org/netdev/20261215074219.196856-1-jiayuan.chen@linux.dev/

v2: https://lore.kernel.org/netdev/20261220010018.162455-1-jiayuan.chen@linux.dev/
    reinstate RTNL for routes with a nexthop id instead of the no_v6 flag;
    drop the second patch, no longer needed.

v3: drop the inaccurate comment in inet6_rtm_newroute().
---
 net/ipv6/route.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/net/ipv6/route.c b/net/ipv6/route.c
index 795a449f57b8..fd6895b113af 100644
--- a/net/ipv6/route.c
+++ b/net/ipv6/route.c
@@ -5713,6 +5713,7 @@ static int inet6_rtm_delroute(struct sk_buff *skb, struct nlmsghdr *nlh,
 static int inet6_rtm_newroute(struct sk_buff *skb, struct nlmsghdr *nlh,
 			      struct netlink_ext_ack *extack)
 {
+	struct net *net = sock_net(skb->sk);
 	struct fib6_config cfg;
 	int err;
 
@@ -5725,8 +5726,15 @@ static int inet6_rtm_newroute(struct sk_buff *skb, struct nlmsghdr *nlh,
 
 	if (cfg.fc_mp)
 		return ip6_route_multipath_add(&cfg, extack);
-	else
+
+	if (!cfg.fc_nh_id)
 		return ip6_route_add(&cfg, GFP_KERNEL, extack);
+
+	rtnl_net_lock(net);
+	err = ip6_route_add(&cfg, GFP_KERNEL, extack);
+	rtnl_net_unlock(net);
+
+	return err;
 }
 
 /* add the overhead of this fib6_nh to nexthop_len */
-- 
2.43.0

