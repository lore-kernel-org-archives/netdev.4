Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797562435;
	b=ShaQ1vwKh9lpYMagRlfm8XS+iuQnh+rzNT6gzjNhAkPvJs4nxDu6GqrxmCKz94HUZMlG
	 Bf5yzl0EMuOIaaMpO/CNVhblSo2s5Dq4nNrcf6tauHrYzIxSWjtaTECQrWssyl39HSEQD
	 l5SNosMUmmUwLsriusHUa2LjlKY8vVPY76Zg6IZyJGY/RFGskWSgPAfH2YqudNaL7LKAS
	 HyFoixW2oSaf25V2DuP7yC1ebHAJeVM5Xw1CchtxM1/30/doXGO+kmcyeq+PZbGGzPQQR
	 GQHK3eNMiJi29LiZ6+lzuakvt9jKcNyjobP9NEVcB/D4GeHjhJ5lD9/dO/plhlAcamA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797562435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=jkSFcOcPeHzc26HjoWEcPBn+078YgCmZdXzsn3XiU+g=;
	b=Vct5K/vBEfZIZt7eOMhFNGScHbBuDd9BBpiy4+pPr7fMcunJV4dnuDp2sIj3UQCQJsTX
	 6Zbwpqgnzscs9BVaprV5JYjM/vUrW/WEEPrui6N6Kbwnp+VrV2Mg5QXaD812iiKWmoiN+
	 Xk3fIUgs/LOq+dEOCEwLZVqAX+0yJvzNgU/QV0SI/1F1M+5xzGuJgqQd8dVFeIpyTcIS4
	 K/AaGM9UPFhg0zGidtorX0PqMILCdEf8Q1PWae0ETMEc1i9Yq0kT4RdXiNhTtxgJZP8Vv
	 cNiOU0ZgjNdtM3UTTUW+kRx40XKGBfMxwhzjjefQFJTpEt33Vz1WcDtfFhespLXmnQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=HsgTrfqK;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F82F606A31D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 02:53:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F82F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=HsgTrfqK
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-86588998470so919529a34.3
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:53:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797562433; x=1798167233; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jkSFcOcPeHzc26HjoWEcPBn+078YgCmZdXzsn3XiU+g=;
        b=HsgTrfqKPGZyOKQpOj3HCm5YvfS13WhOigC3NDlc9aay+whm9k+9UJ26do+EMI8E9H
         EQ/aajrBTvT6MHNl/NWR/HsQzGIy4BcAmTODY2gI9qyJorEzhPilk5oYqLqHbe4jruJf
         ogszX38uL57Ro50xoj+QoZ51UhINTEmObLM6kflxHgxNZzGcET5VkYjyU608eXLzN1aM
         ygracdJkSzSNFJpJsAWVELxGDmGfIrLsiUWVSI4jBTT69y8ioqJfFnC0yxjDL1M8fwim
         mIdYxJU2dN4sdd6G9XfbUOAUBErP72A9eYwfa9KbUssmpduC7zuOzulYInGQf2H8v2Iz
         VZHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797562433; x=1798167233;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jkSFcOcPeHzc26HjoWEcPBn+078YgCmZdXzsn3XiU+g=;
        b=aAhuZK7lJHXm4vlqL6KVUZhmqPDLuxvHvz7Xk/WuzpUlE0YSmV6FZN1x5XwD4A7MKm
         /bVP/puXH0fozPrCmi4SNs2toxWCGQHeLYH4+OPrS3hY/bODvtFG0uAo3lieCQ0h20+U
         PMwwuj0Epl2I4KntUDsHvsaZE5miMydRr2TNAbfUu/ySIMHHf2oryZy+Z35/rMz5xrT6
         nya91tVrURlK0FvPbnL5cvgGEIWOOi00YdNatfxP2txEH+6aZ5GUQIj9SIwoh4CHDStf
         Y8doY3U+NQTT3lV95tbkj4P5Fc1dSagjlP47WVcEZze22ZUeRzxBMuUSS3ri+HyOQCEk
         C77A==
X-Forwarded-Encrypted: i=1; AL+hErEcG3NtRmIFPcZRhCWT1dlrrSgDxdvApUkGCyF8pRBANlWN6V9OGyhMYOW+UqVFeHNHEFWUBv4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyCIqdUQm6mWgRMMyo23mOuKKl2+No+9FEj4ah4PRiVhIJwaP/
	IFnpU9QRNKbj9G/bb1J5ICCVNE9i+7jIWML07H1oewKF2C+koX+VRJQEL6HOVGdRu1Udgn3vXjR
	9LYowtuo=
