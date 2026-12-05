Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796432969;
	b=brC2d9G7S7aQ0muLgMijabP+9q++A/bvGBvVVQdRDqiesjDvxaAU3GkvXbgDsxw6fWcy
	 oNhRx2uT/3zfCmKwlDOBd87BTiQiDxpu5WtMDcIhi3aSLFyYK/vQYdyP7qJB2s5rvktyH
	 5Q7ymb+eWCDgPvEPQcXdEjcb5y9r9KYCODp7YWesDMv+GhrKAfETPoDmlM2gmhdk68faz
	 t8KoXCdtON6skUn06URymJrUaSxGVVV+5adaQqnM/YjvWAZa591DYRylvpwWELkcF3Pxt
	 41jQWTFSVRL712Rd/cP4p7SjpXjfDxi5ZRDX4e27/qWS1C1P79GJ/BTUkPqX4d0lMdQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796432969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=y2+aPRkp9OdEwIxGbQAYsvHOnsFGvigQcc+wzSlBe1Q=;
	b=DntdMPIBVO2oszf0WeCL2HVYmTJrktA1uVaP18eMLaTnxLzdPWzy1d3AzqQvx8l65I2l
	 LWgDR39dIbOLkjdlSWUUYJfbVwdl9nHUjk2jlGwjmVuc1bqn9omcuE9Rpdf3tckPpSC2s
	 wQf2hZksARc+dRj3qiRfpg9mI9uftuiGsJFdhsnQIdTwBsyI20dfK9COqnJdSChXcOuw3
	 90QqzSOBLLlW64+RRfSzOVTNTmT9nfZ9mRleroFwEMNrcnTUFaTJ9i1GJBuqB2eVyQVE7
	 baWNC2kNqPa3NwQPq/5n0Ht7C4kl8WeuMlzec20FFc7eviXIP5KGmRWueSGuO18gt3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D1T0K+Wc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64DA9606A32D
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 01:09:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64DA9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D1T0K+Wc
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67be4f2f4d4so1671413d50.2
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 17:09:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796432968; cv=none;
        d=google.com; s=arc-20260327;
        b=SlJSAdanTJWzB/6qffuF9MAq4q48NE+8/O19BULs13q/BAYxwQGBt+51GbmqmhGCU4
         Vxl0S53oj0PA56xceX2BhX4r3irJmmGEghiTXuaoemyZJiUBAJjnyoNQ70oHBNjRpKar
         d8igiqj+KbT3UDbF6alC8BeORwOb2n4SUxlSK0slPEOVWif6nMHx2IxIRpyvxeWOslKy
         djF7XC7YkrP5S230QRlMPkEj10nul0jmywXT6Fdu6fUUBc6R0HR7tvBscZXm3FyWJjpF
         8MRd/WrX3g6xGVNlUcYnxxGCaFY1ZBa2XBw2I0G71BfKi1Y3nTG/UAA2s7v64BXeV+tz
         J9SQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=y2+aPRkp9OdEwIxGbQAYsvHOnsFGvigQcc+wzSlBe1Q=;
        fh=Jj0HrYWNRouuoej22x6Di43aeWLLtWQL1m8tJwMGeUk=;
        b=MdpZdCFOvKhLJBrwf/asj//z+RYb8nFQE8XxS/W0Id5xNMqNsHL86DA9Xkam6eiAix
         c84sS9UVzH3IMpSeylg9w1l7heIftxEgzmc0XCDMzE3rdLJSGGltPlWc4yf2+x8KeF/e
         8QNpz/DUypvl+22+Q8wjOZ2UcYlUMyJQ8DrmcfZ/ZSqsbFpFtpf2aMs3iTCsYEm1f6qc
         hLAIqAiI7mu2CKOY8MYk683RDLvr7a91cMPjklOnrm5KYH6Wo9L2QKFUcNqQ9f+MbvlS
         B0SVicF3a4vKmaTRXFzisMxWKtLCZcG/Y2xuhfpauhB+yWOSas+2PGZwht6Qbbq5uVRm
         WZmg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796432968; x=1797037768; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y2+aPRkp9OdEwIxGbQAYsvHOnsFGvigQcc+wzSlBe1Q=;
        b=D1T0K+WcOEcJMhhprHSUFiJFwz3jnpPzLAjujlLz2v7Y3fJBf1eJX3VFL7kCdopvm4
         JbW4tsih8r1SgQ2aXWt0N6o3z3I/Ept6ZLJVsgG/X4Wm5oFrDR1KuaOcXlFKZeIHsZaG
         gCbH2LkYZTT15irnfFEr2Wor6EtP4YIch5L9YHvb1ENx7SPsrUNEho3xlSIYTV7tL7sk
         2o3eq+xu87iMr3LyY7wlE7lfkip0YT7Yx80/filAArMB6azZffWzom8KQXMhS2f8gszL
         soIkwHUIkZec9MlN3JTel3oAMdStqh38o/wcauFNbg1aiu7YgqPax8Q02e2vb9G7ocm/
         kRlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796432968; x=1797037768;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y2+aPRkp9OdEwIxGbQAYsvHOnsFGvigQcc+wzSlBe1Q=;
        b=YY6rWAjUK99icmNWxB2OcBeFSQr6yFQcdTo5Nn/py2fAC9kiZZOnHNpnMSqLVaOJFu
         M+qrWBxXpNStw5aDdnQx4t1sJNRCCK5CytyBLzA4m4nZFc52Vq7/aq1cYNxXejdnSQto
         mHyzG0Tx8q58wf7NFUezNH4iuV/1GCuQufcWdhSP1HnWPxTnhjC3L29yhgeQOIOls2Tp
         fLGD9fyU3kHyWDUmysrdZ8FSrH6BSCKIi3HrfYifUO03dEEghUfplYrD8Z6FLrA27U+q
         kl9Fvt8PfzY7eDiK1FKRF5eGPf9bRoPeEEsz4PhAEKG9+i+LaZ6FtsgLmw0A0rmzMUbl
         kSQA==
