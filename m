Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797141147;
	b=K1qPZD2PAwkWZ2j6W1vLLD/2TMRykR4oD8oL+uTVKQ2X4qhoKrVuVIOFsw5gJ4Y5rYhX
	 A6gDQa4vMWPJ4yT72MxZ/uvxIFToCSeQUs4w6lfs2qOsEmtTanPuQJEWHl0dlp21ZxVrg
	 G12+soeWMFMHkHKHEwQYW1M/ca/ZwfWSVXcjYsYUFIhjWdBt3CzWoGWR+jmaPZyMw2iXS
	 7Pqz1jUsfJAeT1oYiCButIwhnJjKmTI0PzuCSFNC+YR86HdfCFC03VwDtcYHy4VOloZyY
	 wJ77ooK/a1NdfCL/hJO0m0BG8G7t/y7s66Gutvtvm/CC/3UmTr648BAKRD0+7rdIP0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797141147;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=OJMMfiJm6N1MgWns++RvMY1apuowiS4mHN1ga8wqlY0=;
	b=VqBVlki0LuNhpz6YMrF8a6t/J9BCUyfNPfW1TyCB4jq9pPdW/FzfOYPdwplCpte4l96z
	 lEja9PkDcmFrK8eNu6LaH33IfzKleYVf3rMrMr+APjeADZm/nhvh3/RvEUYq2q/+cpMVA
	 rrZfyEuji9uCC+DYl84w5lCa/eQmtncdrsqtH6zRJi1R4AFkEEY4c11cCrX8h1VY59JC1
	 9lKsB8GScmvXWNNeCOSKSPdNLiObl3yMpsdxfdscq3weRqjBPnC/2tn8SXQOUhByTCBm5
	 tjcntA6EH79QnsS/wJaUEn4MrDW/rJCUwkCEPhcBFE35joQZnjH0P8lqotvotzg5mEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U1AAI1lP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 544A4606A331
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 05:52:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U1AAI1lP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62BCC1F00936;
	Sun, 13 Dec 2026 05:52:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797141147;
	bh=OJMMfiJm6N1MgWns++RvMY1apuowiS4mHN1ga8wqlY0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=U1AAI1lPPb0MlZe5xf24wGKu/jOtdeKpiQ3JK8InQClYlKVik53NQv4LqvCsPrEv9
	 L9SqlTc+CuXJayDjVsahw1RVTXkaZvV63tBplVfrjZ2tAhltfpfbN8Qs3gj5O9Wkqx
	 KicrlALSGOGioPOcBbvtJC/e3DS7hqNZ8xD9XingJ5MYV7jD2eIH82Gr03WlbXo4BY
	 SnreNL5cT8cbvxeMkqHUglm+f4wXpznIcYQE+nwufyLWSaAS8aMsICrEmclNHbpgKF
	 yvTo9BVABcbqsKB7eTDOl4D6DsYRIGzFJiuygPaMyTlSjxMGGPpQFiw6WvTNU8A/hE
	 sOuDTCm/qwYPQ==
Subject:
 Re: [PATCH net v2 11/11] net: phy: as21xxx: Fix speed and duplex reporting
From: netdev-bot+sashiko@kernel.org
To: cristian.ciocaltea@collabora.com
Cc: ansuelsmth@gmail.com, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, kernel@collabora.com,
 netdev@vger.kernel.org
Date: Sun, 13 Dec 2026 05:52:25 +0000
Message-ID: <179714114595.3136.5827291292864607035@kernel.org>
In-Reply-To: <20261209-as21xxx-fixes-v2-11-a867366a7806@collabora.com>
References: <20261209-as21xxx-fixes-v2-11-a867366a7806@collabora.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] On the autoneg path, as21xxx_read_status() now always sets
  phydev->duplex = DUPLEX_FULL (line 915) and reads no hardware register…
- [Medium] net: phy: as21xxx: off-by-one LED index check causes OOB
  access

--

net: phy: as21xxx: Fix speed and duplex reporting

This commit makes as21xxx_read_status() take the speed from
VEND1_SPEED_STATUS on the autoneg path too, so links that come up through
parallel detection no longer report an unknown speed. On that path the
duplex is always set to full, and pause is resolved from the link partner
advertisement. With autoneg disabled, the programmed settings are now
reported via genphy_c45_read_pma().

> diff --git a/drivers/net/phy/as21xxx.c b/drivers/net/phy/as21xxx.c
> index 772218503003e..413d8a4971edd 100644
> --- a/drivers/net/phy/as21xxx.c
> +++ b/drivers/net/phy/as21xxx.c

[ ... ]

> @@ -822,63 +876,45 @@ static int as21xxx_read_status(struct phy_device *phydev)

[ ... ]

> +	/* The link partner abilities are missing after parallel detection,
> +	 * so the speed cannot always be resolved from the advertisements.
> +	 * Take it from VEND1_SPEED_STATUS, which the firmware keeps up to
> +	 * date in all cases.
> +	 */
> +	ret = as21xxx_read_speed(phydev);
> +	if (ret || !phydev->link)
> +		return ret;
>  

[ ... ]

> +	ret = as21xxx_read_lpa(phydev);
> +	if (ret)
> +		return ret;
> +
> +	/* Half duplex is never negotiated */
> +	phydev->duplex = DUPLEX_FULL;

[Severity: Medium]
Is full duplex correct for the parallel detection case this patch is
meant to fix?