X-Gm-Gg: AZFdTZcq6+u6u3nPWSAOLlCn4Vb+n5jMAJF9Q1b1Xj9pyLhHqTE5bxdDvacahKrt3T6
	vn/qn4NX6b/uxNAbjIQztB4i4biG/NFjgoFVrnI4TNmrmg/rpnQKgS9nfiKRFJEVGJOvWcUw6+T
	ru7gHDfddOus6/V11Z3lIbONGEdAmhrf9fgD9ItnpnKpaoJbn3Aqh2tMfU8VP3YrI3WR4azEPTp
	w773eQaCx8DF2rkVvXbYH8dZGGLPu3U8954FZZU8ZRtxFB6Gow1z6yQQtxm6XckfAJdn0yse3lh
	AejAX0luoDseLzqdJm99JLsz/36c0MvAei3r5/sGQRoOSuACWf7bMUL8FBk9iQImz+j4qT5JMpM
	W8Fk1/LgmLt+FNX2PznSMgDMsT4CBja0cjD9cztPBiFU+Z1yDV2sPKYzeWLU1YnWeYuLlgVWTxo
	qtXn4nlyZ1jyfS728OJhr4e7rYK0IGtsWG4L0Fcc6FIJPWU4W1SXSPU0KEqvn1m1DDiBTt7zU7t
	esJPOzceZwU8GsgLxSXX+8w4jtvvWGvYi26IjPG9jJZLyNjD/Fjxq8suu9xgwRFcJJvB9rrzoYq
	3Ad1Z6GImglkau3x2mq4mUH+0dkkqJTMTS2ZHX1vp1y8spu96WQ3aA==
X-Received: by 2002:a05:6830:4c0c:b0:864:3d56:9f4c with SMTP id 46e09a7af769-8663e9cb188mr522790a34.1.1797562433322;
        Thu, 17 Dec 2026 18:53:53 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e0fadsm10772354a34.22.2026.12.17.18.53.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 18:53:52 -0800 (PST)
Message-ID: <d6c2a362-6a43-4936-99d0-cda284d89157@riscstar.com>
Date: Thu, 17 Dec 2026 20:53:51 -0600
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
To: Maxime Chevallier <maxime.chevallier@bootlin.com>, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: Daniel Thompson <daniel@riscstar.com>, mcoquelin.stm32@gmail.com,
 alexandre.torgue@foss.st.com, hkallweit1@gmail.com, linux@armlinux.org.uk,
 richardcochran@gmail.com, p.zabel@pengutronix.de, peppe.cavallaro@st.com,
 joabreu@synopsys.com, mohd.anwar@oss.qualcomm.com,
 lorenzo.bianconi@oss.qualcomm.com, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261019030129.1470307-1-elder@riscstar.com>
 <20261019030129.1470307-6-elder@riscstar.com>
 <3d0b17c6-3b94-4e36-b7bc-700211c83273@bootlin.com>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <3d0b17c6-3b94-4e36-b7bc-700211c83273@bootlin.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 10/19/26 2:52 AM, Maxime Chevallier wrote:
> Hi Alex,
> 
> On 10/19/26 05:01, Alex Elder wrote:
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
>>   MAINTAINERS                                   |   1 +
>>   drivers/net/ethernet/stmicro/stmmac/Kconfig   |  11 +
>>   drivers/net/ethernet/stmicro/stmmac/Makefile  |   1 +
>>   .../ethernet/stmicro/stmmac/dwmac-tc9564.c    | 590 ++++++++++++++++++
>>   4 files changed, 603 insertions(+)
>>   create mode 100644 drivers/net/ethernet/stmicro/stmmac/dwmac-tc9564.c

. . .

>> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-tc9564.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-tc9564.c
>> new file mode 100644
>> index 0000000000000..21098f91e3bbf
>> --- /dev/null
>> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-tc9564.c

. . .

