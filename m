Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797899927;
	b=pbrGkq4f9tW9bKTzi4Es/mjDm8MwGFydtUmY+iWVdyHQtn7uV01+sCZJnAY+Sw1V0uUV
	 xfwiJsQqGf1pxUZiQ2NPza3G4Q5qRhD1ON8StteSfOdHi3N5SmIXjhuAnUwi784PBWyE0
	 UNjSXS27hH/IYxNUzXw8uI886wGtUqb+igj+5dgbV711+BMABzzMGikq36VF7zMuLDBcB
	 cd3aK7Y0q+HVyPjuRO9PO1RIHONWyoNyAuZ0cyIlprammhLcHhxANliSqgYAwwQL7teoJ
	 Hc1f9VOvgJOM07PchihzUsmUjIqeDeUJBEiuKFbdQlYN7zgAdxgdvln7jIuqEakGThQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797899927;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=IcSvWt82xzjYbM9FWFWaXWeeo4gwDevh6qQdajOEQG0=;
	b=IP3fiQMa3STx0LzKxsWOMu7GyPffjqDKIuiWnoGnwoNPp4FHVqTLzeaVU+UQyLdNhgWT
	 9YgYIktaoEYH5lpLTICeu+PqYzJIgV0FodqMxwpmInQ2lSuFJlARUFgbg9ukKv78smPn7
	 AdFgC+fpcoBpZJonlPb2sOw8S+mYVV8iJk8mpapuH5HKr8AOFwUOhbk1Bw6hZ9FtPDFH2
	 Buj/zvbj/k7C6kpQyeZ2OIIHO1+hoivmIdmtGrJww2QWKA1230sf75xNfB6o7g2O6m1yN
	 WoNNl/YpVB9Ylt9rpTDddhnnp7UKQJoJMwFh987r1/2313trNi1hlvtWylZ0vzcCKNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b="DBm/cl+z";
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A7A0606A333
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 00:38:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A7A0606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=DBm/cl+z
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso230199a12.1
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 16:38:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797899920; x=1798504720; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IcSvWt82xzjYbM9FWFWaXWeeo4gwDevh6qQdajOEQG0=;
        b=DBm/cl+zC2epO2Mh0tfafc92pckCvUOux1pMh/DHn1ksy8pJa65uDjilTmHKZzoXfC
         VrokC0F2gnxri0wPo4V+UR9heu/DimYXGEf7aDmeGgYVDtNO+fWHE1y7U4whHTASITQ2
         Ds/SAuVkBXwKmgxAXMPo2HsyUhDPkcYuniWw4zydkdc85DRnQzZL7BlztsBWw+k+ztJb
         W1TZK/i44HZjIEvy8cufg+/DAEy+YNwjvmZ7OIWkT8GgZHaQ19LDWqN5tpyocIv/XrOt
         fz3eZSYQGHPY9WCE9UUxKZYkGBoBchSlOr7d24ubQoj2bKE5ywxzrPl6Q0c96btcgFVd
         GCdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797899920; x=1798504720;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IcSvWt82xzjYbM9FWFWaXWeeo4gwDevh6qQdajOEQG0=;
        b=g15RJk8HfaHhE1aYB3XggnbQ1jkQz3iRKiG06WZIOHTnlvxmLEyoDAPgEr50fNHLGY
         QUYCiPTgsGH3s2ixziTsM3J2FIlDeWnNCd1DGpzI5LleiiaxkCRo2VLqq+33WckcKvyl
         Y/hsRtlKuT8B78tp4+cH+hzRmpIuUR2bp2WpHLYDTJX5VU4UPlSdfYi2SHR5DE2HjR4N
         y81YW9Xx3fECkYe8lT2soQyDAZqskct2Iy9ooscc93BUwLE91aEl7X7CGSYEVYQNwnXT
         ljxJyoGJpo1yW2VonwjXP5dqtEpNuQUnFbrVEy0hH4mKKF974BOTuM1pXg6ampVEioQ3
         1h5g==
X-Forwarded-Encrypted: i=1; AL+hErEqco+1WmWa7UeG4EEmHa1BdMf9St9OnGBcOXxDIqhUmxVXuoSxZhW9vO5TlGEAdIopVkjL0tI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHh7v3P4hKgU8tRu2inys91Bo56U4Sz1GXNsVbpDBkyiWmCPDGG
	Gd2tTv2jQEz3lcKdMjOqF0SRMvFteI8aSAFjrO0xGU2QkfYt6B88MP2aqxc3xzsm6g==