X-Forwarded-Encrypted: i=1; AL+hErH3lyssgIPDU6rQSfPHRWcUuM3AGB5NCfePdgTn9P1v91k/D2+kdvuH9u7QFdQsG9WqTqEc0kU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPgH4X3G9zQ64aKcYZqP91BVBxh+0IMDeEn78x1nfeq3ZUHLTR
	vB1/fc+hBBj3pxHYWy/GoGA8qME4gZu/gKXoVRQr3n/W2fMtlI720lLwqkiBINAPWgrmX9PIBNf
	uwFxlZb51oHSzlOde5q9VFxPQ3NKOErs=
X-Gm-Gg: AZFdTZfFt+xvT8ebzUgNkeSAmb+p0bgCiun7gWaA8kP2zjj5dpCMD8NPTkxBeJaZSW0
	oq+nlrlPxl81HXs56gNDaK9Mt5DVJOV3DrNQGHsy8NGBW2+maIyGJxOxy68Wz2VoatmaLtxMJiY
	k94yz3jInT9+t+529Hbo1BfHr8uusKn3+PVOnQVqHo5ZpVPAV/ayHro48gaB369+YK3AUnBkPgY
	pNdM47HscW8BVXNQ4SdeCM5cbdhtD+j58DwnHZRdUOjlfsjqZQP5OvaUuhs6dHs+M52ayE6FHIW
	rtzA6lUhQVcoS3pha4I4xTHzQwS6nypZpjoNmafuCF8lePj1oqwYhOLjObwjGKs6I+v54OihgO0
	JXQtJyI2/MAAkoD4XfkGZcUWeZJ1ybLp1BS1yVg==
