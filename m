Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798356866;
	b=HSbr6Mfn85mNnJd9ifYmZlv2mT4sTdNH7mWCX8ZAnLCZvk1JHUGtzBHqR6zyER+w8udH
	 1ZxTowT87TW5fG7Ncq2gCTSWu6xpLu1nBk83XtLNcZBa5qZSW+Y8Upf4EX4auEO2CkbCP
	 x0dTdlAdxfGIJ68kkTIB3F/J3ZPkuuVPAXXYruH1MI7CWUn8k6px5KbXprddfXAWTuQzX
	 GlbbBednvFJwPMSbnsHZAaPf6+cdggijsTI63uH8HqHlRy4jE31UMy+GuqDcWtUrPjWR6
	 kX6TLgSf108Gtc2ivHtHsKJxiYRNXhFG7Yz6xHnbbi7QdyGYauM+Yk8uAsdeYejaYWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798356866;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=u1a3BEX0kakRyUV1r1v6+W0NLF1wBFS0dz/n7hJnEwY=;
	b=doxuVky+xVcgltnOH3dthmd7zbQeOqNzefKny3ag/AMwNAaMtwWhpU5vvVaB5zKtUUIq
	 5j1y6GUqz6y1Rf8v6gsmTsnRokwQxRZYHAAI2DHucmqy2z1fZO/cNDYDe07+jeOYHPkwf
	 DySBiXtoY3YCfQIP3SGByCKyUBPPiUnTPwAn4O/sOljc/OktF2t7Z2NTPgmVesRhyqLXM
	 AcHkW0/i7yuSP8kPeqczPuKVKZwCn3/2ogd+XX+VI0xYX0Kx9jyBOjdWaMXHpzOEmEH5z
	 J90qWrBf+n9HAai/1jjRZQLkNNRm+C6WjxF7Fukxb/E3dFdMhSSppRgZngsi5dAB91w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jaeyeong.cc;
	spf=pass smtp.mailfrom=jaeyeong.cc;
	dkim=pass header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=nU6LzZyJ;
	arc=none smtp.remote-ip=109.224.244.21
