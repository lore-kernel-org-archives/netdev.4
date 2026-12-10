Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796923312;
	b=FikxOvIE2/a8qKWH+xzY+dYjLJ8tAmIcMPzl8RBz0k/pS0ACyWOoIJXkxiJ0dhUiR/uZ
	 zOxgrCvCve36IkMS6W15uVSBcJAxw4NmWMO/nn1vy2cKKKlCLp3ZujAg6E4AjbAp4YBt2
	 WmxYqdUMvL9Rm+Aj20F9/jxIEUmNCKs9eYbtvsOVtnuk2tPdmFE7nOCTnsB749g3MRF7Y
	 C5vZq84d0BOG3L2NR28uXA/zOEEloI8Elf6LVatYxmRvP6/8A1+UCLBMkcgF2juIP5wdi
	 jLvkNP8Q0h8EUSLtTWmfHiGvzLcDPdi7+lT1E4pMSxslh5Q6C7KQrYHEjLtwa8OJC4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=XJb0OimIVTNUz8WkDm86EmrBVe1MNcchJMQq541KKHI=;
	b=aeFGcbUcdAPjzMr1U03khvCcifvri9C4QMt5FG/m5XiHsFxQV3CHfNGNfb+2A7D45oey
	 2pHQ1bCu35TbIEhT7JxoH5j/oJtavLNy/YF5MmkgXQZfECHVl9z2rPXfNCD6i4+r02qxV
	 UYA1M7LBND90zSqVrJpBrc7zM0RhSAukw9sha+esjOBdLHTQxtWrOPH+MGtAPOlsNXzwi
	 OskkJQ5ZIsdZZvc6D4wTDfWLIrZh8/HJ6zU7r9yGoLrHzLt9FxM7/GHR0JDqnlzuy/urx
	 maJ+XGE8m/LXQEtw3LRwROvaoR3uhHRIVAu+7nLgNCHZFKtWsKe/AYbwXZ0Q3pktkDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pQM1DsTi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17E7C606A31D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 17:21:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17E7C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pQM1DsTi
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-67dae7d3f7dso2518610d50.2
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 09:21:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796923310; cv=none;
        d=google.com; s=arc-20260327;
        b=fbjNz3BrFz64UhBlzs3bx/sFeVPWLyUwGDRALqEZoVkqjXXC8LNFFVGF4ha7x64I91
         B9ioinUffUO1yl7tePx2CWeLZc9HjKI7hV8IZBuOVgmcoQWDEoFsRWwYA8k0joNeNY0u
         6hqtRxdOhuDAwXL82AKS5u3iD+8dtaJkV8ggqwKOkdWLjX1qoX2jjD4NK9c86fJIBvKL
         SFaHNv0xUP8lgSdt0Vgbh4a4yFVltYWkXndw20vsUj3l7Ya6xqj+xyO/o9s0P8ktRDvy
         vNbnx2jSSujvIKt28bQ3V06QwjBUGQqV/jflApqrousi6BRhQARYcduh1FgCNREo1wtl
         Fu0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=XJb0OimIVTNUz8WkDm86EmrBVe1MNcchJMQq541KKHI=;
        fh=nzvLunf1DLS6Pe+6V7pwQ4Mbgb0Zz6WZVH2/anNHgpE=;
        b=atw3lTtN0PANzvihdZ5dfjz7LM2jZgbsvnUL9V38iTIkja0aWD2dIKGabdA9YoQtOW
         K3G6LUNpXEtFGC3iLSEjqbjjFK4sKUKq00K9xeP+l0EfcZksZzAcErnKhv/2kIA8YUYy
         zGLH+rxNVl0vUhnlhEFah90+vTYzAlVqVlgaDv+fpNRgNvMa6EvdEcVZYey0NIGPYd5S
         +qE1lbrmwzqV0hPtfb2qvyU59OmK3FJll2J8rGTLcFL+VzRJ4pTq47irVzOwMPCu+rtJ
         JalbzPP/A2Y6IjUhW8X8CqI7hX2IOhroGZG0utuA0lu/XM7yJm+d9rMpkLO2N3WVIwjz
         z9CQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796923310; x=1797528110; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XJb0OimIVTNUz8WkDm86EmrBVe1MNcchJMQq541KKHI=;
        b=pQM1DsTi83Z04ZsCZD1qh/+N1QxO8d6iQSEne6nZiI3WnWFBzCfR/ucDZCT5TkLCuh
         KJMPngTTh9xtAk1UH3eZCUGS4QAiQICOqyZSxqDJp1OdX3Mxeal7nYjIzeB9Zt1Nfles
         i/l/pMr91aooUFGsT4Y17dsAoSIP96c2495hU1tvfVMcr4w0DsVKaokVe7R0H/ZrLhOO
         7H7Hx+KfBzo7ubNr4OkfwuxQZ3NOEHrXK1AHakLA4yXJInxYGsKM1UW9WA/q2wLboSVK
         +WHkcT2XCZm28ZxtkaD4eQe5TQK7pZL4ZoxzcIUnTMWalg84ngQgsOaAiNnCbSyB8dFg
         rv2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796923310; x=1797528110;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XJb0OimIVTNUz8WkDm86EmrBVe1MNcchJMQq541KKHI=;
        b=U2x11p3pnX929d3TEIqw9j039zqOBx/JkBx+Wg9zLcsS2M2H2vBEzNPFDzMLO/KOt9
         L7IDQyNTrzcr+fE9fYtSRZsuG0mPugB5lRrKEJLgWcR6RfG0eEtwm3xoKecxKc5AD4K/
         bUZttQbht/3kfm977k4sTuPfzY0N+fBadReag+E8k9D7AveZ2eV9nrtp9X4ykLk3ERcv
         F9GKs3qTdPFhyl+5qcd73590EGjPPL/9ehWon5zBtdusBdZN3ucrX+paD4KR7BbHL625
         6H+g7Ckj0jfGz2LIU8c2lyndeIw6RMD+4alPDblr1KBm4ejtkv+nRNjdc66Ht4iARJVF
         SfEA==
