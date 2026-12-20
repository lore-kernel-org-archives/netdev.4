Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727538;
	b=sMzJ5dkySS2gK8kjcypHab8ubZp/xxOr6pUoDlE7aY7aKQ5mjtwnVV6lhKMgTWaVZuio
	 /JSqRC+WJp9DiLqJuW0zf03f1Jfzo5V/GwG28JvNAymI8EpM8/xiZarISZFaW6/8gj0Oi
	 q8DODbzBxOsRCugPNpzkqMwJ45x5XGlbSSi6Nj5oIjmjMDPfaA02jReoVujJ+DuXYs9vt
	 3vo1vqA24nvpeEpRg6du8JgwntEE7dJ0dCTHj3ff3ia+5iYOVqGt3u/W5aCjWUrqFhP7d
	 Ys/JBJtoF9n1gTOJBNVlytRwfIDD/P3djyzq0eJd9ZOs5F6Q8WLyjj241UKiWTB+fKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727538;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=fPqTZqLrkA3BiXooq72WNgeSRsP7eBnZPm17xDY8eLc=;
	b=HnDc+uvZfNDUHPsNlV+HTeYOrp4sZpEFFiK5zGlqVyevcNKELjyRxaT6i+vVi0YWiPxR
	 zS2sEnlHSIVGiw17DhMRiGkcrAc+0pATXgJXvoURvQy3kMKjd09Q9e9hArm4XTDgwXneZ
	 WHXwL7bcf96Drjpa6OaaNxWn9JFpsjiThs+rg2q4YbBTLZKAMeP8ap3th6xHdMN+UNZc7
	 iOFbM5w1B6qDXq+1ZeaJC+8jHuZjBl/FU4X7NThAmr8MTf4d2B1x4enNT1IbAQgcVP0Hd
	 oaZQTVSLAHzKaMQmyVWYDzk6uBRo5czbdg8IkDcgta54rvjpSzpOU5I0PooFwCsVXkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ccOkTkCd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DEE8606A32F
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:45:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ccOkTkCd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5CCF1F000D9;
	Sun, 20 Dec 2026 00:45:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727538;
	bh=fPqTZqLrkA3BiXooq72WNgeSRsP7eBnZPm17xDY8eLc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ccOkTkCdupDQgC3Oqh0vL/1PO5k1qWtLBanEJHha9EqKcoP/8SxiqtrrgdnvYlkI5
	 RGj9YBhDSky12eLt5TH4/taW9gFS87McxsAgalMPzA3udZKVZcWAbgx3w8A61Lr4ny
	 xbnXfRzU92APJ/3MZ+WrDtFXpTAw+aOwspDmQZWpp+krCDK9rl0PPudreRa7UiLRcj
	 JF3RJb2ehLN+EiX2bB90JW+lnL2KBFcOaTFDahqTyAXLekbUKCSruWkwBrOhP+EQIJ
	 UNZ3MWPeZduJ1cZ2fCurSkfvz0APvNyQJQW0p+s3zyOOshtggOtAwQ9LsN6lrbhOPV
	 TE6ajnsv0AbRg==
Subject: Re: [PATCH net-next v5 1/7] net: phy: broadcom: Report failed ECD
 pairs as unspecified
From: netdev-bot+sashiko@kernel.org
To: florian.fainelli@broadcom.com
Cc: netdev@vger.kernel.org, nb@tipi-net.de,
 bcm-kernel-feedback-list@broadcom.com, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, richardcochran@gmail.com,
 michael@walle.cc, jonathan.lemon@gmail.com
Date: Sun, 20 Dec 2026 00:45:37 +0000
Message-ID: <179772753720.3147.11410551233177660431@kernel.org>
In-Reply-To: <20261217173525.2300801-2-florian.fainelli@broadcom.com>
References: <20261217173525.2300801-2-florian.fainelli@broadcom.com>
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

- [Low] Besides the 0x47ae fix, the patch changes what happens when a
  length-register MDIO read fails, and the commit message does not…

--

net: phy: broadcom: Report failed ECD pairs as unspecified

When an ECD measurement fails, the engine leaves the saturated value
0x47ae in the pair's length register. This patch reports such pairs as
unspecified and leaves out the fault length. The length register is now
read for every pair, and a distance is only reported for OPEN and SHORT
results.

