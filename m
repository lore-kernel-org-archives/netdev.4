Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796542058;
	b=FpvuxcMFG2ktMIVIbclMfMnYiUt23ie9u//FpbswjxZrt4giwtoriwGZZbtdOPCuVx5E
	 LGuEXzi+9opGfQMUwhc/rQN7bjPiEfAR02QjYnJJcqSeze1K8NFrMLPEimtQLcDUnE22f
	 DwqB9PAoezgZFjTz32AEZs2yLUXBQcwS8/T2rC+rCAeOXuOFz8dBZBndUmO1zVcY3V/u1
	 DvJuzUTFscErgZSr95M9j0XmFQCKLOFTAzfrS/w9klQy6bDko+/aeg6jjvVBR5CDl1xi3
	 jCGCrPc2lDd2x4+3MiCTMCiR6SiHBaYjRvCgFK9lupDuLSmdW9JYPN66TNpvMdi1FpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796542058;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=ipWcZd4HnyyLbQcEyiMmtjBYNcsB5mXb3OlBMHyRmRo=;
	b=TC+9RBI660QmMciSY+cmPpDHZv8MMi6b4I2KEnK4GLaoTFeCoWXTB7R/koLyQe5nehrP
	 taOwJZ99BaTDC+mOPpHsUmM/RvBjLGF4y9uqf1jcvyAQY/AblypSfkZexC8bHG87zCjar
	 RdGjN0nEMjdlHbhC5iVEy5z9tVN1E9O5DLGvJTN8WOFl9ZCT31A4MSYAPEzA6FYrFkStC
	 Wmf4ViTWAnvBcF3hmnJW56ZgwYdZG1Wuy71rXFUoW/FcIdZUKFF4vlAouWT/KNDIzb36r
	 ff+dVVRpjSXXjgLa5J9YrBzRxvnpY8khSqeqU5vdJXgjVO0dq5LGrHOPBpMt0GwS0Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="T/gtC8Dg";
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49E41606A31F;
	Sun,  6 Dec 2026 07:27:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49E41606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=T/gtC8Dg
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 6EFB61A199D;
	Sun,  6 Dec 2026 07:27:36 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 330B4604C0;
	Sun,  6 Dec 2026 07:27:36 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0248411EA179C;
	Sun, 06 Dec 2026 08:27:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796542055; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=ipWcZd4HnyyLbQcEyiMmtjBYNcsB5mXb3OlBMHyRmRo=;
	b=T/gtC8Dg2EThk1Txqo0QfDgsRP73T/GG3QezDMc7dfwYlBcUoP7zky1DjvBbsxkYp/vM+R
	79NlOiYA+BXLFOCz8R8wYbW6XrctFUlNTNwHfcQ226n/hbb6+XNxmPd+zL2mb3HOQ9aBDO
	ePDBz8aEmAP//LpnoK3OFAsr+oBBVf7v6ynNhGgT+p1Q4OVJ0g1/LkVJLIbY6usU1XwDSN
	A12sDzcngMwQMugrCB9us7rHk2aLIPAk06UboQyXzdbxDYgnbdjIsClTEsDJjrHxIITo5O
	nwrgzn+ZTel7l8lR//IFY05e59/j9p/DRJVLwq2kMw/ptPsnEr0F+sQDT4SyMA==
Message-ID: <35a6a1f4-bb6c-4d7d-baf2-874a1ec43fa5@bootlin.com>
Date: Sun, 6 Dec 2026 08:27:28 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v2 2/2] net: stmmac: dwmac-socfpga: route the
 auxiliary snapshot trigger from the FPGA
To: James Clark <jjc@jclark.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Richard Cochran <richardcochran@gmail.com>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org
References: <cover.1796460469.git.jjc@jclark.com>
 <367360b84b5f2ab80a55da37c9f59428e680a019.1796460469.git.jjc@jclark.com>
Content-Language: en-US
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
In-Reply-To: <367360b84b5f2ab80a55da37c9f59428e680a019.1796460469.git.jjc@jclark.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi James,

