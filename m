Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797998846;
	b=06vHJDDqkLQ64fXg0KN+EAi/yDhaAfE1+I8cYwzz+k9XNIN3Hxi2ZUkg+RCYkJtSLLtZ
	 u5i0tp052RCGEDasZGsgr99H+tjKrDOZuxMtmpJ3oXaH5T0ZKi/QECiveKP3v01F1zTZq
	 aBjc/sXhf885bpGUXmclwjuDlGP+N/ZkgFNw4DBK9AqDJBb3A/lUg7d8t2I8T2IeaON83
	 g2A8c2Qf+tk+bwhFJ+hnepSuxa1vEvflvf8btyt3n0QOr76aMLqyug36Fg9ro7R01vyoX
	 1DC8Le9KNlXEHC+GS91KSo6tydL6ELaO5u+2QeqU9vyOdMUUV3vq1GUbGYkgI5BOJgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797998846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ljm2uOSGjONfA8RRZd8kA7CJIE3MIVmFWRTXlC2XOoE=;
	b=EeGvNjFL9XoQMqZRAaTKDuz5qoytTJN+DuOgY32vMIJT8LNBp+mkkzyeoj8MuMDyfVRC
	 IlRsgz0AX80UpfksHSsB0nYjlYdAtk9ql/cFX1qIhLOLcRkx56KWxx4EQHdsAuZar4gZU
	 KM/bG9uysvGaf1TD1WriDilRUXysbc1RNbclqH6PgmHa5WuODyYZarBcWdgEWV/k1qFoZ
	 Vps3u9cg1pnqRpvkH2//EZD2Cs2lsRZoaDd5toN5IyvlIiEup5QuB6BHoyAaAcavnnr4x
	 Vj2Re+BMzu5QWrISHmhdJTxJeKw0VcnLk5C8AX8F4t+niUH1SJBjAktvXcrtAIJmOsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nO2A1agC;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 904C0606A33F
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 04:07:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 904C0606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nO2A1agC
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38aa42d64daso2458985eec.0
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 20:07:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797998845; x=1798603645; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ljm2uOSGjONfA8RRZd8kA7CJIE3MIVmFWRTXlC2XOoE=;
        b=nO2A1agCxHD8qgOg0iWBjcQXbjdV5KBHdHRtt939otEBZLzjS6ibH6YhYNhO/PPvE3
         SjzVBTFB/UMMWxj337YJw+4sc9xasnxBcedV8qe8fuM817cg2D1ksmpALOZsx48j6q9e
         DkNOsZxLIAUtYT6d0ysTdb2aJ4+sm6lwPSADB18WidBcCItGKEUjGVqVmhw3xc4oQ4xN
         M3t5fJsmTFcYrku1+L+0blhbk+ooXHnHXkNhsQAvsLf0FzyAwPg5Y+M7Lpnd/I3Zi1nG
         BLqU3gz9lWCJYvqpIbDAHVgEvdeYZQXaEXOedJDN50LjhA7yytrYReZQv4aUIANiziPp
         IS7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797998845; x=1798603645;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ljm2uOSGjONfA8RRZd8kA7CJIE3MIVmFWRTXlC2XOoE=;
        b=UgZ3IH/498VKh5sw7yoyOlxQ2GBSYq/yCiAVq6FrjTyfrK3U9HmRpEApP4kybbVWUZ
         YLVSLmL3p4rhgFb/uT+WFn1bE5k+Uv0nYrzBG9r4ZEmuxIylf38FiQKeoCOGTSA4kiRi
         txp1kulaCn09bhBJQ7PHLs7LlV1lz00iGPZMB12BcAvXjcFCX97NdeOsvA+y6zGzAwHd
         rBsKvdCipodkdWWEyHdY7u2anE7ewyPhSjdc8jXZUwqmLM+f+Mk/6NBwGVqcWF3OhDe9
         GDTmcv9MFgCgYwMdmyc6IEz2+1e8MDEjGDCDQMZScRkAIAKfPaejyCIvbbvebN/bGpfu
         GOVw==
X-Gm-Message-State: AB4q+uHnCZA5vE4hKeR4S6H4ulrKJ36djonYIFTcqQGP3IDrGU2U/28U
	K6A8ZAsAazZL09cGtiCidFAYfPdQlHvDyI5JskJE0fNRI6DWVhuvA+VQOTDkYo3BuwljW38T
