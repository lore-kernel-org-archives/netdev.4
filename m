Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585746;
	b=dT2T9WJEnTmLd9SY5c2wHldVjVXWsPZt1kMUJw3W9yeKs7hPYSs1pRyHUysNnTqCE7Ay
	 lctpVeOjOC7Km65mbT7DV5aZITW1bMvIfbbCMKJ01P6cqFOLrOExdX0OkUn/Gk0LMZ8sW
	 pMpB/VMxBvmPOovdxCCym0CZ751YFcvZ+zCIg+onv77myoXSUhLZCaA55FTcCDyQRkk6p
	 Gj5Oj6jUDNkZqXMSt4/hqV7IPiMt4G58Qg7wxDARd4xpfqOlOh6isaqx6Mws4ja+K694n
	 BOYvWF5NBUM5KD4zQ4k3HwcqoHHFR5rRRjdR2/bCdlEVVjFwPwmMlCV+eYCWXMmDx/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585746;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=o52Zcso4ctqT/OIZaS2YHAqGFc6D50YVos676Es6jWI=;
	b=uAltvmORk9/lZfzVZh5B7z05IdVAk2PqroR3YwaLT2WpfWwSZtOIZRqr6vCKAkH9av02
	 BLIkJ0ivKpjjJMGBav/mniLOSF2ysJil+riOQGOUh66ZXQwdkNVPJHTUFLbBsaQnUe8tI
	 iRHewDbtnXLMqID5pl1x3qiAxhKB2mWyjbTWuLWXXB9E9nGOgAyvhuodjeWty3pr11/Rs
	 tQfg/TVa56HM1dtS7t6Q3HLar3/HwHANPVTFC6TePL6cLKBM6BXyEAKcjYJnKXAljMn9J
	 fP+97f/geDr46Xo+ZXSNmBvU7mQYL75AXXPPyLFByRnlgX7zFUOCUUkYWLlznKPYvkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gckvxozG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="NSuS8/zo";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43289606A32E
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 09:22:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43289606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gckvxozG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NSuS8/zo
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QBnL1837228
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 09:22:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	o52Zcso4ctqT/OIZaS2YHAqGFc6D50YVos676Es6jWI=; b=gckvxozGScxN1Vfn
	DdzjegSFjgdIvSySF+yZed5VUWkUxq9gFz+7ppBeBcOqER/pGkuArUaLnyE6LSFq
	kT4Zh2xLySoMxPgzpx5XMr0S4yNTL/m/C01ytH7ZuFYWzbIyF+9ws/fKW//PA3Rz
	XLmOtib7sRcnXj54YtIERgfTIou5EzQZGUK+VkvCvE+2ugCusuAEbVaLJM/HO5yw
	x1RRQp3YSjEfdfA02Z80cnpWTA42ruHHVyMMK9XRCqgqZtpRoFT8i1sS3/Mh/+3U
	gvO2qyvOrZcZ1a/Ddagdoj5G7XStvTT8MaWkmlqMjzdkLfWwVm3TlQJBlQYE7RGJ
	Mq9yQQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a1vb9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 09:22:25 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b574438300so2262381a91.3
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 01:22:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797585744; x=1798190544; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=o52Zcso4ctqT/OIZaS2YHAqGFc6D50YVos676Es6jWI=;
        b=NSuS8/zoEE7iSgIVyu/IMj+/4inWaCLJJ9EcsiNJ4V5Qj9kQnYdGmlDxf6JH/aSi/z
         sYVA4ElgtIzDPziETh+9C85fMNzk0jeaJ93xrYvQsWc6OIWiLcy+rZ6YGRN83S1tJArQ
         mzlJWoYyYxJ5Wo52ZySWXI9dL3rRuoq51ekPYQuU+pxO5g3Z3L4+jr8VdZ2tnPlcu8KK
         Xq9qjzhL6PrnGDuNUV4r2r8jsbUohH8vX+diNYYP09LztWdVO3ubA5gRJr3mBRmEkmEx
         OLYZeEDZ5aF650EQqm8tWvSBDZj4vDRrskJcqYZ2ZuiY7i4poQhrP0oXYFHpaRJ3XOs5
         zC4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585744; x=1798190544;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=o52Zcso4ctqT/OIZaS2YHAqGFc6D50YVos676Es6jWI=;
        b=Qv3FBSo2b6JyHfHd4NwQj02KYktUP64eS0h4uSFpUcyrnC1PdZFXlXdRC8AzOKs0fI
         lNLpXeUdxF+QOhhc8B3lrby8BtIqqgV58K0bqCZjtGGbfxwDLKFbmGEtosxFofS9JJGI
         1/WAt36Fka82Aw+ly3OdPX68yif/zt3SbxKAo3C622v29qx0W+fl0MzSiOmS5nYvBSHu
         mCIH9L23GTkdgCRCI7jMHQaHyU6KSXLu7tWtt2sh2csnLjHcDSq12xzn7ZdWC2hymW0g
         jA2Z9wEMKyYqXbqKauB6ec+GhsEljGtvEwVGl86eJZGm3fNlN5qEVSoH22YOWpcnydf1
         qTZw==