> diff --git a/drivers/net/phy/bcm-phy-lib.c b/drivers/net/phy/bcm-phy-lib.c
> index b64beade8dd93..28f7d4cb85913 100644
> --- a/drivers/net/phy/bcm-phy-lib.c
> +++ b/drivers/net/phy/bcm-phy-lib.c
> @@ -722,19 +722,31 @@ static bool bcm_phy_distance_valid(int result)
>  	return false;
>  }
>  
> -static int bcm_phy_report_length(struct phy_device *phydev, int pair)
> +static int bcm_phy_cable_test_report_pair(struct phy_device *phydev,
> +					  u8 pair, int fault)
>  {
> -	int val;
> +	int code = bcm_phy_cable_test_report_trans(fault);
> +	int len;
>  
> -	val = __bcm_phy_read_exp(phydev,
> +	len = __bcm_phy_read_exp(phydev,
>  				 BCM54XX_EXP_ECD_PAIR_A_LENGTH_RESULTS + pair);
> -	if (val < 0)
> -		return val;
> +	if (len < 0)
> +		return len;

[ ... ]

> @@ -772,23 +784,22 @@ static int _bcm_phy_cable_test_get_status(struct phy_device *phydev,
>  	pair_c = FIELD_GET(BCM54XX_ECD_FAULT_TYPE_PAIR_C_MASK, ret);
>  	pair_d = FIELD_GET(BCM54XX_ECD_FAULT_TYPE_PAIR_D_MASK, ret);
>  
> -	ethnl_cable_test_result(phydev, ETHTOOL_A_CABLE_PAIR_A,
> -				bcm_phy_cable_test_report_trans(pair_a));
> -	ethnl_cable_test_result(phydev, ETHTOOL_A_CABLE_PAIR_B,
> -				bcm_phy_cable_test_report_trans(pair_b));
> -	ethnl_cable_test_result(phydev, ETHTOOL_A_CABLE_PAIR_C,
> -				bcm_phy_cable_test_report_trans(pair_c));
> -	ethnl_cable_test_result(phydev, ETHTOOL_A_CABLE_PAIR_D,
> -				bcm_phy_cable_test_report_trans(pair_d));
> -
> -	if (bcm_phy_distance_valid(pair_a))
> -		bcm_phy_report_length(phydev, 0);
> -	if (bcm_phy_distance_valid(pair_b))
> -		bcm_phy_report_length(phydev, 1);
> -	if (bcm_phy_distance_valid(pair_c))
> -		bcm_phy_report_length(phydev, 2);
> -	if (bcm_phy_distance_valid(pair_d))
> -		bcm_phy_report_length(phydev, 3);
> +	ret = bcm_phy_cable_test_report_pair(phydev, ETHTOOL_A_CABLE_PAIR_A,
> +					     pair_a);
> +	if (ret)
> +		goto out;
> +	ret = bcm_phy_cable_test_report_pair(phydev, ETHTOOL_A_CABLE_PAIR_B,
> +					     pair_b);
> +	if (ret)
> +		goto out;
> +	ret = bcm_phy_cable_test_report_pair(phydev, ETHTOOL_A_CABLE_PAIR_C,
> +					     pair_c);
> +	if (ret)
> +		goto out;
> +	ret = bcm_phy_cable_test_report_pair(phydev, ETHTOOL_A_CABLE_PAIR_D,
> +					     pair_d);
> +	if (ret)
> +		goto out;
>  
>  	ret = 0;
>  	*finished = true;

[Severity: Low]
Is this change to error handling intended? The commit message does not
mention it.

Before this patch, _bcm_phy_cable_test_get_status() ignored the return
value of bcm_phy_report_length(). The length register was only read for
pairs where bcm_phy_distance_valid() was true. If that read failed, only
that one length was lost. All four pair results were still reported and
*finished was set to true.

Now bcm_phy_cable_test_report_pair() reads the length register for every
pair, including OK, INVALID and BUSY pairs. Any MDIO read error makes
_bcm_phy_cable_test_get_status() jump to out. At that point the results
for the earlier pairs are already in phydev->skb, and *finished = true
never runs.

phy_state_machine() then handles the non-zero return:

	case PHY_CABLETEST:
		err = phydev->drv->cable_test_get_status(phydev, &finished);
		if (err) {
			phy_abort_cable_test(phydev);

phy_abort_cable_test() calls ethnl_cable_test_finished(). That closes the
nest and multicasts the partial message. It then calls phy_init_hw().

So if one length read fails, can userspace get a completed cable test
notification that covers only some of the pairs, followed by a PHY
re-init? This includes a failed read of an OK pair's length register,
which the old code never read.

Would it work to read all four length registers before the first call to
ethnl_cable_test_result()? If not, could the commit message at least
mention the new error propagation, since the patch carries a Fixes tag?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217173525.2300801-1-florian.fainelli%40broadcom.com
