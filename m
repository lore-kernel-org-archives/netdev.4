Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797267202;
	b=gJYGB1XefL/TOV59lSk9Z970v+kOT2V04xOoVruwA5lQnw/pslM1x4aMOdeIBZWri7NS
	 044WLfZ7/fZ8znaBmk931jW0/S4DY0lWbozCNr4lwuVVLYxiLr/2FOqIFhm3C5eOvVd8+
	 URTBdS2IyGsQA1wLJzUbRhmPIEpFn7U8VyEcKKoXYDfhtC4aU8QyftvCuPRcObstVDhtX
	 jnxbPL9mAxXFOJO8p8gNsM+j3SnnGPkGKi82AMUFCGkC+ZTiwzMd1uIFsb5rXJ5VZ+unc
	 3EWhxY7jaHgSNxx+Wl3VjvFNSK+Z0LRHkHD1ywQNkiBbD19DQfdZWCAa81vovd5T31g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267202;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JDi0h+L8i3f1jQmxdgre1KAXqNzlAhvw3sVntCwzYPA=;
	b=YwFM4/7fodzX4yAzGEgm7oG3o8ypEPiSV9GTVqxC4jZJ9CnYvwH6wRPy1r08Lidg9/XO
	 2KDTwms9u60t/0m0mD57muL8KYmdHGolORo3Z2N/LPG3LdpnwJiyHLWx+2KLBgDXweQYV
	 oLkqbQiq/NAumENLNRn4nUfUQP5knSNj4VDObb6THBTFJp2kaDJX4MKLAb9eDCX8ryUHr
	 ISBwN8cno4goQn/5T7a0WMw9fJaxdP0IrpFDS1TzuKmvJ+X9IgMCGPGj6PuCq9a4kNnit
	 G+mT2YLcIRHuvFv3OEGyEHC531+8p/QIKem11ayu58GVQa7RC5rR5DmYAYpsF2a5iOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QlpXJ6ro;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 795B1606A336
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 16:53:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QlpXJ6ro
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797267202;
	b=EuNYIWywiHJgaNNO/bQLtI3hNdxj+tJXgm9u3yKJAqJQrXuz5ElyhHCL/84VsQYLfZmm
	 ycAP4T6HnUcQoJ5S8cl70N9EicHDzerowzKuVTDGSEHQYjex0459iOTrpY5za5xMZ3k7C
	 aB+P7iX+YeKw2TQqS0WhD4zQhhubNcRNNR5xkqrlXJbg0rpYzVlaNF4hW768Fdgk5vHwj
	 cGhi/bsUBiq6H1CWDbBM4lDcMMlENm8eEkX0cYZWmZ7tVYKaThstzMIEQkp0rWrBnbWFs
	 +vFeqAi1Mk0I5wQIIveYZqKB9uidoy4Zj+WCWPfCNfR8JSaAf1Eldt+d9xdf6afdszQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797267202;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JDi0h+L8i3f1jQmxdgre1KAXqNzlAhvw3sVntCwzYPA=;
	b=Ki+dLXKKSrQM2DRlzGwTy1V9fXzNEOtjkbRVyea6a9h5ZC0amyk2JJMHlVSLAES1Szab
	 zilehAPKlm9QIxaOEfrNwU+GXXthZB3ln19AJGa/Ebc6vi/FZQaGTNJX2d7R+8OumzHQ/
	 fPZPkRxVUWio9RujtbbV4UzZoXxbc1eszNZCmny65uFkmcL0xw5+DVEKRoMIydDjpQ3+u
	 1dnPoDvLf921Kv6ceyalrzABNNuw2C/CtMD9dyxgIf6Yu18lvy9ZSVoJz2+XwN/b8lcbt
	 mu+6haD+galKGmJWWq9XZzjKcLMCHkgrmqbT7ooYPs4qStFmvpLuqN+sGPt7ehnBiaA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 948241F0156C;
	Mon, 14 Dec 2026 16:53:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797267202;
	bh=JDi0h+L8i3f1jQmxdgre1KAXqNzlAhvw3sVntCwzYPA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QlpXJ6ro1DSFSS3h45rnv9AiPeZi/AFkASJPsa1gUmSqCtwu9FouMMW1oR5U1JFHH
	 D9Bcxv1z0HK1WjWZJlH8B1TQUL4WbcGTnrOwhhz3IfRLjdLUJAaX6PXWFNrvmQhWqB
	 Y5n5AQZp+sZSuY/+6iDEYbzgg93pd8inRpdM1WaMwE0BKBV1H/35HI8ugu6yOYXeqB
	 vPcy0h5VtrBSZPEY0Rhq85lpKP0CnLkhjphcob88fCVIHoxCkxe2t2h2cWCa8+02WT
	 RF9Gw3zHku80q8t6amg++UDct/5tCGyjlotLdEiiK5cwWiZbg+lPSFgaTkQHltkyg3
	 keFxbHETRsfWQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2AB9653C5B;
	Mon, 14 Dec 2026 16:53:21 +0000 (UTC)