The commit message gives this reason:

  Report full duplex, as the firmware never advertises half duplex
  modes, and resolve pause from the link partner advertisement.

Parallel detection does not exchange any advertisement, though. The
partner has autoneg off, which in practice means a forced 100BASE-TX or
10BASE-T link. IEEE 802.3 Clause 28 resolves parallel detection to half
duplex.

No register is read for duplex here either. as21xxx_read_speed() only
decodes the speed field:

	switch (val & VEND1_SPEED_MASK) {

VEND1_SPEED_MASK is GENMASK(7, 0), so any other status bits in
VEND1_SPEED_STATUS are ignored.

The only support for full duplex only operation seems to be this comment
in as21xxx_get_features():

	/* The PHY supports neither 10BASE-T nor half duplex */

The PMA extended abilities report 100BTX/10BT, and genphy maps those to
the half duplex modes as well. The earlier patch in this series, "net:
phy: as21xxx: Remove unsupported 10/100 link modes", only says that the
firmware never advertises those modes and that "there is no reliable way
to get this information from the hardware".

"net: phy: as21xxx: Correct the 10M speed status value" also shows that
the PHY does link at 10M when forced. That doesn't match the 10BASE-T
part of the comment. The driver also defines
VEND1_LED_REG_A_EVENT_ON_COLLISION, and collisions only happen in half
duplex.

Suppose the copper side does run half duplex after parallel detection
with a forced 100M partner. Wouldn't phylib, ethtool and the MAC then be
told full duplex, which leads to a duplex mismatch?

Has this been tested against a partner forced to 100M? If the hardware
really is full duplex only, could the commit message say so directly
instead of relying on what the firmware advertises?

> +
> +	phy_resolve_aneg_pause(phydev);
>  
>  	return 0;
>  }

[ ... ]

> @@ -800,12 +814,52 @@ static int as21xxx_led_restore(struct phy_device *phydev)
>  	return 0;
>  }
>  
> +/* An unrecognised speed status leaves phydev->speed untouched and holds the
> + * link down until the status settles.
> + */
> +static int as21xxx_read_speed(struct phy_device *phydev)
> +{
> +	int val;
> +
> +	val = phy_read_mmd(phydev, MDIO_MMD_VEND1, VEND1_SPEED_STATUS);
> +	if (val < 0)
> +		return val;
> +
> +	switch (val & VEND1_SPEED_MASK) {
> +	case VEND1_SPEED_10000:
> +		phydev->speed = SPEED_10000;
> +		break;
> +	case VEND1_SPEED_5000:
> +		phydev->speed = SPEED_5000;
> +		break;
> +	case VEND1_SPEED_2500:
> +		phydev->speed = SPEED_2500;
> +		break;
> +	case VEND1_SPEED_1000:
> +		phydev->speed = SPEED_1000;
> +		break;
> +	case VEND1_SPEED_100:
> +		phydev->speed = SPEED_100;
> +		break;
> +	case VEND1_SPEED_10:
> +		phydev->speed = SPEED_10;
> +		break;
> +	default:
> +		dev_warn_once(&phydev->mdio.dev,
> +			      "Unknown speed status 0x%04x\n", val);
> +		phydev->link = 0;
> +		break;
> +	}
> +
> +	return 0;
> +}
> +
>  static int as21xxx_read_status(struct phy_device *phydev)
>  {
> -	int bmcr, old_link = phydev->link;
> +	int old_link = phydev->link;
>  	int ret;
>  
> -	ret = as21xxx_read_link(phydev, &bmcr);
> +	ret = as21xxx_read_link(phydev);
>  	if (ret)
>  		return ret;
>  

[Severity: Medium]
This isn't in the lines touched here, but now that the series adds
the priv->led_cfg[] shadow copy, is the LED index check in the LED
callbacks still correct?

AEON_MAX_LEDS is 5 and struct as21xxx_priv ends with:

	u16 led_cfg[AEON_MAX_LEDS];

so the valid indices are 0..4. as21xxx_probe() and
as21xxx_led_restore() loop only up to AEON_MAX_LEDS - 1. However
as21xxx_led_brightness_set(), as21xxx_led_hw_is_supported(),
as21xxx_led_hw_control_get(), as21xxx_led_hw_control_set() and
as21xxx_led_polarity_set() all check:

	if (index > AEON_MAX_LEDS)
		return -EINVAL;

That check lets index == 5 through.

of_phy_led() only rejects a DT reg value above U8_MAX before it calls
led_polarity_set() and stores phyled->index. An LED node with
reg = <5> therefore reaches these callbacks, for example on a board
that numbers its LEDs from 1. With the shadow array, that becomes a
write past the end of priv in as21xxx_led_brightness_set() and
as21xxx_led_hw_control_set(), and a read past the end in
as21xxx_led_hw_control_get(). priv is allocated in as21xxx_probe(),
so this is a slab out-of-bounds access.

Before this series the same check already allowed an access to
VEND1_LED_REG(5), which is not one of the five LED registers. In
as21xxx_led_polarity_set(), BIT(5) also does not fit in the
GENMASK(12, 8) polarity field. FIELD_PREP() then silently drops the
bit instead of the call failing with -EINVAL.

Should all five checks be index >= AEON_MAX_LEDS? The original check
comes from 830877d89edc. Would it make sense to fix it in its own
patch, placed before the one adding led_cfg[], so the out-of-bounds
access is never introduced in the series?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209-as21xxx-fixes-v2-0-a867366a7806%40collabora.com
