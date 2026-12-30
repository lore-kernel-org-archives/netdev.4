Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798596497;
	b=srYbz7zvDAXaCXhl4udRlxbhlS8zXKP31iixX2UdyQRiZFJ4CrMcki/alIcn7Ij3rVNw
	 tZYyLcmVEOK0SKtxcb07nvxbs+1YRCh2DiANeVT8Pl/NkeMOPboRZ5j7dsq+2Jyuxk+7C
	 tAFPhsySFT0oCEVaBYi2uHcmQpgLIUyiPtPyAQilxv+NCZVuUJuc4jTUaEEyHQoEAST/q
	 7jepCzTYqYcfM4qOXbEHHA50H0I9LaRhociIUSY/TchnhUIsYYCMb8fg2mz4kIQMk3oAk
	 xSLm7647EDNkuBQHRWRvMT0FWV/SfHUhN9KhHEV71SI3HataOt3I6Q7biVKl22AKUFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798596497;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=X4xSxGvx29M7fzPrgOjcTiVsFaPsHVUuJahwJx0RvfQ=;
	b=QfY5cElRwrZ5kX3fR3gWtfEqmszhhR5DQujwn40zHZgguWQRpFRmnHy08VH2cZ9MkRod
	 mtZV69kpJSbUdu0Zs6PwgIQNnDRe//zF2tq3+KYvIiPPQD5eNxDV5gXKxerqmJGwTa/6I
	 y4T+3XbhPPt4PWIpyJhG0nTbtEDLk6T5gdVcz8gZnV9JSRWXtxayTCbAB3hfn5xP89u8s
	 YQ6uTbJP3b0Q403mbi8Xk/0v4f0SA2bTbWtyXv+W5bEcW0BzuFQWs4CAHRQTIjIWTIGng
	 VPloWtpGH1Zf8UnS5hIJQBqoPvdLa9TGwgEXusRmKPCjds5ZMzc4JiI2rNw1EDLnPDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i0qwKplv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EF21606A684
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 02:08:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i0qwKplv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83A711F000DB;
	Wed, 30 Dec 2026 02:08:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798596497;
	bh=X4xSxGvx29M7fzPrgOjcTiVsFaPsHVUuJahwJx0RvfQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=i0qwKplvQ52NfTo2Gv5lQmXutV0iFbr1C8/0zr5bObV6hOpf9TGXfd2zjV1bId+T5
	 qomBwXmtO60sRptDollGrd6z6I178yl9+IfGM2C7/Tp3DiG6ZDGSjQi+vlTU4ZFrnQ
	 U90qLAg1gioot/F4ej7zekqEvUu3mEPlEp1i1zj0wtRQqxJPS0segPMkQpRVlpCZhx
	 qNsUQh/qLS/iT4sMBpvySBw56fyoiEv60om5cNBzS6Gu4j4CwBbb8AAQ/8NjEuMQ3f
	 6N+TACS8a6SEz+XrncOG4IbDrTm49WGzGkcTXhditmv2dz4aAX6sk1lEo3TZtkX3dT
	 EOQ29r/mQUVAA==
Subject:
 Re: [PATCH net 3/3] net: pcs: xpcs: rockchip: keep CSR clock always on
From: netdev-bot+sashiko@kernel.org
To: coiaprant@gmail.com
Cc: netdev@vger.kernel.org, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, heiko@sntech.de,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 florian.bezdeka@siemens.com
Date: Wed, 30 Dec 2026 02:08:16 +0000
Message-ID: <179859649612.2435140.9274158379922275927@kernel.org>
In-Reply-To: <20261226015110.3693417-3-coiaprant@gmail.com>
References: <20261226015110.3693417-3-coiaprant@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message justifies keeping PCLK_XPCS always on by
  stating "On RK3568 the CRU exposes a single clock for the XPCS, which…
