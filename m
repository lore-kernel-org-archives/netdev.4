Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797141142;
	b=LxCsDOtJ1IDWoaIZ1NWxVKoytSVsIrVpIrpQopLsfsPSbd60VMbV+Gzc4b2wogD7c/bL
	 8m+cZX2xx3s/m/TJ4SYxiUXCyzby2lrcst4MFlgw97LGQnl6HSP5uRvsPd6BlU1B4MuUF
	 ssN6dVfKOSK2ZACf/2aDjQphjEJQJGWQ17D/E5JN4UNwfIDKvEa25UhTfgLAC2CkjZkwc
	 N8Twr9jBLn56dFsNiIj6LiSeAsQcvRAYiLi9pmraLeFPx9JREMGwPh5SOzfVMLAyltIcY
	 KhraEX5Jj5sOk1D4CXUzMD0U+F9xNYMfccJb07OH5CPBgCt74DSAMSmEKKq2CGakX2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797141142;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ux/dQe2GgJKdNidYj4xvhGMoxsh2rojUoARKDkW0eg0=;
	b=P8q5sweYvlGduFXzqQk/fb6Z2VoAvbz+Wj1t7pxvPXiIMLtVO90/HZrDrt0rrYXmFnB2
	 bsLXMVOheQMW01iYdFcqIwZPf9NDtcOus3fw1ze9wcK1578sSZAQ3W8wx0x7LUbv+2Z3m
	 CLeZ5btxuBQO2nsPQw6YFyIwCReazf1WzQzwjmreRU4ViWwwKJfxGniKSeMcY9Hp7F3wi
	 HO22ynNAW/ukoGg8rwNKBO1ZgRz1Pf233jYgK8oEihwQgdrkIwasQ1rxbn5f1EAxmNKdo
	 o2MQVKPHQG+i5TM1Zww0QZGzL97DEd2U0GcProI6bww/0J6TvsOT666jfLrhI3bNz+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bLNlVHoj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60FE7606A334
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 05:52:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bLNlVHoj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5406C1F00936;
	Sun, 13 Dec 2026 05:52:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797141141;
	bh=Ux/dQe2GgJKdNidYj4xvhGMoxsh2rojUoARKDkW0eg0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=bLNlVHojNNgXUS4R8R7c2qlDttklyumT6wqRozOgQMtsA3wndtr6fVev7JSpoIPVb
	 itQaOGYwOnA3rRvShl92/5EiCqUrBW+7lQhzONSQTSmrZ7tOKGT504aNmXg2G0Q0bR
	 AJ8rwHuNgt5JPviQ72FyeQ/6HrNECBaz1T8/v0lVMH5CJhM8zdhGAv2esmFZYumsTo
	 WmjXieiLBcamnYSaHM+SvEZ7ZVhpFgtvV50Cd8M6r1S9H+uB9S5KeaAItUGREXSqB3
	 r6vlY62aIrJB+/Hb6PRowO33n2OsSX5vsvZ9M1Zm2aA0wAH+pjZZ9SJ96G6JTiWCr3
	 MY5x91bBHp06w==
Subject: Re: [PATCH net v2 07/11] net: phy: as21xxx: Add LED patterns not
 relying on 10M link
From: netdev-bot+sashiko@kernel.org
To: cristian.ciocaltea@collabora.com
Cc: ansuelsmth@gmail.com, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, kernel@collabora.com,
 netdev@vger.kernel.org
Date: Sun, 13 Dec 2026 05:52:20 +0000
Message-ID: <179714114088.3136.129771396695137589@kernel.org>
In-Reply-To: <20261209-as21xxx-fixes-v2-7-a867366a7806@collabora.com>
References: <20261209-as21xxx-fixes-v2-7-a867366a7806@collabora.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] This commit adds two LED pattern entries that drop the 10M rule
  but map to the same hardware events as the existing entries that…

--

net: phy: as21xxx: Add LED patterns not relying on 10M link

This commit adds new entries to as21xxx_led_supported_pattern[]. Some use
the generic link rule and others leave out the 10M rule, so hardware
offload can still be selected once the 10baseT link modes are removed.
The new entries go before their existing counterparts so that they are
the ones reported when the hardware control state is read back.

> diff --git a/drivers/net/phy/as21xxx.c b/drivers/net/phy/as21xxx.c
> index 9edd0e932565f..735957ec9e062 100644
> --- a/drivers/net/phy/as21xxx.c
> +++ b/drivers/net/phy/as21xxx.c
> @@ -217,6 +217,11 @@ static struct as21xxx_led_pattern_info as21xxx_led_supported_pattern[] = {
>  		.pattern = BIT(TRIGGER_NETDEV_LINK),
>  		.val = VEND1_LED_REG_A_EVENT_ON_LINK
>  	},
> +	{
> +		.pattern = BIT(TRIGGER_NETDEV_LINK_100) |
> +			   BIT(TRIGGER_NETDEV_LINK_1000),
> +		.val = VEND1_LED_REG_A_EVENT_ON_FE_GE
> +	},
>  	{
>  		.pattern = BIT(TRIGGER_NETDEV_LINK_10) |
>  			   BIT(TRIGGER_NETDEV_LINK_100) |

[Severity: Low]
At this point in the series, can the LED light up on a 10M link even
though the user turned link_10 off?

The driver's own legend says the FE event also covers 10M:

drivers/net/phy/as21xxx.c:
 * FE: Fast-Ethernet (10/100)
 * GE: Gigabit-Ethernet (1000)

At this commit, as21xxx_get_features() still returns the modes from
genphy_c45_pma_read_abilities(), including 10baseT. So the netdev trigger
still shows link_10, and a user can still force a 10M link, for example
with "ethtool -s ... speed 10 duplex full autoneg off".

With link_100=1, link_1000=1 and link_10=0, as21xxx_led_hw_control_set()
would now program VEND1_LED_REG_A_EVENT_ON_FE_GE.

Before this patch, that combination fell back to software blinking. In
that mode, set_baseline_state() in ledtrig-netdev.c only lights the LED
at 10M when TRIGGER_NETDEV_LINK_10 is set:

	if (test_bit(TRIGGER_NETDEV_LINK_10, &trigger_data->mode) &&
	    trigger_data->link_speed == SPEED_10)
		blink_on = true;

The same question applies to the new LINK_100 | LINK_1000 | TX | RX
entry, which maps to VEND1_LED_REG_A_EVENT_ON_FE_GE_BLINK_ACT.

Because the new entries come first, as21xxx_led_hw_control_get() reports
ON_FE_GE as link_100|link_1000, even though the hardware event may also
cover 10M.

This assumes ON_FE_GE does light at 10M, as the legend suggests. That
hardware behaviour has not been confirmed.

The next patch in the series, "net: phy: as21xxx: Remove unsupported
10/100 link modes", removes 10baseT from phydev->supported. After that,
link_10 is hidden and phy_sanitize_settings() changes a forced speed of
10 to a supported one. So the problem only exists between these two
commits.

Would it make sense to fold the two patches together? Then no bisect
point would have both 10M support and the mappings without 10M.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209-as21xxx-fixes-v2-0-a867366a7806%40collabora.com