From: Felix Marti via B4 Relay <devnull+felixmarti.microsoft.com@kernel.org>
Date: Mon, 14 Dec 2026 17:53:19 +0100
Subject: [PATCH net-next v2 2/2] net: mctp: test: fix gateway output test
 teardown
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
Message-Id: <20261214-net-mctp-test-fixes-v2-2-68d602869395@microsoft.com>
References: <20261214-net-mctp-test-fixes-v2-0-68d602869395@microsoft.com>
In-Reply-To: <20261214-net-mctp-test-fixes-v2-0-68d602869395@microsoft.com>
To: Jeremy Kerr <jk@codeconstruct.com.au>, 
 Matt Johnston <matt@codeconstruct.com.au>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 netdev@vger.kernel.org, Felix Marti <felixmarti@microsoft.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797267199; l=6380;
 i=felixmarti@microsoft.com; s=20261211; h=from:subject:message-id;
 bh=Qd7fgbbSQmsEiCQ2teJQMCbRa0a2dG7QYZ4kIblohKM=;
 b=V2e/h6PEIzvEzKUWKlLcdabF4+VYkX+i/ml0wkz6wb0i/qozkZMKy9X/VxxfWGnLUjOrWcAVz
 Pn7FLPnI7ULD/9mjaCVi5qgvmeTzq320zVrGd5tYMil3H6m7FSR06dF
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

The test also lists a neighbour that lives on its stack on the global
init_net neighbour list, without holding neigh_lock. A concurrent
neighbour removal could unlink that entry and pass it to call_rcu() for
kfree(), and the test returns without waiting for an RCU grace period
after its own list_del_rcu().

Destroy the device through a KUnit action, so that it is also cleaned
up when an assertion fails, and make the header_ops static. Allocate
the neighbour from the heap and add it under neigh_lock, as
mctp_neigh_add() does. Unregistering the device then removes it and
frees it after a grace period, so the test no longer has to.

Assert that the skb allocation succeeded, and do it before the test
takes the destination's device reference. In the header_ops callback,
return -EINVAL when an address is missing instead of dereferencing it:
mctp_dst_output() passes no destination address when the neighbour
lookup fails, and AF_PACKET can pass no source address. Only inspect
the link-layer header on success: a failed neighbour lookup can leave
the MAC header unset.

Found by an AI-assisted review (GitHub Copilot) of the previous patch.
GitHub Copilot helped draft the code and changelog, and I reviewed
them. On net-next, all 95 MCTP KUnit tests passed with this patch on
ARM with PROVE_LOCKING and on UML with KASAN and PROVE_LOCKING. A
temporary KUnit case (not part of this patch) that runs after this
test found one mctptest netdev still registered without this patch,
and none with it. I did not reproduce the concurrent neighbour removal.

Fixes: 48e1736e5dc1 ("net: mctp: test: Add tests for gateway routes")
Signed-off-by: Felix Marti <felixmarti@microsoft.com>
---
 net/mctp/test/route-test.c | 63 ++++++++++++++++++++++++++++++----------------
 1 file changed, 42 insertions(+), 21 deletions(-)

diff --git a/net/mctp/test/route-test.c b/net/mctp/test/route-test.c
index d0bd5247e543..4a08c2a97eb3 100644
--- a/net/mctp/test/route-test.c
+++ b/net/mctp/test/route-test.c
@@ -1335,6 +1335,10 @@ static int test_dev_header_create(struct sk_buff *skb, struct net_device *dev,
 	struct kunit *test = current->kunit_test;
 	struct mctp_test_llhdr *hdr;
 
+	/* no daddr if the neighbour lookup fails; AF_PACKET may omit saddr */
+	if (!daddr || !saddr)
+		return -EINVAL;
+
 	hdr = skb_push(skb, sizeof(*hdr));
 	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, hdr);
 	skb_reset_mac_header(skb);
@@ -1346,6 +1350,11 @@ static int test_dev_header_create(struct sk_buff *skb, struct net_device *dev,
 	return 0;
 }
 