X-Gm-Gg: AZFdTZdgDlOwyNPcjT1cY/xZvAkDU14PqxUGeZYRoA+eAcyAjjvk6vex6W1dhaP15Pj
	hlZp0Z/YEirpD73R2wGcF34zl16Hrt/myEa7MpRG5bsjY/2XKDqgCqrvK/NMqF+76XinWgARsK3
	5w8uANCUOz3po8vQT3q4DhTizJ5sz3pbuLQadfOB9NvFrLqzvWASHQwBFXOz64ROAQoYdAM+Oqi
	IiCzVbsd8QeBNyfdte9iq7yb2bmc4zkMulhEaUsTf4DsJsMhJxvdL6d/iIHdzLSuSHS0r4SnDq0
	idCEJiX3Th4amaZbRZNzUx+wQ3Sv7X/r/xze1DFX6HlC9d+nIsUm4wxLtpBtjGZ+jk7whnD8NO7
	LNujk76+p1HR4Q/pOKjOY2fw6jO8pyE3k64MV95aOUYOY4rqyujmcXmub3KUpgOoQ1iR8epUCBu
	9UkDKh1z+buH78BUYa4nysxjcmQF0Ix2gdoUHSUjdOacHFFmZ6uDfsbSyigV4/jFpe6z25JB/5b
	0lKvTcVHtLI81D/Wi1jFmwGd5FbM9lvLIzpNowNsJ5gHPQQ95wvZF37FP38PqMEbLX3mUliSVXU
	385Zjs6CbGqJN2V3qllPWWr1LhOUk16oLh/xHu7CDXDAHdCMn6swCAAcmhyOfhgpulEsEBQM4yq
	oCtjCHrecDhGCf3ENfKJnDx4RDQqQ96TN
X-Received: by 2002:a05:7300:80d6:b0:386:ad86:21a9 with SMTP id 5a478bee46e88-38b183470famr6120667eec.13.1797998844414;
        Tue, 22 Dec 2026 20:07:24 -0800 (PST)
Received: from Mac.turtle-clownfish.ts.net ([117.20.155.86])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm32661911eec.4.2026.12.22.20.07.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 20:07:23 -0800 (PST)
From: Zhefu Peng <ilskdw@gmail.com>
To: netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	kuniyu@google.com,
	mschiffer@universe-factory.net,
	nicolas.dichtel@6wind.com,
	willemb@google.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	wangliang.w@bytedance.com
Subject: [PATCH net v9 1/2] vxlan: reset the remote's dst cache when snooping moves a MAC
Date: Wed, 23 Dec 2026 12:06:33 +0800
Message-ID: <20261223040634.68930-2-ilskdw@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261223040634.68930-1-ilskdw@gmail.com>
References: <20261223040634.68930-1-ilskdw@gmail.com>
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

vxlan_snoop() handles a known MAC that now arrives from another remote
by rewriting the remote's IP address in place. It leaves the remote's
dst_cache alone, so the next packet to that MAC is routed with the dst
cached for the previous remote. When the two remotes have different
next hops, the packet leaves the wrong way. For example, if the
previous remote was on-link and the new one is behind a router, the
device resolves the new remote's address on the local link, the
neighbour stays incomplete, and traffic to the MAC is blackholed until
the cached route is invalidated, such as by "ip route flush cache".

The same branch also leaves remote_ifindex unchanged, although the
early return compares it and vxlan_xmit_one() uses it as the output
interface. When a MAC moves between an IPv6 link-local and another
address, the remote keeps the previous interface, and every later
packet from that remote enters the migration branch again.

vxlan_fdb_replace(), which makes the same change through netlink,
already resets the cache, updates remote_ifindex and clears offloaded.
Do the same when snooping. If a switchdev driver rejects the new
remote, put the previous one back, as the netlink path does. The driver
then still holds the entry it offloaded, and the next packet from the
new remote tries the move again.

vxlan_snoop() knows the interface only for IPv6 link-local sources and
uses 0 for all others, but the early return compares remote_ifindex for
every source. A packet from the remote of a dynamic entry that was
added with a "via" device therefore enters the migration branch as
well, which would now reset the device to 0. For a static entry with a
"via" device, the same mismatch drops every packet from the entry's own
remote. Compare remote_ifindex only for link-local sources, which fixes
both.

Two CPUs can snoop the same MAC from different remotes at the same time,
and the plain stores to remote_ip and remote_ifindex can then mix, for
example a global address with the interface of a link-local one. With
the early return above, such an entry is never repaired. Update the
remote under vxlan->hash_lock, which vxlan_fdb_replace() and the other
writers of these fields hold, and check the entry again once the lock
is held.

The selftest added in the next patch moves a MAC from an on-link IPv4
remote to one behind a router, and from a global IPv6 remote to a
link-local one, and sends traffic from the remote of a static entry
with a "via" device. These cases fail without this patch and pass with
it. Another case checks that the "via" device of a dynamic entry stays
set when its remote sends traffic.

This was found by our AI-driven automated live migration tests. The fix
and this changelog were written with the help of an AI coding assistant.

Fixes: 0c1d70af924b ("net: use dst_cache for vxlan device")
Fixes: 87613de95041 ("vxlan: fix snooping for link-local IPv6 addresses")
Signed-off-by: Zhefu Peng <ilskdw@gmail.com>
---
 drivers/net/vxlan/vxlan_core.c | 96 ++++++++++++++++++++++++++++------
 1 file changed, 79 insertions(+), 17 deletions(-)

diff --git a/drivers/net/vxlan/vxlan_core.c b/drivers/net/vxlan/vxlan_core.c
index 33a5fab..80472fd 100644
--- a/drivers/net/vxlan/vxlan_core.c
+++ b/drivers/net/vxlan/vxlan_core.c
@@ -1434,6 +1434,72 @@ errout:
 	return err;
 }
 
