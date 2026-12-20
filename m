Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727540;
	b=dNch2bV1EiJ6IBKDCN94PmG9RsDQE78iv5TzIBYPEsmfCuaQqLBCUcF0UlBroEtCL6ao
	 suK64qY9fbgqxBd/KRy1BubdqlFEQnVLPyb9DKtv4nCEXUWCoWOgRQ0pqRplE1YqZqeNP
	 5ZH6BgLl55R7sPiF1iVAh1IFwtPWvXBVwGNTzq+7UUjzv3VdzFUiP2MWSZBm3ExlKf2oX
	 M3kiuUbSDFJ8vt1H61cD/cAUrCkVCfwdlgGV1Bhzvn6OZTqmDlYdeX8C0KqVOUlf1xlrb
	 HEUVxZmg3M5mS6rH8PORHE949Mfki/ykcnlAaMt1TtqDar4+BdPSN7k2d558HqlNLEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727540;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=slAjS56+dCnuJ7i0sXZqQtiSOwEMqJoN7SDJUd9BD+Q=;
	b=1bOvVqID87y5c/aOff6P237lGzA30Wstbpe1DPaJ9aS5ZeP3cPkr2asspLoNiqfnrOH0
	 9gpbBepWQjtASk1HxLnG9YXIf+cGhX/SDPZ6HujjvQHiX3G7lJy7+IF/naG0bgIlvMLSl
	 9t7PjC4HmEFInGnvVcEnIb/4yZWH4hguIWxT+g2WvQIuT7D+tEE6IbtUPa48LqsGNkbUe
	 eJ0thPNreqvcq07YmSVFdIenVVkxRxLgV/ImkyIp3ASpXtqAyytA2UH+g1599KT0jefPF
	 yMVQAN6fg1RS/Yp5gf5ZL22BnbsD9ih2o/uytj/ld0ruie3Y0QStgD6FR1wBjYri+QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="io65olq/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 346BC606A334
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:45:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=io65olq/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 149031F000DB;
	Sun, 20 Dec 2026 00:45:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727539;
	bh=slAjS56+dCnuJ7i0sXZqQtiSOwEMqJoN7SDJUd9BD+Q=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=io65olq/8DCYnLKqFsP5fn2niyKxFFFz5bnBY6HwpvV4TX9hVoa56edPPu2dJ9vo+
	 raLzvr0rPuM8YbkIHFJlqMAf2GIhjfssVuod/Rz0HhCWK8gNFenDhBNa2L2EbhiKtt
	 tUKjYGWYM5/tboprdW2ZQUVjv4n0jXVFsJBGxmKr2+WCDTx1mhVMjk4Mam+zyeiek9
	 ZM+KTFEKpuNfRG5HpRqS61k6twpo/R/tvoF+9jdR+7JqikomTVkiVBNYcK2prrZfR+
	 t9emtJIf0/YSlDm9n38qOuYQKZx1lYlufMgZTDAU8ZPVliCE49CrAU5u5AaN/1MAYV
	 t6rYdQAVMjiAQ==
Subject: Re: [PATCH net-next v5 3/7] net: phy: broadcom: Propagate shadow
 register read errors
From: netdev-bot+sashiko@kernel.org
To: florian.fainelli@broadcom.com
Cc: netdev@vger.kernel.org, nb@tipi-net.de,
 bcm-kernel-feedback-list@broadcom.com, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, richardcochran@gmail.com,
 michael@walle.cc, jonathan.lemon@gmail.com
Date: Sun, 20 Dec 2026 00:45:38 +0000
Message-ID: <179772753859.3147.17378940376327355663@kernel.org>
In-Reply-To: <20261217173525.2300801-4-florian.fainelli@broadcom.com>
References: <20261217173525.2300801-4-florian.fainelli@broadcom.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete.
- [Low] The commit fixes a real defect but has no Fixes: tag.

--

net: phy: broadcom: Propagate shadow register read errors

This commit makes bcm_phy_read_shadow() check the return value of both
the shadow select phy_write() and the following phy_read(). It returns
the negative errno instead of masking it with MII_BCM54XX_SHD_DATA(),
so callers checking for "< 0" can now see MDIO errors.

