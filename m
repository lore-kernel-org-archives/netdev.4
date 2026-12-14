Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797225588;
	b=11NPEKU0/vgvJ1LE4YtzAtGvIMvVZ64m5kVN6AbbILa1hV8EhgKWSK4r8k7bi64pVWj3
	 /ot+Nrtc328vGITEpjAVLbY6h+zviwNBukIqCCRaIktakM3utgKqCbxc9skS1HOTopIQe
	 5Wgv9bwiWniI6nm9S4rW4befB3qMfjOn5/12bnReg0+yve9CmXA7ZPN9XyS8RNW+NgaDU
	 BAXaIkz4jxlBmH51jGbyjkVYAYEOs7CatMgJBRKlw+HiZH6NyhE3aGl6n8vmvmOWhFu3/
	 R5aSc4eKVVon11jr6BdaCHQpfm4SRUnkW7abLLMgHkn3oIdI006Cd99/sR1oQgvqm/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797225588;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=Zg2w9bhscY9FRm0e2GiP66mhiVBBpprSGpd7Jn4tlSw=;
	b=b1I/y6oZrkVwdiXwxRL9xnePS4hxCsHWeoLvTUUjGidxmSal36WXdfQbJfZDCBVCG0TY
	 wRi5pEE8PPfjp/SuDEgAf2o1/nRkZJrYr2L4I2/bynqgFZGUXpFP9zTaeXjkFX/qXmUjy
	 sMGhfsU67RNRJjlyN5CI9Mop1wB7JuK3tL53rNfJuk1Hh7MK6XHUliqWTNzdni9x7qXFw
	 xXkW/KJQc/VWZqtO/1ef+nPRHrBkaih1rtC2cwnbQtcXA/kXQZMVuoSiK2DI0m3Ve/5n4
	 yDZbrlEZkSUPkCW19MV96IdDNkP8UpKc1va1gTN5n0qEXHCYfR/XCFd3CpF2Jvh/eYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b="VND/6OmO";
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D136E606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 05:19:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D136E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=VND/6OmO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1797225585;
	bh=Zg2w9bhscY9FRm0e2GiP66mhiVBBpprSGpd7Jn4tlSw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=VND/6OmOVvWwuAGD23qPnpgXYzLCNE+j5+wrkBfFiSQCHF9lYEl6WO2WWAKpUxpgs
	 S/dmAu9Dsiqd8esYJm1SjIs8xJcUhQpXUIwvMDWKq4MyMZ0yPbTkZJqySv1GaSVYXt
	 4anEyJJqETSCA+cPwQNgJ231Ql/sPLvVe2bHaXv7WOmuMvS2a5IW3Vip4/C9hnFWPa
	 Qds+0HT/zT0q5W401wQPWZKLF5LuDIfrMrOIFha2KJd8ewmIVKQZhEZ0S7v+3NkLil
	 yAtrQrIS63wKsp82lqEir3wIb7ZoRn89ZlafYAU/W+ZBGZQVYQBwAhwpnhAr4HhG7K
	 YkyZx6k+7E/6A==
Received: from [192.168.72.161] (210-10-213-150.per.static-ipl.aapt.com.au [210.10.213.150])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 86B1461A53;
	Mon, 14 Dec 2026 13:19:44 +0800 (AWST)
Message-ID: <fe77c4fd19e0236a0d7bb50dfb2791967162e0e1.camel@codeconstruct.com.au>
Subject: Re: [PATCH net 2/2] net: mctp: test: fix gateway output test
 teardown
From: Jeremy Kerr <jk@codeconstruct.com.au>
To: felixmarti@microsoft.com, Matt Johnston <matt@codeconstruct.com.au>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	netdev@vger.kernel.org
Date: Mon, 14 Dec 2026 13:19:44 +0800
In-Reply-To: <20261213-net-mctp-test-fixes-v1-2-7e1c1cc87e23@microsoft.com>
References: <20261213-net-mctp-test-fixes-v1-0-7e1c1cc87e23@microsoft.com>
	 <20261213-net-mctp-test-fixes-v1-2-7e1c1cc87e23@microsoft.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Felix,

Good find, but some comments on the change:

