Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728460;
	b=JPYWj8vZeNc8LeOfwhwaQDULbAk0CX8O7CWhrlVJRHcuuB+uK2eO4k+2HTQdoicePJsQ
	 eDVXklZoRJhdP4ib1Fy5gO8rPv96jT4bQ/6hF0vwMFXBU78C0/JfRtWGCqHYA+0+TiyOR
	 f+h7zvUSgzs1gcHkHfKna97qlRqOlmyUURnAylCBZjmcnUANEZ4AWpVT5ybkGmwt8ll2r
	 Ilstefs57kufavx7m2gGC0rS08s4nzplkLflknjB+ihTBGLhDC5DXZEOT0M9JFdET0cVC
	 UIZ3b5ttmsyKKm42cmooPDkkGrTLrccKQLaf2IBUR2qyHz4qdS8DBxMU3u1cdkh0eEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728460;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UsjqZn89gisRomI+334z+o6p91DiDePN+Kf5k9Q2CWY=;
	b=iMto91eUFCvww0k37e1nN00hQLca7ime7wkqErBwbit+umQtuCYez5M0wzOIwn7rjDue
	 oPxlZcvHdBVmyWCUiCm5nQhnUtRAkTzWVqIw2nVhPn2/llLibPnsUOtMLvYfCpNCZLnAH
	 x3K2pvuTj4Y3AfqY7ZHCvQSHM1Mrz82H6Ieju7piASlTn88sQiF0/fFoicfVcx5AxQBI+
	 IjXBHUx0OFKrkpENomzSWx2EVrwTjmPmrmjat0JZ86hYG5EdwoBcyxVZwvQAdjWSx7Xmh
	 CO0TsZwlL2jxDOzL7n00WzuioYjl6yd36+mUiNSfiWmgcZ13wg74kJy+bbEyqlwhU/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gnCp0m2j;
	arc=none smtp.remote-ip=95.215.58.69
Received: from mta1.migadu.com (out-69.mta1.migadu.com [95.215.58.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C800D606A332
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 01:00:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C800D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gnCp0m2j
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=M8ivIR11ybmWR/BiijkTR+UIFcTtHHgnfqOwheRH8qg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797728457; v=1; x=1798333257;
 b=gnCp0m2jvanSXmI29amtEtqYW7rCeqPSonQngecKjBgSn6+ceYYYeh2dUBiRBzd++i1oJRHA
 gR5iHF7AssdeVf1YBpZXZ3Z1/Vv/aWQFJVFy550xVyEpjYYL5oyXazidUr7qKUdOfqWREqtv6K0
 wtzT65wILd4OzVFPophGUkTA=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a8577f33edc4ffec;
	Sun, 20 Dec 2026 01:00:57 +0000
X-Mizu-Trace-ID: a8577f33edc4ffec
X-Migadu-Flow: FLOW_OUT
From: Jiayuan Chen <jiayuan.chen@linux.dev>
To: netdev@vger.kernel.org
Cc: Jiayuan Chen <jiayuan.chen@linux.dev>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>
Subject: [PATCH net v2 2/2] nexthop: fix NULL deref during IPv6 nexthop replace
Date: Sun, 20 Dec 2026 09:00:16 +0800
Message-ID: <20261220010018.162455-2-jiayuan.chen@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220010018.162455-1-jiayuan.chen@linux.dev>
References: <20261220010018.162455-1-jiayuan.chen@linux.dev>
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