Received: from mail-24421.protonmail.ch (mail-24421.protonmail.ch [109.224.244.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF8D3606A31A
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 07:34:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF8D3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=nU6LzZyJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaeyeong.cc;
	s=protonmail2; t=1798356863; x=1798616063;
	bh=u1a3BEX0kakRyUV1r1v6+W0NLF1wBFS0dz/n7hJnEwY=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=nU6LzZyJnZ7utlH+ZCB6sZO4v4T2W4MqPKCiko54XIR16cGQXp/u1lNlB5FPDWcoP
	 UuuEGO9MP39bKMa2Yai56l46pI9eJi3A9mpyI2Mi/StHF9R4dBz9Vv18K92zwFWYbd
	 M1Nxc3NGAmyjYhTVaN3YdD6z9mCnmkpWyF8463cenA1gwpUwOpgl5O9b+fx3xhY+oF
	 2wLRLQAZ9K6WMpNjZhD4aY1MINyhGN2EV1LoQAxieWVvfDiJpzXP2vN/YYIt36uuCO
	 +Yjf89mEybxo4R42MhgFnL3aT4BH/Oot33Lsc5+w9Pje9rsNXAvHiko/nWQZLlta8e
	 uTV4QDjqO3UxQ==
Date: Sun, 27 Dec 2026 07:34:19 +0000
To: netdev@vger.kernel.org, linux-net-drivers@amd.com
From: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: Alex Austin <alex.austin@amd.com>, Andy Moreton <andy.moreton@amd.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net] sfc: initialize neighbour binders before publishing them
Message-ID: <20261227.bug5.30d2ff37f967a2b3@jaeyeong.cc>
Feedback-ID: 177356447:user:proton
X-Pm-Message-ID: 69811d9cc64a3ac062ba7c18cf6d35173c50c083
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

efx_bind_neigh() inserts a new binder into neigh_ht before initializing
its refcount, lock, work item, owner and output device. A neighbour
notification can find the partially initialized object and operate on
its uninitialized lock or queue its uninitialized work item.

Resolve the route and initialize these fields before inserting the
binder. Once published, copy the neighbour's mutable address and
validity state under the neighbour and binder locks. This preserves
synchronization with notifications that arrive after publication.

If insertion returns an existing binder or an error, release the
temporary object's neighbour, device and namespace references. Route
and neighbour lookup failures now happen before publication and can
free the temporary binder directly.

This issue was found with static analysis.

Fixes: 7e5e7d800011 ("sfc: neighbour lookup for TC encap action offload")
Signed-off-by: Jaeyeong Lee <lee@jaeyeong.cc>
---
LLM assistance was used for the patch and commit message.

 drivers/net/ethernet/sfc/tc_encap_actions.c | 125 ++++++++++----------
 1 file changed, 64 insertions(+), 61 deletions(-)

diff --git a/drivers/net/ethernet/sfc/tc_encap_actions.c b/drivers/net/ethe=
rnet/sfc/tc_encap_actions.c
index 152c463..daadeec 100644
--- a/drivers/net/ethernet/sfc/tc_encap_actions.c
+++ b/drivers/net/ethernet/sfc/tc_encap_actions.c
@@ -88,6 +88,7 @@ static int efx_bind_neigh(struct efx_nic *efx,
 =09=09=09  struct netlink_ext_ack *extack)
 {
 =09struct efx_neigh_binder *neigh, *old;
+=09struct neighbour *n;
 =09struct flowi6 flow6 =3D {};
 =09struct flowi4 flow4 =3D {};
 =09int rc;
@@ -127,10 +128,67 @@ static int efx_bind_neigh(struct efx_nic *efx,
 =09neigh->dst_ip =3D flow4.daddr;
 =09neigh->dst_ip6 =3D flow6.daddr;
=20
+=09if (encap->type & EFX_ENCAP_FLAG_IPV6) {
+#if IS_ENABLED(CONFIG_IPV6)
+=09=09struct dst_entry *dst;
+
+=09=09dst =3D ip6_dst_lookup_flow(net, NULL, &flow6, NULL);
+=09=09rc =3D PTR_ERR_OR_ZERO(dst);
+=09=09if (rc) {
+=09=09=09NL_SET_ERR_MSG_MOD(extack, "Failed to lookup route for IPv6 encap=
");
+=09=09=09goto out_put_net;
+=09=09}
+=09=09neigh->egdev =3D dst->dev;
+=09=09netdev_hold(neigh->egdev, &neigh->dev_tracker,
+=09=09=09    GFP_KERNEL_ACCOUNT);
+=09=09neigh->ttl =3D ip6_dst_hoplimit(dst);
+=09=09n =3D dst_neigh_lookup(dst, &flow6.daddr);
+=09=09dst_release(dst);
+#else
+=09=09/* We shouldn't ever get here, because if IPv6 isn't
+=09=09 * enabled how did someone create an IPv6 tunnel_key?
+=09=09 */
+=09=09rc =3D -EOPNOTSUPP;
+=09=09NL_SET_ERR_MSG_MOD(extack, "No IPv6 support (neigh bind)");
+=09=09goto out_put_net;
+#endif
+=09} else {
+=09=09struct rtable *rt;
+
+=09=09rt =3D ip_route_output_key(net, &flow4);
+=09=09if (IS_ERR_OR_NULL(rt)) {
+=09=09=09rc =3D PTR_ERR_OR_ZERO(rt);
+=09=09=09if (!rc)
+=09=09=09=09rc =3D -EIO;
+=09=09=09NL_SET_ERR_MSG_MOD(extack, "Failed to lookup route for encap");
+=09=09=09goto out_put_net;
+=09=09}
+=09=09neigh->egdev =3D rt->dst.dev;
+=09=09netdev_hold(neigh->egdev, &neigh->dev_tracker,
+=09=09=09    GFP_KERNEL_ACCOUNT);
+=09=09neigh->ttl =3D ip4_dst_hoplimit(&rt->dst);
+=09=09n =3D dst_neigh_lookup(&rt->dst, &flow4.daddr);
+=09=09ip_rt_put(rt);
+=09}
+=09if (!n) {
+=09=09rc =3D -ENETUNREACH;
+=09=09NL_SET_ERR_MSG_MOD(extack, "Failed to lookup neighbour for encap");
+=09=09goto out_put_dev;
+=09}
+
+=09refcount_set(&neigh->ref, 1);
+=09INIT_LIST_HEAD(&neigh->users);
+=09rwlock_init(&neigh->lock);
+=09INIT_WORK(&neigh->work, efx_neigh_update);
+=09neigh->efx =3D efx;
+=09neigh->used =3D jiffies;
+
 =09old =3D rhashtable_lookup_get_insert_fast(&efx->tc->neigh_ht,
 =09=09=09=09=09=09&neigh->linkage,
 =09=09=09=09=09=09efx_neigh_ht_params);
 =09if (old) {
+=09=09neigh_release(n);
+=09=09netdev_put(neigh->egdev, &neigh->dev_tracker);
 =09=09/* don't need our new entry */
 =09=09put_net_track(neigh->net, &neigh->ns_tracker);
 =09=09kfree(neigh);
@@ -142,65 +200,12 @@ static int efx_bind_neigh(struct efx_nic *efx,
 =09=09neigh =3D old;
 =09} else {
 =09=09/* New entry.  We need to initiate a lookup */
-=09=09struct neighbour *n;
-=09=09struct rtable *rt;
-
-=09=09if (encap->type & EFX_ENCAP_FLAG_IPV6) {
-#if IS_ENABLED(CONFIG_IPV6)
-=09=09=09struct dst_entry *dst;
-
-=09=09=09dst =3D ip6_dst_lookup_flow(net, NULL, &flow6, NULL);
-=09=09=09rc =3D PTR_ERR_OR_ZERO(dst);
-=09=09=09if (rc) {
-=09=09=09=09NL_SET_ERR_MSG_MOD(extack, "Failed to lookup route for IPv6 en=
cap");
-=09=09=09=09goto out_free;
-=09=09=09}
-=09=09=09neigh->egdev =3D dst->dev;
-=09=09=09netdev_hold(neigh->egdev, &neigh->dev_tracker,
-=09=09=09=09    GFP_KERNEL_ACCOUNT);
-=09=09=09neigh->ttl =3D ip6_dst_hoplimit(dst);
-=09=09=09n =3D dst_neigh_lookup(dst, &flow6.daddr);
-=09=09=09dst_release(dst);
-#else
-=09=09=09/* We shouldn't ever get here, because if IPv6 isn't
-=09=09=09 * enabled how did someone create an IPv6 tunnel_key?
-=09=09=09 */
-=09=09=09rc =3D -EOPNOTSUPP;
-=09=09=09NL_SET_ERR_MSG_MOD(extack, "No IPv6 support (neigh bind)");
-=09=09=09goto out_free;
-#endif
-=09=09} else {
-=09=09=09rt =3D ip_route_output_key(net, &flow4);
-=09=09=09if (IS_ERR_OR_NULL(rt)) {
-=09=09=09=09rc =3D PTR_ERR_OR_ZERO(rt);
-=09=09=09=09if (!rc)
-=09=09=09=09=09rc =3D -EIO;
-=09=09=09=09NL_SET_ERR_MSG_MOD(extack, "Failed to lookup route for encap")=
;
-=09=09=09=09goto out_free;
-=09=09=09}
-=09=09=09neigh->egdev =3D rt->dst.dev;
-=09=09=09netdev_hold(neigh->egdev, &neigh->dev_tracker,
-=09=09=09=09    GFP_KERNEL_ACCOUNT);
-=09=09=09neigh->ttl =3D ip4_dst_hoplimit(&rt->dst);
-=09=09=09n =3D dst_neigh_lookup(&rt->dst, &flow4.daddr);
-=09=09=09ip_rt_put(rt);
-=09=09}
-=09=09if (!n) {
-=09=09=09rc =3D -ENETUNREACH;
-=09=09=09NL_SET_ERR_MSG_MOD(extack, "Failed to lookup neighbour for encap"=
);
-=09=09=09netdev_put(neigh->egdev, &neigh->dev_tracker);
-=09=09=09goto out_free;
-=09=09}
-=09=09refcount_set(&neigh->ref, 1);
-=09=09INIT_LIST_HEAD(&neigh->users);
 =09=09read_lock_bh(&n->lock);
+=09=09write_lock_bh(&neigh->lock);
 =09=09ether_addr_copy(neigh->ha, n->ha);
 =09=09neigh->n_valid =3D n->nud_state & NUD_VALID;
+=09=09write_unlock_bh(&neigh->lock);
 =09=09read_unlock_bh(&n->lock);
-=09=09rwlock_init(&neigh->lock);
-=09=09INIT_WORK(&neigh->work, efx_neigh_update);
-=09=09neigh->efx =3D efx;
-=09=09neigh->used =3D jiffies;
 =09=09if (!neigh->n_valid)
 =09=09=09/* Prod ARP to find us a neighbour */
 =09=09=09neigh_event_send(n, NULL);
@@ -211,12 +216,10 @@ static int efx_bind_neigh(struct efx_nic *efx,
 =09list_add_tail(&encap->list, &neigh->users);
 =09return 0;
=20
-out_free:
-=09/* cleanup common to several error paths */
-=09rhashtable_remove_fast(&efx->tc->neigh_ht, &neigh->linkage,
-=09=09=09       efx_neigh_ht_params);
-=09synchronize_rcu();
-=09put_net_track(net, &neigh->ns_tracker);
+out_put_dev:
+=09netdev_put(neigh->egdev, &neigh->dev_tracker);
+out_put_net:
+=09put_net_track(neigh->net, &neigh->ns_tracker);
 =09kfree(neigh);
 =09return rc;
 }