X-Gm-Gg: AZFdTZfYnyebrU14MuX7UvF8etnHl5glQtF7V8P5IX2f/hZvTaYCuHFcP0bI8HxB/F5
	wjw6/E56+aFqhigpBcVhvT0nBnWrVaquBND+Vk240f0AVxBh183xvMBG3OFgp5GX8B8eR0k1+l4
	xVlYw7BW+K4mz7aELRkBM/zDcEI7VSL2mam7Vd0WuFUcToOTaVTh1oCIBspAy/svnnWApdlBfoA
	MxcSW+Ke3Rj5yGFVqyLRdqgDVIOisSsVAW+nappMZoVsRFX6cO0RL++UXjdstp9Zq1zAvd8C4vL
	RcZfg9VUTGF0LVhwvB257g34Rb2DENBq5RFYJvsv99UTka0+3U/HxOmmCeyfT7zIOCV05K9cMFm
	pWEGOWLx182mATip+/qj5JI6pTxlS9oqDIXfaM32RqAkmrS3b1KwcPborv3IjSGQs/d1d2HSONy
	ZlN3OhIk2/4C85UBOvPIo3+Y13XPLTxmSFfftTrY0xPws4L7fEvcwNWPb8ZDHx05FK/bJkRCXep
	MSx+Dy0BojYKXUIoifYiLwoajivfHqomQ+Z2l2VEWcJ0W3Ft4H1D/4SqST6ZPf4tjN4r0G816QY
	NVC7kp/w8SQrocGuR1Z3MLpbg44xFPc4TYpR7nrySH9c+fe4fxCa5aUL2YN7aFQB5BHNpg==
X-Received: by 2002:a05:6402:13d5:b0:6b7:1d67:eeec with SMTP id 4fb4d7f45d1cf-6d2ff5e4c19mr167058a12.14.1797899920306;
        Mon, 21 Dec 2026 16:38:40 -0800 (PST)
Received: from localhost (c131-94.icpnet.pl. [85.221.131.94])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce43f60cd2sm2117899a12.11.2026.12.21.16.38.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 16:38:39 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 01:38:38 +0100
Message-Id: <DNQUBW9A0PT3.1JZ9BFTDCSHUJ@9elements.com>
Cc: <verdun@hpe.com>, <nick.hawkins@hpe.com>, <p.zabel@pengutronix.de>,
 <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
 <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
 <kuba@kernel.org>, <pabeni@redhat.com>, <hkallweit1@gmail.com>,
 <ratbert@faraday-tech.com>, <marcello.bauer@9elements.com>,
 <linux@armlinux.org.uk>, <tan.siewert@9elements.com>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <netdev@vger.kernel.org>, <georg.hackel@9elements.com>
Subject: Re: [PATCH net-next v4 5/6] net: ethernet: add HPE GXP UMAC driver
From: "Michal Gorlas" <michal.gorlas@9elements.com>
To: <netdev-bot+sashiko@kernel.org>
X-Mailer: aerc 0.22.1
References: <20261217-umac-v4-5-5b09ed224277@9elements.com>
 <179787964766.3147.16663954144813611385@kernel.org>
In-Reply-To: <179787964766.3147.16663954144813611385@kernel.org>