X-Forwarded-Encrypted: i=1; AL+hErH2KllLJIsga2DoxPgHh/riWhlFQdic1Ro1Scz+U1iV2YIxB35dusZaChfCkqEVHsUMyqjvokA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8pNvve5thfC9e00l3fQ3edEOErs67ssyRbDmff5kO5jrcI39FY
	yTppZCX6e8tAxBfkQHi0j46JQj74LNj7z0RMjX66iCc+58yu1DuTIFg3FRmMbA0NBzTQmy5fwAo
	xbBBs0qqalSqg+nXI9EzaRNh/SHcSTlU=
X-Gm-Gg: AZFdTZeBweXS5iPBriRguAgnL0QwtcPyvoTF4cnKWakWc7xjWt32Tlb4NJ8qpnduwkJ
	SldHuyo6MHSvAT3pxifo756N8KH2t5WgKuFmB6Moz5bRHqki1u0vM3kmv/j8Vb8lPmb5zVrk60/
	fxtX4vtxfarXs4mJ4Vv+YIBVimXH9URjwaB2l1tbejHEM7LEftAXzEgOOYRNjTyqPwxcVfqYgf5
	f+3l3wj8wcIEUtuGi1HO9HawiCZHXuutImbMH5cJpLAf3d9g2oa3zCAH/OQ48Ji5vLxsWxU/YE0
	cSrZnAjciOFo18odTu+JnMDPcm4LV1BIrDKNxfkxkRMuwY6OYfMQsGU63I5JbcJdtwdabqPv0U7
	TSuSwmmlAzwD8MD3H4tK43CyRbzt8pPMvMmd19L6ENsbm9CKxOAaeFsz5eepVsL5ZsycoOqXRDw
	lKOOKgL2/L6lGYHRa+lcxpgsqQjhWRdP5cRgPx71jbypzQ0bHcGvLhPOz5zp7oNO3CgyE+5/CRA
	iMJrNFzayul4opOvGO1