+static bool vxlan_snoop_should_move(struct vxlan_fdb *f,
+				    const union vxlan_addr *src_ip,
+				    u32 ifindex,
+				    enum skb_drop_reason *reason)
+{
+	struct vxlan_rdst *rdst;
+
+	*reason = SKB_NOT_DROPPED_YET;
+
+	/* Don't override an fdb with nexthop with a learnt entry */
+	if (rcu_access_pointer(f->nh)) {
+		*reason = SKB_DROP_REASON_VXLAN_ENTRY_EXISTS;
+		return false;
+	}
+
+	rdst = first_remote_rcu(f);
+	if (likely(vxlan_addr_equal(&rdst->remote_ip, src_ip) &&
+		   (!ifindex || rdst->remote_ifindex == ifindex)))
+		return false;
+
+	/* Don't migrate static entries, drop packets */
+	if (f->state & (NUD_PERMANENT | NUD_NOARP)) {
+		*reason = SKB_DROP_REASON_VXLAN_ENTRY_EXISTS;
+		return false;
+	}
+
+	return true;
+}
+
+static enum skb_drop_reason vxlan_snoop_move(struct vxlan_dev *vxlan,
+					     struct vxlan_fdb *f,
+					     union vxlan_addr *src_ip,
+					     u32 ifindex,
+					     union vxlan_addr *old_ip)
+{
+	enum skb_drop_reason reason;
+	struct vxlan_rdst *rdst, oldrd;
+
+	/* The entry may have changed before the lock was taken */
+	if (hlist_unhashed(&f->fdb_node))
+		return SKB_NOT_DROPPED_YET;
+
+	if (!vxlan_snoop_should_move(f, src_ip, ifindex, &reason))
+		return reason;
+
+	rdst = first_remote_rcu(f);
+	oldrd = *rdst;
+	dst_cache_reset(&rdst->dst_cache);
+	rdst->remote_ip = *src_ip;
+	rdst->remote_ifindex = ifindex;
+	rdst->offloaded = false;
+
+	/* Keep the old remote if a switchdev driver rejects the new one */
+	if (vxlan_fdb_notify(vxlan, f, rdst, RTM_NEWNEIGH, 0, true, NULL)) {
+		dst_cache_reset(&rdst->dst_cache);
+		rdst->remote_ip = oldrd.remote_ip;
+		rdst->remote_ifindex = oldrd.remote_ifindex;
+		rdst->offloaded = oldrd.offloaded;
+		return SKB_NOT_DROPPED_YET;
+	}
+
+	*old_ip = oldrd.remote_ip;
+
+	return SKB_NOT_DROPPED_YET;
+}
+
 /* Watch incoming packets to learn mapping between Ethernet address
  * and Tunnel endpoint.
  */
@@ -1459,31 +1525,27 @@ static enum skb_drop_reason vxlan_snoop(struct net_device *dev,
 
 	f = vxlan_find_mac_rcu(vxlan, cfg, src_mac, vni);
 	if (likely(f)) {
-		struct vxlan_rdst *rdst = first_remote_rcu(f);
+		enum skb_drop_reason reason;
 		unsigned long now = jiffies;
+		union vxlan_addr old_ip;
 
 		if (READ_ONCE(f->updated) != now)
 			WRITE_ONCE(f->updated, now);
 
-		/* Don't override an fdb with nexthop with a learnt entry */
-		if (rcu_access_pointer(f->nh))
-			return SKB_DROP_REASON_VXLAN_ENTRY_EXISTS;
-
-		if (likely(vxlan_addr_equal(&rdst->remote_ip, src_ip) &&
-			   rdst->remote_ifindex == ifindex))
-			return SKB_NOT_DROPPED_YET;
+		if (likely(!vxlan_snoop_should_move(f, src_ip, ifindex,
+						    &reason)))
+			return reason;
 
-		/* Don't migrate static entries, drop packets */
-		if (f->state & (NUD_PERMANENT | NUD_NOARP))
-			return SKB_DROP_REASON_VXLAN_ENTRY_EXISTS;
+		old_ip.sa.sa_family = AF_UNSPEC;
+		spin_lock(&vxlan->hash_lock);
+		reason = vxlan_snoop_move(vxlan, f, src_ip, ifindex, &old_ip);
+		spin_unlock(&vxlan->hash_lock);
 
-		if (net_ratelimit())
-			netdev_info(dev,
-				    "%pM migrated from %pIS to %pIS\n",
-				    src_mac, &rdst->remote_ip.sa, &src_ip->sa);
+		if (old_ip.sa.sa_family != AF_UNSPEC && net_ratelimit())
+			netdev_info(dev, "%pM migrated from %pIS to %pIS\n",
+				    src_mac, &old_ip.sa, &src_ip->sa);
 
-		rdst->remote_ip = *src_ip;
-		vxlan_fdb_notify(vxlan, f, rdst, RTM_NEWNEIGH, 0, true, NULL);
+		return reason;
 	} else {
 		/* learned new entry */
 		spin_lock(&vxlan->hash_lock);
-- 
2.54.0

