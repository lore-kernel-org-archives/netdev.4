Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798616114;
	b=qsuSeJ2ozB8y5C7Q5r4VfziSDuDkpTz5ZgZYQ7PBlGaiPCpWi6yGT+wUwYrJelrxfum4
	 NjuAQpWrQL3LdrNIMG9OZVy7EYqpc/iTKWD8vpu/HfPrQonClcodQaOr3ox/HpdVilft0
	 vGTqc4tdQZGMRdyM4Pp9ftAu75PfViEMIJdQZx6cWqQ0IDOYslD6CcPrgN+3tLeSSGSN0
	 0BBxACFNX1rIoS7w+IRoNtCVQTApVJptYf19JzYQ6RDl6FMARG1mCok1vZVc6UR5YNqX4
	 Y8/SwVPOImvABYXy0403KgBKCRYY/dFNwV4yAQqx+O4Obh3OS8GWOR07LqgFvJ5kqIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798616114;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=0nHwDuxjwd4HW5ObgvKqEugmw6G8Md05keq5ICWHhZo=;
	b=JEmbeRtDJxWoxOuySpBgBPramj9ScFyQod2teDEugodva0nCpplLuFxPf+AZ4VbwRKwy
	 JcYSQSlsFduJkAIjwSQ2MyYhqR4nNKqfm5mBbl3ZP20Dp8dNDAcWCpyhsRAohLvN0OBum
	 d3J2E3KiWLWfNJ34muSwIb9ivMyXKgpONGW8kZDMXAzdNsoOElqbthubpsGy9HebVy39F
	 eTSiaC08lQjosSGUtC0yl2YCSw1SRMq1r0SQjD1/8Bq/Rm36KftdLs8XdJc1u74ZWEVuZ
	 mrN96CYdPgy30HE3UoFKmDs4d8ISIGu77HpwJmytTJH63HwkVJWMInpdZKaG/QDYU1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=mJvoVq3E;
	arc=none smtp.remote-ip=79.135.106.119