> From: Felix Marti <felixmarti@microsoft.com>
>=20
> mctp_test_route_gw_output() creates a test device and points its
> header_ops at a structure on the test's stack, but never destroys the
> device. After the test returns, the device stays registered with
> header_ops pointing at freed stack memory.
>=20
> The test also puts a neighbour that lives on its stack on the global
> init_net neighbour list, without holding neigh_lock. While the entry is
> listed, a concurrent neighbour removal (RTM_DELNEIGH or device
> unregister) could unlink it and pass it to call_rcu() for kfree().
> The test also returns without waiting for an RCU grace period after
> list_del_rcu().
>=20
> Keep neigh_lock held while the stack neighbour is listed, which covers
> the single mctp_dst_output() call. Neighbour lookups use RCU only, so
> the output path does not take that lock. Wait for a grace period before
> dropping the neighbour's device reference, and destroy the device
> before the test returns.
>=20
> Check the skb allocation before taking the destination and neighbour
> references. In the header_ops callback, return -EINVAL instead of
> dereferencing a missing address: mctp_dst_output() passes no
> destination address when the neighbour lookup fails, and AF_PACKET can
> pass no source address. Also drop the callback's fatal assertion on
> skb_push(), which cannot return NULL or an error pointer. A failed
> lookup now fails the test without skipping its teardown.
>=20
> Found by an AI-assisted review (GitHub Copilot) of the previous patch.
> GitHub Copilot helped draft the code and changelog, and I reviewed
> them. On net, all 94 MCTP KUnit tests passed with this patch on ARM
> with PROVE_LOCKING and on UML with KASAN and PROVE_LOCKING. A temporary
> probe (not part of this patch) at the end of the test found one
> mctptest netdev still registered without this patch, and none with it.
> I did not reproduce the concurrent neighbour removal.
>=20
> Fixes: 48e1736e5dc1 ("net: mctp: test: Add tests for gateway routes")
> Signed-off-by: Felix Marti <felixmarti@microsoft.com>
> ---
> =C2=A0net/mctp/test/route-test.c | 56 +++++++++++++++++++++++++++++++++--=
-----------
> =C2=A01 file changed, 40 insertions(+), 16 deletions(-)
>=20
> diff --git a/net/mctp/test/route-test.c b/net/mctp/test/route-test.c
> index 105ff847547a..bebf81486f76 100644
> --- a/net/mctp/test/route-test.c
> +++ b/net/mctp/test/route-test.c
> @@ -1332,11 +1332,13 @@ static int test_dev_header_create(struct sk_buff =
*skb, struct net_device *dev,
> =C2=A0				=C2=A0 unsigned short type, const void *daddr,
> =C2=A0				=C2=A0 const void *saddr, unsigned int len)
> =C2=A0{
> -	struct kunit *test =3D current->kunit_test;
> =C2=A0	struct mctp_test_llhdr *hdr;
> =C2=A0
> +	/* no daddr if the neighbour lookup fails; AF_PACKET may omit saddr */
> +	if (!daddr || !saddr)
> +		return -EINVAL;
> +
> =C2=A0	hdr =3D skb_push(skb, sizeof(*hdr));
> -	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, hdr);

If you're concerned about processing arbitrary skbs (the AF_PACKET
reference above), why remove this check?

Is it to preserve the cleanup paths? In which case, we may want to
implement those via kunit_add_action(), which might save some logic in
the test case too.

> =C2=A0	skb_reset_mac_header(skb);
> =C2=A0
> =C2=A0	hdr->magic =3D mctp_test_llhdr_magic;
> @@ -1369,6 +1371,17 @@ static void mctp_test_route_gw_output(struct kunit=
 *test)
> =C2=A0
> =C2=A0	dev =3D mctp_test_create_dev_lladdr(sizeof(haddr_self), haddr_self=
);
> =C2=A0	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, dev);
> +
> +	/* construct enough for a future link-layer header, the provided
> +	 * mctp header, and 4 bytes of data
> +	 */
> +	skb =3D alloc_skb(sizeof(*ll_hdr) + sizeof(hdr) + 4, GFP_KERNEL);
> +	if (!skb) {
> +		mctp_test_destroy_dev(dev);
> +		KUNIT_FAIL(test, "alloc_skb() failed");
> +		return;
> +	}
> +

With mctp_test_destroy_dev() as a kunit action, this could be a simple
KUNIT_ASSERT.

