Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423602;
	b=1G5LtlLhrccECYClJAiHJ0huWl6yZvaJgpHw+MEzIU8D11T1A9/zfDJRXZuMSCGqOKrh
	 yumP5B1sAbwL6jRdhBHZ7B7lJ+Y2DJYTGVQWnuWaEMtyuMDhRKXa7svVDiEtnxULPmmlc
	 +dp8SUaDcIP8LU35vPUn3GcF55OSTLMJowToJMYZc6VBFK7dKGmeZoDD69qJ5+fudlLBo
	 U4riPtyfE7iYvdNTfUxLlL+5oqq+3/PJVD7WJH9/xVLDFIZiIomsxhRs7IiTE0Dd3YlPH
	 fnp/M75NDQWjahZWxaFjqq+ZcZipvuhts64qnX4oaVXiulfnQD+nv2pip/blN3Dr5Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423602;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=2Kak5SSlrrMTREkDnsWQZBzrJAIBWe+30WhUd4hGU1Y=;
	b=WcuUx+G10mz7+2beKmBVcy3Pv6hMQIfGrNWe/qWyATR3gaV/wueXkHFIST4md4BTEzZS
	 OTt3bAM/7qXxG7XAJNtpQLaO8logJ32omeRyS8aAAfhKFmDRhmDx9kYPuUEB4W0p3pE4+
	 jrG40yJneK/FeF6f8YhK75meNYZGTCxX4d4Yt0qa3eBzNnYGGeQVZZQ7QaxLfZ+lZY7Cc
	 6CKDaqLZV01zEA5QXr2BxWI5Rxnx6LKmQxedUYC1LxJaz1EjxKuccvDJoUyyxd+wF9Nt6
	 TLhhaILR+DBu55Zo7e6IikJP5+RhmIsVGGcek0EgvEmCGZSE6pNc7nst8ySlwQCeriA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CuU4ocyc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1754606A324
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 12:20:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CuU4ocyc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 910991F00936;
	Wed, 16 Dec 2026 12:20:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797423602;
	bh=2Kak5SSlrrMTREkDnsWQZBzrJAIBWe+30WhUd4hGU1Y=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=CuU4ocycumC7UHnM+bkB3WJedZxbYCDbwA7l9YxXgIZWSNZ/BBIIe3StJ9iuULE+P
	 8BhNzVGybUsJTsmPOmN7BB/tIXJuS/Mu4Qj9eTn/hsUcl63HoSP0k0eenkdVo/Uvd/
	 +d3fdb8UUsBwcGWLkx6RVbLEThHLACZGMY9a9ve9KOZjzMKRjNIALpXqQIKUY3dZ2B
	 RTtdg/B8Wg6t/FiYErrlBiTjwCQjvkKKf34cjZ+g5K3iLqHavzPKq/MlzDHIZh23Kw
	 Mv4ZMX3A2SscyeRBPlJD3l7BXA1o+nIMiuBzK2PHUipbZgMyAcRbMekXMAMxrpYF6t
	 /rZ8wZ9JqiAOw==
Subject: Re: [PATCH net-next] net: stmmac: dwmac-socfpga: fix FPGA PTP clock
 select on Arria 10 and later
From: netdev-bot+sashiko@kernel.org
To: jjc@jclark.com
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 richardcochran@gmail.com, dinguyen@kernel.org, netdev@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org,
 muhammad.nazim.amirul.nazle.asmade@altera.com, matthew.gerlach@altera.com
Date: Wed, 16 Dec 2026 12:20:01 +0000
Message-ID: <179742360103.3136.12560598498853229820@kernel.org>
In-Reply-To: <20261213131847.1084001-1-jjc@jclark.com>
References: <20261213131847.1084001-1-jjc@jclark.com>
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

- [Medium] In socfpga_gen10_set_phy_mode()
  (drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c:470-473), each…
- [Low] The DT binding
  (Documentation/devicetree/bindings/net/altr,socfpga-stmmac.yaml)…