+static void mctp_test_destroy_dev_action(void *data)
+{
+	mctp_test_destroy_dev(data);
+}
+
 /* Test the dst_output path for a gateway-routed skb: we should have it
  * lookup the nexthop EID in the neighbour table, and call into
  * header_ops->create to resolve that to a lladdr. Our mock header_ops->create
@@ -1355,45 +1364,55 @@ static void mctp_test_route_gw_output(struct kunit *test)
 {
 	const unsigned char haddr_self[MCTP_TEST_LLADDR_LEN] = { 0xaa, 0x03 };
 	const unsigned char haddr_peer[MCTP_TEST_LLADDR_LEN] = { 0xaa, 0x02 };
-	const struct header_ops ops = {
+	static const struct header_ops ops = {
 		.create = test_dev_header_create,
 	};
-	struct mctp_neigh neigh = { 0 };
 	struct mctp_test_llhdr *ll_hdr;
 	struct mctp_dst dst = { 0 };
 	struct mctp_hdr hdr = { 0 };
 	struct mctp_test_dev *dev;
+	struct mctp_neigh *neigh;
 	struct sk_buff *skb;
 	unsigned char *buf;
 	int i, rc;
 
 	dev = mctp_test_create_dev_lladdr(sizeof(haddr_self), haddr_self);
 	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, dev);
+	rc = kunit_add_action_or_reset(test, mctp_test_destroy_dev_action, dev);
+	KUNIT_ASSERT_EQ(test, rc, 0);
 	dev->ndev->header_ops = &ops;
 
+	/* simple mctp_neigh_add for the gateway (not dest!) endpoint. Device
+	 * unregister removes and frees it.
+	 */
+	neigh = kzalloc_obj(*neigh);
+	KUNIT_ASSERT_NOT_NULL(test, neigh);
+	INIT_LIST_HEAD(&neigh->list);
+	neigh->dev = dev->mdev;
+	mctp_dev_hold(neigh->dev);
+	neigh->eid = 9;
+	neigh->source = MCTP_NEIGH_STATIC;
+	memcpy(neigh->ha, haddr_peer, sizeof(haddr_peer));
+	mutex_lock(&init_net.mctp.neigh_lock);
+	list_add_rcu(&neigh->list, &init_net.mctp.neighbours);
+	mutex_unlock(&init_net.mctp.neigh_lock);
+
+	/* construct enough for a future link-layer header, the provided
+	 * mctp header, and 4 bytes of data
+	 */
+	skb = alloc_skb(sizeof(*ll_hdr) + sizeof(hdr) + 4, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, skb);
+
 	dst.dev = dev->mdev;
 	mctp_dev_hold(dst.dev);
 	dst.mtu = 68;
 	dst.nexthop = 9;
 
-	/* simple mctp_neigh_add for the gateway (not dest!) endpoint */
-	INIT_LIST_HEAD(&neigh.list);
-	neigh.dev = dev->mdev;
-	mctp_dev_hold(dev->mdev);
-	neigh.eid = 9;
-	neigh.source = MCTP_NEIGH_STATIC;
-	memcpy(neigh.ha, haddr_peer, sizeof(haddr_peer));
-	list_add_rcu(&neigh.list, &init_net.mctp.neighbours);
-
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
 
@@ -1411,14 +1430,16 @@ static void mctp_test_route_gw_output(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, rc, 0);
 
 	mctp_dst_release(&dst);
-	list_del_rcu(&neigh.list);
-	mctp_dev_put(dev->mdev);
 
 	/* check that we have our header created with the correct neighbour */
-	ll_hdr = (void *)skb_mac_header(skb);
-	KUNIT_EXPECT_EQ(test, ll_hdr->magic, mctp_test_llhdr_magic);
-	KUNIT_EXPECT_MEMEQ(test, ll_hdr->src, haddr_self, sizeof(haddr_self));
-	KUNIT_EXPECT_MEMEQ(test, ll_hdr->dst, haddr_peer, sizeof(haddr_peer));
+	if (!rc) {
+		ll_hdr = (void *)skb_mac_header(skb);
+		KUNIT_EXPECT_EQ(test, ll_hdr->magic, mctp_test_llhdr_magic);
+		KUNIT_EXPECT_MEMEQ(test, ll_hdr->src, haddr_self,
+				   sizeof(haddr_self));
+		KUNIT_EXPECT_MEMEQ(test, ll_hdr->dst, haddr_peer,
+				   sizeof(haddr_peer));
+	}
 	kfree_skb(skb);
 }
 

-- 
Git-157)