- [Low] The "While here, fix one thing" paragraph presents the ptrdiff_t
  to u32 change in xpcs_rk_addr_format() as a fix, but several of its…
- [Low] Around half of the changelog, from "This bug has now cost three
  rounds of debugging" to the Fixes: tag, is personal narrative, a poem,…
- [Low] The rewritten comment in xpcs_rk_serdes_phy_poweron() says that a
  register access with the power domain off "triggers a synchronous…

--

net: pcs: xpcs: rockchip: keep CSR clock always on

This commit keeps the RK3568 XPCS CSR clock (PCLK_XPCS) enabled for as long
as the driver is bound, and removes the runtime PM callbacks that gated it
when idle. The stated reason is that gating the clock stops in-band AN, so
link down is reported after a 100M <-> 1000M switch. It also changes the
return type of xpcs_rk_addr_format() from ptrdiff_t to u32.

> Despite its name, PCLK_XPCS is not merely an APB register-interface
> clock.  On RK3568 the CRU exposes a single clock for the XPCS, which
> feeds both the CSR interface and the core logic -- the AN state machine
> lives in this domain.

[Severity: Medium]
Is the "single clock" statement accurate? The RK3568 CRU driver registers two
XPCS clocks, each with its own gate:

drivers/clk/rockchip/clk-rk3568.c:
	COMPOSITE_NODIV(CLK_XPCS_EEE, "clk_xpcs_eee", gpll200_cpll125_p, 0,
			RK3568_CLKSEL_CON(29), 13, 1, MFLAGS,
			RK3568_CLKGATE_CON(10), 4, GFLAGS),
	GATE(PCLK_XPCS, "pclk_xpcs", "pclk_pipe", 0,
			RK3568_CLKGATE_CON(13), 6, GFLAGS),

xpcs_rk_init_clk() in drivers/net/pcs/pcs-xpcs-rk.c also gets and enables both
of them in this same patch:

	csr_clk = devm_clk_get_enabled(dev, "csr");
	...
	eee_clk = devm_clk_get_enabled(dev, "eee");

The binding in rockchip,rk3568-xpcs.yaml lists the two clocks separately, and
describes csr only as a bus interface clock:

  - description: APB3 bus interface clock (clk_csr_i), required for register access
  - description: EEE clock (clk_eee_i), required for Energy Efficient Ethernet operation

The AN state machine may still run from PCLK_XPCS, but is there a TRM
reference or a measurement that shows this? The new comment in
xpcs_rk_init_clk() turns it into a standing rule:

	 * Matches the Rockchip OEM driver, which keeps PCLK_XPCS on
	 * unconditionally.  Do not switch this back to runtime PM.

Could the commit message mention the separate EEE clock, and either cite
evidence for the AN clock domain or say that it was inferred from testing and
from the OEM driver behaviour?

> While here, fix one thing in the same file:
> 
>  - xpcs_rk_addr_format() returns a 20-bit address encoding, but is
>    typed as ptrdiff_t.  That is semantically wrong (it is not a pointer
>    difference), wastes half the width on 64-bit builds, and turns the
>    subsequent `csr << 2` into a signed left shift.  Use u32: FIELD_PREP()
>    already returns u32 and readl()/writel() take unsigned offsets, so
>    the type chain now aligns end to end.

[Severity: Low]
This isn't a runtime bug, but are these reasons for the
xpcs_rk_addr_format() change in drivers/net/pcs/pcs-xpcs-rk.c correct?

FIELD_PREP() doesn't always return u32. Its result has the type of the mask,
which is int for the literals 0x70000 and 0xffff:

include/linux/bitfield.h:__FIELD_PREP()
	((typeof(mask))(val) << __bf_shf(mask)) & (mask);

The encoding is 19 bits wide (maximum 0x7ffff) rather than 20.

The largest value of csr << 2 is 0x1ffffc, so the signed shift could not
overflow or go negative.

readl() and writel() take a void __iomem pointer, not an unsigned offset.