> diff --git a/drivers/net/phy/bcm-phy-lib.c b/drivers/net/phy/bcm-phy-lib.c
> index 4daafe2467942..a8f01e3b465d8 100644
> --- a/drivers/net/phy/bcm-phy-lib.c
> +++ b/drivers/net/phy/bcm-phy-lib.c
> @@ -241,8 +241,17 @@ EXPORT_SYMBOL_GPL(bcm_phy_handle_interrupt);
>  
>  int bcm_phy_read_shadow(struct phy_device *phydev, u16 shadow)
>  {
> -	phy_write(phydev, MII_BCM54XX_SHD, MII_BCM54XX_SHD_VAL(shadow));
> -	return MII_BCM54XX_SHD_DATA(phy_read(phydev, MII_BCM54XX_SHD));

[Severity: Low]
Should this have a Fixes: tag?

Before this change, an MDIO failure here returned 0x3fb. Callers that
check "< 0", such as the SHD_MODE, SCR3 and APD users in broadcom.c and
bcm-phy-lib.c, then wrote that value back into PHY configuration
registers.

git blame puts both of these removed lines in:

a1cba5613edf ("net: phy: Add Broadcom phy library for common interfaces")

That commit moved existing broadcom code into bcm-phy-lib.c, so the
pattern may be older still.

Other fixes in this series carry Fixes: tags, for example "net: phy:
broadcom: Report failed ECD pairs as unspecified". Without one, stable
tooling may not pick this patch up.

> +	int ret;
> +
> +	ret = phy_write(phydev, MII_BCM54XX_SHD, MII_BCM54XX_SHD_VAL(shadow));
> +	if (ret < 0)
> +		return ret;
> +
> +	ret = phy_read(phydev, MII_BCM54XX_SHD);
> +	if (ret < 0)
> +		return ret;
> +
> +	return MII_BCM54XX_SHD_DATA(ret);

[Severity: High]
Two callers still turn the new negative return into a plausible register
value. Is the fix complete without updating them as well?

bcm54xx_config_clock_delay() in drivers/net/phy/broadcom.c doesn't check
the return value:

    val = bcm_phy_read_shadow(phydev, BCM54810_SHD_CLK_CTL);
    if (phydev->interface == PHY_INTERFACE_MODE_RGMII ||
        phydev->interface == PHY_INTERFACE_MODE_RGMII_RXID) {
        val &= ~BCM54810_SHD_CLK_CTL_GTXCLK_EN;
    }
    ...
    rc = bcm_phy_write_shadow(phydev, BCM54810_SHD_CLK_CTL, val);

bcm_phy_downshift_set() in drivers/net/phy/bcm-phy-lib.c doesn't check
it either. The earlier bcm54xx_auxctl_read() in the same function is
checked:

    val = bcm_phy_read_shadow(phydev, BCM54XX_SHD_SCR2);
    val &= ~(BCM54XX_SHD_SCR2_WSPD_RTRY_LMT_MASK <<
             BCM54XX_SHD_SCR2_WSPD_RTRY_LMT_SHIFT |
             BCM54XX_SHD_SCR2_WSPD_RTRY_DIS);
    ...
    return bcm_phy_write_shadow(phydev, BCM54XX_SHD_SCR2, val);

bcm_phy_write_shadow() takes a u16 val and applies the same mask:

    return phy_write(phydev, MII_BCM54XX_SHD,
                     MII_BCM54XX_SHD_WRITE |
                     MII_BCM54XX_SHD_VAL(shadow) |
                     MII_BCM54XX_SHD_DATA(val));

So -EIO still becomes 0x3fb plus the caller's bit changes. The masking
now just happens on the write side.

After a transient read failure the write can still succeed. The RGMII
TX clock delay register or the Spare Control 2 wirespeed retry register
then gets a value derived from the errno, and both functions return
success.

bcm54xx_config_clock_delay() runs from config_init for BCM54210E,
BCM54612E, BCM50610/M and other RGMII PHYs. bcm_phy_downshift_set() is
reached from the ETHTOOL_PHY_DOWNSHIFT tunable.

All the other callers of bcm_phy_read_shadow() already check "< 0".
Later patches in the series don't change either of these two sites.

Would adding a check after both reads close the gap?

    if (val < 0)
        return val;

>  }
>  EXPORT_SYMBOL_GPL(bcm_phy_read_shadow);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217173525.2300801-1-florian.fainelli%40broadcom.com
