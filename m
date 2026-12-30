Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798596495;
	b=4F9Zcl1W6E+fiuAiWkOR3ZU1iTgxfHnDQJORvtrD8ghiPWg4vZTv5+gxTS1wtTw6l+4j
	 V4uA2RcxycgAvgiLMHsCDmUMS+6s7o28swpXZEAMQ//moG966ViawJT7LKU7CtcMwnn8H
	 GDmpOJVNZDgO5+dF0kj+gveNxx4sKbwF7KzK3bkCXEWlQgyLkHZo/yUSUTbBA2PcSug3c
	 WkF8SVmptx8JHASoJ6+wvkY4ps3i2OCjDINXCulpmur6nY5PY/K5UAm5vPSV3jPgNIwHl
	 /3iSIlY9ftSgPm9CKL4KpP+L5zB+KWKxxjkPH/qEtlNQTz1SkuVDuiAe9Ji47ribLKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798596495;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=/Mr1oQyUnkVKNR6bEUkbKdsOqYjy43mV0UDN620KceU=;
	b=G6M2zzA9AVfiIA51AuZU1Mdr/aabcLMWkaxPlIDbtLizr6W8CNbPJlsGSV1ncDAy0ZQo
	 BHfLCYqD262n/eJQHdNaOXZYO5PUP16xlVQcME+kvRPD34SH5KQlgsMMByz6prgNNjVO3
	 VrvGeQ90LAnYzjPW4EWyoDhfNMHFPUbhteCWH9niFCgvpGjU38AqRYTvvewteiodUl0Ne
	 YqvjtiQz8xNqpoNMNELV96eMdT1M0saamGT70H5k0LIHDMnGPgi+9O1YwoDRE7Q9hTRe3
	 f2/iDE177S8cK245VwJWGL850jGMuLE5DNq9rpDOz5qFV/9IBMfzx7Y4u/nLt5EET/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gFY55+df;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C91C606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 02:08:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gFY55+df
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DC461F000D9;
	Wed, 30 Dec 2026 02:08:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798596494;
	bh=/Mr1oQyUnkVKNR6bEUkbKdsOqYjy43mV0UDN620KceU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=gFY55+df6BBI8ROUzFDDhFrbSBGgV7bO3CHPpFaIAuNpKOxMwLyeqHzw/rdLR0xtk
	 hJHregZ+uE7i6JQ7xZtGEqkK4LTmzMf0XtQbHXOvXZPygwjhwMLgj1ePes8j2I3f0R
	 gqEHRzCEVtUV4ikt148KBIBIx/rsc4iw9gT8Qm8zYNjHaXyr98YGW+6knf30vmYVQG
	 HVR1F2w68x7H+htks2pHTRJij6T0N52GgMJiLJwR15r/7tbBCgRITJqDLHQRf0PObG
	 N12Xwji02/aCGmdGHa+LYZHdRYTgDb2gr+xRMAmSL1y3UR1aCDZI9cz8oQkvuJ5lt8
	 afhL6MANTHmKw==
Subject: Re: [PATCH net 1/3] Revert "net: pcs: xpcs: add ANRESTART support for
 SGMII link recovery"
From: netdev-bot+sashiko@kernel.org
To: coiaprant@gmail.com
Cc: netdev@vger.kernel.org, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, heiko@sntech.de,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 florian.bezdeka@siemens.com
Date: Wed, 30 Dec 2026 02:08:13 +0000
Message-ID: <179859649366.2435140.14773955517789754097@kernel.org>
In-Reply-To: <20261226015110.3693417-1-coiaprant@gmail.com>
References: <20261226015110.3693417-1-coiaprant@gmail.com>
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

