Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728448;
	b=Ch9eGnDPUXMraxmYBfN/5flgrqNaAI5E86MoktQaPVzmP6i8VGNXYjYlk5THKWs6Puos
	 8quE/ttTyW0Vomn32Kzm7VVSbAy5qRrWTsyh3OSzq6wkj7Z1FojDmEKVwqwOrJRwA+Xy5
	 26cFQPwBzVmDkrVpvimt2MUF1doOhUFz6pQmvLBuEr0l53hX7y743Wxyof2bq0Gg0/lBy
	 pZcSQeNuqES6Ufg/3Qna5zdqrd0a+XkkomzMCbJkoj0hteaaURS5w/G/+11GLllqvafYf
	 cG80Ch/vWYU64QKdSg6oFw7hmOfHMB/E5XAQewXUx9geAmm8imMPij5XcTak1ouAZjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728448;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=fr2+tJgmnajoSW8OoIX12lANNGzq8/2uCnZIzyuT6r4=;
	b=wK4Z2z5eeV1GpU2D5EaCz9TjK9ZHEKHtmJetCQL+azzA1m/T8F5JYvMQDSovxJXkhlXd
	 Xr/04n3V7Tjz2vcIcB1LuOJ17ms5RQcmV5+Y0dFFdmb0cTQ/VCKyZ8BSLAD2WWqykiRoU
	 IRq4iqr8Yr+Tx5kOUbAJrkzx5jjsFfJvSufhkHPP/wrx4arjrJv5u8N4L4foRBlQfeEN1
	 2xojK0TG1SRBDor+fMV1aGm3KQeV0UHMX/vniQ9dHxWmdcI+VIECF87Uuz0uSW/CNQCpj
	 TY2NbeV0WmiaNFZIcNjR0+3Bm5fUJYOmmN3Hn+5btDYqvutuHtywwVaGv+th7CjjnEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=U1rXkJ1b;
	arc=none smtp.remote-ip=95.215.58.64
Received: from mta1.migadu.com (out-64.mta1.migadu.com [95.215.58.64])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40ED4606A33F
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 01:00:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40ED4606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=U1rXkJ1b
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=+OjkY71Avlmn+SOktrR8zX8jtgiEmH6aG2xuwivKM4w=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797728443; v=1; x=1798333243;
 b=U1rXkJ1buZv/E0vlFUP69vC0SSdVV1DVD0P/odDBR4QEie1JDaAAEqzcTxr3ld7QsbGZ8gf9
 FWt3hViSEd3vscXbQs8ofLxOBwhCjFAp7G2HC+tzFEqlD5Bd9hebE3XYPgwlEPFnqMKJfNtkleS
 tDjWaAwklR6LM/VRD/EBNOSk=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4102fd817d22ce50;
	Sun, 20 Dec 2026 01:00:30 +0000
X-Mizu-Trace-ID: 4102fd817d22ce50
X-Migadu-Flow: FLOW_OUT
From: Jiayuan Chen <jiayuan.chen@linux.dev>
To: netdev@vger.kernel.org
Cc: Jiayuan Chen <jiayuan.chen@linux.dev>,
	Ido Schimmel <idosch@nvidia.com>,
	David Ahern <dsahern@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>
Subject: [PATCH net v2 1/2] ipv6: fix IPv6 route being linked to an IPv4 nexthop
Date: Sun, 20 Dec 2026 09:00:15 +0800
Message-ID: <20261220010018.162455-1-jiayuan.chen@linux.dev>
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
---
v1: https://lore.kernel.org/netdev/20261215074219.196856-1-jiayuan.chen@linux.dev/

v2: reinstate RTNL for routes with a nexthop id instead of the no_v6 flag;
    drop the second patch, no longer needed.
---
 net/ipv6/route.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/net/ipv6/route.c b/net/ipv6/route.c
index 795a449f57b8..2c6a06968be3 100644
--- a/net/ipv6/route.c
+++ b/net/ipv6/route.c
@@ -5713,6 +5713,7 @@ static int inet6_rtm_delroute(struct sk_buff *skb, struct nlmsghdr *nlh,
 static int inet6_rtm_newroute(struct sk_buff *skb, struct nlmsghdr *nlh,
 			      struct netlink_ext_ack *extack)
 {
+	struct net *net = sock_net(skb->sk);
 	struct fib6_config cfg;
 	int err;
 
@@ -5725,8 +5726,19 @@ static int inet6_rtm_newroute(struct sk_buff *skb, struct nlmsghdr *nlh,
 
 	if (cfg.fc_mp)
 		return ip6_route_multipath_add(&cfg, extack);
-	else
+
+	if (!cfg.fc_nh_id)
 		return ip6_route_add(&cfg, GFP_KERNEL, extack);
+
+	/* A nexthop can be replaced from IPv6 to IPv4 without RTNL. The
+	 * replace side takes RTNL, so take it here too to not link an IPv6
+	 * route to a nexthop that is becoming IPv4.
+	 */
+	rtnl_net_lock(net);
+	err = ip6_route_add(&cfg, GFP_KERNEL, extack);
+	rtnl_net_unlock(net);
+
+	return err;
 }
 
 /* add the overhead of this fib6_nh to nexthop_len */
-- 
2.43.0

