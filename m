Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797141146;
	b=VFNw+qDfWWWh1LCYGY9k3zSuCpxGiX/4tHXI2WhCN4k4XihGr1IPzQSwlksRLlaOC5QI
	 gCyUnKpSq0P0Hd6HRXTI5iGMuy7b83SvLuQYTEcl0DI2+sft9zubyTVV6q1E5NlLPRb31
	 VpQOjGch1EPWF2Ar4fO5CdZsRWcfusNC248IKUbodKFUw+Di6XUbNcQtWNn5afWXNABFL
	 tF2ilG/YTKcnNO3GXFe7any/dBdPEcgNhhpSA0nZroqiJcfvdp75Qw2LPkkDq8gjACypb
	 fEL2c+BVhe0yhefzbei7xvFbloEc3Wsz5Wf+JpjRIqLzWC95pZm4MNkEhkhs6Gp+gIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797141146;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=3okhNE8YG8/C5eMI9/UgRugo+h5UUzwNvbZ1E4kXqfE=;
	b=YigQREjWoPse2JSTp67Pq3qY38J42z2lchfAQS7fveLPQinHeBD4XozapvpWdn7NBfPf
	 RZxJydS5V0nnwbhn+6bEh+w9otvbOWWc/8As1Se9uvW9ay2Ugzxhl90bjG2HGezZNOEh6
	 hriOnEN1Tsc7bpQC0aCSDReFsIFNuzHOF4e7odUTqdelK266Gokdekcu278UTCKMPI96s
	 UtlWHRMORbTWt0paBUK9W+kV/IYyYNfdDZTTO6FvVGMkY8Ku6jzioqgV4KqOuAfxyxSAc
	 FYcQLUCp/qYb2oYLde1dPwosoazyMKux7XXBkwsovpARUOOdsXEPZ1Gb/TNFbW9DU4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RjiB4Vpk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E0F8606A32F
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 05:52:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RjiB4Vpk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C8C71F01562;
	Sun, 13 Dec 2026 05:52:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797141145;
	bh=3okhNE8YG8/C5eMI9/UgRugo+h5UUzwNvbZ1E4kXqfE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=RjiB4VpkEuLF+I+wfxM5BHj7PIfILa0e9ICv03dF8/SKJNgFtXzFrodZYAG8X+WpS
	 D9DfBPk7hPboLjZGMu3j4PPxneM2toOp2jM4E4UJSr1M2zjw2ulOk09+wZokBcZXoZ
	 c/Dul+zrRQY6oWCZF8EcqtY5vZxU8zgVZVVkW9tj/rx1HGISqF++Zba9aFQTCuATVv
	 ZFlm34FfAoArNc/6ot9Bi8zFS9PxRANp2oXUHP4gQWDVooQ5boS/5FJ3c2TOPJ/8K/
	 3qEcTbZohPmAg6A1jipgCCu+pdiSar7vwEGt7x3t6BaXqBMuXaSxd1HguD82wLtsfZ
	 n7hL1rYK8pBfg==
Subject: Re: [PATCH net v2 10/11] net: phy: as21xxx: Configure autoneg
 advertisement via IPC
From: netdev-bot+sashiko@kernel.org
To: cristian.ciocaltea@collabora.com
Cc: ansuelsmth@gmail.com, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, kernel@collabora.com,
 netdev@vger.kernel.org
Date: Sun, 13 Dec 2026 05:52:24 +0000
Message-ID: <179714114472.3136.8174164907491633097@kernel.org>
In-Reply-To: <20261209-as21xxx-fixes-v2-10-a867366a7806@collabora.com>
References: <20261209-as21xxx-fixes-v2-10-a867366a7806@collabora.com>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 3 (1) · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] If an advertisement change only adds or removes 1000baseT/Full,
  the new top speed is never sent to the firmware.
- [Medium] phydev->advertising, and the C45 7.16/7.32 registers written
  from it, no longer describe what the PHY advertises on the wire.
- [Medium] The new aeon_set_top_speed() and aeon_restart_aneg() call
  aeon_ipc_send_msg() with a non-NULL request buffer `data` and…
- [Medium] net: phy: as21xxx: off-by-one LED index causes OOB on
  priv->led_cfg[]