Critical: 0 · High: 0 · Medium: 2 · Low: 1 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] At this commit, the revert removes both BMCR_ANRESTART
  triggers (in xpcs_config_aneg_c37_sgmii() and…
- [Medium] The commit message gives two causes for the regression.
- [Low] The revert drops the error check on the xpcs_write() that clears
  DW_VR_MII_AN_INTR_STS in xpcs_get_state_c37_sgmii() (line 1102).

Pre-existing issues:
- [Low] This problem wasn't introduced by this patch, but the comment
  block in xpcs_config_aneg_c37_sgmii() describes only MAC-side SGMII…

--

Revert "net: pcs: xpcs: add ANRESTART support for SGMII link recovery"

This reverts e42329945d16, which cleared the AN status and restarted SGMII
in-band AN both when the PCS was configured and on link-down polls. The
restart was reported to break link detection on Intel mGbE with an SGMII PHY
behind the XPCS. The commit message says the RK3568 problem it worked around
is now fixed by keeping PCLK_XPCS enabled.

Link: https://lore.kernel.org/all/DNRC2FBY4452.2BZXRJMCL6CTI@siemens.com/

> diff --git a/drivers/net/pcs/pcs-xpcs.c b/drivers/net/pcs/pcs-xpcs.c
> index dfdbde37538d4..a1f7817b571a1 100644
> --- a/drivers/net/pcs/pcs-xpcs.c
> +++ b/drivers/net/pcs/pcs-xpcs.c

[ ... ]

> @@ -775,14 +773,7 @@ static int xpcs_config_aneg_c37_sgmii(struct dw_xpcs *xpcs,
>  	 *	 SR_MII_AN_ADV. MAC side SGMII receives AN Tx Config from
>  	 *	 PHY about the link state change after C28 AN is completed
>  	 *	 between PHY and Link Partner. There is also no need to
> -	 *	 trigger AN restart for MAC-side SGMII on most devices.

[ ... ]

> +	 *	 trigger AN restart for MAC-side SGMII.
>  	 */

[Severity: Low]
This isn't a bug introduced by this patch, but could the comment block in
xpcs_config_aneg_c37_sgmii() also cover the PHY-side SGMII case?

The comment lists TX_CONFIG = 0b (MAC side SGMII) as the setting, and uses
that to explain why SR_MII_AN_ADV and an AN restart are not needed.

For WX_TXGBE_XPCS_PMA_10G_ID, the same function in
drivers/net/pcs/pcs-xpcs.c programs the opposite value:

	/* Hardware requires it to be PHY side SGMII */
	tx_conf = DW_VR_MII_TX_CONFIG_PHY_SIDE_SGMII;

The comment gives no guidance for that configuration.

[ ... ]

> @@ -829,14 +820,9 @@ static int xpcs_config_aneg_c37_sgmii(struct dw_xpcs *xpcs,
>  	if (ret < 0)
>  		return ret;
>  
> -	/* Clear CL37 AN complete status */
> -	ret = xpcs_write(xpcs, MDIO_MMD_VEND2, DW_VR_MII_AN_INTR_STS, 0);
> -	if (ret < 0)
> -		return ret;
> -
>  	if (neg_mode == PHYLINK_PCS_NEG_INBAND_ENABLED)
>  		ret = xpcs_write(xpcs, MDIO_MMD_VEND2, MII_BMCR,
> -				 mdio_ctrl | BMCR_ANENABLE | BMCR_ANRESTART);
> +				 mdio_ctrl | BMCR_ANENABLE);

[Severity: Medium]
Can this regress SGMII link bring-up and recovery on RK3568 for a tree that
stops at this commit?

The commit message says:

  The real root cause has since been fixed by keeping PCLK_XPCS enabled
  unconditionally

At this point in the series, the CSR clock still appears to be gated by
runtime PM. In drivers/net/pcs/pcs-xpcs-rk.c, xpcs_rk_init_clk() gets the
clock without enabling it and marks the device suspended:

	pxpcs->csr_clk = devm_clk_get(dev, "csr");
	...
	pm_runtime_set_suspended(dev);

xpcs_rk_read_reg() and xpcs_rk_write_reg() hold a runtime PM reference only
for a single access, and the suspend callback turns the clock off:

xpcs_rk_pm_runtime_suspend()
	clk_disable_unprepare(pxpcs->csr_clk);

By the analysis in the commit message, an SGMII config word that arrives
between polls would then not be latched.

This patch removes the restarts from both xpcs_config_aneg_c37_sgmii() and
xpcs_get_state_c37_sgmii(). phylink_pcs_an_restart() only covers 802.3z
modes, so nothing else restarts AN for SGMII.

The later patch in this series, "net: pcs: xpcs: rockchip: keep CSR clock
always on", closes the gap. That leaves bisection, or a backport of this
revert without that patch.

Could the clock patch be placed before this revert?

>  
>  	return ret;
>  }
> @@ -1111,18 +1097,9 @@ static int xpcs_get_state_c37_sgmii(struct dw_xpcs *xpcs,
>  		return 0;
>  	}
>  
> -	if (state->an_complete) {
> -		/* Clear AN complete status or interrupt */
> -		ret = xpcs_write(xpcs, MDIO_MMD_VEND2, DW_VR_MII_AN_INTR_STS, 0);
> -		if (ret < 0)
> -			return ret;
> -
> -		/* Initiate the next round of AN */
> -		ret = xpcs_modify(xpcs, MDIO_MMD_VEND2, MII_BMCR, BMCR_ANRESTART,
> -				  BMCR_ANRESTART);
> -		if (ret < 0)
> -			return ret;
> -	}
> +	/* Clear AN complete status or interrupt */
> +	if (state->an_complete)
> +		xpcs_write(xpcs, MDIO_MMD_VEND2, DW_VR_MII_AN_INTR_STS, 0);

[Severity: Medium]
Is the second cause described in the commit message still present after this
revert? The commit message says:

  a link-up result can land between the read and the clear, so it can be
  cleared before it is ever seen

The restored code in xpcs_get_state_c37_sgmii() still reads the register,
then writes 0 to all of it based on that earlier snapshot:

	ret = xpcs_read(xpcs, MDIO_MMD_VEND2, DW_VR_MII_AN_INTR_STS);
	...
	if (state->an_complete)
		xpcs_write(xpcs, MDIO_MMD_VEND2, DW_VR_MII_AN_INTR_STS, 0);

If the snapshot has ANCMPLT set with link down, and the link-up config word
from the PHY is latched before the write, can the write discard the new link,
speed and duplex bits?

This depends on whether writing 0 clears those status bits as well as
ANCMPLT, which the commit message implies but the code does not show.

The second phylink_mac_pcs_get_state() call in phylink_resolve() runs after
the clear, so it would not see the lost result. By the reasoning in the
commit message, the link could then stay down until the cable is replugged.

Only the BMCR_ANRESTART after the clear is removed here, and this code is
unchanged at the end of the series.

Could the clear be skipped when xpcs->pcs.poll is true? Another option is to
clear only the ANCMPLT bit, as xpcs_get_state_c37_1000basex() does, if the
hardware preserves the other bits:

	an_intr &= ~DW_VR_MII_AN_STS_C37_ANCMPLT_INTR;
	xpcs_write(xpcs, MDIO_MMD_VEND2, DW_VR_MII_AN_INTR_STS, an_intr);

Otherwise, could the commit message say that this window remains?

[Severity: Low]
Could the error check on this xpcs_write() be kept while still dropping the
AN restart?

If the write to DW_VR_MII_AN_INTR_STS fails, for example with -EBUSY from
stmmac_mdio_wait() on an MDIO timeout, xpcs_get_state_c37_sgmii() now ignores
the error and returns 0.

The caller, xpcs_get_state() in drivers/net/pcs/pcs-xpcs.c, only logs when
the helper returns nonzero:

	ret = xpcs_get_state_c37_sgmii(xpcs, state);
	if (ret)
		dev_err(&xpcs->mdiodev->dev, "%s returned %pe\n",
			"xpcs_get_state_c37_sgmii", ERR_PTR(ret));

ANCMPLT may then stay latched with no message. Before this patch, the error
was returned and logged.

>  
>  	return 0;
>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261226015110.3693417-1-coiaprant%40gmail.com