X-Forwarded-Encrypted: i=1; AL+hErFgUEYm43REQ+BzqhgNHvSly+bL/QOHZMxuXwvOn4gs5qKldus7rhM4oFC9GuaftKZRD4NNNyE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkIPMsq00G3tTSd+UKspEIvj1yMP0mWjWqSsH+1/KDOzsyaE/g
	aK4RqxdNufi98E3tIJdesEEvrV2STIVhvfBpw2AuUvFKcrJIzd4jNDH0g0e/luM587Sf6VVjlTd
	BQhGL67DNuxh1Iekq2qTmpSH++q3x0XZ690GQvBpl6gfo5g+P0uKzDEJzaPM=
X-Gm-Gg: AZFdTZcQeH3xMIxg+zQqHaMlzZuep+QAZFovfJ8KtFRQ1WiCAuEgDqO0g0dx9kioLMW
	JZ9GyAHW3+NYnutRAFxNUNgTDp6JZDl6xIsBvE+epkXb7nFY7Or8wOjjScIMpmhXpFi2a2pnBqK
	ly+de66GwT+OhzwoxmOpV8VMXjX5WfNjy844msjc0cRivD2CTHW/BP1YmjVWbtgn7g+IwWg1zHl
	BM2A/12Qq6khGS8nbvdGn+rx77S53oZyKNpqGpurn6n12/jJbAxSwrJB+PnyhxvvHoYGpVhi5sU
	DErCqoCkIHuwBlNC0pnu2UkdoTIQbfwFjFOlOU2UTrRw0P7bo2uyxTxGN4SKQAlUnWktLpHagCj
	VtWY2dgKfNlgzJHPfdWiNEarzk9YyiJ2Lqhx7f0Nc1PhhoILXVog45ou8JW9fAISbdn6WfXU2
X-Received: by 2002:a17:90b:28d0:b0:3ab:f2a9:cacd with SMTP id 98e67ed59e1d1-3b98f6b8b32mr1415338a91.49.1797585744217;
        Fri, 18 Dec 2026 01:22:24 -0800 (PST)
X-Received: by 2002:a17:90b:28d0:b0:3ab:f2a9:cacd with SMTP id 98e67ed59e1d1-3b98f6b8b32mr1415284a91.49.1797585743535;
        Fri, 18 Dec 2026 01:22:23 -0800 (PST)
Received: from oss.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e34e1asm20930834a91.2.2026.12.18.01.22.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:22:23 -0800 (PST)
Date: Fri, 18 Dec 2026 14:52:11 +0530
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
        kuba@kernel.org, pabeni@redhat.com, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, afd@ti.com, andrew@lunn.ch,
        hkallweit1@gmail.com, linux@armlinux.org.uk, richardcochran@gmail.com,
        andersson@kernel.org, konradybcio@kernel.org,
        alexandre.torgue@foss.st.com, peppe.cavallaro@st.com,
        joabreu@synopsys.com, maxime.chevallier@bootlin.com,
        mcoquelin.stm32@gmail.com, lorenzo.bianconi@oss.qualcomm.com,
        netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next v5 06/10] net: stmmac: qcom-ethqos: set initial
 RGMII link clock to lowest speed
