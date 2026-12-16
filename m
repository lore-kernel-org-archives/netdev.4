Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797464238;
	b=0PzGbBm+xXySyuSJO9EaOUYGlSCwutWrfttWWPuejssAbhjMTXBztZ52FQXDnmtOSt9I
	 5X1tMCT5BPLHZzxkkUFCsYe/cTZgZZnQfvtAUum5j+gsnJCpaMrJG7/DIeN7MANDnCs5O
	 Jups3ocT8cDM529L68LbnOR27i17AGkytOgh5lslE/V79fuqIfXAYMqDuOyUvf3KBxfKD
	 zanS4VUfFFd90vD/svdGSkjW0frdZIq5I4Zzwb3i14Ud+UPZgBOfT5hLophufIvQ39Qok
	 dpdMKX7AAgs5l6DetWTrwBZbWoSDZoU0WPMuwdimJqqTnmAb/kcXRPv75yjKjs353cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797464238;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sh6n8Rym5uBR+wXL0hgEcQcQv8q5lpxImnSBc2kJjM8=;
	b=QUpJX6ojVkfxtkPT/6Me4M9o3Mm4SCe9m/7DG8XFrDbxk/eXV+sRwfisT4b0H1FVLcsp
	 lsIUNZyba6X0kwMPGAPfUrxW8TTz4KlWPzeVrWDCJa6XemBPA32E6/Veqvwh6iNtCZyC/
	 Qoir69596MsGiIrguGXdf+nNNhQTqxIgrTU6WoQY3ImiETv/iyC/KsysiJgKmbCglfluI
	 86/NMd82QilOUEw+/qaF5nNgQYFxFUts81hE0cOgmQWxA8a4oG1zwmaXGQMS4rcBAZM/M
	 KDYjchyJFPJRZNauu/plO5cm6BcEKZ5O7pzg5U3YBsRJV5+U9DtjIvZvcwK76dMmclQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X7zp6y0R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F82C606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 23:37:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X7zp6y0R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E442F1F00936;
	Wed, 16 Dec 2026 23:37:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797464238;
	bh=sh6n8Rym5uBR+wXL0hgEcQcQv8q5lpxImnSBc2kJjM8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=X7zp6y0RQIPhIqRz90OPCV9au8ERdsmHp87WGDHCOpWNlRyKNYE8fULyv9Jke8fBE
	 iBWZ7uYTElK/mUuUXZXjAEC7XHHRylIs9gwbV+lVTI92FjUPKzE/2MZEZWUglcHe8w
	 7mO63zN0uukqMAixWJltfbmz2WmO4gpaI84AY7/4FQQKn6N/5X/xsnsoIvyx+1vLIG
	 Ct9qcXpT+Wp0296wZ7UchhWnCId8e3Kyxh8AZyHwM3VIM/P6iuOotfZnfd1dNNcDwz
	 g9kQeGFL30toziVyC5oE7ZGFeQLQNlBnp3DA8fh5fQ8phDa3olupKSCZi8v3F60tmc
	 kW7R7G20n9LFw==
Subject: Re: [PATCH net-next 1/2] net: phy: mscc: don't disable polarity
 correction in forced mdi modes
From: netdev-bot+sashiko@kernel.org
To: josua@solid-run.com
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, paweldembicki@gmail.com
Date: Wed, 16 Dec 2026 23:37:17 +0000
Message-ID: <179746423748.3147.12737221103205365881@kernel.org>
In-Reply-To: <20261214-phy-mscc-mdix-v1-1-244db579f20c@solid-run.com>
References: <20261214-phy-mscc-mdix-v1-1-244db579f20c@solid-run.com>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch also removes DISABLE_POLARITY_CORR_MASK from the
  auto-MDIX (else) branch of vsc85xx_mdix_set().
- [Low] The commit fixes a user-visible bug but has no Fixes: tag (and no
  stable Cc).

--

net: phy: mscc: don't disable polarity correction in forced mdi modes

This patch removes DISABLE_POLARITY_CORR_MASK from both branches of
vsc85xx_mdix_set(). Polarity correction then no longer depends on the
MDI-X setting. The goal is to keep the link working in forced MDI or
MDI-X mode when the link partner has inverted polarity within a pair.

> diff --git a/drivers/net/phy/mscc/mscc_main.c b/drivers/net/phy/mscc/mscc_main.c
> index e8b0f64377955..95ff53b531526 100644
> --- a/drivers/net/phy/mscc/mscc_main.c
> +++ b/drivers/net/phy/mscc/mscc_main.c
> @@ -231,11 +231,9 @@ static int vsc85xx_mdix_set(struct phy_device *phydev, u8 mdix)
>  	reg_val = phy_read(phydev, MSCC_PHY_BYPASS_CONTROL);
>  	if (mdix == ETH_TP_MDI || mdix == ETH_TP_MDI_X) {
>  		reg_val |= (DISABLE_PAIR_SWAP_CORR_MASK |
> -			    DISABLE_POLARITY_CORR_MASK  |
>  			    DISABLE_HP_AUTO_MDIX_MASK);

[Severity: Low]
The commit message describes a broken link in forced MDI or MDI-X mode,
but there is no Fixes: tag.

Both DISABLE_POLARITY_CORR_MASK lines in vsc85xx_mdix_set() came from the
commit that added this function. vsc85xx_config_aneg() reaches it with
phydev->mdix_ctrl, so anyone who forces MDI or MDI-X through ethtool hits
this path.

Should this carry the following tag so stable trees can pick it up?

Fixes: 233275ecf3c1 ("net: phy: Add mdi(x) support in Microsemi PHYs driver")

>  	} else {
>  		reg_val &= ~(DISABLE_PAIR_SWAP_CORR_MASK |
> -			     DISABLE_POLARITY_CORR_MASK  |
>  			     DISABLE_HP_AUTO_MDIX_MASK);
>  	}

[Severity: Medium]
This hunk also changes the auto-MDIX path. Before the patch, auto mode
cleared bit 4 of MSCC_PHY_BYPASS_CONTROL, which made sure polarity
correction was on. With this change, does any code in the driver still
clear that bit?

After this patch DISABLE_POLARITY_CORR_MASK in mscc.h has no users. The
only other writer of this register is a read-modify-write that just sets
PARALLEL_DET_IGNORE_ADVERTISED:

drivers/net/phy/mscc/mscc_main.c:vsc8584_config_pre_init() {
    ...
	reg = phy_base_read(phydev,  MSCC_PHY_BYPASS_CONTROL);
	reg |= PARALLEL_DET_IGNORE_ADVERTISED;
	phy_base_write(phydev, MSCC_PHY_BYPASS_CONTROL, reg);
    ...
}

The accesses in mscc_ptp.c read the register and write the same value
back.

The bit could already be set when the driver binds. A bootloader or
firmware could have set it. So could an older kernel that forced MDI or
MDI-X before a kexec or warm reboot.

If the bit also survives genphy_soft_reset(), polarity correction stays
disabled in every mode, including auto. The link would then fail against
a partner with inverted polarity. Before this patch, auto mode recovered
from that state.

The commit message only mentions forced modes. Would it be more robust
to always clear DISABLE_POLARITY_CORR_MASK in vsc85xx_mdix_set(), which
turns polarity correction on regardless of the MDI-X setting, rather
than never touching the bit?

>  	rc = phy_write(phydev, MSCC_PHY_BYPASS_CONTROL, reg_val);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214-phy-mscc-mdix-v1-0-244db579f20c%40solid-run.com