> =C2=A0	dev->ndev->header_ops =3D &ops;
> =C2=A0
> =C2=A0	dst.dev =3D dev->mdev;
> @@ -1379,21 +1392,16 @@ static void mctp_test_route_gw_output(struct kuni=
t *test)
> =C2=A0	/* simple mctp_neigh_add for the gateway (not dest!) endpoint */
> =C2=A0	INIT_LIST_HEAD(&neigh.list);
> =C2=A0	neigh.dev =3D dev->mdev;
> -	mctp_dev_hold(dev->mdev);
> +	mctp_dev_hold(neigh.dev);
> =C2=A0	neigh.eid =3D 9;
> =C2=A0	neigh.source =3D MCTP_NEIGH_STATIC;
> =C2=A0	memcpy(neigh.ha, haddr_peer, sizeof(haddr_peer));
> -	list_add_rcu(&neigh.list, &init_net.mctp.neighbours);
> =C2=A0
> =C2=A0	hdr.ver =3D 1;
> =C2=A0	hdr.src =3D 8;
> =C2=A0	hdr.dest =3D 10;
> =C2=A0	hdr.flags_seq_tag =3D FL_S | FL_E | FL_TO;
> =C2=A0
> -	/* construct enough for a future link-layer header, the provided
> -	 * mctp header, and 4 bytes of data
> -	 */
> -	skb =3D alloc_skb(sizeof(*ll_hdr) + sizeof(hdr) + 4, GFP_KERNEL);
> =C2=A0	skb->dev =3D dev->ndev;
> =C2=A0	__mctp_cb(skb);
> =C2=A0
> @@ -1407,19 +1415,35 @@ static void mctp_test_route_gw_output(struct kuni=
t *test)
> =C2=A0	/* extra ref over the dev_xmit */
> =C2=A0	skb_get(skb);
> =C2=A0
> +	/* neigh is on our stack. Hold neigh_lock while it is listed, so that
> +	 * no neighbour update can unlink and free it; lookups only use RCU.
> +	 */
> +	mutex_lock(&init_net.mctp.neigh_lock);

I am not super enthusiastic about doing the entire test under the mutex
here, it's not what happens in the actual dst_output path. Would using a
non-stack neighbour make this better?

> +	list_add_rcu(&neigh.list, &init_net.mctp.neighbours);
> =C2=A0	rc =3D mctp_dst_output(&dst, skb);
> -	KUNIT_EXPECT_EQ(test, rc, 0);
> +	list_del_rcu(&neigh.list);
> +	mutex_unlock(&init_net.mctp.neigh_lock);

I'd prefer we keep the KUNIT_EXPECT_EQ() at the same site as the call it
is checking, is there a particular reason for moving it?

> =C2=A0
> +	synchronize_rcu();
> +	mctp_dev_put(neigh.dev);
> =C2=A0	mctp_dst_release(&dst);
> -	list_del_rcu(&neigh.list);
> -	mctp_dev_put(dev->mdev);
> =C2=A0
> -	/* check that we have our header created with the correct neighbour */
> -	ll_hdr =3D (void *)skb_mac_header(skb);
> -	KUNIT_EXPECT_EQ(test, ll_hdr->magic, mctp_test_llhdr_magic);
> -	KUNIT_EXPECT_MEMEQ(test, ll_hdr->src, haddr_self, sizeof(haddr_self));
> -	KUNIT_EXPECT_MEMEQ(test, ll_hdr->dst, haddr_peer, sizeof(haddr_peer));
> +	KUNIT_EXPECT_EQ(test, rc, 0);
> +	if (!rc) {
> +		/* check that we have our header created with the correct
> +		 * neighbour
> +		 */
> +		ll_hdr =3D (void *)skb_mac_header(skb);
> +		KUNIT_EXPECT_EQ(test, ll_hdr->magic, mctp_test_llhdr_magic);
> +		KUNIT_EXPECT_MEMEQ(test, ll_hdr->src, haddr_self,
> +				=C2=A0=C2=A0 sizeof(haddr_self));
> +		KUNIT_EXPECT_MEMEQ(test, ll_hdr->dst, haddr_peer,
> +				=C2=A0=C2=A0 sizeof(haddr_peer));
> +	}
> =C2=A0	kfree_skb(skb);
> +
> +	/* dev->ndev->header_ops points to ops on our stack */

OK, but the important thing is that we're properly cleaning up the dev;
this comment only makes full sense in the context of this particular
change.

> +	mctp_test_destroy_dev(dev);
> =C2=A0}

Cheers,


Jeremy
