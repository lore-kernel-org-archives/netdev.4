Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797141145;
	b=LojgLM7ejGFwNCR1zUmZRhBqldu20uNJFXUym3O5BhK00rwcDTRmE/S5H/wzNmHMvbKb
	 x9VuT8UOedpy5ixWF0oifgBahx+zuCcBcO1eMAvJVD5DCK1aCMs6y8C0TwdZqQwhzy/KC
	 k901ADRzq3V0i7IZ9HNP92X1YoB5jh6+1+1QvqaBc4E0EDEioxhVRXnNlHbgibPDfghrQ
	 kSWG5NdoaJzkyRmzEbCQ2hiwpkbufLwDYmNMLZDJeuRQ9Vzg8wVApi72MDmkXDXhWK31d
	 i/qWpY0Drd2pnlle+eEXOWgySODLrNyOBmlzbBpClNXNFUrHa40keir5ShC3T/wPwAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797141145;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=MnOd1fw/aNwrwjEuN3GZN525ipvjXVCnEXZ8ZZMf0Ks=;
	b=PQNdOMfDXwAdHZc2YypRZWHD3gCv8KOwRDodTOhjIAvrk5Hc1sC9xhji5h1m5bJuBiRy
	 phAhbrcaMtI/rr+aMkf/RG54grpzMTw+t0x1NxeSY2DYWDL+a9TJV00nTMoR95SPyY4Rv
	 vGmVl3m6Op14YWW++FTgz8a9YLQPs99ecz7Mg8OPaUkZnVQn+zLPxWo7NlXaeAP21SWbO
	 jiBxnrdO2idQSP2ciY0tU2NzXUdG+aNNqups7PVDlmmcNm/VrBCdJKzk4gEEd9I3gy4X9
	 VzzBJkFFKc+041IZjTfdBmK4hCewqcJd823+AW/Ecd09JaBlrJpLqeRdMs71UMqvRDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JWZ1WpNS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E56B6606A330
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 05:52:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JWZ1WpNS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF2BD1F01562;
	Sun, 13 Dec 2026 05:52:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797141144;
	bh=MnOd1fw/aNwrwjEuN3GZN525ipvjXVCnEXZ8ZZMf0Ks=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=JWZ1WpNS1Mq4fFT09syPZGg3YyvCjS7kMNgdkxGJKgXcs6Vajetz4TVk/9gB90qWS
	 ncfWVwina5tbUpnIECJlFoVYkehcDgpgxQcnWmK2VtSkIKBNp0tkWDztkXQctywPgr
	 lsWnNaz7yYf2m16BEdlE6b5KQO76v26a/ihahN0Ijx5u4V7zwkuzdtsVEZNkQKAsRQ
	 uZLjIwlKqliQM/nHTFF28ofkELELsHlyYy5IuCQK4itaPnTuUY5zzk2Pihe6WRbqE6
	 celCbQTYQFZSdD9Zovv5j9oCkLdLjHRI5AdihCsuKlw0H/88//YfAv9TzE4yfjjyAR
	 JyRU+Bg5CggLA==
Subject: Re: [PATCH net v2 09/11] net: phy: as21xxx: Restore the LED events
 reset by the firmware
From: netdev-bot+sashiko@kernel.org
To: cristian.ciocaltea@collabora.com
Cc: ansuelsmth@gmail.com, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, kernel@collabora.com,
 netdev@vger.kernel.org
Date: Sun, 13 Dec 2026 05:52:23 +0000
Message-ID: <179714114344.3136.2769221774672867570@kernel.org>
In-Reply-To: <20261209-as21xxx-fixes-v2-9-a867366a7806@collabora.com>
References: <20261209-as21xxx-fixes-v2-9-a867366a7806@collabora.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] Off-by-one out-of-bounds access on the new shadow array
  `priv->led_cfg[AEON_MAX_LEDS]` (5 elements, valid indices 0..4).
- [Medium] `as21xxx_led_restore()` only runs when `as21xxx_read_status()`
  sees a link transition (`old_link != phydev->link`, line 803).
