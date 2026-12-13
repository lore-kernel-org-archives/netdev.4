Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797175681;
	b=KWQbBNcSB4FkaGdGxktdUABddyyCWko2xGT3H6WenLTWE7/Gwh6qcd3tGjkFk/+9h8Fu
	 iyIBV9SND5C5HMw3B1p/zyp/7AAjrZfFhTK/fGiap7XQea9Z6dFsYFDIjR6WACPo4urCC
	 8sJFo9Q1NCksMNpnlHyhrgZVEy+moWlnzeu20V03gsr0PY7nCeKgma8kZO0Pqnaz9XazB
	 iaq86bXXKcc4xgWormo4pViHWGKySKOqtJRMY4UcNfHqG7bZ//zKHeEVzRVKtMuwWsUYF
	 PELSnC6aG1n1qMxBe02vZkzjv+nAc4a66X/r5jlDhY0beKQfuLxfEztTWfHMoV+Z2lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797175681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Lp8M8lYYzj4bAb9lBG0lPMLGWnNV20tyRcd9oS1HW70=;
	b=UmcjahrO5ESakm+LLRf7zqh/4x3GBYU8ycbtfNSJdmU3BlFoda/qw9zxrlvpK0AVBtIB
	 /AB6W0lSJNZ4u8U5BC46ayT6t1SES+faCSxxiEvOfiF2vwGH6T9vX4lzBhD/7pSYUJ3ZL
	 pjAdvh+h2f502svUgA9OYQ6IKTnc5ixJIHl3xKm+iqO/0E+vpUd17u9UG/GoqFOZCgh9J
	 U7fXb7Dkw48cmmtH6Vk2b5opH0SLHVrwsBxi9H0Q1bVkl1M6ggAU3WH/iyIh3lVw8Z1v5
	 /ScL9gRF1uEyHTem/U3Rxt1kXrhJFLCU9RSu+vHQl2d0tp7Zl4fCFW01pxN7j6RyRzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gPkaof2w;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E99AC606A327
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 15:28:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E99AC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gPkaof2w
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so1134691a12.1
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 07:28:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797175680; x=1797780480; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lp8M8lYYzj4bAb9lBG0lPMLGWnNV20tyRcd9oS1HW70=;
        b=gPkaof2wIGqKbgNd1TtvOvrZZN+nRZx5Jl5aJylRaVsppox4k9xrxP91TUoWo+Sx7L
         Tr91wOUuBbtBmq9fU1g3wx+jZ9YJqnJhsHkn3PMAIiPuo7mdkzA8etIVzhpBnfGcW+XL
         cxKY0v61Kxvjhmh2iqbOyLqDV8/Vfv+G3yH90pNekkKnIKNutyMCCd3k0wmTyVV1cLCL
         vodd52v+pr/8dTH3SEUWcnAapiBJjo1aAJrEGiH+iKDU3uBIDh0EGoZJzXtxZiXOfaOZ
         pJilVVGJ2h6OGEZvgzNMWV/c5mSLsC5w4uPOwqSpGJXGEhbu9be8WYWHHLUhVe0+lxNa
         inNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797175680; x=1797780480;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lp8M8lYYzj4bAb9lBG0lPMLGWnNV20tyRcd9oS1HW70=;
        b=spC/R4bhF6cbj6hTwwu7LFJf/zMTXps4tQiElkdo7o9+Vl9Ti6Ybp8TjNnGmrNh7Ho
         WZuAsNVAmQVKsDoubWkFq7/HjkLVs9bQzeZMKf7YgVm9L+C/t6xyu+wdvwKs9In6Sdko
         jvnkHvSTTeXFs3Xlny0KzBYYJWj2/pEGElpBYKtWvFWXhaEedNsVFZJWtSo25BesO2zz
         ll+Lv9VCQlfChLDfhDJRpEx4MP/HEgVARP60j1KlLJWDFM3pv4p22EOkwHXhbtWgVXNC
         C0Kj5Ivzp23vtXtKQfZWxK8zLjS4du55UMoCwFvaZ2/znBh4DnO3vVm0yq7todBbtnks
         1VfA==