Message-ID: <ayT7Q5CEspGcgj9b@oss.qualcomm.com>
References: <20261214-shikra_ethernet-v5-6-ea0221089a80@oss.qualcomm.com>
 <179753000402.3147.6549717750969515177@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179753000402.3147.6549717750969515177@kernel.org>
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b24fb51 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=gPLMXtZiQuq0WBafkTYA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNyBTYWx0ZWRfX/rDHh0odG//5
 Kw8IVoE8XmA4GFlOyzm2T2UspLJaDo+dqKeESVFdKGb59wI207cuAKrPXaPaPzk4bSo1VkEew+Q
 2pzuD1QoUIyOkctLrFiFku4IJhJc8pdV0cgkwUVJnj8g/ijtRaLT/PF53P4CMdKPjuHGrgRZ7cC
 DwKOeR7IZAwniBzJF8j/ZvnLD5dX2/toMo4D8cvInWIr5glTxa9GdDihWNuj6qI2dlqN4Yk5uJ1
 7Wjz1KwrDe73jyv0a6A2Zf/s9o2F7CU5z3rtJQUpxY5/pAm5/vQ0o2M+AGWyN4FyrnL2O4OTzAW
 uaHlxSEKHjuxY5FMMbOb0yc1YKfh3nRkP7G4x4nOucvkPljDJ350yZdr/W0Hm0qJplED/z2QtxY
 OUKtryFGn7RBwlLZiaVTsdfV6QDBcMnCu4YEO6CncH8PQpK0j3Z50cfxwQgbRQMfcuweGS2Tsl2
 Fq9IEI6unK46mNxA5GA==
X-Proofpoint-ORIG-GUID: OwkVip4KOR3Vz7oEcmjKq-eMkLXouSrt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNyBTYWx0ZWRfXx3kOr1XEmvQx
 89dcX51FBUDqH2+LCRFvh1DdNTmEF1NR4Llr3PaT2yCu9IjZf+NThUQgE7sShHl3PIibCimlxNp
 aUe/VOIjc1p5CUhzkg/0hcfo/YxCDFk=
X-Proofpoint-GUID: OwkVip4KOR3Vz7oEcmjKq-eMkLXouSrt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180037