- [Low] The new aeon_top_speeds[] table includes a 10M row
  (IPC_CU_AN_TOP_SPD_10 with 10baseT_Full/Half) and half-duplex columns…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but the patch
  itself shows it.

--

net: phy: as21xxx: Configure autoneg advertisement via IPC

This adds a .config_aneg() callback for the AS21xxx PHYs. The PHY does not
honour the C45 advertisement registers, so the callback sends the highest
advertised BASE-T speed to the firmware over IPC. Slower supported speeds
are advertised along with it, and autoneg is restarted with a dedicated
IPC command.

> diff --git a/drivers/net/phy/as21xxx.c b/drivers/net/phy/as21xxx.c
> index 018d8d6b3418f..772218503003e 100644
> --- a/drivers/net/phy/as21xxx.c
> +++ b/drivers/net/phy/as21xxx.c

[ ... ]

> @@ -871,6 +883,129 @@ static int as21xxx_read_status(struct phy_device *phydev)
>  	return 0;
>  }
>  
> +static int aeon_restart_aneg(struct phy_device *phydev)
> +{
> +	u16 data[3];
> +
> +	data[0] = IPC_CFG_PARAM_DIRECT;
> +	data[1] = IPC_CFG_PARAM_DIRECT_CU_AN;
> +	data[2] = IPC_CU_AN_RESTART;
> +
> +	return aeon_ipc_send_msg(phydev, IPC_CMD_CFG_PARAM, data,
> +				 sizeof(data), NULL);
> +}
> +
> +static int aeon_set_top_speed(struct phy_device *phydev, u16 top_spd)
> +{
> +	u16 data[4];
> +
> +	data[0] = IPC_CFG_PARAM_DIRECT;
> +	data[1] = IPC_CFG_PARAM_DIRECT_CU_AN;
> +	data[2] = IPC_CU_AN_TOP_SPD;
> +	data[3] = top_spd;
> +
> +	return aeon_ipc_send_msg(phydev, IPC_CMD_CFG_PARAM, data,
> +				 sizeof(data), NULL);
> +}

[Severity: Medium]
Can these two callers write through a NULL ret_data?

aeon_ipc_send_msg() decides whether to parse a reply by checking the
request buffer, not ret_data:

drivers/net/phy/as21xxx.c:aeon_ipc_send_msg() {
    ...
    if (!data)
        goto out;
    ...
    ret_size = FIELD_GET(AEON_IPC_STS_SIZE, ret_sts);
    if (ret_size > AEON_IPC_DATA_MAX) {
    ...
    for (i = 0; i < DIV_ROUND_UP(ret_size, sizeof(u16)); i++) {
        ret = phy_read_mmd(phydev, MDIO_MMD_VEND1, VEND1_IPC_DATA(i));
        ...
        ret_data[i] = ret;
    }

    ret = ret_size;
    ...
}

aeon_restart_aneg() and aeon_set_top_speed() both pass a non-NULL data
with ret_data == NULL. Suppose the firmware reports a reply size between 1
and 16 for these CU_AN sub-commands. Then ret_data[0] is written with
phydev->lock and priv->ipc_lock held. This is reachable from ethtool -s
through as21xxx_config_aneg().

Whether it triggers depends on what the firmware reports for
IPC_CMD_CFG_PARAM. The existing aeon_dpc_ra_enable() uses the same
pattern and appears to work, but nothing in the tree confirms the reply
size.

There is also a contract mismatch. The helper returns ret_size when data is
non-NULL, but as21xxx_check_and_restart_aneg() treats any non-zero return
as an error.

Could aeon_ipc_send_msg() skip the reply parsing and return 0 when ret_data
is NULL? The helper is unchanged at the end of the series.

> +
> +/* Highest speed first, the firmware is given the fastest advertised one */
> +static const struct {
> +	u16 top_spd;
> +	int full;
> +	int half;	/* -1 if not applicable */
> +} aeon_top_speeds[] = {
> +	{ IPC_CU_AN_TOP_SPD_10000, ETHTOOL_LINK_MODE_10000baseT_Full_BIT, -1 },
> +	{ IPC_CU_AN_TOP_SPD_5000, ETHTOOL_LINK_MODE_5000baseT_Full_BIT, -1 },
> +	{ IPC_CU_AN_TOP_SPD_2500, ETHTOOL_LINK_MODE_2500baseT_Full_BIT, -1 },
> +	{ IPC_CU_AN_TOP_SPD_1000, ETHTOOL_LINK_MODE_1000baseT_Full_BIT,
> +	  ETHTOOL_LINK_MODE_1000baseT_Half_BIT },
> +	{ IPC_CU_AN_TOP_SPD_100, ETHTOOL_LINK_MODE_100baseT_Full_BIT,
> +	  ETHTOOL_LINK_MODE_100baseT_Half_BIT },
> +	{ IPC_CU_AN_TOP_SPD_10, ETHTOOL_LINK_MODE_10baseT_Full_BIT,
> +	  ETHTOOL_LINK_MODE_10baseT_Half_BIT },
> +};

[Severity: Low]
This isn't a bug, but the 10M row and the half duplex columns can never
match. as21xxx_get_features() clears those modes from phydev->supported:

    /* The PHY supports neither 10BASE-T nor half duplex */

genphy_c45_an_config_aneg() masks phydev->advertising with
phydev->supported before aeon_top_speed_idx() runs. Also,
genphy_c45_pma_read_ext_abilities() never sets 1000baseT_Half.

Could the table list only the full duplex speeds the PHY supports?

[ ... ]

> +	/* The C45 autoneg registers are not fully supported, as the firmware
> +	 * needs to be configured over IPC about the highest advertised speed,
> +	 * while the slower speeds the PHY supports are implicitly advertised
> +	 * along with it.  If no BASE-T speed is advertised, fall back to the
> +	 * highest supported one, since the firmware cannot be told to
> +	 * advertise nothing.
> +	 */
> +	i = aeon_top_speed_idx(phydev->advertising);
> +	if (i < 0)
> +		i = aeon_top_speed_idx(phydev->supported);
> +
> +	if (WARN_ON_ONCE(i < 0))
> +		return -EINVAL;
> +
> +	ret = aeon_set_top_speed(phydev, aeon_top_speeds[i].top_spd);

[Severity: Medium]
This isn't a bug introduced by this patch, but the LED callbacks right
below look like they can index past the end of priv->led_cfg[].

AEON_MAX_LEDS is 5, so the u16 led_cfg[AEON_MAX_LEDS] array that an
earlier patch in this series adds to struct as21xxx_priv has valid
indices 0..4. as21xxx_probe() and as21xxx_led_restore() both loop with
i < AEON_MAX_LEDS. However, as21xxx_led_brightness_set(),
as21xxx_led_hw_is_supported(), as21xxx_led_hw_control_get(),
as21xxx_led_hw_control_set() and as21xxx_led_polarity_set() only bail
out with:

    if (index > AEON_MAX_LEDS)
        return -EINVAL;

of_phy_led() only rejects a reg value above U8_MAX, so an LED node
with reg = <5> gets through. as21xxx_led_brightness_set() and
as21xxx_led_hw_control_set() then store into priv->led_cfg[5], which
is past the end of the devm allocation. as21xxx_led_hw_control_get()
reads from the same slot. In as21xxx_led_polarity_set() the same index
produces a bit outside the five bit
VEND1_GLB_CPU_CTRL_LED_POLARITY_MASK.

This needs a bad DT, so it is not something an unprivileged user can
trigger. It is still a 2 byte heap out of bounds access that KASAN and
UBSAN will flag. The > check itself predates the series. Adding
led_cfg[] is what turns it into a heap overflow.

Should these checks be index >= AEON_MAX_LEDS? Since the series is
already fixing this driver for net, could that go into the patch that
introduces led_cfg[]? The checks are unchanged at the end of the
series.

[Severity: Medium]
Should phydev->advertising be updated to match what the firmware will
actually advertise?

Only the top speed reaches the firmware, which then also advertises every
supported slower speed. phydev->advertising, and the 7.16/7.32 registers
written from it, keep the original mask. For example, with "advertise
2500baseT/Full" the firmware advertises 2500/1000/100, while ethtool shows
only 2500baseT/Full.

The fallback to phydev->supported is also reachable, because
phy_ethtool_ksettings_set() only rejects a completely empty mask. With a
mask that has only non-speed bits, the firmware advertises every speed
while ethtool reports none.

The speed is read from VEND1_SPEED_STATUS. So the link can come up at
1000M while ethtool says 1000M was not advertised.

The commit message says:

    Advertisements that cannot be described this way, i.e. lacking some of
    the slower speeds, are extended to all speeds up to the highest
    advertised one.

That extension only happens in the firmware and never shows up in phylib
state.

A related problem was that phy_resolve_aneg_linkmode() could not resolve a
speed added by the firmware. That is fixed later in the series by "net:
phy: as21xxx: Fix speed and duplex reporting". The advertising mismatch is
still there.

> +	if (ret)
> +		return ret;
> +
> +	ret = phy_set_bits_mmd(phydev, MDIO_MMD_AN, MDIO_CTRL1,
> +			       MDIO_AN_CTRL1_ENABLE);
> +	if (ret)
> +		return ret;
> +
> +	/* Replace genphy_c45_restart_aneg() with a dedicated IPC call since
> +	 * MDIO_AN_CTRL1_RESTART is ignored by the firmware.
> +	 */
> +	return aeon_restart_aneg(phydev);
> +}

