Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796789890;
	b=MOb7qGDdcMZ60Qd9XoX8Qalnd8/vsrjCRJLTttshl2sRhAe1ZDDIxxEPAbnzGP+lG7eW
	 +0Ce9IuouSavW38+TfL9iQE0F7B8KZeSNnHIZwuTkCvsTDfByrYbVgYJkwRndKLKno9jv
	 PjsPWVSE68TMxySJeOo1RobV5UxsekSet2gEhI6aGHk9WgXKMW7mqdu/LidsU0JccUlmR
	 yGygOsFno52oSv+jmt04EB1uXVGlFaVWPJIv18tylfI/Ety/jnNgYVsFwUKev3mA9D6cO
	 jkotMLA0EDk9FrmW2ZqU7V3Rygnsq0Mu0GaBVtK6fSk1748vdfhTvyRK28skSLsGGGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CghoPSbJ4YjrSzQy+9lj3x2/HDJDtpoEV1OkdQEnC6M=;
	b=SEmBEYuUtpAFQOx07+EWoZ51VpV/Z0TRBpTvv7Zi+1AhmMPHYYR5pfuj4gWlbGZ4fymm
	 FmwZlKoK3ZCyWDQl77NyOTjsiXKvGDjxpa3zq0V5/QXaRNa3k02+QjMF3d/rdpE7BnaFd
	 3Cfow2UMvQuI0zYchYZ4GBVhGLZh+1ApjK3OItFVIGjUQ/5wzGPta0+jnCy18Y9DNbZ8B
	 3M+3ENYb/f4fSB5yG2z2uPZwv6/HfFQypYYrW/H6kBwI9j3KwRFGd1xMae6gwPYgdGB7G
	 uc7E12Vw/Zw19ZWp6YzI4GWN2LdQvbsFIsiGOW4Xf8R+WLKQu6xKixzxyET1vuD0xsg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cNYmaSqC;
	arc=fail smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91659606A32D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 04:18:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91659606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cNYmaSqC
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-67be9601f31so410189d50.3
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 20:18:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796789888; cv=none;
        d=google.com; s=arc-20260327;
        b=g3eciAWvn9Xn1MwyOZxiAaQTEX4xwCZ9UZOS78Fh4QL5SqxlIAcDtbkpEq7DeDxfWu
         tfMGjhhvli7qMEBw6aIgjOK4LjYKzeipiapVYWbyYdXY58940lZQd9GRciT9CLXZoRud
         hajFlLaryYcCV1l0iYCA7r15iJFiAp1xbrdYiBwc0g/aL673cbEMkKTHssS0CvKdqXbn
         rhxENE8VIUUoTOK1ENUjI14RIkG7Hythl5PoFEDGzI4tmfa+pnatjh+HJUgsU5f4ab8P
         xLOxJ+QWY9DqWC5/tMcGLnB+IiJ6s1LmViXbt4AYC6JjW3GCTvctJiYDxNUB4/5NWQOW
         EW2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CghoPSbJ4YjrSzQy+9lj3x2/HDJDtpoEV1OkdQEnC6M=;
        fh=yJZw3WEKUgQ8sW1hOh4+MpvvHh+EseMR6jpLiBtUHVk=;
        b=duhBb5jzCdhzl2eMPRsplwaSD/Pp7zBtdGYXgnbWUubDGAoF10AmHGobjGs/WCfurX
         LM4D4Jytop0otS2u0YFEAMucVn+lx/xQapbGq1jQAx5TTh+E6QJ5DTg6EDKpu4x09K3B
         TjX1y3XZl/7Rd+QGFL7yjEe5D6FDDIfoZRftmAo/kcAyUJ3nJi9ouwNdpo70W/ADEeuW
         lAA/jYhPQc4pFJBju+bG13C78CzovDJxFJT07LbP4C6SX7lBBNsbfksu4rYkuHmegXDy
         Wg1ZBK653Q5QbdyN9DpMmL6qQBCGzJX9tlAh12BZh0kMqigvr0S2wJ5dn8EaLv0Rcw3E
         nW5w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796789888; x=1797394688; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CghoPSbJ4YjrSzQy+9lj3x2/HDJDtpoEV1OkdQEnC6M=;
        b=cNYmaSqC+0rzn/ZGTDULSfDZmHzBtvcGYJuswhtvbH/MMKHLV4q9Z1UCSH/S7ur06y
         kLJtBwP5FC2MGtO+XFQFhnOySkZD8V8yb0LyTm6CqT0UnimfJL+gL/cETqByjb5Qeg+b
         42JAEkUrnXql7p8w5eJ+dpTRxrbcJVguYiksJ86IYYxoW0VoQLLmphqfQQwq9o/bjyar
         18l0d1IAwwuGRXffyKDjx+MMvmy0AjxnZuR99LdBGJSuQsdq3nGz+hFtziwpY7PqA5bm
         gEpl6RWJjwBIe9a6hwR0aZsqEiwSVuFdvmTptWeBHJlp/DmIh6+fff0YU7WnZB8lnfB7
         hjCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796789888; x=1797394688;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CghoPSbJ4YjrSzQy+9lj3x2/HDJDtpoEV1OkdQEnC6M=;
        b=I21EH17FsIJyETejOYoc1chKmoFb846BntynabV3sKpTT+mjOonUsbvqVdmqC1oFis
         acMI4BQmsNWj3OqQquzSDx8jTyBSIhYoNrpgDtwhErBQuouMniymYGQksoLxxFg5MFMi
         DcSwDLi554KAGB1KiA7Em3Mq8a7k/homWNX0CRiquOPIpShyEA0JViwpAxESnQk909XC
         CQhg6/89fT4ebagizJFygECXo4z+8VQz0WHevxOv6GQZXXoZrLvuh6g6GFICGkH8hjeH
         uGAdKI5Hl0Hj+wG9lKGSPgdlYtHKlqy6tg82bKmYO+kZVlJnV5PH5LfAfWgO0oI+8uOn
         iUIQ==