>> +/**
>> + * tc9564_pma_init() - Initialize PMA
>> + * @td:	bsp_priv pointer
>> + *
>> + * Initialize (or re-initialize) the PMA, configure the clocks and wait for the
>> + * eMAC to be ready.
>> + */
>> +static void tc9564_pma_init(struct tc9564_data *td)
>> +{
>> +	struct reset_control *rstc = td->resets[RESET_ID_PMA].rstc;
>> +	struct regmap *regmap = td->config_regmap;
>> +	void __iomem *pmatop;
>> +	u32 val;
>> +	int ret;
>> +	u32 i;
>> +
>> +	/*
>> +	 * When we re-initialize the PMA then the reset will already have
>> +	 * been deasserted. We must make sure the PMA reset is asserted
>> +	 * before we change the clock settings.
>> +	 */
>> +	WARN_ON(reset_control_assert(rstc));
>> +
>> +	pmatop = td->res.addr + DWMAC_PMATOP_OFFSET;
>> +
>> +	/* Power on CML buffer (0 = normal mode, 1 = power down) */
>> +	writel(0, pmatop + PMA_CML_GL_PM_CFG0);
>> +
>> +	/* This value switches clock from C0_REFCK to CLK_REF_I */
>> +	val = u32_encode_bits(WRITE_MASK_VALUE, COMM_CFG_WRITE_MASK_MASK);
>> +	val |= COMM_CFG_ENABLE;
>> +	val |= u32_encode_bits(WRITE_DATA_VALUE, COMM_CFG_WRITE_DATA_MASK);
>> +
>> +	for (i = 0; i < PMA_REG_COUNT; i++) {
>> +		u32 offset =  i * PMA_HWT_REFCK_STRIDE;
>> +
>> +		/* Disable C0_REFCK and 100 ohm termination */
>> +		writel(0, pmatop + PMA_HWT_REFCK_R_EN + offset);
>> +		writel(0, pmatop + PMA_HWT_REFCK_TERM_EN + offset);
>> +
>> +		/* Switch clock from C0_REFCK to CLK_REF_I */
>> +		offset =  i * PMA_COMM_CFG_0_1_STRIDE;
>> +		writel(val, pmatop + PMA_COMM_CFG_0_1 + offset);
>> +	}
>> +
>> +	WARN_ON(reset_control_deassert(rstc));
>> +
>> +	ret = regmap_read_poll_timeout(regmap, td->emac_ctl_offset,
>> +				       val, val & EMAC_INIT_DONE, 50, 1000000);
>> +	WARN(ret, "timeout waiting for MAC init done\n");
> 
> This is too many WARN_ON / WARN, there's 3 just in this function. At least use
> WARN_ON_ONCE, or maybe better 	print a log with pr_warn / dev_warn ?

OK.  I'll evaluate each of these again and if any seem "very
bad" I'll use some form of WARN(), but will use dev_warn()
otherwise.  We could actually have this function return
an error too, but either way, I'll review and update this.

> 
>> +}
>> +
>> +static int tc9564_mac_speed_select(struct tc9564_data *td,
>> +				   phy_interface_t interface, int speed)
>> +{
>> +	int i;
>> +
>> +	for (i = 0; i < ARRAY_SIZE(mac_speed); i++) {
>> +		if (mac_speed[i].phy_interface != interface)
>> +			continue;
>> +
>> +		if (speed == mac_speed[i].speed || speed == SPEED_UNKNOWN)
>> +			return mac_speed[i].sp_sel;
>> +	}
>> +	dev_err(td->dev, "%s/%d unsupported\n", phy_modes(interface), speed);
> 
> Is that "mac_speed" lookup table actually needed ? maybe a simpler switch/case
> based on the speed alone would be enough, or do we really need to validate
> the phy_interface_t each time ?

There are only four entries in that table, and I agree that
a switch statement would do the trick pretty cleanly, so I'll
rework this.  When we add 10 Gbps support (soon) we can
reconsider whether the table works better, but I suspect not.

> 
>> +
>> +	return -EOPNOTSUPP;
>> +}
>> +
>> +static void tc9564_mac_configure(struct tc9564_data *td,
>> +				 phy_interface_t interface, int speed)
>> +{
>> +	struct regmap *regmap = td->config_regmap;
>> +	u32 offset = td->emac_ctl_offset;
>> +	int sp_sel;
>> +	u32 val;
>> +
>> +	sp_sel = tc9564_mac_speed_select(td, interface, speed);
>> +	if (sp_sel < 0)
>> +		return;
>> +
>> +	/* No error checking needed for MMIO regmap */
>> +	regmap_read(regmap, offset, &val);
>> +	val |= EMAC_LPIHWCLKEN;
>> +	val &= ~EMAC_INV_SGM_SIG_DET;
>> +	val = u32_replace_bits(val, PCS_CLK_PHY, EMAC_PHY_INF_SEL_MASK);
>> +	val = u32_replace_bits(val, sp_sel, EMAC_SP_SEL_MASK);
>> +	regmap_write(regmap, offset, val);
>> +}
>> +
>> +static void tc9564_mac_enable(struct tc9564_data *td)
>> +{
>> +	WARN_ON(clk_bulk_prepare_enable(td->clock_count, td->clocks));
>> +
>> +	WARN_ON(reset_control_deassert(td->resets[RESET_ID_MAC].rstc));
>> +
>> +	tc9564_mac_configure(td, td->plat->phy_interface, SPEED_UNKNOWN);
>> +	tc9564_pma_init(td);
>> +
>> +	WARN_ON(reset_control_deassert(td->resets[RESET_ID_XPCS].rstc));
> 
> Too many warns :)

I'll address this throughout the file.

>> +}
>> +
>> +static void tc9564_mac_disable(struct tc9564_data *td)
>> +{
>> +	WARN_ON(reset_control_bulk_assert(ARRAY_SIZE(td->resets), td->resets));
> 
> same

Thank you for the review.  I'll update these things for version 2,
which I'll begin preparing tomorrow.

					-Alex
> 
> Maxime