[Severity: Medium]
This isn't a bug introduced by this patch, but if MDIO_AN_CTRL1_RESTART is
ignored by the firmware, do the other phylib restart paths have any effect
on this PHY?

The IPC restart can only be reached from as21xxx_config_aneg(). ethtool -r
and EEE advertisement changes still use phy_restart_aneg():

phy_ethtool_nway_reset() / phylink_ethtool_nway_reset()
  phy_restart_aneg()
    genphy_c45_restart_aneg()

genphy_c45_ethtool_set_eee()
  genphy_c45_an_config_eee_aneg()
  phy_restart_aneg()
    genphy_c45_restart_aneg()

phy_driver has no restart hook, so these paths only set the RESTART bit,
which the firmware ignores. The default genphy_c45_config_aneg() path set
the same bit before this patch.

> +
> +static int as21xxx_config_aneg(struct phy_device *phydev)
> +{
> +	int ret;
> +
> +	if (phydev->autoneg == AUTONEG_DISABLE)
> +		return genphy_c45_pma_setup_forced(phydev);
> +
> +	/* The firmware may occasionally reset the C45 advertisement registers,
> +	 * which is then reported as a change and triggers a spurious, but
> +	 * harmless, aneg restart.
> +	 */
> +	ret = genphy_c45_an_config_aneg(phydev);
> +	if (ret < 0)
> +		return ret;
> +
> +	return as21xxx_check_and_restart_aneg(phydev, ret > 0);
> +}

[Severity: High]
Does a change that only adds or removes 1000baseT/Full ever reach the
firmware?

genphy_c45_an_config_aneg() only compares MDIO_AN_ADVERTISE (10/100 and
pause), MDIO_AN_10GBT_CTRL (2.5G/5G/10G) and the EEE advertisement. It
never writes a 1000BASE-T register, and this driver does not write the
C22-mapped MII_CTRL1000 either.

So for a change that only touches 1000M it returns 0. Since AN is already
enabled, as21xxx_check_and_restart_aneg() then returns early:

    if (!restart) {
        ret = phy_read_mmd(phydev, MDIO_MMD_AN, MDIO_CTRL1);
        ...
        if (!(ret & MDIO_AN_CTRL1_ENABLE))
            restart = true;
    }

    if (!restart)
        return 0;

That return comes before aeon_set_top_speed().

For example, starting from the default advertisement:

  ethtool -s ethX advertise 100baseT/Full
    (10GBT_CTRL changes, top speed becomes 100)
  ethtool -s ethX advertise 100baseT/Full 1000baseT/Full
    (7.16 and 7.32 unchanged, firmware keeps advertising only 100M)

The reverse is missed as well. Going from {100Full, 1000Full} to {100Full}
leaves the firmware advertising 1000M.

The driver does not cache the last top speed it sent. Only a spurious
firmware reset of the C45 registers would get the new speed programmed.

Could the target top speed be computed on every call and compared with a
value cached in priv? The IPC update and restart could then be forced
whenever it differs. This code is unchanged at the end of the series.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209-as21xxx-fixes-v2-0-a867366a7806%40collabora.com