X-Forwarded-Encrypted: i=1; AL+hErFVYg02MhA8STdSg8TuUGi2f5g/eC0bauTxLYfBhIQYS1GwpyRs+5jVXc4/qN6nPVtNzRb4Shc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHndzqmX9KHZ/1FuUegWEbb8UnBBFOX+9Lg4DzoTbQfVivz6qfT
	61qgC0p5RiOEZXOj6nDL2bXeypvu6Wy+eJeAMxh6lBI7XsntGz1+4ceQ/VUB88vLH8uuI5Csi5p
	F3E/jdbnT4d5JlyXSyMXiwrfvQr+K4MY=
X-Gm-Gg: AZFdTZfkMyxTIFreZQOcrhTpxOmqz56egkFI4uGLTW8jsyV003bylko+SCC9t2xfZRf
	kQVzNuEWmqPdQ4Z3QZ3GE15X15VTxpeV3TvBoFbcOmXbsFxRmrvSllqh6efxBehJotzEZyN17/6
	BSoLftEd9JhXTszfQLIbPrVyMS7/YARovRnXRf7wSruOnOd53cZ5beS2DQh0YRt4XS1D3CHqCfJ
	yL5Fe2DnQN6SyaSaX2mPZcEf2nI0T37rTMyzuhEalECqAbEYoPeH4FdzDdBvqvKgDvzEHe1kw9v
	m29MM6qx1WWUFVbiZ3XeLnYKBc0xRarBcKqERKdGSjCb9t8ctvl05Pu5zJe2vRXS0MVaNi3CIWF
	YvvWmy94icSyCSg23es4qcEbBdfk0cf0S96cSkA==
X-Received: by 2002:a05:690e:4147:b0:67d:c50e:5686 with SMTP id
 956f58d0204a3-6802da5a50fmr416707d50.32.1796789888396; Tue, 08 Dec 2026
 20:18:08 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208024238.1413089-1-jmaxwell37@gmail.com> <5ea041e3-6dea-4ff2-ac73-224df9857661-hamza@kernel.org>
In-Reply-To: <5ea041e3-6dea-4ff2-ac73-224df9857661-hamza@kernel.org>
From: Jonathan Maxwell <jmaxwell37@gmail.com>
Date: Wed, 9 Dec 2026 15:17:32 +1100
X-Gm-Features: Aa3M54oK515GtZ9WufAzkfHg19cjoGT6zGetHlQO4baQUBWyQpwiE6gpn_4b67U
Message-ID: <CAGHK07BwCW-kVkQ6yS=hyGZFwAXKPgudxoVsEXSHxsR+i2iOBA@mail.gmail.com>
Subject: Re: [PATCH net-next v2] net: mana: Clamp the recorded RX queue in mana_select_queue()
To: Hamza Mahfooz <hamza@kernel.org>
Cc: haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com, 
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	dipayanroy@linux.microsoft.com, ernis@linux.microsoft.com, 
	longli@microsoft.com, gargaditya@linux.microsoft.com, 
	hamzamahfooz@linux.microsoft.com, linux-hyperv@vger.kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stephen@networkplumber.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 2:12=E2=80=AFAM Hamza Mahfooz <hamza@kernel.org> wro=
