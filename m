Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797164516;
	b=D5ZzkUaRcBdGfueNrO1lMeQlrTwWAqP+NAzTB/j/guwZqg/wYcVlDMxtFpAI4fbbmrAy
	 AyM2QTLomiN3y/3vvZKZ4ofvMTeb3sBwiMWwke5Gl35pv5nGfHtnqQGt5s9qOc3weNWtl
	 92T8wGLf39x4N+j8pu7vAu6Sl8bJFdJwx0ZZ76mq7KYApmelt3PBGBIN2sKbAmePiP3u2
	 VZQng+C9UNwXoplOEZJt6cUCAigrke9rYZq8070SfKxPsyoYQQu0KU7Y/EbyebL+uv8Ex
	 60g0XyqrBzhajn2hp60D8HuphAUtjUnN/h+EUu7S4CV43Ix6UJefT8CYhgEXrrYcsNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797164516;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Z0sdvhhB50Cwqmjv/TW21MjXQE0bE4ITgDc5OmxEvDY=;
	b=pl40Rb+MDn1sUOuU6GdXODo5FDnzA22Aa0hN8nRiBFHfHp8Nsu70Z8qeX9Z3M5SrqVi6
	 XG4cArXK7eiVxCNUr2TkElF6QKynBtr9Qh/d9L4ZB6+I+qQ7Ev5IK+MGeiqiLFrQqkGnb
	 Kq96OCBGTScbqDz3jodzfQk1Wv/U49Xpd49mQP9tGPRbysrcXPs8Vrz4vPXxtsFF+kQ81
	 nSP+PX44/mKnDbVdKYNquLbW3yKmD85ESRyaa3D5BEG8ZcTXmbw4YxYXwSKxF5BvY/MFj
	 /JcYNpkY/minoof3NiW0ojcRw4rNJPrA6/jsupFKuv9OwRilretV3DV0Oz7FJqUdoNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WWTwCNB7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 938EB606A331
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 12:21:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WWTwCNB7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797164516;
	b=b2HO5p9fGUP/QSwGtL91DSqkZOMD50A+BXl39WFwwcKsFsC32f7RnxphWCArZvqmurKY
	 SrQ0qe0K5Zgnn3vgMqkSiyIYiQwEKaAB5eFtwd+r1PcdTCpyuKguKyLpYy12X4WxcHPL7
	 ZTnPSo+a0Lc1BTLUnfe6UM1jjLjLtlRAoPj9TvlzdPCea/P+NkpZCc4y1uFppW98C+CAP
	 5sMyWlGRP/OGLS0M7DEFqLwXdQm44g38N9MysjxtSjTLZYNflYqgx9xaf2zIDpY7YPZ8W
	 +KE4//9LICGYV8+8DnFzJUI8RzPcJHcaIMCeu+9wtv74CU+ejR8QaJlcKS4whfUvadg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797164516;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Z0sdvhhB50Cwqmjv/TW21MjXQE0bE4ITgDc5OmxEvDY=;
	b=HY1n7LpQMLCDw3WiK8J0ezWv5xyHmh2X4s1yPcBOcUC7rG+YR4p+vltmJec/F8j5t63U
	 8f/x/G2BimTDGyKRa37e4VNPKdnvackt5o2hHNTVfg46GTU9A8B1xP4ryGMOhO4q3Otv7
	 bLmE9x4sYCyHccBug2WE9oz+pTHD8iqvKjQtwlCeS6GN8A0oIAIz0lI3XgucJ+Llj+Nv+
	 D2akBLWuFDfCmQKY/bIHIvqUR4M8nt33KD4jwOoOFgt/0h7aS+EMAkSQHhxCH2l1iWOod
	 WFP828BJCY0H0u6ER9nXYn4kx2vifOevMG6ACGPIbZHL6osnm1uw7wX8+SXvXE0tpJA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B97901F01563;
	Sun, 13 Dec 2026 12:21:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797164516;
	bh=Z0sdvhhB50Cwqmjv/TW21MjXQE0bE4ITgDc5OmxEvDY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WWTwCNB7VKaroLWmznnbei0jBYROpTutWBc7/dgUuRKyVUqzkHFHkIfmkATukazal
	 ImPRXTDUZXFYFxfvXuP3Il4lKIOmxU03aOl/vVbE3zT1Xzzr1srPlaeDVXG4a3eghV
	 UrPO7AQJvubWk4Y4DMiDjGfqgHnsUC7YiQZlpENm5DL/BpsItQ7Lv7kofiT+UgVmJE
	 BBFBcih5MoPG6+l9kuB9d3ZmXrwYEW9W4cwLz/RG3wr8WFRO6f4y4yb37ihRekvDwp
	 kw8A/3QNeACZr105ks2vfVwYFv6+wyrXijyZsrc3ALFyXNk+yjfK86i7oCh1CeE89K
	 x6/J1Xw/tGVjQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4D6B3534A0;
	Sun, 13 Dec 2026 12:21:55 +0000 (UTC)