X-Received: by 2002:a05:690e:408e:b0:67d:f3eb:9e80 with SMTP id
 956f58d0204a3-680500bd5ecmr8544d50.61.1796923309986; Thu, 10 Dec 2026
 09:21:49 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 10 Dec 2026 12:21:49 -0500
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <7f59002383e686509974449e2f64e4f6703d9182.camel@pengutronix.de>
References: <20261210-mt7620-dsa-rfc-draft-20261208-v2-0-18fc0c79bd05@gmail.com>
	 <20261210-mt7620-dsa-rfc-draft-20261208-v2-8-18fc0c79bd05@gmail.com> <7f59002383e686509974449e2f64e4f6703d9182.camel@pengutronix.de>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Thu, 10 Dec 2026 12:21:49 -0500
X-Gm-Features: Aa3M54p564DCKLrZH_Eo_63lA_-r97BToYsATmpvup8hYW_U9kOWqzDFL75CAm8
Message-ID: <CAKb52URkmeAMx8+rxR8xoN+EM08Y53ZKAhoN_8p4hPDKQqJPXw@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v2 8/8] net: dsa: mt7530: add the MT7620
 integrated switch
To: Philipp Zabel <p.zabel@pengutronix.de>
Cc: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
	Russell King <linux@armlinux.org.uk>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Daniel Golle <daniel@makrotopia.org>, Qingfang Deng <dqfext@gmail.com>, 
	SkyLake Huang <SkyLake.Huang@mediatek.com>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Vladimir Oltean <olteanv@gmail.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	"Chester A. Unal" <chester.a.unal@arinc9.com>, Felix Fietkau <nbd@nbd.name>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	=?UTF-8?B?QXLEsW7DpyDDnE5BTA==?= <arinc.unal@arinc9.com>, 
	Landen Chao <Landen.Chao@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Philipp,

> Is this a self-clearing reset? If not, calling assert + deassert would
> be more appropriate.

I checked EPHY_RST on a ZBT WE826-T2 (MT7620A rev 2 ECO 6) using
uncached reads of SYSC RSTCTRL (offset 0x34, bit 24). It read 0 before
assertion, 1 immediately afterwards and still 1 after 11.019 ms. It read
0 after reset_control_deassert(). The delay was for the measurement
only. The mtmips reset callback also clears the bit in software.

I've switched mt7620_setup() to reset_control_assert() followed by
reset_control_deassert(), checking both return values. The EPHY reset
handle is now local to mt7620_setup(), and the MMIO probe uses
devm_reset_control_get_exclusive().

With those changes and no added delay, all five PHYs bound. WAN and
LAN1 negotiated 100 Mb/s full duplex and passed traffic both ways.

Thanks,
Gleb