--

net: stmmac: dwmac-socfpga: fix FPGA PTP clock select on Arria 10 and later

On Arria 10 and later SoCs, altr,f2h_ptp_ref_clk now sets ptp_clk_sel
(bit 0) of the shared emac_global/tsn_global System Manager register.
Before, it set bit 8 of the per-EMAC control register. Bit 8 is renamed
to ptp_ref_sel and is only set for MII/GMII/SGMII, ptp_clk_sel is never
cleared, and a refused write is reported with dev_err().

Link: https://review.trustedfirmware.org/c/TF-A/trusted-firmware-a/+/57900

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
> index bd0886058fc11..29092b8ca824b 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c

[ ... ]

> @@ -464,22 +467,31 @@ static int socfpga_gen10_set_phy_mode(struct socfpga_dwmac *dwmac,
>  	reset_control_assert(dwmac->stmmac_ocp_rst);
>  	reset_control_assert(dwmac->stmmac_rst);
>  
> +	if (dwmac->f2h_ptp_ref_clk &&
> +	    regmap_set_bits(sys_mgr_base_addr, SYSMGR_GEN10_EMAC_GLOBAL_REG,
> +			    SYSMGR_GEN10_EMAC_GLOBAL_PTP_CLK_SEL))
> +		dev_err(dev, "cannot select the FPGA PTP reference clock\n");

[Severity: Medium]
ptp_clk_sel switches the PTP reference clock for all three EMACs. What
happens when only some of the enabled EMACs have altr,f2h_ptp_ref_clk in
the DT?

In socfpga_gen10_set_phy_mode(), the write depends only on this EMAC's
property, and the bit is never cleared. So an EMAC without the property
still gets moved to the FPGA clock.

That EMAC still programs its sub-second increment and addend from its own
ptp_ref rate. Its PHC would then run at the wrong rate, like the 1/8 rate
the commit message reports for a 50 MHz FPGA clock with a 400 MHz ptp_ref.

Also, only this EMAC is held in reset when the shared bit is changed:

	reset_control_assert(dwmac->stmmac_ocp_rst);
	reset_control_assert(dwmac->stmmac_rst);

socfpga_dwmac_init()->ops->set_phy_mode() runs for each EMAC at probe and
again on resume. Probe order depends on deferred and async probe.

Could a sibling EMAC that has already probed, with its timestamp counter
running, have its reference clock switched with no reset and no
re-programming?

The rule that "the property belongs on every enabled EMAC" is only in the
commit message. The binding doesn't state it. The driver doesn't check it
or warn when EMACs on the same System Manager disagree.

Would it make sense to check this, or at least warn when the instances
don't match?

[Severity: Low]
The binding in
Documentation/devicetree/bindings/net/altr,socfpga-stmmac.yaml describes
this property as a phandle to the clock:

  altr,f2h_ptp_ref_clk:
    $ref: /schemas/types.yaml#/definitions/phandle
    description:
      Phandle to Precision Time Protocol reference clock. This clock is
      common to gmac instances and defaults to osc1.

However, socfpga_dwmac_parse_data() reads it only as a boolean and
ignores the clock it points to:

	dwmac->f2h_ptp_ref_clk = of_property_read_bool(np, "altr,f2h_ptp_ref_clk");

The phandle versus boolean mismatch, and taking the rate from ptp_ref,
already exist on Cyclone V. With this patch the property now really
switches the shared clock on Arria 10, Stratix 10, Agilex 7 and Agilex 5.

That relies on two rules that only the commit message states:

  - the PHC rate still comes from the per-EMAC ptp_ref clock, not from
    the phandle target
  - the property must be present on every enabled EMAC

A DT that follows the binding text could point the phandle at the FPGA
clock and leave the SoC dtsi's ptp_ref unchanged. Wouldn't that give a
PHC running at the wrong rate?

Should the binding be updated to describe how the driver uses this
property?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213131847.1084001-1-jjc%40jclark.com
