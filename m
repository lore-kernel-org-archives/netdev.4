Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797206047;
	b=eHqMmO2msgx+FtQC6h7xZVrcq5UC77G92WqSIJDwHJjp0ljY0lJl9hDVaIze85zUFs4g
	 QSE7M4BHP/MTVdJryOQE3CiA95yf+hJUnZ0OrzdtOMpn8A7PdbRb/qyW8dGgbLyBQWSi6
	 M/OMPs0xSyyLDOIDrWEHKsvQMPREBoocj4L/f6PC9vzHMkA3RmfcFU3YH6xKisV5rkcJO
	 LKvj2ucl91+CVafHwcjNLx2i+EsbGkvqP0fgywaFHCGqJWxroniV166Liio1dqzJ8mKJE
	 tq3cJdNafuNef3obYbMmkhAAM718AR+9P4a0AONwZB/QAM9BJxlUBQ3ofTj5DB9QZDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:
	 In-Reply-To:References:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=OmAxF/CScy2c2IACH6i8QjkopwIkWb9wTtzvyIbmxhE=;
	b=fxAGHCUsOzS1I4rwZB1ylHWtZHeIYxuM+XHzmdIPFZUB5ejtHD9QYc2JYxRi6eAc0Urt
	 ZCxEBPjRG0jlflLvSchpjOphh+theN0h0QtO4mZwjmZHmb9FWdCHjGWAaIDUthlNXna0L
	 ic07Q72lneOWokWCNUZR2bSn8FyKmgE2phHN6sCB5uqn/jz+qsLHCNeQc5xCDNb4qJDHg
	 m+A2oDWp4Et7qNlnmrwzX4YzUkTHoW+gxG4AMOqZ2x1DUOFn+Cg6IJLQjtM7mDl9JwH/U
	 Mr3CSdIabIQFK3sjqh8aRGODSqiZBol33aGy6LKLV2B9Kyj+krz5vBeZmkteEc2ryhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nqq75xY8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F376606A31D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 23:54:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F376606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nqq75xY8
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67db0791748so2550166d50.1
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 15:54:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797206045; cv=none;
        d=google.com; s=arc-20260327;
        b=r8Ra6/fJt5uEmP8Pf5TI7fdBzppV81S8493YJ9ZgKDgZqWjQIIIWOy6YG922zjA/MA
         LbskZBbC6C5Avjc8pdpTUl7vDDodlmttmnujnjfqDprHjOmme5GJaFCW+j9VkbslXdYJ
         K6y3ARJZ/oYuU1Vx/cOkmQnHEl2A6sxUk1sluYxK49RlZqz9Xx7jiq7bcC5XD1I/mJUW
         bxTaCxogONt8qKvJuhNfp3+9H0HAM2ad3OZJZHuBiHjPpJODLE8LXsdboqT1jw6fY/G/
         SLa50USc2t5B88EMW6GAvbH4Vvg7EKqRq7ipIOVDWNGMkgWi8MzVE/B0UKvD+ZhvqMmw
         2x2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :in-reply-to:from:mime-version:dkim-signature;
        bh=OmAxF/CScy2c2IACH6i8QjkopwIkWb9wTtzvyIbmxhE=;
        fh=MdFYD5YuG1iaRgxvL37aWntcQDxBJ7QWngs0hTTG3uc=;
        b=lSm0Lkxb/aIj4EuUUw0spwf+nrBS1NWueJbmYqqP4GJVXdO9PxpCa9OoakGc6m7Nqu
         dh1H+UQf0ekASCEk6NWGeI/BxgkB6hxO1boxnY6FK85wIbGnhL3vWZ8XeRBb+AbFXJHY
         DwAXSUwiNAzYXzZp9kxKRsxc5iuwugTfVVmIxYJ6ibREceAQ8tg/KfdfyxiSfCot54fj
         NWaR8id1/udWvtiU8uzOgDn8dxirTTxx8VxTgkglq5gLswF+gFTk+ZGxJEF7gdAYycLh
         CzVole5INRbi92c96RWqrOibUGdWe9TvmyeyO9O4iU7bMts9PCTBbhwm4hj9/lJzV8jZ
         fwOQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797206045; x=1797810845; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OmAxF/CScy2c2IACH6i8QjkopwIkWb9wTtzvyIbmxhE=;
        b=Nqq75xY8CBUZECYNQulGM2zZRVB37/kRmm6H7Z2Gv18cBtPJUXeUy2AgcWpHoQP9/B
         aY7lS0z+DVNR85uKfIsZFow3PR5GjOlNV2yV3l4Pdsn33lURchKJegE69sxD1R5Ode1x
         03n7z2yDds3W5ypDJ6edZUOXIbv3yImxyHERJnSQ3f+io8z6s44Ro5vM9nHjk3OcWhRc
         TEp642Bl0n2DVhvq6BmmmfoIxa4PFuiiEvFhHt+taQjcdkSmyrTta10Iie9ktmsz9P3o
         zB+k5Q4OgoeK8FLsTOs2OXlg4vT1Mbb7sN0bbY25k4vm8dPl+WAO31hnU00zJbSxdXJn
         fCcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797206045; x=1797810845;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OmAxF/CScy2c2IACH6i8QjkopwIkWb9wTtzvyIbmxhE=;
        b=JWhlDn/AeFzAY0S6DXT7/3J5rD2nZEBTDobeMJHVzJfo6okN5w95IROV1sY6BAYjik
         za2JcO6l82Ty6NA6paOYdxEbwT89zNAlQrp7TePydKBk7fw7W1k3H0hzyXhuZvNx6mmo
         JWaGEhkSgClFQ0AwPW9jhCAchnx7j6dsc8lWZjkNZO42Qw6VQ5BFerYdvF/+7BPEfUj0
         F6ehuMNiceytbXuw7lnYemCL6bCFDz48q2qGVqrvno8WEDG7IQIbfy/SmzmDHjgU29TA
         mBbTRPJp4D/pL+zL6NP8eXYlUUualD0oIRwrwMuiZEVhQYdhlg+JyUW3OfxWR1bW2Dga
         Xcmg==