On Thu, Dec 17, 2026 at 05:53:24PM +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] After this patch, the first 1G link-up after probe runs the
>   RGMII DLL lock and DDR calibration while link_clk is still at 5 MHz…
> 
> --
> 
> net: stmmac: qcom-ethqos: set initial RGMII link clock to lowest speed
> 
> At probe, this patch sets the RGMII link clock using SPEED_10 instead of
> SPEED_1000, so the source clock is not left at 250 MHz before a link
> comes up. The commit message says that set_clk_tx_rate raises the rate
> once a link is up, and that DLL locking does not depend on the current
> clock rate.
> 
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > index d14bfbcabbdff..3c5b0acbb2dd4 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > @@ -829,7 +829,7 @@ static int ethqos_hlos_setup(struct qcom_ethqos *ethqos,
> >  	if (ret)
> >  		return ret;
> >  
> > -	ethqos_set_clk_tx_rate(ethqos, NULL, plat_dat->phy_interface, SPEED_1000);
> > +	ethqos_set_clk_tx_rate(ethqos, NULL, plat_dat->phy_interface, SPEED_10);
> 
> [Severity: Medium]
> After this change, does the first 1G link-up after probe lock and
> calibrate the RGMII DLL while link_clk is still at 5 MHz instead of
> 250 MHz?
> 
> In stmmac_mac_link_up(), fix_mac_speed() runs before set_clk_tx_rate():
> 
> stmmac_mac_link_up() {
>     ...
> 	if (priv->plat->fix_mac_speed)
> 		priv->plat->fix_mac_speed(priv->plat->bsp_priv, interface,
> 					  speed, mode);
>     ...
> 	if (priv->plat->set_clk_tx_rate) {
> 		ret = priv->plat->set_clk_tx_rate(priv->plat->bsp_priv,
>     ...
> }
> 
> For SPEED_1000, ethqos_fix_mac_speed_rgmii() resets the DLL, sets DLL_EN
> and CK_OUT_EN, and polls for lock:
> 
> 		if (read_poll_timeout_atomic(rgmii_readl, val,
> 					     val & SDC4_STATUS_DLL_LOCK,
> 					     1000, 1000000, true,
> 					     ethqos, SDC4_STATUS))
> 			dev_err(dev, "Timeout while waiting for DLL lock\n");
> 	}
> 
> 	if (speed == SPEED_1000)
> 		ethqos_dll_configure(ethqos);
> 
> ethqos_dll_configure() enables CDR, polls CK_OUT_EN twice and sets
> DDR_CAL_EN. On non-GE3 parts it also hard-codes MCLK_FREQ_CALC to 26.
> With a 19.2 MHz XO, that value corresponds to an mclk of about 125 MHz:
> 
> 	rgmii_updatel(ethqos, SDCC_DLL_CONFIG2_MCLK_FREQ_CALC,
> 		      FIELD_PREP(SDCC_DLL_CONFIG2_MCLK_FREQ_CALC, 26),
> 		      SDCC_HC_REG_DLL_CONFIG2);
> 
> The clock only moves to 250 MHz afterwards, in set_clk_tx_rate(). Nothing
> resets, re-locks or recalibrates the DLL after that.
> 
> Before this patch the probe rate was 250 MHz, so the normal boot to 1G
> path locked the DLL at the rate it then runs at. Only a runtime 10/100 to
> 1G change went through the low-clock path.
> 
> The commit message says:
> 
>     The DLL locking is not affected by the current clock rate. This has
>     been confirmed with actual hardware testing as well as the fact that
>     the existing code performs the DLL lock first before changing the clock
>     rate when the link speed changes.
> 
> The ordering it relies on seems fairly recent. Commit 9192320a65b7 ("net:
> stmmac: qcom-ethqos: convert to set_clk_tx_rate() method") removed
> ethqos_update_link_clk() from ethqos_fix_mac_speed(). Before that commit
> the link clock was set before ethqos_configure() ran the DLL init.
> 
> Which platforms did the hardware testing cover? The existing RGMII users
> (qcs404 emac_v2_3_0, sm8150 emac_v2_1_0, sc8280xp emac_v3_0_0 and sa8775p
> emac_v4_0_0) all run the full DLL lock sequence. The new QCS615 and
> Shikra entries later in this series set phy_managed_delays. In RGMII_ID
> mode they skip the DLL entirely through ethqos_configure_rgmii_id().
> 
> No later patch in the series appears to change this. SPEED_10 stays the
> probe rate, and fix_mac_speed() still runs before set_clk_tx_rate().
> 
> If a variant's DLL runs from link_clk and cannot lock at 5 MHz, each
> read_poll_timeout_atomic() call could busy-wait for up to 1 s and then
> only log an error. That is up to about 3 s per link-up. The DLL and CDR
> could also end up tuned for the wrong frequency at 1G.
> 
> Would it be safer to set link_clk to the target rate before the DLL init
> in fix_mac_speed(), as the driver did before commit 9192320a65b7? Another
> option would be to re-run the DLL init after the rate change.
> 
> >  	qcom_ethqos_set_sgmii_loopback(ethqos, true);
> >  	ethqos_set_func_clk_en(ethqos);
> >
> 

This ordering is not introduced by this patch. The stmmac core calls
fix_mac_speed() before set_clk_tx_rate() on every link-speed
transition. Consequently, an existing platform switching from 10 Mbps
to 1 Gbps already performs the 1 Gbps DLL lock and calibration while
link_clk is still at the previous 10 Mbps rate.

Initialising the probe-time clock at SPEED_10 merely makes the first 1
Gbps link-up follow that existing transition path. The DLL locking
sequence does not require link_clk to have already been changed to the
final 1 Gbps rate, so no reordering or second DLL initialization is
needed.

	Ayaan
