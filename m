Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803315;
	b=JA6k3YkySyeqEvN73/9dS7WJ3SFsC2AtFtMC12ATDt2hFKzoZu3JmeKAUZtINc8Peua0
	 nlYQKZPPlh+7ffrwVivShUcUrO0Xy5vC6rTuzUobZ+o1e7wR1GqM+xjCisiM4Dhm8BEKh
	 05rnWxxZZ17xCWUjsMO4PRAAzzLFzoLo3krLutn6ybNXIcT835ROThOGvYuqRfDiFklEw
	 ttQkCsT4D8LUBdasEyKqa1W4pbE8axrZW95WQMZvp4UPfTMMvl77etRKDQJ/5vJLJUTgg
	 EMdusF3XUHEeaGlL+Jlrc72e3NXgFyLrJpohlT4P0ML4QpQdlQvkxySxr0aV1zBQzhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803315;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=MK0aaXYPmvWNNUxNDVg1yPCLbaHLFA+a3cPnicmIa4Y=;
	b=LtOXnQFIQJvIHapx9gc4PU2THHllT75q6FHO4QTc+wu4Gjhcx7CLRLy5jmPU4nkXUJZW
	 sAnI+ezl0Int1S7vGDpNp4DD6UvXk2+yl5YNkxwHichAcTsO0nvUBhAHZoyk38HV5N8xs
	 n20/AJ7t0syYEcuZsGEZPPwh7AZ1y+Adk1tT+NTl7E5VNuieHsgj+0vKJnh84RRbkr8qm
	 L30gSUWuvxYt+LOKb6aaPdN0unakd0EDSjD/QNOmrOg/IyQHz/b3LXSJurGkkQsHpKboQ
	 d1kNKWiNq1NkJ30s0DwyePyjmrgkHievD+88F2lonyNhzhx0Q7vSWIBgbC9fkt0p2SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BOArZNh2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39352606A687
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 08:01:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BOArZNh2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2828E1F00A11;
	Wed,  9 Dec 2026 08:01:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796803314;
	bh=MK0aaXYPmvWNNUxNDVg1yPCLbaHLFA+a3cPnicmIa4Y=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=BOArZNh2NdQPgW2xmZZW0g4sU53Hx0kDp1J9CoriavOjFi73DigcIxGxcD5D5nY6N
	 5bHi+06KErU4W1x/bW4X81QmXHwIqjbFY3TQbEBR+/DzRptfvamUQRtTsnd2RZyNrO
	 QpL4WpY+yMI2dY5oMlJ9SxRC7uskJcayTzrtiSdvkBc50/qtk94G8FrAde67I/DDTT
	 iwy345NlEuQQGT7Y2E0fOyJPpEGgJgSYEk93eitenRlXtvGxftPwYfVDeLbzyWg47G
	 QDMlGhB80+4IWTD2vPbyl7IIEh7uRGU3ui6O4LWZLYIGNCBnRzgCRe7z/99h298CRd
	 Wjcst0n37GyZA==
Subject: Re: [PATCH net-next] net: stmmac: enable the XGMAC CSR parity checker
From: netdev-bot+sashiko@kernel.org
To: zxyan0222@gmail.com
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org
Date: Wed, 09 Dec 2026 08:01:53 +0000
Message-ID: <179680331364.3148.9003989757012024433@kernel.org>
In-Reply-To: <20261207080058.1529334-1-zxyan0222@gmail.com>
References: <20261207080058.1529334-1-zxyan0222@gmail.com>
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

- [Medium] The patch sets CPEN (bit 0) of MAC_SCSR_Control at MAC offset
  0x164 in dwxgmac3_safety_feat_config()…

--

net: stmmac: enable the XGMAC CSR parity checker

This patch enables the XGMAC CSR parity checker in
dwxgmac3_safety_feat_config(). It does this by setting CPEN in
MAC_SCSR_Control at offset 0x164 for every ASP configuration other than
the EASP-only one. The commit message says it was tested on XGMAC 3.10
and 3.40 cores.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> index d5bcbd6dfadf0..3aa61e37a9f29 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> @@ -889,7 +889,12 @@ dwxgmac3_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
>  		writel(value, ioaddr + XGMAC_MAC_FSM_ACT_TIMER);
>  	}
>  
> -	/* 5. Enable Data Path Parity Protection */
> +	/* 5. Enable CSR Parity Protection */
> +	value = readl(ioaddr + XGMAC_MAC_SCSR_CONTROL);
> +	value |= XGMAC_CPEN; /* CSR Parity Feature */
> +	writel(value, ioaddr + XGMAC_MAC_SCSR_CONTROL);

[Severity: Medium]
Does every core that reaches this code have MAC_SCSR_Control.CPEN at
0x164?

dwxgmac3_safety_feat_config() is used by both dwxgmac210_ops and
dwxlgmac2_ops. In hwif.c those ops are bound to every XGMAC core from
DWXGMAC_CORE_2_10 onward and to every XLGMAC core from
DWXLGMAC_CORE_2_00 onward.

The only gate on this write is the ASP capability. There is no
synopsys_id check, and the testing covered only 3.10 and 3.40.

On a 2.x XGMAC or an XLGMAC core, 0x164 could be reserved, in which case
the write does nothing. If it holds some other register, bit 0 of that
register would change silently.

If the CSR parity block does exist on those cores but expects a
different programming order, could the periodic safety read raise CPI?
Here CPEN is set after stmmac_core_init() has already written the other
CSRs.

CPI reported through MCSIS is always handled as uncorrectable:

dwxgmac3_safety_feat_irq_status() {
    ...
	err = (mtl & XGMAC_MCSIS) || (dma & XGMAC_MCSIS);
	corr = false;
	if (err) {
		dwxgmac3_handle_mac_err(ndev, ioaddr, corr, stats);
		ret |= !corr;
	}
    ...
}

stmmac_safety_feat_interrupt() then calls stmmac_global_err(). The
restart path is:

stmmac_hw_setup()->stmmac_safety_feat_configuration()->
    dwxgmac3_safety_feat_config()

That path sets CPEN again. Would this cause repeated interface resets
on such cores?

The CPI bit has been listed in dwxgmac3_mac_errors since commit
56e58d6c8a56. The neighbouring safety registers at 0x150, 0x158 and
0x15C are also programmed on all of these cores without a version
check. Both suggest that the 2.x register model includes CSR parity.
Still, nothing in the tree confirms the 0x164/CPEN layout for 2.x XGMAC
or XLGMAC.

Could this be gated on a minimum synopsys_id (and the XLGMAC
equivalent)? Alternatively, could the commit message cite databook
evidence that this register exists on every core that uses these ops?

> +
> +	/* 6. Enable Data Path Parity Protection */
>  	value = readl(ioaddr + XGMAC_MTL_DPP_CONTROL);
>  	/* already enabled by default, explicit enable it again */
>  	value &= ~XGMAC_DPP_DISABLE;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207080058.1529334-1-zxyan0222%40gmail.com
