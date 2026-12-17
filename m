Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517358;
	b=G0IKDLfL57h77O98nlwGpnjJno8ZZtKnsQO6aBM5oqupGzVvxFCp4jfujj4FNdw6ue7H
	 hqB1SD8MIsUzV2JwL9+3PK8SaHce8u43arBx9hveGdqaOKhVbggy73tLYGEwcxRzBc5Xb
	 UJ196HJfZnVSCzCq4bsK2Gnl7/OxPrIvQmbcNkEx7CA64idczFr2E5bcQVpwAfZhFMEfE
	 CJYijEtbhBaH7qmCXF0vRa2uMa2gduE+Bxksy2jWDVUttH/z5yaVPtS1erEFdxP8jv5C1
	 fzRCQYZcQaUbuJrSOr3woCC9/Z0CZDn9O+mPBDK7s1ahP6MVcbZ5C9tb3vNnf/2nxQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517358;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=FA1/8rDZyOhOvqPJZvrqgAzfamvZ8zAeA5RCba4JIeo=;
	b=LCp5K15xhsh3a9JdD0jl1UdGZ/G6F+mkJA7KX0XoIUpX1D1U7M3E/212KiU86dKEl86X
	 vMyfbxuVCt1if0RBGtWQ2LaU+F3S4QhuvS/gy1pIZHdPOaoiUFlON/eFQkti6EzKA0HGc
	 5acwzPfNAyrf06ERXPnTvfBWTQUYti+6Wwj18SUQco0pXTqVrtZna3GhEjcgb1n42WTB1
	 B2IPscDyn7lJdwO4ki0iHOn0zx0Zt6yvmFmUS4e2BtOX+Ti0RHHQ5N2kpBOl7CUXPYH5i
	 njQeudl/9BqaM5ZtQrvWvFMS+6i9s4p3QUAd7dhecfJp9Gy6jdfjpw3gIsAz5NRdSKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=NioSMiaC;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F22E606A32E
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 14:22:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F22E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=NioSMiaC
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id EBFE54E41A01;
	Thu, 17 Dec 2026 14:22:36 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B2CBC6088F;
	Thu, 17 Dec 2026 14:22:36 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id EAACF103C1EE0;
	Thu, 17 Dec 2026 15:22:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797517354; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=FA1/8rDZyOhOvqPJZvrqgAzfamvZ8zAeA5RCba4JIeo=;
	b=NioSMiaCTKxWeyRgXoIYIo2/soP+olIVdHFInIBQF6ceBfJAmCfrwp113rIjs35vo0rUd0
	TTsIzldsyx+2YVGjjWqelAO9yQA1tsE+qHImIEoNFWHwpUO1KlwspmXR2FSZO1dcjRbasI
	pr95mrkhaJomoLA7uSLiSlBihP2Lxa5tD8D1XCxwN/qT8Mwsc7WTQpf1E2RgeBX4rECvdn
	+hKDI1PBO04yzlXMpUs+ghkgpAqMHBI6zeM+8G4pB3BVPsD66AMRVR7XqoVics23X5kDqS
	Js/Jnz1Zq/ZLCacluZwIFU8s844XU0uvbUEYUCU6Yb+qoqrkHxG17moiDgrwUQ==
Message-ID: <c24a17da-aa97-49f0-a682-ac5a06a13284@bootlin.com>
Date: Thu, 17 Dec 2026 15:22:26 +0100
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
Subject: Re: [PATCH net v2 1/2] net: stmmac: xgmac: fix flexible PPS outputs
 1-3 before core 3.20
To: James Clark <jjc@jclark.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>, Furong Xu
 <0x1207@gmail.com>, Jacob Keller <jacob.e.keller@intel.com>,
 Jose Abreu <Jose.Abreu@synopsys.com>,
 Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
 netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org
References: <20261217120421.1533890-1-jjc@jclark.com>
 <20261217120421.1533890-2-jjc@jclark.com>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261217120421.1533890-2-jjc@jclark.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi,