X-Received: by 2002:a05:690e:1685:b0:67c:50d:aaad with SMTP id
 956f58d0204a3-67f72427eb5mr1745254d50.65.1796432968507; Fri, 04 Dec 2026
 17:09:28 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201044330.3046262-1-jmaxwell37@gmail.com> <179635955108.3146.8320191705505135864@kernel.org>
In-Reply-To: <179635955108.3146.8320191705505135864@kernel.org>
From: Jonathan Maxwell <jmaxwell37@gmail.com>
Date: Sat, 5 Dec 2026 12:08:52 +1100
X-Gm-Features: Aa3M54oPkaEEL-fBi1CWWq67u5P3Emav8cR7JHWlpiAmuqc2vgCafou7cm6rBgE
Message-ID: <CAGHK07Dfxc01Ck_ZZtTiO-PqyjnVWjbE1hJ4RWv9A23u3_=ykg@mail.gmail.com>
Subject: Re: [PATCH net-next] net: mana: Clamp the recorded RX queue in mana_select_queue()
To: netdev-bot+sashiko@kernel.org
Cc: haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com, 
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	dipayanroy@linux.microsoft.com, ernis@linux.microsoft.com, 
	longli@microsoft.com, gargaditya@linux.microsoft.com, 
	hamzamahfooz@linux.microsoft.com, linux-hyperv@vger.kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

Both issues are valid, I'll respin a v2 patch to address those.
pw-bot: cr

