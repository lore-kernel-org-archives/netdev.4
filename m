Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797320559;
	b=VrwRZ7Kvz+lRobamP4JahP1WEFBPyn1JNXfUpqFy17Md+e96PDMJZiC1Q24rCgMIFBo5
	 6nX60E+0VRhtaGiCQe/oCKMZ5giGOCU2Jl/TSwDBVe1dWiMQNo+Fo+Ax/qiUF4t9BxaPY
	 RWqXDs5JRIm0z8vJTs3ooOS+G1bc2jrFFosSB8ixvHHxKAVrePH2n5KM83O6AK2MeJ5al
	 OCPUoDe5QPhxogW7AAMBQQLRZr2gcgAmAMdm9Gj1vUPZlRuaWdzM5rPVjdsImApd0u9Ms
	 mfW6g0xyHl/PigvoJcK1Of8orBlp9Nc8qG4COy8Zv1sVQywoPQGEpzqPnCKCsalq/0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320559;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1Kk9mTa/WaTcXp+9b7i75nm6Z04Cn2c6TJMInB8SZog=;
	b=iPq6MLkmYPwdNGMrU5L3mzO8rI1/Vd/rrfMHe/W0ZF6yW+n/N9WdXJFHOFpIDlhQdBDj
	 9AQHtpFzQdPrI4pvXWviwfqzTMNFfH7ggCJNnoid6I/UqDEzcYV7Os67XNY0OOl8FujQp
	 m5qKbbZiCTrobze8b6mx7pcmer00APzNxTBI+vP2LVBvN81LWhdUGPgVZcDtyKgaoba8C
	 7Jkn8X7HgJP5GFU4lv+68QR74QUEL6c5Wu/I5bATaMPeFOansK/FCh5q0lTavQAxu2/77
	 TBTCEunVQmpDJXjLpcBgq2Fhz4MyCK4S1XcMcnzL+4KwRrrDzpm8ibCy4ZARx8riqNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Y4aVvFRT;
	arc=none smtp.remote-ip=91.218.175.17
Received: from mta0.migadu.com (out-17.mta0.migadu.com [91.218.175.17])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84DB9606A322
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 07:42:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84DB9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Y4aVvFRT
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=dH0GsIeKzSwjdBNEgH3ehe69UXi6T4xHhUNYPVcFSXE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797320556; v=1; x=1797925356;
 b=Y4aVvFRTWS5vtbYzGDqzCo899Z0V1kYdTlnUMALSm71Sqa/re+UZrTPIX4KhgaWVIeCXZicZ
 egS/wnbcFkfG3a6Fl21+igzVMyb3BwlnXahyxq0FO+cRylac16HMq+SXdIXm+UzBKixcwRgeFa9
 +YVewT9Uj5/v/5HLWRhQBPec=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b1f6be4bed50adf3;
	Tue, 15 Dec 2026 07:42:36 +0000
X-Mizu-Trace-ID: b1f6be4bed50adf3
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
Subject: [PATCH net v1 2/2] ipv6: fix NULL deref and UAF of fib6_nh in ip6_route_info_create_nh()
Date: Tue, 15 Dec 2026 15:42:15 +0800
Message-ID: <20261215074219.196856-2-jiayuan.chen@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215074219.196856-1-jiayuan.chen@linux.dev>
References: <20261215074219.196856-1-jiayuan.chen@linux.dev>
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

ip6_route_info_create_nh() reads nh->nh_info twice, in
fib6_check_nexthop() and in nexthop_fib6_nh(), and uses the returned
fib6_nh for the fc_prefsrc check after rcu_read_unlock().

RTM_NEWROUTE does not hold RTNL, so the nexthop can be replaced in the
meantime.

If it is replaced with an IPv4 one between the two reads,
nexthop_fib6_nh() returns NULL:

  CPU0 (RTM_NEWROUTE)                 CPU1 (RTM_NEWNEXTHOP, replace)

  ip6_route_info_create_nh()
    rcu_read_lock()
    fib6_check_nexthop(nh) // IPv6
                                      rtnl_net_lock()
                                      replace_nexthop_single()
                                        old->nh_info = newi // IPv4
                                      rtnl_net_unlock()
    fib6_nh = nexthop_fib6_nh(nh) // NULL
    rcu_read_unlock()
    dev = fib6_nh->fib_nh_dev // NULL deref

If it is replaced after rcu_read_unlock(), the old nh_info which fib6_nh
points into can be freed:

  CPU0 (RTM_NEWROUTE)                 CPU1 (RTM_NEWNEXTHOP, replace)

  ip6_route_info_create_nh()
    rcu_read_lock()
    fib6_nh = nexthop_fib6_nh(nh) // &oldi->fib6_nh
    rcu_read_unlock()
                                      rtnl_net_lock()
                                      replace_nexthop()
                                        replace_nexthop_single()
                                          old->nh_info = newi
                                          new->nh_info = oldi
                                        nexthop_put(new)
                                          call_rcu_hurry(nexthop_free_rcu)
                                      rtnl_net_unlock()

                                      nexthop_free_rcu()
                                        nexthop_free_single()
                                          kfree(oldi)
    dev = fib6_nh->fib_nh_dev // UAF

Get fib6_nh under RCU right where it is used, and reject the route if
the nexthop is not an IPv6 one anymore.

Fixes: 169fd62799e8 ("ipv6: Get rid of RTNL for SIOCADDRT and RTM_NEWROUTE.")
Fixes: 8e5f1bb81274 ("ipv6: Narrow down RCU critical section in inet6_rtm_newroute().")
Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
---
 net/ipv6/route.c | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/net/ipv6/route.c b/net/ipv6/route.c
index 7abf78b62338..dfd80fa603d1 100644
--- a/net/ipv6/route.c
+++ b/net/ipv6/route.c
@@ -3909,7 +3909,6 @@ static int ip6_route_info_create_nh(struct fib6_info *rt,
 		}
 
 		rt->nh = nh;
-		fib6_nh = nexthop_fib6_nh(rt->nh);
 
 		rcu_read_unlock();
 	} else {
@@ -3919,8 +3918,6 @@ static int ip6_route_info_create_nh(struct fib6_info *rt,
 		if (err)
 			goto out_release;
 
-		fib6_nh = rt->fib6_nh;
-
 		/* We cannot add true routes via loopback here, they would
 		 * result in kernel looping; promote them to reject routes
 		 */
@@ -3931,13 +3928,21 @@ static int ip6_route_info_create_nh(struct fib6_info *rt,
 	}
 
 	if (!ipv6_addr_any(&cfg->fc_prefsrc)) {
-		struct net_device *dev = fib6_nh->fib_nh_dev;
-
-		if (!ipv6_chk_addr(net, &cfg->fc_prefsrc, dev, 0)) {
+		rcu_read_lock();
+		fib6_nh = rt->nh ? nexthop_fib6_nh(rt->nh) : rt->fib6_nh;
+		if (!fib6_nh) {
+			NL_SET_ERR_MSG(extack, "IPv6 routes can not use an IPv4 nexthop");
+			err = -EINVAL;
+		} else if (!ipv6_chk_addr(net, &cfg->fc_prefsrc,
+					  fib6_nh->fib_nh_dev, 0)) {
 			NL_SET_ERR_MSG(extack, "Invalid source address");
 			err = -EINVAL;
-			goto out_release;
 		}
+		rcu_read_unlock();
+
+		if (err)
+			goto out_release;
+
 		rt->fib6_prefsrc.addr = cfg->fc_prefsrc;
 		rt->fib6_prefsrc.plen = 128;
 	}
-- 
2.43.0