- [Low] The commit message says the firmware resets the LEDs after a new
  top speed is sent over IPC, and the patch carries `Fixes:…

--

net: phy: as21xxx: Restore the LED events reset by the firmware

This patch keeps a shadow copy of the AS21xxx LED events in struct
as21xxx_priv. The copy is seeded from the hardware at probe and updated
whenever the LED callbacks change an event. On every link state change,
as21xxx_read_status() rewrites any LED event that no longer matches the
shadow copy, to undo a firmware reset caused by top speed IPC commands.

> Passing a new top speed to the firmware over IPC may reset the LED
> events of AS21xxx to off.  This happens asynchronously, shortly after
> the command completed, and before the link comes up.  The LED config
> would thus be lost on the first autoneg configuration following the
> probe and on every change of the advertisement, regardless of whether it
> came from the defaults or from a trigger set up through sysfs, while the
> LED core keeps reporting the previous configuration.

[ ... ]

> Fixes: 830877d89edc ("net: phy: Add support for Aeonsemi AS21xxx PHYs")

[Severity: Low]
Does this description match the driver as of this commit? Nothing in
as21xxx.c sends a top speed over IPC yet. There is no .config_aneg and no
aeon_set_top_speed(), and IPC_CU_AN_TOP_SPD is not used. The only
IPC_CMD_CFG_PARAM user is aeon_dpc_ra_enable().

The trigger seems to arrive with the next patch in the series ("net: phy:
as21xxx: Configure autoneg advertisement via IPC"). The last paragraph does
call this patch a prerequisite, and netdev often gives prerequisites the
same Fixes tag, so this is only a wording nit.

Could the first paragraph say that the reset only starts once the
advertisement is set via IPC?

> diff --git a/drivers/net/phy/as21xxx.c b/drivers/net/phy/as21xxx.c
> index 8adcdb0b19aab..018d8d6b3418f 100644
> --- a/drivers/net/phy/as21xxx.c
> +++ b/drivers/net/phy/as21xxx.c

[ ... ]

> @@ -755,6 +797,15 @@ static int as21xxx_read_status(struct phy_device *phydev)
>  	if (ret)
>  		return ret;
>  
> +	/* The firmware resets the LED events on a new top speed, before the
> +	 * link comes up, so restore them on link changes.
> +	 */
> +	if (old_link != phydev->link) {
> +		ret = as21xxx_led_restore(phydev);
> +		if (ret)
> +			return ret;
> +	}

[Severity: Medium]
Does running the restore only on a link change catch every reset? The commit
message says "the link always goes down and up again around them". What
happens if the top speed IPC is sent while the link is already down and the
link stays down?

Two examples are phy_start() with no cable, and ethtool -s ... advertise
while unplugged. With the next patch in the series applied, the call chain
would be:

as21xxx_config_aneg()
  as21xxx_check_and_restart_aneg()
    aeon_set_top_speed()
      (firmware resets the LED events asynchronously)

as21xxx_read_status() then sees the link go from 0 to 0, so
as21xxx_led_restore() never runs.

There is a similar case when the link drops and the restore for the 1 to 0
change runs before the reset lands. If the link never comes back, for
example because the partner cannot match the new advertisement, the reset is
never undone. as21xxx_led_restore() makes a single read/compare/write pass
with no retry.

In both cases the hardware keeps the OFF event set by the firmware.
Meanwhile as21xxx_led_hw_control_get() reports the shadow value and the LED
core keeps the old brightness.

Would an LED forced on through sysfs brightness (VEND1_LED_REG_A_EVENT_ON)
then stay dark while user space sees it as on? This logic still looks the
same at the end of the series.

[ ... ]

> @@ -823,7 +874,9 @@ static int as21xxx_read_status(struct phy_device *phydev)
>  static int as21xxx_led_brightness_set(struct phy_device *phydev,
>  				      u8 index, enum led_brightness value)
>  {
> +	struct as21xxx_priv *priv = phydev->priv;
>  	u16 val = VEND1_LED_REG_A_EVENT_OFF;
> +	int ret;
>  
>  	if (index > AEON_MAX_LEDS)
>  		return -EINVAL;
> @@ -831,10 +884,14 @@ static int as21xxx_led_brightness_set(struct phy_device *phydev,
>  	if (value)
>  		val = VEND1_LED_REG_A_EVENT_ON;
>  
> -	return phy_modify_mmd(phydev, MDIO_MMD_VEND1,
> -			      VEND1_LED_REG(index),
> -			      VEND1_LED_REG_A_EVENT,
> -			      FIELD_PREP(VEND1_LED_REG_A_EVENT, val));
> +	ret = phy_modify_mmd(phydev, MDIO_MMD_VEND1,
> +			     VEND1_LED_REG(index),
> +			     VEND1_LED_REG_A_EVENT,
> +			     FIELD_PREP(VEND1_LED_REG_A_EVENT, val));
> +	if (!ret)
> +		priv->led_cfg[index] = val;

[Severity: Medium]
Can this write past the end of priv->led_cfg[]? The array has AEON_MAX_LEDS
(5) entries, so valid indices are 0 to 4. The check above is
index > AEON_MAX_LEDS, which lets index 5 through, and the code then writes
priv->led_cfg[5].

phylib does not seem to reject index 5 either. of_phy_led() only checks:

	if (index > U8_MAX)
		return -EINVAL;

It then passes the DT reg value through unchanged as phyled->index, so a DT
LED node with reg = <5> gets registered.

Two other callbacks keep the same check. as21xxx_led_hw_control_get() now
reads priv->led_cfg[index] where it used to read a register.
as21xxx_led_hw_control_set() stores to priv->led_cfg[index]. Both can be
reached by selecting the netdev trigger. Before this patch, index 5 only
ended up as an MDIO register address.

With the current layout, led_cfg[5] falls in the tail padding of struct
as21xxx_priv. CONFIG_UBSAN_BOUNDS would still report it, and any member
added after led_cfg would get corrupted.

Should all three callbacks use index >= AEON_MAX_LEDS instead? The checks
are still index > AEON_MAX_LEDS at the end of the series.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209-as21xxx-fixes-v2-0-a867366a7806%40collabora.com