On Fri, Dec 4, 2026 at 3:45=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wrot=
e:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 1
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] The commit message says mana_get_tx_queue() is already bounded
>   because it "returns an indirection table entry, which is always below=
=E2=80=A6
> - [Low] The commit message's explanation of the trigger does not match
>   the current tree.
>
> --
>
> net: mana: Clamp the recorded RX queue in mana_select_queue()
>
> This commit wraps the recorded RX queue returned by mana_select_queue()
> into the range of real_num_tx_queues with a modulo. Forwarded skbs that
> carry a queue index from a device with more queues then no longer trigger
> the netdev_cap_txqueue() warning. It also reads real_num_tx_queues once
> with READ_ONCE().
>
> > This is easy to hit on Azure when container traffic is forwarded out of
> > a MANA VF: veth sizes its queues with num_possible_cpus(), while mana
> > sizes them with num_online_cpus().  On a guest with more possible than
> > online CPUs the veth devices end up with more queues than the VF, and
> > the index chosen on the veth survives into the VF transmit path.
>
> [Severity: Low]
> Does this description of the trigger match the current tree?
>
> In veth_init_queues(), the real TX queue count defaults to 1 unless
> IFLA_NUM_TX_QUEUES is given:
>
> drivers/net/veth.c:veth_init_queues() {
>     ...
>         if (!tb[IFLA_NUM_TX_QUEUES] && dev->num_tx_queues > 1) {
>                 err =3D netif_set_real_num_tx_queues(dev, 1);
>     ...
> }
>
> num_possible_cpus() only sets num_tx_queues, which is the maximum. With
> one real TX queue, queue_mapping stays at 0. veth never calls
> skb_record_rx_queue(), so skb_rx_queue_recorded() is false and
> mana_select_queue() takes the mana_get_tx_queue() path. A default contain=
er
> veth would not seem to hit this.
>
> On the mana side, mana_probe_port() sets:
>
>         apc->num_queues =3D min(gc->max_num_queues_vport, MANA_DEF_NUM_QU=
EUES);
>
> MANA_DEF_NUM_QUEUES is 16, and num_online_cpus() only caps the maximum.
> A port with default settings would not show the quoted "real number of TX
> queues is 32" either.
>
> The real trigger looks wider than described. Any forwarded skb whose
> queue_mapping - 1 is at or above the MANA port's real_num_tx_queues hits
> it, whatever the possible and online CPU counts are. Examples are traffic
> from a multi-queue ingress NIC, or from a veth created with numtxqueues o=
r
> resized with ethtool -L. The code change covers all of these cases.
>
> Could the commit message be updated to describe the actual trigger
> conditions?
>
> > diff --git a/drivers/net/ethernet/microsoft/mana/mana_en.c b/drivers/ne=
t/ethernet/microsoft/mana/mana_en.c
> > index 95bf153c3e1a8..eafba38488e8c 100644
> > --- a/drivers/net/ethernet/microsoft/mana/mana_en.c
> > +++ b/drivers/net/ethernet/microsoft/mana/mana_en.c
> > @@ -684,18 +684,26 @@ static int mana_get_tx_queue(struct net_device *n=
dev, struct sk_buff *skb,
> >  static u16 mana_select_queue(struct net_device *ndev, struct sk_buff *=
skb,
> >                            struct net_device *sb_dev)
> >  {
> > +     int num_txq =3D READ_ONCE(ndev->real_num_tx_queues);
> >       int txq;
>
> [ ... ]
>
> > -     if (txq < 0 || skb->ooo_okay || txq >=3D ndev->real_num_tx_queues=
) {
> > -             if (skb_rx_queue_recorded(skb))
> > +     if (txq < 0 || skb->ooo_okay || txq >=3D num_txq) {
> > +             if (skb_rx_queue_recorded(skb)) {
> > +                     /* The queue was recorded by another device, whic=
h may
> > +                      * have many more queues than this port, so wrap =
it
> > +                      * into range like skb_tx_hash() does.
> > +                      */
> >                       txq =3D skb_get_rx_queue(skb);
> > -             else
> > +                     if (unlikely(txq >=3D num_txq))
> > +                             txq %=3D num_txq;
> > +             } else {
> >                       txq =3D mana_get_tx_queue(ndev, skb, txq);
> > +             }
> >       }
> >
> >       return txq;
>
> [Severity: Medium]
> Can mana_get_tx_queue() return an index at or above num_txq here?
>
> The commit message says:
>
>     mana_get_tx_queue() returns an indirection table entry, which is
>     always below apc->num_queues.
>
> That does not seem to hold while the channel count is shrinking. Take an
> ethtool -L that reduces the queues from 32 to 16:
>
> mana_set_channels()
>   apc->num_queues =3D new_count;
>   mana_attach()
>     mana_alloc_queues()
>       netif_set_real_num_tx_queues(ndev, apc->num_queues);  /* now 16 */
>       ...
>       mana_add_rx_queues() / netif_set_real_num_rx_queues()
>       ...
>       mana_rss_table_init(apc);  /* indir_table rewritten for 16 */
>
> mana_detach() only calls netif_tx_disable() and netif_device_detach(). So
> __dev_queue_xmit()->netdev_core_pick_tx()->mana_select_queue() can still
> run on other CPUs inside this window. Take a skb with no recorded RX queu=
e
> and no usable socket mapping. mana_get_tx_queue() would read the old
> table:
>
>         txq =3D apc->indir_table[hash & (apc->indir_table_sz - 1)];
>
> This can return 16..31, and mana_select_queue() returns it without a chec=
k.
> netdev_cap_txqueue() would then print the same "selects TX queue N, but
> real number of TX queues is M" warning and move the packet to queue 0. Th=
e
> value is also cached with sk_tx_queue_set(). That cache does recover,
> because the txq >=3D num_txq check recomputes it later.
>
> mana_alloc_queues() can also fail between netif_set_real_num_tx_queues()
> and mana_rss_table_init(). In that case real_num_tx_queues is not rolled
> back, but mana_set_channels() restores apc->num_queues:
>
>         apc->num_queues =3D new_count;
>         err =3D mana_attach(ndev);
>         if (err) {
>                 apc->num_queues =3D old_count;
>
> indir_table can then keep entries above real_num_tx_queues until the next
> successful attach.
>
> The patch reads real_num_tx_queues once to cope with concurrent queue
> count changes. Would it make sense to bound the final txq against num_txq
> on every path? Another option is to rewrite indir_table before
> real_num_tx_queues is lowered.
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261201044330.3046262-1-jmaxwell37%40gmail.com
