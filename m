Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866751;
	b=TKvAE9MznG6jZd+5RrcBMcyOXmpWjj1Fd+uIYsLKBXf69HlB/6RvFR0+SZYyj2Z7q7Ea
	 pxLxOfKcrsLHQ0Ko0GjJZNUdfowvNWAgQXqLXnsMOm5mkScx9RW77jJE8FriYtOGDH0kX
	 wksxSm7QB9TKNjizaygqOGUZ3vlpTD7ldesSa6l9zqucgvz41+hPkIeVaHlCkt4uOMkhz
	 EjCeB6f/gTdNPC120/QPpWfxCjatxWG1BMjDTUv5eG7TANwt28zvDEIXJr4RxX2FZtfOh
	 cVNhzU50uYITqc9GcSgffcz3YTDHGs+ZVZfY2VgIFz1N8BY08AUTlMHmVrFUzdo3E8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866751;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=j6PLnUugnZ4ruhIm2WBtdMLOi5zjcIGLiBel+IG+9FY=;
	b=owhYYRp1PYQ6KOoVFWUGt/ck70KV6cLvD5J4M4SsizRiXRunYqGkL0jLxNhVd+dEOfQA
	 Mll1aPKxjyjE46oPThqJTt0Gb4RS11GwoLYYNcTcbAx4JM0KL2gh5R6j2yUmK8TbwCX73
	 ZDZi1ekKf4BHeFAE/aAL24g2IyV1zGpiD38fTbi+rQ8R5gqJb4LY4zoey90vlpyXQl1Rs
	 RRVZUrxxzu9SnpnP5fkEkdh+sEOnUkr3Ogal4F90c1QoY1aogMazVz0A95IQ+uJx1RC3l
	 beuPQ3qkfQvVVpWKGswcoy/7uw8HtCn15kGOu2w60/Sx68WwsA5JQkFRb9l+woxj8EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=Srd+8kCm;
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2DE5606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 01:39:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2DE5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=Srd+8kCm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796866748;
	bh=j6PLnUugnZ4ruhIm2WBtdMLOi5zjcIGLiBel+IG+9FY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Srd+8kCm4ZpYqmb1s7aky2f/BvgkrXsXwq4BBpCIU05NjxHwj2IVHF0gcnvBJPNnm
	 4qltHryLcHszI+2tF/hWE2BeMbR9JCieBCi0jIavndwyx7q9bs9+Dcd3ORWpovswIY
	 1FFZHFHP8qzSYNxracmin6YWDiRETAIkSKl/bRT9Dyb+3XiuvdmbJXPOPTZu9vLcAW
	 TyHewOQt0dCN+TJdQStwKNT5MWDBGRknQachaozooSvnoRP+bDUMIKnSQAcJvNL75I
	 NvTSkM5ML539Byrarjv5hotlAt5jrXqFaXO94KYEm7WBx/wJm/f56A3F9rHtx5D73B
	 VL2Pb0Jwm+xmw==
Received: from [192.168.72.161] (210-10-213-150.per.static-ipl.aapt.com.au [210.10.213.150])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 81CB36017F;
	Thu, 10 Dec 2026 09:39:07 +0800 (AWST)
Message-ID: <c0aba6a32b407d0447cb80b4c17220b5b45a6a2f.camel@codeconstruct.com.au>
Subject: Re: [PATCH net] net: mctp: propagate local route creation errors
From: Jeremy Kerr <jk@codeconstruct.com.au>
To: Hyunjun Kim <rlaguswns901@gmail.com>, matt@codeconstruct.com.au
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org
Date: Thu, 10 Dec 2026 09:39:06 +0800
In-Reply-To: <20261210010713.56011-1-rlaguswns901@gmail.com>
References: <20261210010713.56011-1-rlaguswns901@gmail.com>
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

Hi Hyunjun,

> RTM_NEWADDR can report success and leave an EID without a local route
> when route allocation fails. Create the route before publishing the
> address and propagate errors other than -EEXIST.
>=20
> QEMU fault injection confirmed that RTM_NEWADDR now returns -ENOMEM
> and leaves both the address and route dumps empty.
>=20
> Fixes: 889b7da23abf ("mctp: Add initial routing framework")
> Signed-off-by: Hyunjun Kim <rlaguswns901@gmail.com>
> ---
> =C2=A0net/mctp/device.c | 7 ++++++-
> =C2=A01 file changed, 6 insertions(+), 1 deletion(-)
>=20
> diff --git a/net/mctp/device.c b/net/mctp/device.c
> index 9f76ff092..c55ba5a3e 100644
> --- a/net/mctp/device.c
> +++ b/net/mctp/device.c
> @@ -229,6 +229,12 @@ static int mctp_rtm_newaddr(struct sk_buff *skb, str=
uct nlmsghdr *nlh,
> =C2=A0	memcpy(tmp_addrs, mdev->addrs, mdev->num_addrs);
> =C2=A0	tmp_addrs[mdev->num_addrs] =3D addr->s_addr;
> =C2=A0
> +	rc =3D mctp_route_add_local(mdev, addr->s_addr);
> +	if (rc && rc !=3D -EEXIST) {
> +		kfree(tmp_addrs);
> +		return rc;
> +	}
> +
> =C2=A0	/* Lock to write */
> =C2=A0	spin_lock_irqsave(&mdev->addrs_lock, flags);
> =C2=A0	mdev->num_addrs++;
> @@ -238,7 +244,6 @@ static int mctp_rtm_newaddr(struct sk_buff *skb, stru=
ct nlmsghdr *nlh,
> =C2=A0	kfree(tmp_addrs);
> =C2=A0
> =C2=A0	mctp_addr_notify(mdev, addr->s_addr, RTM_NEWADDR, skb, nlh);
> -	mctp_route_add_local(mdev, addr->s_addr);
> =C2=A0
> =C2=A0	return 0;
> =C2=A0}

Have you confirmed whether it is safe to publish the route before
assigning the address to the device? Will this create a window where an
incoming message may be received, but cannot be replied-to?

Cheers,


Jeremy