X-Gm-Message-State: AB4q+uEzWydZzu7z+pxLHWGbIwPgsJoSH58+HSqqvIGD95uY3kM2h2Yd
	6Lkp8l2TuJuQwdZpd31+l/uMH2io2+uruylE2D8RLdSqbu9mj+V9aVxGzPfsIx87JME=
X-Gm-Gg: AZFdTZery3w5UABDHVeSdr4p+l3Pj+6+u338ZP9oYGj1KizDyLWBtIDm1wDCs+NPwWJ
	WaYNaduNsImU/vzZz0ewcUStLuNuYwgVQ3J8Hk/J9OSDHfQ8zrsbOep2v1FT5gK+9OOvtUe+yyr
	qm7ro0bJR0Zu9+WRQa0+1cARzpK7llihSUyynrHZ3kDPXev98DZsdaGlXwURGzmDEz8DWXdJr6G
	wRlhqHiqcscxks78BqssE7TlnCjoDVREyODl1jf/fmvwDvLnsKsaCmM770h5CQzrM9W22Qx6hMX
	YW4NlDI1BeONYZhUGf1hNClNMlpLNgTTLa/ILefz1Dlm98Yzz9uzMAkW8Vik8j2Tjbp3+kO9YJp
	V4ePYYjTikPWP+OZntyZ1wkhXK44fBUKLpu/uHQfxU7nDnrrorw6XAaiI8pkLlTdFt9ZrvTrdAY
	bi6Te5t9LMhwY2lFMfJ10nHP5FxbfvE34NB7oePt44LgPxMOpwsm9QX+1WS3Ev0DeA+7P2LsxlZ
	ark1Q+yLdWgIf+DCCawWuvNavqVfE7KbE6QppI4djEfbjjj8Ci1SGtdVbCXRe1TSp2x8ChvKk6H
	HXpspUN7UQUQkta4L5xDkdcxOBtuTpY2F5OB1ZeDVDd5WCuBIyUSP9ZZreyvwDLsDjPzq0f7nDd
	Nn94FYfkJGqMreg==
X-Received: by 2002:a17:90b:2f08:b0:3ab:3437:554f with SMTP id 98e67ed59e1d1-3b8ea0242femr2722832a91.29.1797175679980;
        Sun, 13 Dec 2026 07:27:59 -0800 (PST)
Received: from localhost.localdomain ([2402:9d80:24b:4aee:ec33:9507:378b:2303])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf0c8d99sm12383859a91.17.2026.12.13.07.27.55
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 07:27:59 -0800 (PST)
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
	linux-kselftest@vger.kernel.org
Subject: [PATCH net v7 RESEND 1/2] vxlan: reset the remote's dst cache when snooping moves a MAC
Date: Sun, 13 Dec 2026 22:27:45 +0700
Message-ID: <20261213152746.1354-2-ilskdw@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261213152746.1354-1-ilskdw@gmail.com>
References: <20261213152746.1354-1-ilskdw@gmail.com>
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
Do the same when snooping.

vxlan_snoop() knows the interface only for IPv6 link-local sources and
uses 0 for all others, but the early return compares remote_ifindex for
every source. A packet from the remote of a dynamic entry that was
added with a "via" device therefore enters the migration branch as
well, which would now reset the device to 0. Compare remote_ifindex
only for link-local sources.

Two CPUs can snoop the same MAC from different remotes at the same time,
and the plain stores to remote_ip and remote_ifindex can then mix, for
example a global address with the interface of a link-local one. With
the early return above, such an entry is never repaired. Update the
remote under vxlan->hash_lock, which vxlan_fdb_replace() and the other
writers of these fields hold, and check the entry again once the lock
is held.

The selftest added in the next patch moves a MAC from an on-link IPv4
remote to one behind a router, and from a global IPv6 remote to a
link-local one. Both cases fail without this patch and pass with it.
A third case checks that the "via" device of a dynamic entry stays set
when its remote sends traffic.

This was found by our AI-driven automated live migration tests. The fix
and this changelog were written with the help of an AI coding assistant.