On Thu, 10 Dec 2026 17:53:07 +0100, Philipp Zabel
<p.zabel@pengutronix.de> wrote:
> On Do, 2026-12-10 at 16:27 +0000, Gleb Pesin via B4 Relay wrote:
> > From: Gleb Pesin <dormancygrace@gmail.com>
> >
> > MT7620 contains a memory mapped member of the MT7530 family with five
> > 10/100 PHYs. It reuses the existing bridge, FDB, STP, flooding and
> > mirroring operations and differs in the following points:
> >
> > - indirect PHY access and receive length registers at other offsets,
> > - no in-band CPU tag: the mtk-oob tag protocol is used and the CPU
> >   port carries plain 802.1Q tags,
> > - a 16-entry VLAN table addressed through a VID mapping, with entry
> >   zero reserved for VLAN-unaware bridging,
> > - packed 16/32-bit MIB counters that are extended in software; the
> >   gigabit CPU port is sampled every 20 ms and the user ports every
> >   tenth tick,
> > - a link interrupt handled by the switch and delivered to the PHYs as
> >   a MAC interrupt; it is requested after the MDIO bus is registered
> >   and masked before unwinding,
> > - a shortest receive length mode of 1518 bytes whose VLAN allowance
> >   does not cover S-tags, so room for two VLAN headers is reserved when
> >   the mode is selected, without going beyond the 2 KB frame limit,
> > - fixed MAC configuration that follows the embedded PHY status,
> > - no EEE, no traffic control offload, no external port 5.
> >
> > The hooks that only MT7620 needs are added here: VID mapping, per-port
> > link interrupt control, interrupt teardown, software counter storage,
> > the VLAN receive allowance and a named reset. Errors from VLAN table
> > commands are reported for tables with a VID mapping only; the existing
> > switches behave as before.
> >
> > The register differences were checked against the MT7620 Programming
> > Guide, section 2.20.
> >
> > Link: https://github.com/openwrt/openwrt/pull/24493
> > Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
> > ---
> >  drivers/net/dsa/Kconfig       |   3 +-
> >  drivers/net/dsa/mt7530-mmio.c |   5 +-
> >  drivers/net/dsa/mt7530.c      | 557 ++++++++++++++++++++++++++++++++++++++++--
> >  drivers/net/dsa/mt7530.h      |  41 ++++
> >  4 files changed, 590 insertions(+), 16 deletions(-)
> >
> [...]
> > diff --git a/drivers/net/dsa/mt7530-mmio.c b/drivers/net/dsa/mt7530-mmio.c
> > index 5d467be2a32c..773867448dc1 100644
> > --- a/drivers/net/dsa/mt7530-mmio.c
> > +++ b/drivers/net/dsa/mt7530-mmio.c
> > @@ -13,6 +13,8 @@ static const struct of_device_id mt7988_of_match[] = {
> >  	{ .compatible = "airoha,an7583-switch", .data = &mt753x_table[ID_AN7583], },
> >  	{ .compatible = "airoha,en7581-switch", .data = &mt753x_table[ID_EN7581], },
> >  	{ .compatible = "econet,en7528-switch", .data = &mt753x_table[ID_EN7528], },
> > +	{ .compatible = "mediatek,mt7620-switch",
> > +	  .data = &mt753x_table[ID_MT7620] },
> >  	{ .compatible = "mediatek,mt7988-switch", .data = &mt753x_table[ID_MT7988], },
> >  	{ /* sentinel */ }
> >  };
> > @@ -44,7 +46,8 @@ mt7988_probe(struct platform_device *pdev)
> >  	if (ret)
> >  		return ret;
> >
> > -	priv->rstc = devm_reset_control_get(&pdev->dev, NULL);
> > +	priv->rstc = devm_reset_control_get(&pdev->dev,
> > +					    priv->info->reset_name);
>
> Please switch to devm_reset_control_get_exclusive() while you're at it.
>
> >  	if (IS_ERR(priv->rstc)) {
> >  		dev_err(&pdev->dev, "Couldn't get our reset line\n");
> >  		return PTR_ERR(priv->rstc);
> > diff --git a/drivers/net/dsa/mt7530.c b/drivers/net/dsa/mt7530.c
> > index 4fab10e89f0f..39830a9e0a47 100644
> > --- a/drivers/net/dsa/mt7530.c
> > +++ b/drivers/net/dsa/mt7530.c
> [...]
> > @@ -3296,6 +3652,118 @@ static const struct phylink_pcs_ops mt7530_pcs_ops = {
> >  	.pcs_an_restart = mt7530_pcs_an_restart,
> >  };
> >
> > +static int mt7620_setup(struct dsa_switch *ds)
> > +{
> > +	struct mt7530_priv *priv = ds->priv;
> > +	int ret, port;
> > +
> > +	if (!dsa_is_cpu_port(ds, 6) || dsa_is_user_port(ds, 5))
> > +		return -EINVAL;
> > +
> > +	priv->sysc = syscon_regmap_lookup_by_phandle(priv->dev->of_node,
> > +						     "mediatek,sysc");
> > +	if (IS_ERR(priv->sysc))
> > +		return PTR_ERR(priv->sysc);
> > +	priv->rst_ephy = devm_reset_control_get_exclusive(priv->dev, "ephy");
>
> It looks like rst_ephy is not used anywhere outside mt7620_setup(), so
> this could be a local variable.
>
> > +	if (IS_ERR(priv->rst_ephy))
> > +		return PTR_ERR(priv->rst_ephy);
> > +	priv->irq = of_irq_get(priv->dev->of_node, 0);
> > +	if (priv->irq <= 0)
> > +		return priv->irq ?: -EINVAL;
> > +
> [...]
> > +
> > +	ret = reset_control_reset(priv->rst_ephy);
> > +	if (ret)
> > +		return ret;
>
> Is this a self-clearing reset? If not, calling assert + deassert would
> be more appropriate.
>
> regards
> Philipp