te:
>
> On Tue, Dec 08, 2026 at 01:42:38PM +1100, Jon Maxwell wrote:
> > mana_select_queue() falls back to the RX queue recorded in the skb when
> > the socket-cached TX queue is unusable:
> >
> >       txq =3D sk_tx_queue_get(skb->sk);
> >
> >       if (txq < 0 || skb->ooo_okay || txq >=3D ndev->real_num_tx_queues=
) {
> >               if (skb_rx_queue_recorded(skb))
> >                       txq =3D skb_get_rx_queue(skb);
> >               else
> >                       txq =3D mana_get_tx_queue(ndev, skb, txq);
> >       }
> >
> >       return txq;
> >
> > The bounds check only decides whether the socket-cached value has to be
> > recomputed; it does not validate the value that is returned.  The
> > recorded RX queue belongs to whichever device the skb was received on,
> > so when a packet is forwarded from an interface with more queues than
> > the MANA port has, an out of range index is returned and
> > netdev_core_pick_tx() complains:
> >
> >   enPX selects TX queue 43, but real number of TX queues is 32
> >   enPX selects TX queue 42, but real number of TX queues is 32
> >   enPX selects TX queue 33, but real number of TX queues is 32
> >
> > netdev_cap_txqueue() then forces every one of those packets onto TX
> > queue 0, so besides the log spam all affected flows collapse onto a
> > single queue.
> >
> > This is easy to hit when traffic is forwarded out of a MANA port.
> > Other devices may size their queues differently and end up with more
> > TX queues than the MANA port has, so the index recorded on receive is
> > out of range by the time it reaches the MANA transmit path.
> >
> > Wrap the queue into range, the same thing the generic path does in
> > skb_tx_hash() and that mlx5e_txq_to_ch_ix() does for mlx5e.
> >
> > Clamp after the whole block rather than only in the recorded-queue arm,
> > in case mana_get_tx_queue() returns a txq greater than num_txq.
> >
> > Fixes: ca9c54d2d6a5 ("net: mana: Add a driver for Microsoft Azure Netwo=
rk Adapter (MANA)")
> > Signed-off-by: Jon Maxwell <jmaxwell37@gmail.com>
>
> This looks good to me, but it really should Cc: stable and target the net=
 tree,
> with that addressed:
>
> Reviewed-by: Hamza Mahfooz <hamza@kernel.org>
>

Thanks for the review I'll send v3 to the net tree and cc stable.

> > ---
> > v2:
> > - Make comment accurate for current kernel revision
> > - Snapshot real_num_tx_queues into a local, so the bounds check
> >   and the wrap can't see different values if ethtool changes the
> >   queue count underneath us
> > - Wrap after the whole block rather than in the recorded-queue
> >   arm, so the mana_get_tx_queue() path is covered too
> > ---
> >  drivers/net/ethernet/microsoft/mana/mana_en.c | 13 +++++++++++--
> >  1 file changed, 11 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/net/ethernet/microsoft/mana/mana_en.c b/drivers/ne=
t/ethernet/microsoft/mana/mana_en.c
> > index 95bf153c3e1a..937a2d356a66 100644
> > --- a/drivers/net/ethernet/microsoft/mana/mana_en.c
> > +++ b/drivers/net/ethernet/microsoft/mana/mana_en.c
> > @@ -684,20 +684,29 @@ static int mana_get_tx_queue(struct net_device *n=
dev, struct sk_buff *skb,
> >  static u16 mana_select_queue(struct net_device *ndev, struct sk_buff *=
skb,
> >                            struct net_device *sb_dev)
> >  {
> > +     int num_txq =3D READ_ONCE(ndev->real_num_tx_queues);
> >       int txq;
> >
> > -     if (ndev->real_num_tx_queues =3D=3D 1)
> > +     if (num_txq =3D=3D 1)
> >               return 0;
> >
> >       txq =3D sk_tx_queue_get(skb->sk);
> >
> > -     if (txq < 0 || skb->ooo_okay || txq >=3D ndev->real_num_tx_queues=
) {
> > +     if (txq < 0 || skb->ooo_okay || txq >=3D num_txq) {
> >               if (skb_rx_queue_recorded(skb))
> >                       txq =3D skb_get_rx_queue(skb);
> >               else
> >                       txq =3D mana_get_tx_queue(ndev, skb, txq);
> >       }
> >
> > +     /* The queue was recorded by another device, which may
> > +      * have many more queues than this port, so wrap it
> > +      * into range like skb_tx_hash() does. Also take ethtool
> > +      * txq changes into account.
> > +      */
> > +     if (unlikely(txq >=3D num_txq))
> > +             txq %=3D num_txq;
> > +
> >       return txq;
> >  }
> >
> > --
> > 2.56.1