X-Gm-Message-State: AB4q+uFzEa4Flo8aixEhyFOx+jCnd7yIq9ArZDCZDSwMVAoH0scMdD2Z
	5pPeGxQFhXdp0xzhIw9S7ex4XbrfFKsEaM66SpitnE/SeTU615SD21l1z1fOLfHTOJkDsIfWMqH
	N6VkzrF5uAko8Xqz/EBy5BY5zhLaeA0g=
X-Gm-Gg: AZFdTZeRtYkMx6tYeAWCzcr4Zg0CfPGhXRnEWoFKFu8tv4Oi2yLi+1Z7/Xs8ViTV43h
	NJ+YKnJLLg+ra9DAXgBxfG55dRzJt/bSZaC2ft8k9pC0b2ZiHHqJPM0+cZIHkqyl3NON6L6EOEy
	B8w1GAOCu0qqto/Eib/VgiW2x5AM7cBoLc+likIGpjzZS7XFeGe/leE6AqukA4pF7jnIHjt3QhY
	+ixhjTxQdGEaVK9Q0Usm6Geuh3VejW9MY8yYm+Sl+uGEyAejluPL1xXe3LX1zAZs81CO4GKAYJj
	DvZuTny7kleUIVkMtNh3nSp2kYjojUeyCIIcq7RZYOelR7rx4NVCXeWW5rFiHEpG8rqkVOzLStb
	YL5v74EUPy53VaPVi/HS67GQbWkOGbgn+aoE5FNCnO2MDWQ0uqdja8ZOH58meljCV4veSqLRD3y
	ZI5YeB9xY0QquFbSyngwko3CiJkmcZcrpARXXNWSr0iU4p8oVb3sGbPtLMZACMheLxEg/rZY76b
	YIL/hGlEq72D3+7urdjbcHHUB67lcnLjTNEY8QXlw==
X-Received: by 2002:a05:690e:d82:b0:67c:8ea:be13 with SMTP id
 956f58d0204a3-68067df6966mr1758050d50.52.1797206045309; Sun, 13 Dec 2026
 15:54:05 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 13 Dec 2026 18:54:05 -0500
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: dormancygrace@gmail.com
In-Reply-To: <sashiko-outbox-267296@kernel.org>
References: <20261212-mt7620-dsa-rfc-draft-20261208-v4-0-a2e0513944e9@gmail.com>
 <20261212-mt7620-dsa-rfc-draft-20261208-v4-2-a2e0513944e9@gmail.com> <sashiko-outbox-267296@kernel.org>
