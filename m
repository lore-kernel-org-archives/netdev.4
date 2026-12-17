Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797545448;
	b=YPrm9SDtsgUjnlUP09cG/0OioZGcYbQcxk2HmexCaRmg+XhoFUlqkDp/bHCSdWxTA3GB
	 lmdmIGvAuOKQyfMDEYe2g/xHDKlrgi0P9e0U6y7/ZzpFo3cDEarObTqFooEp21ffKUC7l
	 wp+88A/6iK+CHyaTu4uqqOLPyAjJ1b+mPLrFLkpl9Pccdci1zmdUG7ax1OmriTnfSBaxS
	 hhzXpjN7S/vSIIpREiG5WYyMGFza+hSvvM0YyzNBALRImeg5w0QWG0G+SY38qccB53IJk
	 1NceA5Wx6QSv00niB8i2OUL1L6S0zTx+yh1z1QG9TXTeTzZ9Xe/IvZVf7EOMCaxHcXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797545448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4lGULea1zb0L0XUj//nymm6/WQI7biphV5x9ahDsINU=;
	b=PViRFaqlIjePlwYyP1EPIu4+vRJ5w8mAGaQolK3lsL2aQwgva2z5QHMCMGqXtJLXJB+b
	 tX0zhf+ZNnIqqRGvlpkt5K4gYRQCgKLIrGj7emBX+IHCCkhMNJeye3tIuWLM10GQIMnsJ
	 cdwOie1zCjoDMCd6pf9W1xl5Jlxt7N+3xrIWIrCmg/Fx/D9Q+KR0/s+KbVSTB/M8MUUEb
	 7OUR1O+ZOzyRQcbawDEIl7IcoWlkpFxz1+qIi9BWCJZoEvnJw01+XyEmosBeLt7784UYR
	 z3htW6K+wDbgINLrM1gEGwNXED0JRZZmTzZGGMLGrtHGqwuTqutrKeCGhGeq3DO3NwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=Yp2G80mo;
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A47E6606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 22:10:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A47E6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=Yp2G80mo
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-717080a2d50so1302813eaf.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 14:10:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797545446; x=1798150246; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4lGULea1zb0L0XUj//nymm6/WQI7biphV5x9ahDsINU=;
        b=Yp2G80mo0BqB/SECtN44fz5qntciKk4ZF+Av6TlSBi2TdOz46MFEedkcpvWon5o8tc
         nlFYK6UZNsVMUER1FwUnrWn7pmggICpZC1qW6SSEt4ha5QwFDjI1R+3T79SfVTXBtd3z
         rPYPox2HRFtIz5BCC0syx6xswQ2dPg75YlET6aD314wgvt5L6hXAgp52Wh2hzJNZTffS
         l1Gkzy1DzZJNkapmvs66B7MbbUn0iPqNocxr+QyQzLLme0sAThdB55nqKDPgo+rOux/9
         1EjdPwvOBMYfd9l+pE1XrCqWLbKx9V37fOMXXOA404RJEHShJ4xrO085DHIOWhOOisJl
         jldw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797545446; x=1798150246;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4lGULea1zb0L0XUj//nymm6/WQI7biphV5x9ahDsINU=;
        b=1Cs0q4MhGs4fwxUwgwsUo/jkFZBy1LGik2BScC2dux1GbTjbJp7uEVqD4Camh5rBHi
         z8ws5SqLFLUkhC5StKhrUbNV5VN+4TXUKZmWZpcAs9BkOSYGdfwqJSTzF20kklsmIwp4
         A4PAfnSnUdAaqRn3UjBo9tx3SbgYpkpO/tmkx6Hn2SxfIJwOaknLCgUZMY2OkvwmXDDu
         ReEvf8RpVaARxBRgvk+v73wcmkIdc1f96JtszQBLu4PsjjkEPGVxBUA3c6aPo/MRUqgb
         XkrVXpXozad3R/0FKgfV/lkL9bkCiV1OWrwPXMBn4Dj7PDVBc58YV176VdCK+tdI5ht7
         dVGw==
X-Forwarded-Encrypted: i=1; AL+hErHVPaS07rPyqnFW60RqGKFGVtPYmKJ4iSSvQxDOi8yTsvb1icYC6/j/MYYK87B04KqobU3Z5yc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBFpe+LXP7jnOiY+yLbki0ql1BR3RD9cOgb+oR8tkInZNXcsCg
	ELsh1D36PZoTLTPUtDg6sBzGBFRtpFlo4ziFlOZDD4CWP3qnGdVrSdcRAznN8Rox84w=