The computed MMIO address is the same before and after the patch. Since this
commit carries a Fixes: tag, could the type change be split out, or described
as cosmetic?

The text also says "one thing", but the patch makes other changes that aren't
mentioned:

  - the EEE clock is converted to devm_clk_get_enabled()
  - xpcs_rk_write_reg() now returns void
  - the linux/iopoll.h and linux/property.h includes are dropped

Could the EEE clock conversion at least be described in the commit message?

> This bug has now cost three rounds of debugging.  First, the stmmac XPCS
> lifetime refactoring, which took a whole night of chasing call traces
> before the pcs_init/pcs_exit split even made sense.  Then the "PCLK_"
> prefix, a historical misnomer from the CRU naming scheme -- a week of
> bring-up when this driver was integrated, chasing this state machine,
> and a guard lost in the immortalwrt refresh of the OOT patch, which let
> the MAC clock be updated in-band on non-1000Mbps speeds and broke
> in-band AN (out-band is not supported here); nobody runs a full
> 10/100/1000Mbps matrix on snapshots, so it slipped through.

[ ... ]

> And this is why AI will not replace hardware engineers -- this one was
> debugged with AI assistance.

[Severity: Low]
This isn't a bug, but could the changelog from "This bug has now cost three
rounds of debugging" down to the Fixes: tag be dropped, or moved below the
'---' line? It is mostly narrative, a poem and jokes.

The lost guard in the immortalwrt patch also looks like a separate defect from
the PCLK_XPCS gating. Mainline already has that guard:

drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c:
	if (plat_dat->phy_interface == PHY_INTERFACE_MODE_SGMII) {
		/* SGMII clock always runs at 125 MHz */
		plat_dat->set_clk_tx_rate = NULL;

If the paragraph stays, could it say that mainline is not affected by that
problem?

The message says this was "debugged with AI assistance". Could it name the
tool and what it contributed, as Documentation/process/generated-content.rst
asks?

Which board and which speed transitions were tested with this change?

> diff --git a/drivers/net/pcs/pcs-xpcs-rk.c b/drivers/net/pcs/pcs-xpcs-rk.c
> index fe6aee5b63824..aa58d25994a68 100644
> --- a/drivers/net/pcs/pcs-xpcs-rk.c
> +++ b/drivers/net/pcs/pcs-xpcs-rk.c

[ ... ]

> @@ -265,9 +242,10 @@ static int xpcs_rk_serdes_phy_poweron(struct dw_xpcs_rk *pxpcs)
>  	int ret;
>  
>  	/*
> -	 * The power domain is required and must be enabled, which allows us to
> -	 * dynamically turn the CSR clock on/off using PM while keeping the PCS
> -	 * powered on.
> +	 * The XPCS lives in the PD_PIPE power domain. The domain must be
> +	 * kept powered on while the driver is bound, otherwise any
> +	 * register access triggers a synchronous external abort (SError)
> +	 * on the SoC.  Mark it always-on for the lifetime of the device.

[Severity: Low]
This isn't a runtime bug, but which exception does this comment in
xpcs_rk_serdes_phy_poweron() mean? On arm64, a synchronous external abort and
an SError are two different exceptions:

  synchronous external abort -> do_sea() in arch/arm64/mm/fault.c
  SError                     -> do_serror() in arch/arm64/kernel/traps.c,
                                reported as "Asynchronous SError Interrupt"

Could the comment name only the one actually observed on RK3568 when a
register is accessed with the power domain off?

The existing comment in xpcs_rk_probe() has the same wording. Could it be
corrected at the same time?

	 * powered on before any register access, otherwise the SoC will
	 * trigger a synchronous external abort (SError).

>  	 */
>  	ret = dev_pm_genpd_rpm_always_on(dev, true);
>  	if (ret) {

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261226015110.3693417-1-coiaprant%40gmail.com