On 12/5/26 09:50, James Clark wrote:
> On Agilex 5, an external timestamp trigger driven by the FPGA design
> never reaches the EMAC.
> 
> The EMAC's trigger input takes its signal from an HPS pin unless the
> ppstrig_sel bit (bit 4) of the EMAC's tsn register in the System
> Manager selects the FPGA fabric. Nothing in the kernel sets that bit.
> 
> Add a set_phy_mode() for Agilex 5 that sets ppstrig_sel when the device
> tree has altr,f2h-ptp-aux-trig, clears it otherwise, and then calls the
> gen10 set_phy_mode().
> 
> Tested on a Terasic DE25-Nano, with a separate series that makes
> external timestamps work on XGMAC: with the property, external
> timestamp channel 1 reports one event per pulse from a header pin.
> The EMAC's FPGA interface (fpgaintf_en_3) was disabled during the test.
> 
> Signed-off-by: James Clark <jjc@jclark.com>

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>

Thanks,

Maxime

> ---
>  .../ethernet/stmicro/stmmac/dwmac-socfpga.c   | 21 ++++++++++++++++++-
>  1 file changed, 20 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
> index 76922cbc4526..921ba831edfd 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
> @@ -28,6 +28,7 @@
>  #define SYSMGR_EMACGRP_CTRL_PHYSEL_MASK 0x00000003
>  #define SYSMGR_EMACGRP_CTRL_PTP_REF_CLK_MASK 0x00000010
>  #define SYSMGR_GEN10_EMACGRP_CTRL_PTP_REF_CLK_MASK 0x00000100
> +#define SYSMGR_AGILEX5_TSN_PPSTRIG_SEL BIT(4)
>  
>  #define SYSMGR_FPGAGRP_MODULE_REG  0x00000028
>  #define SYSMGR_FPGAGRP_MODULE_EMAC 0x00000004
> @@ -69,6 +70,7 @@ struct socfpga_dwmac {
>  	void __iomem *tse_pcs_base;
>  	void __iomem *sgmii_adapter_base;
>  	bool f2h_ptp_ref_clk;
> +	bool f2h_ptp_aux_trig;
>  	const struct socfpga_dwmac_ops *ops;
>  };
>  
> @@ -154,6 +156,8 @@ static int socfpga_dwmac_parse_data(struct socfpga_dwmac *dwmac, struct device *
>  	}
>  
>  	dwmac->f2h_ptp_ref_clk = of_property_read_bool(np, "altr,f2h_ptp_ref_clk");
> +	dwmac->f2h_ptp_aux_trig =
> +		of_property_read_bool(np, "altr,f2h-ptp-aux-trig");
>  
>  	np_splitter = of_parse_phandle(np, "altr,emac-splitter", 0);
>  	if (np_splitter) {
> @@ -493,6 +497,21 @@ static int socfpga_gen10_set_phy_mode(struct socfpga_dwmac *dwmac,
>  	return 0;
>  }
>  
> +static int socfpga_agilex5_set_phy_mode(struct socfpga_dwmac *dwmac,
> +					struct device *dev)
> +{
> +	/* Take the trigger of auxiliary snapshot 1 from the FPGA fabric, or
> +	 * from the HPS I/O pin multiplexer. This must be set before the EMAC
> +	 * leaves reset, which socfpga_gen10_set_phy_mode() does last.
> +	 */
> +	regmap_update_bits(dwmac->sys_mgr_base_addr, dwmac->reg_offset,
> +			   SYSMGR_AGILEX5_TSN_PPSTRIG_SEL,
> +			   dwmac->f2h_ptp_aux_trig ?
> +			   SYSMGR_AGILEX5_TSN_PPSTRIG_SEL : 0);
> +
> +	return socfpga_gen10_set_phy_mode(dwmac, dev);
> +}
> +
>  static int socfpga_dwmac_pcs_init(struct stmmac_priv *priv)
>  {
>  	struct socfpga_dwmac *dwmac = priv->plat->bsp_priv;
> @@ -703,7 +722,7 @@ static const struct socfpga_dwmac_ops socfpga_gen10_ops = {
>  };
>  
>  static const struct socfpga_dwmac_ops socfpga_agilex5_ops = {
> -	.set_phy_mode = socfpga_gen10_set_phy_mode,
> +	.set_phy_mode = socfpga_agilex5_set_phy_mode,
>  	.setup_plat_dat = socfpga_agilex5_setup_plat_dat,
>  };
>  