Received: from mail-106119.protonmail.ch (mail-106119.protonmail.ch [79.135.106.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73427606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 07:35:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73427606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=mJvoVq3E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798616110; x=1798875310;
	bh=0nHwDuxjwd4HW5ObgvKqEugmw6G8Md05keq5ICWHhZo=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=mJvoVq3EfTW8miOBWt5IjAYAHC2pKO5gSB0D4hBSGC3kST54TgPNctgbuQUTCvNAs
	 ZhWjBrs3RdXrCPHynTP4pf+8edByH4B4NYVmBO7NzHzZmH5sUfy7oC7Iqn9RvyxVdt
	 klrWEXqwQZiGPABn3GiTB7teqbka8YFbmvpTai/NnrmB6QJHLymOhlMFIirwFkAcEH
	 Hh4WfWUpQJOaaWV4JuVw6NEXpno/6vkl6MwDlgMGy9emAkaltzpcdlM7p5RnyJH+n9
	 LwOGDH2LNBCLNkqdkX9DZvmPKONT2k4/OmM+7fpufQhpsDujDTxNp0YW4ORUVdnNqo
	 i7F+O6MhoFDDQ==
Date: Wed, 30 Dec 2026 07:35:05 +0000
To: Willem de Bruijn <willemb@google.com>
From: Lee Keon-Hyeong <leegun25@proton.me>
Cc: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, Alexander Aring <alex.aring@gmail.com>, Miquel Raynal <miquel.raynal@bootlin.com>, linux-wpan@vger.kernel.org
Subject: Re: [PATCH net] ieee802154: 6lowpan: avoid read beyond tail on PF_PACKET sends
Message-ID: <Kjd4UY_IMpUxRVZUbsSWqatQrwwsq-AE2sduSekp83hnxeVUkuGRLAEc_mQ4CGmWLdXmnScMePr4R8ibYh1ehv8OLOQxYJ8N4AHjg3teDVA=@proton.me>
In-Reply-To: <20261230034743.1481558-1-willemb@google.com>
References: <20261230034743.1481558-1-willemb@google.com>
Feedback-ID: 167971190:user:proton
X-Pm-Message-ID: 7e043e0f2adf51f84046094b079a080eff25ba9e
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

On Wednesday, December 30th, 2026 at 12:47, Willem de Bruijn <willemb@googl=
e.com> wrote:

> Validate the IPv6 network header length in lowpan_xmit() with
> pskb_may_pull(), instead of repurposing hard_header_len.
>=20
> This matches the behavior of net/bluetooth/6lowpan.c and other L3 devices
> with hard_header_len =3D=3D 0, such as ip6_tunnel, sit, and gtp.
>=20
> Commit 87a93e4eceb4 ("ieee802154: change needed headroom/tailroom") moved
> 802.15.4 MAC headroom into needed_headroom. And repurposed hard_header_le=
n
> as sizeof(struct ipv6hdr) to make AF_PACKET SOCK_RAW reject frames shorte=
r
> than an IPv6 header.
>=20
> The non-standard hard_header_len makes AF_PACKET set skb->network_header
> 40 bytes beyond the IPv6 header. Which makes lowpan_header_compress() rea=
d
> ipv6_hdr(skb) past skb->tail on 40-to-79-byte frames (and wrong payload
> bytes on larger frames).
>=20
> Discovered by Sashiko review; tested over mac802154_hwsim with AF_PACKET.
>=20
> Fixes: 87a93e4eceb4 ("ieee802154: change needed headroom/tailroom")
> Signed-off-by: Willem de Bruijn <willemb@google.com>
>=20
> ---
>=20
> This issue was discovered in the process of removing dev_validate_header(=
)
> and min_header_len in [1].
>=20
> [1] https://lore.kernel.org/netdev/20261129163327.893403-1-willemb@google=
.com/
> ---
>  net/ieee802154/6lowpan/core.c | 3 +--
>  net/ieee802154/6lowpan/tx.c   | 3 ++-
>  2 files changed, 3 insertions(+), 3 deletions(-)
>=20
> diff --git a/net/ieee802154/6lowpan/core.c b/net/ieee802154/6lowpan/core.=
c
> index 6a8d6852cb93..0c84614e9bb1 100644
> --- a/net/ieee802154/6lowpan/core.c
> +++ b/net/ieee802154/6lowpan/core.c
> @@ -109,8 +109,7 @@ static const struct net_device_ops lowpan_netdev_ops =
=3D {
>  static void lowpan_setup(struct net_device *ldev)
>  {
>  =09memset(ldev->broadcast, 0xff, IEEE802154_ADDR_LEN);
> -=09/* We need an ipv6hdr as minimum len when calling xmit */
> -=09ldev->hard_header_len=09=3D sizeof(struct ipv6hdr);
> +=09ldev->hard_header_len=09=3D 0;
>  =09ldev->flags=09=09=3D IFF_BROADCAST | IFF_MULTICAST;
>  =09ldev->priv_flags=09|=3D IFF_NO_QUEUE;
>=20
> diff --git a/net/ieee802154/6lowpan/tx.c b/net/ieee802154/6lowpan/tx.c
> index d346e906e41e..5cf71c1e21ca 100644
> --- a/net/ieee802154/6lowpan/tx.c
> +++ b/net/ieee802154/6lowpan/tx.c
> @@ -255,7 +255,8 @@ netdev_tx_t lowpan_xmit(struct sk_buff *skb, struct n=
et_device *ldev)
>=20
>  =09pr_debug("package xmit\n");
>=20
> -=09if (skb->protocol !=3D htons(ETH_P_IPV6)) {
> +=09if (skb->protocol !=3D htons(ETH_P_IPV6) ||
> +=09    !pskb_may_pull(skb, sizeof(struct ipv6hdr))) {
>  =09=09kfree_skb(skb);
>  =09=09return NET_XMIT_DROP;
>  =09}

This appears to regress AF_PACKET TX_RING with PACKET_LOSS enabled.

Moving the length check to lowpan_xmit() causes short frames to
hit the out_status path in tpacket_snd() instead of tpacket_error,
leaving the slot in TP_STATUS_SEND_REQUEST without advancing the ring.

Confirmed on mac802154_hwsim: with PACKET_LOSS=3D1, a short frame
causes repeated ENOBUFS errors and blocks subsequent frames.

Can we preserve the existing behavior here?

Thanks,
Lee

> --
> 2.98.0.rc2.307.g244b56dba8-goog
>=20
>=20
> 
