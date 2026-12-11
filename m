Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958350;
	b=NwLvwZXGfuyUtkpKeuyxG6udXCwVA8PesrDc/OayOLJK0JD2XH98M7lGftmwMyiBDK42
	 j8R7+Pyg58b9UqfPnUesyO4jMEzgIRyu7PVv/8iYUUwmNbDWr70A+HZS8B/sXibmNGwOZ
	 G+cQQsNAIIPXxWZcRhExr8R9PHUnN8CG1UAfkLAf66Ehf6jjgRMekQNTEmecNWUXzIuMd
	 Di833WavjtH4joGsVavjNMdL01AOF8BVOylvo0yTfNNw81MIYE5wXWDKF5fCFoWlYqUnY
	 xr1oYmTeyh4bxyPUyou8BhNhQx/ep1EdyvdUtkqdMDzAEjha3eY2mG/BdtVZ4VkmdBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958350;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=cCdllItlpXCJ17Nr56B2PgpcLb5SKjX54rxY7D8juvI=;
	b=cbum8n5sik9TzTb22QbNbz8wAh3+X1c/4KUBYzq64LUXD1zKjZ9W/bdqfqg2giuoLDLY
	 dgjUxlYBxYlVoyzcMlOpBFhUlMnDTV4XpOiwzsS/nSFmos0NVwjtjFXvgIKD7EpiP5LJU
	 W2p5y96pKP3pZFf0GzXKrV0bJAjzKhFOjowTWZGh9xG6qGbELXTYlz0IDZP4GXXhDp2D6
	 vl7735HHhtOPZI/syaSy1jUtNQ/vbjrFJkBSAOGGJ1ycu7rne+sNzR3riYHeOm4lL4wxQ
	 GzA/bvhN/PlINV3j12klZg4kdtmwwF2wn/zOXu02WJKT+1iW72kx3Y7RBFzkdu8wehQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=FQtXjd9u;
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D7D7606A31D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 03:05:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D7D7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=FQtXjd9u
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796958340;
	bh=cCdllItlpXCJ17Nr56B2PgpcLb5SKjX54rxY7D8juvI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=FQtXjd9uAOL5khqzcaa3Avvznj/sWRK7dEF+aV3iHKBSKhWivfHtWs4T85jxNCmbK
	 clxLYzKfRABT3PbERnILhRZugcs8DZjTJR5nu85uoUyvGTQ1VnmPeRU9VmrWtA/HIw
	 x9/xz3x8BEC2kqs9lsHLE6tPxVVv80+RXCaWD5aFxJPB2PWP9+plIDwQf3jehsCj8P
	 3q8ovbCYEllmk6TjxXGEo/wSurFEsdKX3itS2hPW7EO8w0MlRg43zW6Yrw0dhTk0FU
	 4fAAgU43PWNkyNo6rNM4s13AFBlUDK4/Z8yJHfKrB41kbG9PvYW0lH34v1bg26tbvs
	 CJrIGGdRq0NiQ==
Received: from [192.168.72.161] (210-10-213-150.per.static-ipl.aapt.com.au [210.10.213.150])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id B17D96017F;
	Fri, 11 Dec 2026 11:05:40 +0800 (AWST)
Message-ID: <ad4b61e8413d90632bdf7d77793e63f84bf0b16d.camel@codeconstruct.com.au>
Subject: Re: [PATCH net v2] net: mctp: propagate local route creation errors
From: Jeremy Kerr <jk@codeconstruct.com.au>
To: Hyunjun Kim <rlaguswns901@gmail.com>, netdev@vger.kernel.org
Cc: matt@codeconstruct.com.au
Date: Fri, 11 Dec 2026 11:05:40 +0800
In-Reply-To: <20261210101617.40182-1-rlaguswns901@gmail.com>
References: <20261210101617.40182-1-rlaguswns901@gmail.com>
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

Hy Hyunjun,

> RTM_NEWADDR can return success and leave an EID without a local route
> if route allocation fails. Prepare the route before installing the
> address and publish it afterward.
>=20
> Found during a Codex-assisted code review and reproduced in QEMU using
> a test-only hook to inject -ENOMEM during local route allocation.
> Codex also assisted with implementation and validation.
>=20
> With the fix, RTM_NEWADDR returned -ENOMEM and left the address and
> route tables unchanged. A normal MCTP request/reply also passed in QEMU.
>=20
> Fixes: 889b7da23abf ("mctp: Add initial routing framework")
> Signed-off-by: Hyunjun Kim <rlaguswns901@gmail.com>
> ---
>=20
> Changes in v2:
> - Prepare and validate the route before installing the EID.
> - Publish the route after installing the EID so it is available as a
> =C2=A0 source address when the receive path can see the new route.
>=20
> =C2=A0include/net/mctp.h |=C2=A0 4 +++-
> =C2=A0net/mctp/device.c=C2=A0 | 11 ++++++++++-
> =C2=A0net/mctp/route.c=C2=A0=C2=A0 | 46 ++++++++++++++++++++++++++++++---=
-------------
> =C2=A03 files changed, 43 insertions(+), 18 deletions(-)
>=20
> diff --git a/include/net/mctp.h b/include/net/mctp.h
> index d8bf90741..604462ceb 100644
> --- a/include/net/mctp.h
> +++ b/include/net/mctp.h
> @@ -304,7 +304,9 @@ struct mctp_sk_key *mctp_alloc_local_tag(struct mctp_=
sock *msk,
> =C2=A0/* routing <--> device interface */
> =C2=A0unsigned int mctp_default_net(struct net *net);
> =C2=A0int mctp_default_net_set(struct net *net, unsigned int index);
> -int mctp_route_add_local(struct mctp_dev *mdev, mctp_eid_t addr);
> +int mctp_route_prepare_local(struct mctp_dev *mdev, mctp_eid_t addr,
> +			=C2=A0=C2=A0=C2=A0=C2=A0 struct mctp_route **rtp);
> +void mctp_route_publish(struct net *net, struct mctp_route *rt);

My (slight) concern here is the safety of this split API, in that the
two calls must be within the same RTNL critical section. I can't see any
facilities to enforce that, so we're relying on documentation - we would
want this clearly noted, except that the wording in the comment:

> +/* Take ownership of a route validated in the same RTNL critical section=
. */
> +void mctp_route_publish(struct net *net, struct mctp_route *rt)

is merging three requirements into one sentence:

 - that the route must have been validated before calling
 - that the validation needs to occur in the same RTNL critical section
 - that it takes ownership of the route

Can you make this more explicit?

> +{
> +	ASSERT_RTNL();
> =C2=A0	list_add_rcu(&rt->list, &net->mctp.routes);
> +}

Is there any assurance that the publish will remain infallible, with
likely future changes? If not, we would need to undo this work, and have
callers perform cleanup.

[As a side note: we should probably be doing a RTM_NEWROUTE notify here
too, but that's for a separate change. This would not introduce a
failure case though.]

> -/* mctp_route_add(): Add the provided route, previously allocated via
> - * mctp_route_alloc(). On success, takes ownership of @rt, which include=
s a
> - * hold on rt->dev for usage in the route table. On failure a caller wil=
l want
> - * to mctp_route_release().
> - *
> - * We expect that the caller has set rt->type, rt->dst_type, rt->min, rt=
->max,
> - * rt->mtu and either rt->dev (with a reference held appropriately) or
> - * rt->gateway. Other fields will be populated.
> - */

There are a few requirements documented here that we are losing with
this change, can those be reinstated?

I think the approach makes sense, we just need to be careful about the
changes to the route management API here.

Cheers,


Jeremy
