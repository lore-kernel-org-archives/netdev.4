Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797141143;
	b=jhmxhrJq3d2Po114Cj7uI27FJtjJNjxb/CL2gfIkzpj/QlFbzqgwTlxEHcKkiqUDwKOP
	 HxMJsGtG62DwoQhwDiBDTPsqJr3hnmHbl5bZyEc1KQ1AIzNUnlE7CH+YlmKPV7Lk5bo9Y
	 8Gn+VoSuyKCSI0n4MI23GEg91G/p3sO3jU481+X3v/zmDrfJlcI0NtPbPodo7NDb+zTHN
	 Iu2wvMiY9cArRK76K4RPBHtVX0VpG4nTQVfG9dP5abfQNokZifhisGZVD84Qfkid59PVf
	 gWAaF/Vx4WfVo8lOBAzyLUs27hBOoVsZtSrDowhrb+gog9WETPDPrn8PqOWuqAlAAYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797141143;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=pkk/ukhqgKErQgGzLRu+yRVXV50N0TF/cYOiAKQmi2g=;
	b=0kqbLWEYC68wrnnsMCKSf5PmikSo/Og2DAKJOpyop4UT/1U7xWZFyussGOFAtXy7uILJ
	 7cQFftY+JUk+9IRGYapMFdo1Vyq23k2CzJo4iW7GL4w4G73TipKhRqGhMgbRYycTaQHvR
	 mloLzu2aZITmzGnxTlWeZ4SymjDRYb0Pvqmnl4O7RUKcLwFDFOaiGbXR7rQouCLzkliPI
	 owjVUGrVik+QZag85ReZ4WaXRMAj297kjdkZy/wOaLCLdSBGI7H9QWWSnWIgLIMi6E5kD
	 6JQh3TENmcatfgRMmQlCmp+sAEfg/0CdFQ1ewVYA6y27EKduyUq17qoDxWxV00GPKwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B828Y1DM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E34B606A32C
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 05:52:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B828Y1DM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95A8F1F00936;
	Sun, 13 Dec 2026 05:52:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797141143;
	bh=pkk/ukhqgKErQgGzLRu+yRVXV50N0TF/cYOiAKQmi2g=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=B828Y1DMoPChKTpOnYukJTWnZ4OX60Osh6L0NJTIkyDkgC5E2mTsfsuKSQCUdXv9C
	 EGRFvLlaLPx8DnVl0UAsnAh2TxqH6D53RyUpG7dUjZC//yNDpIyF3baKPa6HOtJDBD
	 Tbb9t64y36t6fopLAIuhnao6EBn1UpASgrJpkM/LhZRzm+lvhLuCqMuJjNRGuu4ngN
	 hop8jcpUCK22Og4148pbK8AuNIPzNAEXuIMqdRQIEFXcSpL6DqRuObDM7JvST0Jp8L
	 eP3AimAxdRKRHI8hikf2/Zp2jnagS5pYj4yx73xbIu8Unnin0XQweDnRp9MhENn23B
	 7gwS3xqJYa9rA==
Subject: Re: [PATCH net v2 08/11] net: phy: as21xxx: Remove unsupported 10/100
 link modes
From: netdev-bot+sashiko@kernel.org
To: cristian.ciocaltea@collabora.com
Cc: ansuelsmth@gmail.com, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, kernel@collabora.com,
 netdev@vger.kernel.org
Date: Sun, 13 Dec 2026 05:52:22 +0000
Message-ID: <179714114212.3136.6596369181337238653@kernel.org>
In-Reply-To: <20261209-as21xxx-fixes-v2-8-a867366a7806@collabora.com>
References: <20261209-as21xxx-fixes-v2-8-a867366a7806@collabora.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message gives one reason for the change: the
  firmware never advertises 10baseT/Half, 10baseT/Full or 100baseT/Half…

--

net: phy: as21xxx: Remove unsupported 10/100 link modes

This commit clears 10baseT/Half, 10baseT/Full and 100baseT/Half from
phydev->supported in as21xxx_get_features(). It does this after calling
genphy_c45_pma_read_abilities(). The reason given is that the AS21xxx
firmware never advertises these modes during auto-negotiation.

> diff --git a/drivers/net/phy/as21xxx.c b/drivers/net/phy/as21xxx.c
> index 735957ec9e062..8adcdb0b19aab 100644
> --- a/drivers/net/phy/as21xxx.c
> +++ b/drivers/net/phy/as21xxx.c
> @@ -659,9 +659,23 @@ static int as21xxx_probe(struct phy_device *phydev)
>  
>  static int as21xxx_get_features(struct phy_device *phydev)
>  {
> +	int ret;
> +
>  	linkmode_set_bit(ETHTOOL_LINK_MODE_TP_BIT, phydev->supported);
>  
> -	return genphy_c45_pma_read_abilities(phydev);
> +	ret = genphy_c45_pma_read_abilities(phydev);
> +	if (ret)
> +		return ret;
> +
> +	/* The PHY supports neither 10BASE-T nor half duplex */
> +	linkmode_clear_bit(ETHTOOL_LINK_MODE_10baseT_Half_BIT,
> +			   phydev->supported);
> +	linkmode_clear_bit(ETHTOOL_LINK_MODE_10baseT_Full_BIT,
> +			   phydev->supported);
> +	linkmode_clear_bit(ETHTOOL_LINK_MODE_100baseT_Half_BIT,
> +			   phydev->supported);
> +
> +	return 0;
>  }

[Severity: Medium]

The commit message only talks about what the firmware advertises during
auto-negotiation. Removing these bits from phydev->supported also changes
forced (autoneg off) operation. Is that intended?

Take a request like "ethtool -s ethX speed 10 duplex full autoneg off".
phy_ethtool_ksettings_set() only checks that the forced speed is 10, 100
or 1000, so it accepts the request.

Phylink MACs behave the same way. When a PHY is attached,
phylink_ethtool_ksettings_set() hands off to phy_ethtool_ksettings_set()
before it does its own lookup against pl->supported.

The request then goes through:

_phy_start_aneg()
  phy_sanitize_settings()
    phy_caps_lookup(SPEED_10, DUPLEX_FULL, phydev->supported, false)

With no 10M mode left in supported, no entry has speed <= 10.
phy_caps_lookup() then falls back to last, the slowest supported entry,
which is 100/Full:

	if (!match && !exact)
		match = last;

phy_sanitize_settings() then sets phydev->speed to 100, and
genphy_c45_pma_setup_forced() programs 100M. Would a user who asks for
forced 10M now get 100M without any error?

Before this patch, forced 10M stayed available as long as the PMA reported
MDIO_PMA_EXTABLE_10BT. An earlier patch in this series, "net: phy:
as21xxx: Correct the 10M speed status value", fixed the 10M decode in
as21xxx_read_status(). That fix was based on the PHY reporting 0x40 for a
forced 10M link:

	case VEND1_SPEED_10:
		phydev->speed = SPEED_10;
		phydev->duplex = DUPLEX_FULL;
		break;

After this change, that decode in as21xxx_read_status() looks
unreachable, and so does its later form in as21xxx_read_speed(). The later
patch "net: phy: as21xxx: Configure autoneg advertisement via IPC" adds an
IPC_CU_AN_TOP_SPD_10 entry to aeon_top_speeds[], and that entry would be
unused as well.

If the hardware cannot do 10BASE-T at all, could the commit message say
so? It would also help to explain why the earlier 10M status fix was
needed.

If the hardware can do forced 10M, does this patch remove a working mode
based only on the auto-negotiation behaviour?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209-as21xxx-fixes-v2-0-a867366a7806%40collabora.com