From: Felix Marti via B4 Relay <devnull+felixmarti.microsoft.com@kernel.org>
Date: Sun, 13 Dec 2026 13:21:54 +0100
Subject: [PATCH net 2/2] net: mctp: test: fix gateway output test teardown
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-net-mctp-test-fixes-v1-2-7e1c1cc87e23@microsoft.com>
References: <20261213-net-mctp-test-fixes-v1-0-7e1c1cc87e23@microsoft.com>
In-Reply-To: <20261213-net-mctp-test-fixes-v1-0-7e1c1cc87e23@microsoft.com>
To: Jeremy Kerr <jk@codeconstruct.com.au>, 
 Matt Johnston <matt@codeconstruct.com.au>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 netdev@vger.kernel.org, Felix Marti <felixmarti@microsoft.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797164514; l=5767;
 i=felixmarti@microsoft.com; s=20261211; h=from:subject:message-id;
 bh=NedR0kBtR7mH1PrAZ3cTiizudjcqlXJPACUUjs+PXEQ=;
 b=lppYd+DYayM2gYHtMuARithMAKWCitXQqx/b3kK+sxobxjri1fJ+YayAGgbVx8RuePupPvCxV
 tvmzSTRCiA4AdM+UHoMFZ3sKmosQajIfwHAy8EO4A8Rc2S0hRX5aFPs
X-Developer-Key: i=felixmarti@microsoft.com; a=ed25519;
 pk=hM3A8+GJsEIu770/9ZWbWxHKcxd9MHxxBWFymiHoSWg=
X-Endpoint-Received: by B4 Relay for felixmarti@microsoft.com/20261211 with
 auth_id=1850
X-Original-From: Felix Marti <felixmarti@microsoft.com>
Reply-To: felixmarti@microsoft.com
Content-Transfer-Encoding: 7bit

From: Felix Marti <felixmarti@microsoft.com>

mctp_test_route_gw_output() creates a test device and points its
header_ops at a structure on the test's stack, but never destroys the
device. After the test returns, the device stays registered with
header_ops pointing at freed stack memory.

The test also puts a neighbour that lives on its stack on the global
init_net neighbour list, without holding neigh_lock. While the entry is
listed, a concurrent neighbour removal (RTM_DELNEIGH or device
unregister) could unlink it and pass it to call_rcu() for kfree().
The test also returns without waiting for an RCU grace period after
list_del_rcu().

Keep neigh_lock held while the stack neighbour is listed, which covers
the single mctp_dst_output() call. Neighbour lookups use RCU only, so
the output path does not take that lock. Wait for a grace period before
dropping the neighbour's device reference, and destroy the device
before the test returns.

Check the skb allocation before taking the destination and neighbour
references. In the header_ops callback, return -EINVAL instead of
dereferencing a missing address: mctp_dst_output() passes no
destination address when the neighbour lookup fails, and AF_PACKET can
pass no source address. Also drop the callback's fatal assertion on
skb_push(), which cannot return NULL or an error pointer. A failed
lookup now fails the test without skipping its teardown.

Found by an AI-assisted review (GitHub Copilot) of the previous patch.
GitHub Copilot helped draft the code and changelog, and I reviewed
them. On net, all 94 MCTP KUnit tests passed with this patch on ARM
with PROVE_LOCKING and on UML with KASAN and PROVE_LOCKING. A temporary
probe (not part of this patch) at the end of the test found one
mctptest netdev still registered without this patch, and none with it.
I did not reproduce the concurrent neighbour removal.

Fixes: 48e1736e5dc1 ("net: mctp: test: Add tests for gateway routes")
Signed-off-by: Felix Marti <felixmarti@microsoft.com>
---
 net/mctp/test/route-test.c | 56 +++++++++++++++++++++++++++++++++-------------
 1 file changed, 40 insertions(+), 16 deletions(-)