Fixes: 0c1d70af924b ("net: use dst_cache for vxlan device")
Fixes: 87613de95041 ("vxlan: fix snooping for link-local IPv6 addresses")
Signed-off-by: Zhefu Peng <ilskdw@gmail.com>
---
 drivers/net/vxlan/vxlan_core.c | 87 +++++++++++++++++++++++++++-------
 1 file changed, 69 insertions(+), 18 deletions(-)

diff --git a/drivers/net/vxlan/vxlan_core.c b/drivers/net/vxlan/vxlan_core.c
index d11028b37..584d56d03 100644
--- a/drivers/net/vxlan/vxlan_core.c
+++ b/drivers/net/vxlan/vxlan_core.c
@@ -1434,6 +1434,67 @@ static int vxlan_fdb_get(struct sk_buff *skb,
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
+static enum skb_drop_reason vxlan_snoop_move(struct net_device *dev,
+					     struct vxlan_fdb *f,
+					     const u8 *src_mac,
+					     union vxlan_addr *src_ip,
+					     u32 ifindex)
+{
+	struct vxlan_dev *vxlan = netdev_priv(dev);
+	enum skb_drop_reason reason;
+	struct vxlan_rdst *rdst;
+
+	/* The entry may have changed before the lock was taken */
+	if (hlist_unhashed(&f->fdb_node))
+		return SKB_NOT_DROPPED_YET;
+
+	if (!vxlan_snoop_should_move(f, src_ip, ifindex, &reason))
+		return reason;
+
+	rdst = first_remote_rcu(f);
+	if (net_ratelimit())
+		netdev_info(dev,
+			    "%pM migrated from %pIS to %pIS\n",
+			    src_mac, &rdst->remote_ip.sa, &src_ip->sa);
+
+	dst_cache_reset(&rdst->dst_cache);
+	rdst->remote_ip = *src_ip;
+	rdst->remote_ifindex = ifindex;
+	rdst->offloaded = false;
+	vxlan_fdb_notify(vxlan, f, rdst, RTM_NEWNEIGH, true, NULL);
+
+	return SKB_NOT_DROPPED_YET;
+}
+
 /* Watch incoming packets to learn mapping between Ethernet address
  * and Tunnel endpoint.
  */
@@ -1459,31 +1520,21 @@ static enum skb_drop_reason vxlan_snoop(struct net_device *dev,
 
 	f = vxlan_find_mac_rcu(vxlan, cfg, src_mac, vni);
 	if (likely(f)) {
-		struct vxlan_rdst *rdst = first_remote_rcu(f);
+		enum skb_drop_reason reason;
 		unsigned long now = jiffies;
 
 		if (READ_ONCE(f->updated) != now)
 			WRITE_ONCE(f->updated, now);
 
-		/* Don't override an fdb with nexthop with a learnt entry */
-		if (rcu_access_pointer(f->nh))
-			return SKB_DROP_REASON_VXLAN_ENTRY_EXISTS;
+		if (likely(!vxlan_snoop_should_move(f, src_ip, ifindex,
+						    &reason)))
+			return reason;
 
-		if (likely(vxlan_addr_equal(&rdst->remote_ip, src_ip) &&
-			   rdst->remote_ifindex == ifindex))
-			return SKB_NOT_DROPPED_YET;
-
-		/* Don't migrate static entries, drop packets */
-		if (f->state & (NUD_PERMANENT | NUD_NOARP))
-			return SKB_DROP_REASON_VXLAN_ENTRY_EXISTS;
-
-		if (net_ratelimit())
-			netdev_info(dev,
-				    "%pM migrated from %pIS to %pIS\n",
-				    src_mac, &rdst->remote_ip.sa, &src_ip->sa);
+		spin_lock(&vxlan->hash_lock);
+		reason = vxlan_snoop_move(dev, f, src_mac, src_ip, ifindex);
+		spin_unlock(&vxlan->hash_lock);
 
-		rdst->remote_ip = *src_ip;
-		vxlan_fdb_notify(vxlan, f, rdst, RTM_NEWNEIGH, true, NULL);
+		return reason;
 	} else {
 		/* learned new entry */
 		spin_lock(&vxlan->hash_lock);
-- 
2.54.0