X-Gm-Gg: AZFdTZfqb02rESUhO78y2RAkupI84gW/9bRlKuA7yMyM4vLPJYOG6TJTVDOCOe7HR9T
	qD1/wph+cMhfg0UObpA5J1APHhtzUHiVxO7JaZfvAqF6fG47Ji3+lah0Rfo1/sQwSMWpXtmGLgd
	8AyfS2515Xv4j8I51cavRASjfsP/IB7rxT7OEZEToIKDDKhBZbpYT4soNOfPfBC2f19K+BcGtEG
	yo8WASf7cXkFyaLkApmqDzN3gHuHrJMJ17+usmFW95xW3CTnc5TM3iTWCKOZPtZ4Np5lSWgs30p
	SznkSwH4LkdOPtckqKmjU3AoHAyRJPam52e6vQ6J9wydEfiW3u6BoQLwWcb98poqsOu14RSdFCc
	16mzthrDaUwUPkBGwW9vQLNyE86LEcfZsyRK7JEjwk3COvPXingskr5ohOD/cUFxnkA0JOl2Osb
	lZNX0wDrk1JROT057iDD4jSnH9t4kn/SwzPejesyc/RA/h2w2pO1iZukJxe/6EX1Rgzs7lGdUj3
	IW1yrFZw1CE0DHGCI73tlGC+liI/hTzf0AO18+53o8Pmou8HHqKRpQlKFPFw7WkXbBCvTc2aE+k
	vF2CCQpLv9qBNLlCbP3mC4ZoTT5NZR26qvMuGNtK1OM67oCAdMIYcA==
X-Received: by 2002:a05:6820:1353:b0:71c:68a7:a440 with SMTP id 006d021491bc7-725cc89276amr2458534eaf.13.1797545446543;
        Thu, 17 Dec 2026 14:10:46 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659614672dsm9468947a34.4.2026.12.17.14.10.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 14:10:46 -0800 (PST)
Message-ID: <184c2ee4-cc39-4584-8c75-9e7688629a54@riscstar.com>
Date: Thu, 17 Dec 2026 16:10:44 -0600
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next 5/5] net: stmmac: support the TC9564 SoC
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 Daniel Thompson <daniel@riscstar.com>, mcoquelin.stm32@gmail.com,
 alexandre.torgue@foss.st.com, hkallweit1@gmail.com, linux@armlinux.org.uk,
 richardcochran@gmail.com, p.zabel@pengutronix.de, peppe.cavallaro@st.com,
 joabreu@synopsys.com, lorenzo.bianconi@oss.qualcomm.com,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261019030129.1470307-1-elder@riscstar.com>
 <20261019030129.1470307-6-elder@riscstar.com>
 <atXfbcsXo0d2Z7yc@oss.qualcomm.com>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <atXfbcsXo0d2Z7yc@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 10/19/26 4:14 AM, Mohd Ayaan Anwar wrote:
> Hi Alex,
> 
> On Sun, Oct 18, 2026 at 10:01:28PM -0500, Alex Elder wrote:
>> From: Daniel Thompson <daniel@riscstar.com>
>>
>> Add support for the Ethernet XGMAC functionality present in the
>> Toshiba TC9564 SoC.
>>
>> The TC9564 is a fairly complex chip that attaches to a host via
>> the upstream port of a PCIe switch it implements.  That switch
>> has three downstream ports, and one of those has an embedded PCI
>> endpoint.  The PCI endpoint implements two PCI functions, and a
>> 10 Gbps-capable XGMAC interface is attached to each.
>>
>> The TC9564 implements additional peripherals, and access to them
>> is provided by a PCI endpoint bus associated with BAR 4 of the
>> first PCI function.  A PCI driver sets up the PCI function for
>> use, and peripherals using the bus use platform drivers, matched
>> by compatible string.
>>
>> We use the pci-ep-bus approach for the stmmac driver as well, with
>> each PCI function exposing access to its BAR 4 via an endpoint bus.
>> The XGMAC device is defined within a pci-ep-bus node, and is bound
>> to the platform driver based on its compatible string.
>>
>> Signed-off-by: Daniel Thompson <daniel@riscstar.com>
>> Co-developed-by: Alex Elder <elder@riscstar.com>
>> Signed-off-by: Alex Elder <elder@riscstar.com>
>> ---
>> ...
>> +/* Fields and values for the EMACTL registers */
>> +#define EMAC_SP_SEL_MASK		GENMASK(3, 0)
>> +#define SP_SEL_2500BASEX		4
>> +#define SP_SEL_SGMII_1000M		5
>> +#define SP_SEL_SGMII_100M		6
>> +#define SP_SEL_SGMII_10M		7
>> +#define EMAC_PHY_INF_SEL_MASK		GENMASK(5, 4)
>> +#define PCS_CLK_PHY			1	/* Clock from PHY */
>> +#define EMAC_INV_SGM_SIG_DET		BIT(6)	/* 1 = polarity inverted */
>> +#define EMAC_LPIHWCLKEN			BIT(8)	/* 1 = low power mode */
>> +#define EMAC_INIT_DONE			BIT(21)
>> +
> 
> Nit: extra tab before BIT(8) and BIT(21).

This only shows up because the patch indents each line by
one or more columns, which affects where the tab character
aligns to.