On Mon Dec 21, 2026 at 8:00 PM CET, netdev-bot+sashiko wrote:
...
>> +static int umac_drop_tx(struct umac_priv *umac)
>> +{
>> +	int ret;
>> +
>> +	umac_wait_idle(umac, UMAC_STS2_IDLE_MASK);
>> +
>> +	/*
>> +	 * With MAC stopped under load, and rings are re-initialised
>> +	 * afterwards, the first frame after re-enabling may be lost.
>> +	 * Thus reset on every path that drops the rings.
>> +	 */
>> +	mutex_lock(&umac->reset_lock);
>> +	ret =3D reset_control_assert(umac->rst);
>> +	if (!ret) {
>> +		usleep_range(10000, 20000);
>> +		ret =3D reset_control_deassert(umac->rst);
>> +	}
>> +	mutex_unlock(&umac->reset_lock);
>
> [Severity: Medium]
> Can this reset break the SGMII PCS that the other UMAC instance uses?
>
> The hpe,gxp-umac binding says the reset line "also includes UMAC's MDIO
> controller". It also says "The internal SGMII PCS used by the
> PHY-connected UMAC sits on the NC-SI UMAC's MDIO bus, which shares that
> UMAC's reset."
>
> umac_drop_tx() runs from umac_stop(), from the umac_open() error paths
> and from umac_tx_timeout_task(). So a normal "ip link set <ncsi-if>
> down", or a TX timeout on the NC-SI interface, pulses the reset that
> covers the bus hosting the peer's PCS.
>
> Nothing tells the PHY-connected instance that the reset happened. That
> instance writes its PCS (BMCR, advertisement, forced speed/duplex) only
> from umac_pcs_enable(), umac_pcs_config() and umac_pcs_link_up().
> umac_pcs_inband_caps() returns LINK_INBAND_DISABLE and pcs.poll isn't
> set, so phylink runs those again only when the external PHY link changes.
>
> umac_setup_phy() adds a device link, but it only covers bind/unbind
> ordering:
>
> 	if (umac->pcs_phy->bus !=3D umac->mii_bus &&
> 	    !device_link_add(&umac->pdev->dev,
> 			     umac->pcs_phy->bus->parent,
> 			     DL_FLAG_AUTOREMOVE_CONSUMER)) {
>
> If the reset also clears the PCS registers, would the management port
> keep reporting carrier at the old speed? Its PCS would stay at reset
> defaults until the external PHY link flaps.

It does not clear PCS regs. In the previous revision there was the same rem=
ark,
and I have checked that case on the board.

>
> reset_lock does serialize MDIO cycles against the reset, so MDIO access
> itself looks safe. The question is only about the PCS register state,
> and I couldn't confirm that from the binding or the code.
>
> The commit message describes the two instances as independent and
> doesn't mention this coupling. Only the binding patch mentions the
> shared reset.

It is documented in the commit msg for the bindings, and in the bindings
description. I think it is fairly enough.

>
> The GXP_UMAC Kconfig help also doesn't say that the PHY-connected port
> needs the NC-SI instance to probe first. Without it, umac_setup_phy()
> keeps returning -EPROBE_DEFER when of_mdio_find_device() fails. Should
> both of these be documented?

Again, all boards "in the wild" are having two UMAC's (phy and ncsi).

>
> [ ... ]
>
>> +	skb_tx_timestamp(skb);
>> +	netdev_tx_sent_queue(txq, skb->len);
>> +
>> +	dma_wmb();
>> +	WRITE_ONCE(ptxdesc->status, cpu_to_le16(UMAC_RING_ENTRY_HW_OWN));
>> +
>> +	WRITE_ONCE(umac->tx_cur, cur + 1);
>
> [ ... ]
>
>> +static void umac_tx_done(struct net_device *ndev, int budget)
>> +{
>> +	struct netdev_queue *txq =3D netdev_get_tx_queue(ndev, 0);
>> +	struct umac_priv *umac =3D netdev_priv(ndev);
>> +	unsigned int cur =3D READ_ONCE(umac->tx_cur);
>> +	struct umac_tx_desc_entry *ptxdesc;
>> +	unsigned int done =3D umac->tx_done;
>> +	unsigned int pkts =3D 0, bytes =3D 0;
>> +	struct sk_buff *skb;
>> +	unsigned int idx;
>> +
>> +	while (done !=3D cur) {
>> +		idx =3D done % UMAC_MAX_TX_DESC_ENTRIES;
>> +		ptxdesc =3D &umac->tx_descs->entrylist[idx];
>> +
>> +		if (le16_to_cpu(READ_ONCE(ptxdesc->status)) &
>> +		    UMAC_RING_ENTRY_HW_OWN)
>> +			break;
>> +
>> +		dma_rmb();
>> +		skb =3D umac->tx_skb[idx];
>> +		dma_unmap_single(&umac->pdev->dev, umac->tx_dma[idx], skb->len,
>> +				 DMA_TO_DEVICE);
>> +		pkts++;
>> +		bytes +=3D skb->len;
>> +		napi_consume_skb(skb, budget);
>
> [Severity: Medium]
> Does anything order the tx_cur load against the descriptor status load?
>
> In umac_start_xmit(), the dma_wmb() comes before both the HW_OWN status
> store and the tx_cur store, so nothing orders those two stores against
> each other.
>
> Here, the READ_ONCE() of tx_cur and the READ_ONCE() of ptxdesc->status
> are separated only by the loop condition. That is a control dependency,
> and it doesn't order a later load.
>
> On a weakly ordered SMP system, umac_tx_done() could run in NAPI on
> another CPU, see the new tx_cur, and still read the old status of that
> slot. HW_OWN would be clear from the previous lap or from the memset in
> umac_init_ring_descriptors().
>
> Would it then unmap and free the skb that was just queued, while the MAC
> is about to DMA from it?
>
> Would smp_store_release() in umac_start_xmit() paired with
> smp_load_acquire() here, or smp_wmb()/smp_rmb(), close this?
>
> The in-tree hpe-gxp.dtsi describes a single Cortex-A9, so this can only
> happen on an SMP configuration of this IP.

SMP related, also already answered.