Date: Sun, 13 Dec 2026 18:54:05 -0500
X-Gm-Features: Aa3M54qVeRXo1hw2Kf3vHDbZECwrg2mWZtpL_lAODvjRkomiPCP91PCCXUE7KeE
Message-ID: <CAKb52UQ-jpN6wSgyG+FMLSwgUE9oa9EXf=9mBNiasWdUQ+mxrQ@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v4 2/8] net: dsa: add a tagger for MediaTek
 DMA descriptor metadata
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

> Can mtk_oob_xmit() mutate skb->_skb_refdst in place on a shared skb?

Yes. In v5 the tagger calls skb_share_check(skb, GFP_ATOMIC) before
dropping the old dst. This gives it a private skb header. If cloning
fails, the helper has already consumed our reference, so the tagger
returns NULL without freeing the skb again.

I verified the ownership rules in the code. I haven't reproduced
the shared-skb case on hardware.

https://lore.kernel.org/netdev/20261213-mt7620-dsa-rfc-draft-20261208-v5-2-=
04f79bebed10@gmail.com/

Thanks,
Gleb


On Sun, 13 Dec 2026 21:39:21 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] net: dsa: tag_mtk_oob: in-place dst mutation on shared skb in
>   mtk_oob_xmit()
> --
>
> commit d772e032de66793dfb527314f8605f6629907979
> Author: Gleb Pesin <dormancygrace@gmail.com>
>
> net: dsa: add a tagger for MediaTek DMA descriptor metadata
>
> This commit adds the mtk-oob DSA tag driver for MediaTek switches that pa=
ss
> the switch port in DMA descriptor metadata rather than an in-band tag.  O=
n
> transmit it attaches a per-port METADATA_HW_PORT_MUX dst to each skb, and=
 on
> receive it drops frames that arrive without hardware-port metadata.
>
> > diff --git a/net/dsa/tag_mtk_oob.c b/net/dsa/tag_mtk_oob.c
> > new file mode 100644
> > index 0000000000000..93d8f3ad3a010
> > --- /dev/null
> > +++ b/net/dsa/tag_mtk_oob.c
> > @@ -0,0 +1,96 @@
>
> [ ... ]
>
> > +static struct sk_buff *mtk_oob_xmit(struct sk_buff *skb,
> > +				    struct net_device *dev)
> > +{
> > +	struct dsa_port *dp =3D dsa_user_to_port(dev);
> > +	struct mtk_oob_tagger_data *data =3D dp->ds->tagger_data;
> > +
> > +	skb_dst_drop(skb);
> > +	/* Take a reference: netpoll may hold the skb beyond the RCU section.=
 */
> > +	dst_hold(&data->meta[dp->index]->dst);
> > +	skb_dst_set(skb, &data->meta[dp->index]->dst);
> > +
> > +	return skb;
> > +}
>
> [Severity: Medium]
> Can mtk_oob_xmit() mutate skb->_skb_refdst in place on a shared skb?
>
> DSA user devices are set up with ether_setup(), which leaves
> IFF_TX_SKB_SHARING enabled, so pktgen can pass shared skbs (skb->users > =
1)
> to dsa_user_xmit().  Because mtk_oob_ops has zero needed_headroom and
> needed_tailroom, skb_ensure_writable_head_tail() does not unshare them.
>
> While a shared skb is still in flight on a qdisc-backed conduit on anothe=
r
> CPU, mtk_oob_xmit() clears and replaces skb->_skb_refdst in place:
>
> CPU0                                CPU1
> pktgen_xmit() (shared skb)
>   dsa_user_xmit()
>     mtk_oob_xmit()
>       skb_dst_drop(skb)
>                                     conduit TX (qdisc)
>                                       skb_metadata_dst(skb)  <-- NULL dst
>       dst_hold(&meta->dst)
>       skb_dst_set(skb, &meta->dst)
>
> The conduit then transmits without the destination port map.  If an
> asynchronous conduit TX path also calls skb_dst_drop(skb), concurrent
> non-atomic drops can double-release the metadata_dst and cause a
> use-after-free on subsequent transmits.
>
> Calling skb_share_check(skb, GFP_ATOMIC) before updating the dst would av=
oid
> mutating a shared skb.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-mt7620-d=
sa-rfc-draft-20261208-v4-0-a2e0513944e9@gmail.com?part=3D2