> 
>> +
>> +#define PMA_HWT_REFCK_R_EN			0x1080
>> +#define PMA_HWT_REFCK_TERM_EN			0x1090
>> +#define PMA_HWT_REFCK_STRIDE			0x0014
>> +
>> +#define PMA_COMM_CFG_0_1			0x1888
>> +#define PMA_COMM_CFG_0_1_STRIDE			0x0008
> 
> Nit: extra tab before 0x1090 and 0x0008.

Same thing here.

> 
>> +
>> +static int tc9564_probe_config_dt(struct tc9564_data *td)
>> +{
>> +	struct platform_device *pdev = to_platform_device(td->dev);
>> +	struct device_node *np = td->dev->of_node;
>> +	struct plat_stmmacenet_data *plat;
>> +	phy_interface_t phy_interface;
>> +	struct device *dev = td->dev;
>> +	int ret;
>> +
>> +	ret = device_get_phy_mode(dev);
>> +	if (ret < 0)
>> +		return -ENODEV;
>> +	phy_interface = ret;
>> +
> 
> Nit: I think the call to devm_stmmac_probe_config_dt() will get the PHY
> mode from firmware and store it in plat_dat->phy_interface so this is
> probably redundant.

Yes, I checked that and it looks like you are correct.  After
looking up plat (in the next line), I find its phy_interface
value matches the value returned by device_get_phy_mode().

Yes, as you say, stmmac_probe_config_dt() will have looked
up the phy_mode exactly the same way, and will have assigned
the result to plat->phy_interface.  So the above lookup is
unnecessary, and the assignment that occurs later is as well.

I'll delete this code in v2.


> 
>> +	/* The platform structure is allocated with devm_kzalloc() */
>> +	plat = devm_stmmac_probe_config_dt(pdev, td->res.mac);
>> +	if (IS_ERR(plat))
>> +		return PTR_ERR(plat);
>> +
> 
> 
>> +static int tc9564_dwmac_probe(struct platform_device *pdev)
>> +{
>> +	struct device *dev = &pdev->dev;
>> +	struct tc9564_data *td;
>> +	struct device_node *np;
>> +	struct regmap *regmap;
>> +	int ret;
>> +
>> +	td = devm_kzalloc(dev, sizeof(*td), GFP_KERNEL);
>> +	if (!td)
>> +		return -ENOMEM;
>> +
>> +	td->dev = dev;
>> +
>> +	np = dev_of_node(dev);
>> +	regmap = syscon_regmap_lookup_by_phandle_args(np,
>> +						      "toshiba,config-syscon",
>> +						      1, &td->emac_ctl_offset);
>> +	if (IS_ERR(regmap))
>> +		return dev_err_probe(dev, PTR_ERR(regmap),
>> +				     "failed to get config regmap\n");
>> +	td->config_regmap = regmap;
>> +
>> +	ret = tc9564_reset_init(td);
>> +	if (ret)
>> +		return dev_err_probe(dev, ret, "failed to initialize resets\n");
>> +
>> +	ret = tc9564_clock_init(td);
>> +	if (ret)
>> +		return dev_err_probe(dev, ret, "failed to initialize clocks\n");
>> +
>> +	ret = tc9564_probe_config_dt(td);
>> +	if (ret)
>> +		return ret;
>> +
>> +	ret = stmmac_get_platform_resources(pdev, &td->res);
>> +	if (ret)
>> +		return dev_err_probe(dev, ret,
>> +				     "failed to initialize stmmac resources\n");
>> +
>> +	tc9564_mac_enable(td);
>> +
>> +	ret = stmmac_dvr_probe(dev, td->plat, &td->res);
>> +	if (ret) {
>> +		ret = dev_err_probe(dev, ret, "failed stmmac probe\n");
>> +		goto err_disable_mac;
>> +	}
> 
> Nit: Could this use devm_stmmac_pltfr_probe() and drop
> tc9564_dwmac_remove()?
> tc9564_mac_disable() could be registered as the priv->plat->exit
> callback.

I see stmmac_pltfr_remove() simply calls stmmac_dvr_remove().
And devm_stmmac_pltfr_remove(), which is set up to be called on
cleanup by devm_stmmac_pltfr_probe, just calls stmmac_pltfr_remove().
So (other than the tc9564_mac_disable() call which bulk-disables
the MAC clocks) that's the same as tc9564_dwmac_remove().

Also, stmmac_pltfr_probe() has a few checks on fields in the
plat_stmmacenet_data structure before calling stmmac_dvr_probe().
None of those checks "pass", so a call to stmmac_pltfr_probe()
is equivalent to a call to stmmac_dvr_probe().

So I would say "yes" I agree that your suggestion would work,
and the only difference is that the clocks don't get disabled.

To address that, we can change the call in tc9564_clock_init()
to devm_clk_bulk_get_all() to be devm_clk_bulk_get_all_enabled(),
and that would arrange for the clocks to all get disabled and
their reference dropped on device remove.

I like your suggestion, and I'll implement in v2 of the series.

Thanks for the review.

					-Alex

> 
>> +
>> +	return 0;
>> +
>> +err_disable_mac:
>> +	tc9564_mac_disable(td);
>> +
>> +	return ret;
>> +}
>> +
> 
> 	Ayaan