On 12/17/26 13:04, James Clark wrote:
> On a Terasic DE25-Nano (Agilex 5, XGMAC core 3.10), enabling PPS
> output 1 with PTP_PEROUT_REQUEST leaves it outputting 1 PPS instead of
> the requested pulse train. This was observed by looping PPS output 1
> back to an external timestamp input.
> 
> In MAC_PPS_CONTROL on XGMAC cores before 3.20, PPSEN0 switches all PPS
> outputs between fixed and flexible mode, and PPSEN1-3 are read-only 0.
> While PPSEN0 is clear, every output carries the fixed mode signal set
> by PPSCTRL0 (1 PPS after reset). Since commit db456d90a4c1 ("net:
> stmmac: xgmac: Enable support for multiple Flexible PPS outputs"),
> dwxgmac2_flex_pps_config() sets only the requested output's PPSEN bit,
> so outputs 1-3 stay in fixed mode.
> 
> On XGMAC cores before 3.20, if PPSEN0 is clear when enabling outputs
> 1-3, clear output 0's field in MAC_PPS_CONTROL, so PPSCTRL0 is not
> taken as a command, and set PPSEN0. This stops the fixed 1 PPS on
> output 0, and output 0 stays stopped until it is started.
> 
> Pass priv to the flex_pps_config callback in stmmac_ops so
> dwxgmac2_flex_pps_config() can read the core version from
> priv->synopsys_id.
> 
> Give dwxlgmac2_ops its own flex_pps_config callback that shares the
> implementation but keeps XLGMAC's existing behaviour. It is not known
> whether PPSEN0 switches all PPS outputs on XLGMAC.
> 
> Tested on the DE25-Nano: a 0.5 s request on output 1 gives pulses
> 0.5 s apart instead of 1 PPS.
> 
> Fixes: db456d90a4c1 ("net: stmmac: xgmac: Enable support for multiple Flexible PPS outputs")
> Signed-off-by: James Clark <jjc@jclark.com>

Thanks, I agree leaving XGLMAC alone for now it a sensible plan

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>

Maxime

> ---
> Changes in v2:
> - Passed priv to flex_pps_config and checked priv->synopsys_id instead
>   of reading MAC_Version, giving dwxlgmac2_ops its own callback to keep
>   XLGMAC unchanged (Maxime)
> - Noted in the commit message that starting outputs 1-3 stops output 0
>   and that XLGMAC is left unchanged (Sashiko)
> 
>  drivers/net/ethernet/stmicro/stmmac/common.h  |  1 +
>  drivers/net/ethernet/stmicro/stmmac/dwmac5.c  |  4 +-
>  drivers/net/ethernet/stmicro/stmmac/dwmac5.h  |  4 +-
>  .../ethernet/stmicro/stmmac/dwxgmac2_core.c   | 47 +++++++++++++++----
>  drivers/net/ethernet/stmicro/stmmac/hwif.h    |  9 ++--
>  5 files changed, 48 insertions(+), 17 deletions(-)
> 
> diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net/ethernet/stmicro/stmmac/common.h
> index a972bee66504..53f70dc76490 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/common.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/common.h
> @@ -40,6 +40,7 @@
>  #define DWMAC_CORE_5_20		0x52
>  #define DWXGMAC_CORE_2_10	0x21
>  #define DWXGMAC_CORE_2_20	0x22
> +#define DWXGMAC_CORE_3_20	0x32
>  #define DWXLGMAC_CORE_2_00	0x20
>  
>  /* Device ID */
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c b/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
> index f1bb981cab7c..22f8f2c8da70 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
> @@ -517,8 +517,8 @@ int dwmac5_rxp_config(void __iomem *ioaddr, struct stmmac_tc_entry *entries,
>  	return ret;
>  }
>  
> -int dwmac5_flex_pps_config(void __iomem *ioaddr, int index,
> -			   struct stmmac_pps_cfg *cfg, bool enable,
> +int dwmac5_flex_pps_config(struct stmmac_priv *priv, void __iomem *ioaddr,
> +			   int index, struct stmmac_pps_cfg *cfg, bool enable,
>  			   u32 sub_second_inc, u32 systime_flags)
>  {
>  	u32 tnsec = readl(ioaddr + MAC_PPSx_TARGET_TIME_NSEC(index));
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac5.h b/drivers/net/ethernet/stmicro/stmmac/dwmac5.h
> index 00b151b3b688..b4b2aaae20f2 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac5.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac5.h
> @@ -90,8 +90,8 @@ int dwmac5_safety_feat_dump(struct stmmac_safety_stats *stats,
>  			int index, unsigned long *count, const char **desc);
>  int dwmac5_rxp_config(void __iomem *ioaddr, struct stmmac_tc_entry *entries,
>  		      unsigned int count);
> -int dwmac5_flex_pps_config(void __iomem *ioaddr, int index,
> -			   struct stmmac_pps_cfg *cfg, bool enable,
> +int dwmac5_flex_pps_config(struct stmmac_priv *priv, void __iomem *ioaddr,
> +			   int index, struct stmmac_pps_cfg *cfg, bool enable,
>  			   u32 sub_second_inc, u32 systime_flags);
>  
>  #endif /* __DWMAC5_H__ */
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> index c43e8c597a09..49c9cd44aaab 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> @@ -1154,9 +1154,10 @@ static int dwxgmac2_get_mac_tx_timestamp(struct mac_device_info *hw, u64 *ts)
>  	return 0;
>  }
>  
> -static int dwxgmac2_flex_pps_config(void __iomem *ioaddr, int index,
> -				    struct stmmac_pps_cfg *cfg, bool enable,
> -				    u32 sub_second_inc, u32 systime_flags)
> +static int __dwxgmac2_flex_pps_config(void __iomem *ioaddr, int index,
> +				      struct stmmac_pps_cfg *cfg, bool enable,
> +				      u32 sub_second_inc, u32 systime_flags,
> +				      bool ppsen0_global)
>  {
>  	u32 tnsec = readl(ioaddr + XGMAC_PPSx_TARGET_TIME_NSEC(index));
>  	u32 val = readl(ioaddr + XGMAC_PPS_CONTROL);
> @@ -1181,16 +1182,22 @@ static int dwxgmac2_flex_pps_config(void __iomem *ioaddr, int index,
>  
>  	/* XGMAC Core has 4 PPS outputs at most.
>  	 *
> -	 * Prior XGMAC Core 3.20, Fixed mode or Flexible mode are selectable for
> -	 * PPS0 only via PPSEN0. PPS{1,2,3} are in Flexible mode by default,
> -	 * and can not be switched to Fixed mode, since PPSEN{1,2,3} are
> -	 * read-only reserved to 0.
> -	 * But we always set PPSEN{1,2,3} do not make things worse ;-)
> +	 * Prior XGMAC Core 3.20, only PPSEN0 is writable: PPSEN{1,2,3} are
> +	 * read-only reserved to 0. PPSEN0 selects Fixed mode or Flexible mode
> +	 * for every output: while it is clear, PPS{1,2,3} carry the Fixed mode
> +	 * signal of PPS0 rather than their own pulse train. So set PPSEN0 for
> +	 * any output, clearing the rest of the PPS0 field first so that
> +	 * PPSCTRL0 is not taken as a command: PPS0 is then stopped.
> +	 * Setting PPSEN{1,2,3} does not make things worse ;-)
>  	 *
>  	 * From XGMAC Core 3.20 and later, PPSEN{0,1,2,3} are writable and must
>  	 * be set, or the PPS outputs stay in Fixed PPS mode by default.
>  	 */
>  	val |= XGMAC_PPSENx(index);
> +	if (ppsen0_global && index && !(val & XGMAC_PPSENx(0))) {
> +		val &= ~XGMAC_PPSx_MASK(0);
> +		val |= XGMAC_PPSENx(0);
> +	}
>  
>  	writel(cfg->start.tv_sec, ioaddr + XGMAC_PPSx_TARGET_TIME_SEC(index));
>  
> @@ -1219,6 +1226,28 @@ static int dwxgmac2_flex_pps_config(void __iomem *ioaddr, int index,
>  	return 0;
>  }
>  
> +static int dwxgmac2_flex_pps_config(struct stmmac_priv *priv,
> +				    void __iomem *ioaddr, int index,
> +				    struct stmmac_pps_cfg *cfg, bool enable,
> +				    u32 sub_second_inc, u32 systime_flags)
> +{
> +	return __dwxgmac2_flex_pps_config(ioaddr, index, cfg, enable,
> +					  sub_second_inc, systime_flags,
> +					  priv->synopsys_id < DWXGMAC_CORE_3_20);
> +}
> +
> +/* Whether PPSEN0 switches every PPS output on XLGMAC is not known, so leave
> + * it unchanged when starting outputs 1-3.
> + */
> +static int dwxlgmac2_flex_pps_config(struct stmmac_priv *priv,
> +				     void __iomem *ioaddr, int index,
> +				     struct stmmac_pps_cfg *cfg, bool enable,
> +				     u32 sub_second_inc, u32 systime_flags)
> +{
> +	return __dwxgmac2_flex_pps_config(ioaddr, index, cfg, enable,
> +					  sub_second_inc, systime_flags, false);
> +}
> +
>  static void dwxgmac2_sarc_configure(void __iomem *ioaddr, int val)
>  {
>  	u32 value = readl(ioaddr + XGMAC_TX_CONFIG);
> @@ -1499,7 +1528,7 @@ const struct stmmac_ops dwxlgmac2_ops = {
>  	.rss_configure = dwxgmac2_rss_configure,
>  	.rxp_config = dwxgmac3_rxp_config,
>  	.get_mac_tx_timestamp = dwxgmac2_get_mac_tx_timestamp,
> -	.flex_pps_config = dwxgmac2_flex_pps_config,
> +	.flex_pps_config = dwxlgmac2_flex_pps_config,
>  	.sarc_configure = dwxgmac2_sarc_configure,
>  	.config_l3_filter = dwxgmac2_config_l3_filter,
>  	.config_l4_filter = dwxgmac2_config_l4_filter,
> diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.h b/drivers/net/ethernet/stmicro/stmmac/hwif.h
> index 8ae95e91a36a..b625cfe96bb1 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/hwif.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/hwif.h
> @@ -388,9 +388,10 @@ struct stmmac_ops {
>  	int (*rxp_config)(void __iomem *ioaddr, struct stmmac_tc_entry *entries,
>  			  unsigned int count);
>  	/* Flexible PPS */
> -	int (*flex_pps_config)(void __iomem *ioaddr, int index,
> -			       struct stmmac_pps_cfg *cfg, bool enable,
> -			       u32 sub_second_inc, u32 systime_flags);
> +	int (*flex_pps_config)(struct stmmac_priv *priv, void __iomem *ioaddr,
> +			       int index, struct stmmac_pps_cfg *cfg,
> +			       bool enable, u32 sub_second_inc,
> +			       u32 systime_flags);
>  	/* Loopback for selftests */
>  	void (*set_mac_loopback)(void __iomem *ioaddr, bool enable);
>  	/* RSS */
> @@ -477,7 +478,7 @@ struct stmmac_ops {
>  #define stmmac_rxp_config(__priv, __args...) \
>  	stmmac_do_callback(__priv, mac, rxp_config, __args)
>  #define stmmac_flex_pps_config(__priv, __args...) \
> -	stmmac_do_callback(__priv, mac, flex_pps_config, __args)
> +	stmmac_do_callback(__priv, mac, flex_pps_config, __priv, __args)
>  #define stmmac_set_mac_loopback(__priv, __args...) \
>  	stmmac_do_void_callback(__priv, mac, set_mac_loopback, __args)
>  #define stmmac_rss_configure(__priv, __args...) \

