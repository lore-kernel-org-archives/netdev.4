Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.224
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907207;
	b=gXSFVw0EQTID+cUe7K1JClcOrBythG99kq71SQn4JdrFGv5dc54Mb01dxSTRIIv7y72p
	 FmoFxpFS/eQonJRUgjO6CVlLtAVIpTiGd1OXL5vquY/JvyKZncgDNigkjHcRjThH3qEES
	 xf2fK2QdHMj2gg9pBE25rdWzSvY7pyibZ0R3DlxP9l/0mSSEqphPbaCIdoVIipQ2zsR6U
	 uYUSEsLfRd++1+PBdVtWHOwnSHLfy5xY34cJHZrVOuLB5Ldk5zb/5QYvMGhu2DqF37sGy
	 cuHrSs+wUJtwl/IQx7N98MbpGgcQaQscR4fzdNytsgBt7AocGhyqLPsbeCtZhcGos5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907207;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fFquKwFK4zNeA3WmaZNnaW4fvyXloL+rSwDH58IOq2s=;
	b=NvnwdZUYFB7GXH2aS1uGGq64IfzCQoYMmsoAe4jPcIWWXDy6CG5umzdx36VhbLyQ8gaX
	 Q5yFIN/eHU8ZC3V08sAb/lIXkExSXkCrZabiMpG6OBED2nDJvz8Pnay2K7USQwWSfiDQf
	 4Ffay0C5Ml74yTcrOghrpATbr0Bkc6FhF9WzTM6nVu4OpfqO1l3uOBfYsGjbyslTpQRP1
	 8kKeFdmqAT99bUqHjsIiP+9sbAm2O0yX4N+xkoY/TuqP6eGS6CN/EZtM6ulHLwysRPIVP
	 2qXgpAMHxp+4L7BBODNd1JDVihumI3ADc8R3Ygf7htRKDJuZT7Qht068m2oowduvPfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UMrHEM1S;
	arc=none smtp.remote-ip=91.218.175.224
Received: from mta0.migadu.com (out-224.mta0.migadu.com [91.218.175.224])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C574606A682
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 02:40:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C574606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UMrHEM1S
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=a7AxRN0MLGnNQyEYYQXY+BP4LG9ItLTXTMi5rJPik4g=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797907205; v=1; x=1798512005;
 b=UMrHEM1StImqghZYeCX2KBuv6uw2UcKh1TXxf/5hAZ1WZ3+g3cjlJYB94x9DGXNAhVODJ2DZ
 mCV/BqI2E2u7UD4fWC8dud3UMYnCqs3NLmb5x9157zxFfTaBSNAx+4dN88jhpqz7MyTObRP3hdf
 FBIrcyscFsBTVKI1oTChx//s=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e73d9296005f8e72;
	Tue, 22 Dec 2026 02:40:05 +0000
X-Mizu-Trace-ID: e73d9296005f8e72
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
Subject: [PATCH net v3 2/2] nexthop: fix NULL deref during IPv6 nexthop replace
Date: Tue, 22 Dec 2026 10:39:39 +0800
Message-ID: <20261222023941.117998-2-jiayuan.chen@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222023941.117998-1-jiayuan.chen@linux.dev>
References: <20261222023941.117998-1-jiayuan.chen@linux.dev>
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

An IPv6 route being deleted is unlinked from f6i_list first, but its
nexthop is still read afterwards for the delete notification:

  CPU0 (RTM_DELROUTE)                 CPU1 (RTM_NEWNEXTHOP, replace)

  spin_lock_bh(&table->tb6_lock)
  fib6_del_route()
    fib6_purge_rt()
      list_del_init(&rt->nh_list)
                                      rtnl_net_lock()
                                      replace_nexthop()
                                        fib6_check_nh_list()
                                          // old->f6i_list is empty
                                        replace_nexthop_single()
                                          old->nh_info = newi // IPv4
                                      rtnl_net_unlock()
    inet6_rt_del_notify()
      rt6_fill_node()
        nexthop_fib6_nh(nh) // NULL
        fib_nexthop_info()  // NULL deref
  spin_unlock_bh(&table->tb6_lock)

An empty f6i_list does not mean no IPv6 route is still using the nexthop.
The delete holds tb6_lock, so call synchronize_net() before the nexthop
is changed from IPv6 to IPv4, to wait for the in-flight delete.

This predates the RTNL removal: a nexthop route can also be deleted
without RTNL by the GC, e.g. "ip route add ... nhid 1 expires 10".

Fixes: 7bf4796dd099 ("nexthops: add support for replace")
Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
---
Sashiko AI review worried this synchronize_net() runs before the replace
is validated, so a replace bound to fail (e.g. an IPv6 nexthop replaced
by a group with an IPv4 member) also waits one expedited grace period,
and that an unprivileged loop of them could stall the whole host.

I tested it: flooding such failing replaces is no worse for the rest of
the system than flooding failing replaces that take no grace period, since
both are serialized by the rtnl they already hold and the grace period
mostly slows the caller itself. Keeping the form Ido reviewed.

Sashiko also noted that fib6_check_nexthop(old/new, NULL, NULL) runs
NL_SET_ERR_MSG(), which traces netlink:netlink_extack before checking
for a NULL extack, so a plain IPv4 replace now emits a bogus "IPv6
routes can not use an IPv4 nexthop" trace event even when it succeeds.
That is only a trace artifact with no functional effect; kept the simple
fib6_check_nexthop() call rather than open-coding the family/has_v4/fdb
checks.
---
 net/ipv4/nexthop.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/ipv4/nexthop.c b/net/ipv4/nexthop.c
index 42e55b5a755e..829f5b4f7951 100644
--- a/net/ipv4/nexthop.c
+++ b/net/ipv4/nexthop.c
@@ -2617,6 +2617,14 @@ static int replace_nexthop(struct net *net, struct nexthop *old,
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
-- 
2.43.0