diff --git a/net/mctp/test/route-test.c b/net/mctp/test/route-test.c
index 105ff847547a..bebf81486f76 100644
--- a/net/mctp/test/route-test.c
+++ b/net/mctp/test/route-test.c
@@ -1332,11 +1332,13 @@ static int test_dev_header_create(struct sk_buff *skb, struct net_device *dev,
 				  unsigned short type, const void *daddr,
 				  const void *saddr, unsigned int len)
 {
-	struct kunit *test = current->kunit_test;
 	struct mctp_test_llhdr *hdr;
 
+	/* no daddr if the neighbour lookup fails; AF_PACKET may omit saddr */
+	if (!daddr || !saddr)
+		return -EINVAL;
+
 	hdr = skb_push(skb, sizeof(*hdr));
-	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, hdr);
 	skb_reset_mac_header(skb);
 
 	hdr->magic = mctp_test_llhdr_magic;
@@ -1369,6 +1371,17 @@ static void mctp_test_route_gw_output(struct kunit *test)
 
 	dev = mctp_test_create_dev_lladdr(sizeof(haddr_self), haddr_self);
 	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, dev);
+
+	/* construct enough for a future link-layer header, the provided
+	 * mctp header, and 4 bytes of data
+	 */
+	skb = alloc_skb(sizeof(*ll_hdr) + sizeof(hdr) + 4, GFP_KERNEL);
+	if (!skb) {
+		mctp_test_destroy_dev(dev);
+		KUNIT_FAIL(test, "alloc_skb() failed");
+		return;
+	}
+
 	dev->ndev->header_ops = &ops;
 
 	dst.dev = dev->mdev;
@@ -1379,21 +1392,16 @@ static void mctp_test_route_gw_output(struct kunit *test)
 	/* simple mctp_neigh_add for the gateway (not dest!) endpoint */
 	INIT_LIST_HEAD(&neigh.list);
 	neigh.dev = dev->mdev;
-	mctp_dev_hold(dev->mdev);
+	mctp_dev_hold(neigh.dev);
 	neigh.eid = 9;
 	neigh.source = MCTP_NEIGH_STATIC;
 	memcpy(neigh.ha, haddr_peer, sizeof(haddr_peer));
-	list_add_rcu(&neigh.list, &init_net.mctp.neighbours);
 
 	hdr.ver = 1;
 	hdr.src = 8;
 	hdr.dest = 10;
 	hdr.flags_seq_tag = FL_S | FL_E | FL_TO;
 
-	/* construct enough for a future link-layer header, the provided
-	 * mctp header, and 4 bytes of data
-	 */
-	skb = alloc_skb(sizeof(*ll_hdr) + sizeof(hdr) + 4, GFP_KERNEL);
 	skb->dev = dev->ndev;
 	__mctp_cb(skb);
 
@@ -1407,19 +1415,35 @@ static void mctp_test_route_gw_output(struct kunit *test)
 	/* extra ref over the dev_xmit */
 	skb_get(skb);
 
+	/* neigh is on our stack. Hold neigh_lock while it is listed, so that
+	 * no neighbour update can unlink and free it; lookups only use RCU.
+	 */
+	mutex_lock(&init_net.mctp.neigh_lock);
+	list_add_rcu(&neigh.list, &init_net.mctp.neighbours);
 	rc = mctp_dst_output(&dst, skb);
-	KUNIT_EXPECT_EQ(test, rc, 0);
+	list_del_rcu(&neigh.list);
+	mutex_unlock(&init_net.mctp.neigh_lock);
 
+	synchronize_rcu();
+	mctp_dev_put(neigh.dev);
 	mctp_dst_release(&dst);
-	list_del_rcu(&neigh.list);
-	mctp_dev_put(dev->mdev);
 
-	/* check that we have our header created with the correct neighbour */
-	ll_hdr = (void *)skb_mac_header(skb);
-	KUNIT_EXPECT_EQ(test, ll_hdr->magic, mctp_test_llhdr_magic);
-	KUNIT_EXPECT_MEMEQ(test, ll_hdr->src, haddr_self, sizeof(haddr_self));
-	KUNIT_EXPECT_MEMEQ(test, ll_hdr->dst, haddr_peer, sizeof(haddr_peer));
+	KUNIT_EXPECT_EQ(test, rc, 0);
+	if (!rc) {
+		/* check that we have our header created with the correct
+		 * neighbour
+		 */
+		ll_hdr = (void *)skb_mac_header(skb);
+		KUNIT_EXPECT_EQ(test, ll_hdr->magic, mctp_test_llhdr_magic);
+		KUNIT_EXPECT_MEMEQ(test, ll_hdr->src, haddr_self,
+				   sizeof(haddr_self));
+		KUNIT_EXPECT_MEMEQ(test, ll_hdr->dst, haddr_peer,
+				   sizeof(haddr_peer));
+	}
 	kfree_skb(skb);
+
+	/* dev->ndev->header_ops points to ops on our stack */
+	mctp_test_destroy_dev(dev);
 }
 
 struct mctp_bind_lookup_test {

-- 
Git-157)


