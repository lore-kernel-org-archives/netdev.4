Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411313;
	b=mk6eg8EzOJqCy6QQuHuQDjAiLxswbcf5mf1eQWku4KZCyLe3nV8xsGNMcY1cZedyagem
	 74YA1l+kKlTIPSozRidsuHuQpcimEo737JR1roxYfHfr2B9mXnIGuYajzuDeo+M4Vm4qE
	 1c9lWM/aOlaRmd1GvTTQNJCINQlTkQDQm390/y89vWUPcxScNJOi3jmLd7l6/QF/chE4E
	 nhoJpaZoGOxJKVwkyAQZ+2qOCWXrFeWqv6bJRL4sBmPQ8K+GVewpONMzhNycS5FXj6hC4
	 yAVdZcO7pEIm0bCg8rJI3PVTddzOYOSsEyuwi2tbGZW5BK7lqkuocR0ExDqE9vSwz6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411313;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=wmi3pD4x7fU3L9X/Nwea7oK5Dc8ndYKkKFofp0tzbho=;
	b=C9zetjSNYh32FcV7uB/XyFXIhqw46JeFPyNP5qzOZp+3/5RXTwlvR1ym5kpl+fL4Vgec
	 TqMgnBAj7kl5B4dm3yI8U81lH2lFGbzPQ7YJGxAcqxRspiN9wGSCm54AZz4Jp7SNxFa8b
	 yKE8nKtglsyPbT0CxHlDNLz0UwIOJaj9qbz84aT1IixJq+NlgVpXJi+bGyjGkgRKf2Bar
	 umSrSpzb2rxxmDTzDYh8p3aMSxr0fPUzYKd/ap171yKx7k48G3fDrjvqR33Io4TeWKzPw
	 GJW9fBhsWYCHVuDL1ew9fCfGIEkbMtqNC3st98XiDz5GpOupp+2Sy4uRW1ADnUakIEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QLSl0N14;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JVVgQbTR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3026606A31F
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 08:55:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3026606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QLSl0N14;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JVVgQbTR
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BDeG973551
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 08:55:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=wmi3pD4x7fU3L9X/Nwea7oK5
	Dc8ndYKkKFofp0tzbho=; b=QLSl0N1444xiCzmoeB9793/HsvT8orDkL2E6VrST
	QPwNknE1AvAAHcU/bMUVKKfeF2aMJ2/lvxttvSFWN2vQL302ATkEyGa8oi8LnVib
	Pp6jal+6Di4fauGocDyl2ZezjrzWxt0Qs6aUf1e0Q7BJ4dj28geE/kr7hLzU9WHp
	4HRnF4ZFrlPNASPdxIhvTduWYAzREKlF+0fAzCQ47D4LQRbvQVLshqfxB5wOpCCF
	HQv3AZLqws1gbyY01clUlDKB5VW1Xhji5orTi2s0Th+tH/LiAfsAWpSr5rgXMNvv
	4xHgLm5qsu3vwXNA1xTNoiaDHznUxWA39+BYxeTr/qJ2Sw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbqvjshs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 08:55:10 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b94b4d05a7so530063a91.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 00:55:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797411310; x=1798016110; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wmi3pD4x7fU3L9X/Nwea7oK5Dc8ndYKkKFofp0tzbho=;
        b=JVVgQbTROtF4Vuaskyy5rIbgLads7w0YQ+urN6vO1vKgaYp5AhdsgxrGyYLm0Cq+GQ
         URtEAeidEGPPq3K+SRhbWUFRXkVcaAoyTzi/Y36zTh1mOTV0nVOhPJpzDWoyS7bukYMb
         AI03m20IGzYV0RksRg3ltkqCC2J2hiw1KlrVSwzxDbLoiCd0Ko8I3PPdRzspEapJ0eca
         0+MBlt3G4SZ3BwTLMkmrm8HoxT1pM77m0g4QuyaycME3NmKDFybsKusu9iPBq+e2pZsH
         dzC61PGGJDRZegSFmg+6Rzgqpta+Vug7p+dXkPyR9oXYUvqEv/axum6zC579yrFbjxAx
         Yf6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797411310; x=1798016110;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wmi3pD4x7fU3L9X/Nwea7oK5Dc8ndYKkKFofp0tzbho=;
        b=r0HhhSNVTBS7EbhfG6H68ogLGXRRVzQ70imtstjghS38ru5ilZinChjiA4/Y/uaike
         t3oDqpAl8Sp1vLudDdcPuNqLR7gn0zO0GTVOvTUclR6yAKhTJyZW4cIni3G34Hihc0K4
         XphUPjYqvt/3q4/h4h/s9J8X7sgY3IkT7DyDCse51GXBR8wdKFb+uSYckdX5pavPSkdR
         /GlChQfWu9fePEDY7h3Cf74Xa3Coa2xz2fSruMKrItjO8sdvc+Tkc4rg4PHvp37Iy7Uv
         rLopjbBd+3JsOeKvcTZAP3t2bUHw0FyNt9dFMHaei0OGq9WaXcBJO0okwOrD8xu/pt+Q
         dNgA==
X-Gm-Message-State: AB4q+uEe5egllqogz1HULEf4/D/NK38jVhontospEyUceUSSFC0HGHJQ
	zawBbPHLHwDkif5JjNF6/NIQ1T5o6DWXwi795XHLXeuog25Hl46I5rjRxHyV8/KR0z8fsJi8i4+
	XLDtXf7IDsYtLSbAm6lt2d+L96K/KB87xtzaFZb0ZB2wsxoXsFuX0EQqPYwM=
X-Gm-Gg: AZFdTZda9ccjlnQE+Mca2Juis3eO1d9KQxtpgEF6rqwXx9jXYjIaHJQiY4NDr0tBAWx
	/lJbckKPunOXVhxMQKO3w1uEI0v1hMO/A02ryi9t1SV3hyc+ZS47vD3Uhdv0uWMRdWkkrGdKCd6
	xAKXTqYc8DbTJxU4txB8CvGqm0YaQEJY+c7w8s9LgFKsKqoPLRAsTeiu6XWEV0NXSa04u4pe4bB
	bPWJfbdGTNBRcGu3IizVwvYJawhKsOh+Be+38ot9plG8KnJSN4q1rw3CXut/ght5qBqarEh4e6Q
	XXbzVarJIOUv4B7ZKMEzkzCcoTQvrvtMhGYAn5VEnnbJWwoVCXBnBbMPJqjY3ub6B5k+h/rzXyY
	SHTO11pTvjhfACdoputnGzhtUHd45K4vRPh/eH9b9ZgW3v8A0XjndVdfAZmhdRe+QzUv0GjpdzA
	==
X-Received: by 2002:a17:90b:390e:b0:3b8:7384:e2c9 with SMTP id 98e67ed59e1d1-3b9461864a5mr1949197a91.54.1797411309286;
        Wed, 16 Dec 2026 00:55:09 -0800 (PST)
X-Received: by 2002:a17:90b:390e:b0:3b8:7384:e2c9 with SMTP id 98e67ed59e1d1-3b9461864a5mr1949177a91.54.1797411308622;
        Wed, 16 Dec 2026 00:55:08 -0800 (PST)
Received: from oss.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b93531d3d9sm8622981a91.17.2026.12.16.00.55.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:55:08 -0800 (PST)
Date: Wed, 16 Dec 2026 14:25:00 +0530
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
To: Thomas Karpiniec <tom.karpiniec@outlook.com>
Cc: netdev@vger.kernel.org, Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Russell King <linux@armlinux.org.uk>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S . Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Choong Yong Liang <yong.liang.choong@linux.intel.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Coia Prant <coiaprant@gmail.com>, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Subject: Re: [PATCH net v2 3/3] net: stmmac: qcom-ethqos: enable 2500BASE-X
 in integrated PCS
Message-ID: <ayJR5K6ZlQz1nnXH@oss.qualcomm.com>
References: <SJ2PR11MB8401F5C3A075DE2A0013E063E4872@SJ2PR11MB8401.namprd11.prod.outlook.com>
 <SJ2PR11MB84018DBB1F18F07D79DBC5E3E4872@SJ2PR11MB8401.namprd11.prod.outlook.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <SJ2PR11MB84018DBB1F18F07D79DBC5E3E4872@SJ2PR11MB8401.namprd11.prod.outlook.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzNSBTYWx0ZWRfXwg6GOZwg8C3U
 edYK5D0csStSw6Bq5WnzNVCtIO6BH3xhxautqn6Tz/GghgPt9GbEvpOh3PhNu7bbvnCKBWulE/S
 a6sKmexgigrKaUZrY/rq8A4Fu7XmhG0=
X-Authority-Analysis: v=2.4 cv=bb3+w+PB c=1 sm=1 tr=0 ts=6b2251ee cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=NEAV23lmAAAA:8 a=VwQbUJbxAAAA:8 a=1501eW_XAQY_k9SjNJ8A:9 a=CjuIK1q_8ugA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: -ElK4jgjFYvldf1d3RXTegXl5tSq7ivu
X-Proofpoint-GUID: -ElK4jgjFYvldf1d3RXTegXl5tSq7ivu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzNSBTYWx0ZWRfX8t5/oTILZxwR
 GbU+1c5r63oDUCGRlhftI71kKLnK0ls6M8BiiZ9SraLaUBhIUVL7tJ3PkNLek0ttTDuJuR0vW/2
 qTZ3zj4cVyc/zZ4ZzTdkGsZ37HB7BOEj/xUaE3Wfw1BgiYHDSuM6k6V/J0t8XWp+EBsrojTQSAB
 xZ8VK1El4zdL5yNvsxdcd1YgQ4biVO/cT3w+ETa1ztjlW1uAAN5CYpWbXxjTIfNcjgGGN7L6dQw
 J9obkvEGKVVmhsMh9xofwN0lx8v5vsjWh8Tg5hgK7V37cH4s2dyY4b1rdwWRf978ubWPPBm7bwx
 xu/0e9z8H1XeWtYRDm4hZLSpkzo2R1rSFcjmxLZhANdSXHCm+263yzIWC+00wA/PRtju7m/qSVP
 BtGL5z4K73BCFuFjXwOdL/jBJLfgVCkItNA8DPskK/8xl6k+pjrxWaHSPLZkMBO+GnMb4rdIjGf
 ky1zq/BDBspWcFhkX+A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 phishscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160035

On Fri, Sep 18, 2026 at 02:50:56PM +1000, Thomas Karpiniec wrote:
> From: Thomas Karpiniec <tom@wendy.sh>
> 
> The Qualcomm ETHQOS SerDes supports SGMII, 1000BASE-X and
> 2500BASE-X. However, the integrated PCS only includes 2500BASE-X in its
> supported interface bitmap when the platform sets
> STMMAC_FLAG_SERDES_SUPPORTS_2500M.
> 
> Set the flag when the optional SerDes is present. This allows stmmac to
> select and configure the integrated PCS for 2500BASE-X and, once its
> interface bitmap is propagated to phylink, preserves both the
> lower-speed SGMII modes and 2500BASE-T.
> 
> Fixes: 61e9be0efbe8 ("net: stmmac: qcom-ethqos: add support for 2.5G BASEX mode")
> Cc: stable@vger.kernel.org # 7.0+
> Assisted-by: LLM sparse
> Signed-off-by: Thomas Karpiniec <tom@wendy.sh>
> ---
>  drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> index ac7d6d3e205a..0e07225a70ca 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> @@ -786,6 +786,7 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
>  		plat_dat->host_dma_width = data->dma_addr_width;
>  
>  	if (ethqos->serdes_phy) {
> +		plat_dat->flags |= STMMAC_FLAG_SERDES_SUPPORTS_2500M;
>  		plat_dat->serdes_powerup = qcom_ethqos_serdes_powerup;
>  		plat_dat->serdes_powerdown  = qcom_ethqos_serdes_powerdown;
>  	}

Thanks to Loic for reminding me about this.

For the past couple of weeks, I have done a lot of experiments on the
two Qualcomm designs using an integrated PCS: Lemans EVK (same as
Thomas, with the QCA8081 PHY) and Lemans QCS9100 Ride R3 (with the
AQR115C PHY). As mentioned previously, this series as-is would still
rely on the glue to "fix-up" the PCS. So my experiments revolved around
trying to get rid of that dependency.

The main problem is that the two PHYs handle SGMII in-band AN
differently. Both boards use the default MLO_AN_PHY, under which
phylink passes PHYLINK_PCS_NEG_OUTBAND to the PCS for SGMII.

QCA8081 (Lemans IQ-9075 EVK):
- The PHY driver does not implement inband_caps()/config_inband(), and
  SGMII AN remains enabled on the PHY side.
- The PCS therefore needs ANE=1 for SGMII, whatever neg_mode says. When
  I made ANE follow neg_mode (ANE=0, SGMRAL=1 for outband SGMII), 2.5G
  -> 1G broke: AN_STATUS showed link up, AN never completed and no
  traffic passed. Setting ANE+RAN by devmem restored it immediately.
- 2500BASE-X works with ANE=0. This matches the Sashiko comment on patch
  3: pcs_config() sets ANE for BASE-X without TBI, and the glue clears
  it again at link up.

AQR115C (QCS9100 Ride):
- The PHY driver implements config_inband(), so phylink tells the PHY to
  disable SGMII AN.
- With ANE=1 in the PCS (current behaviour), 1G -> 100M breaks: the PHY
  no longer sends a new control word, so the PCS stays at 1G (PHYIF speed
  125MHz) while the MAC is at 100M. An AN restart in the PCS doesn't
  help. ANE=0 + SGMRAL=1 works - the same setting that breaks the
  QCA8081.
- With managed = "in-band-status" in the Ride DT, phylink keeps SGMII AN
  enabled on the AQR, the PCS keeps ANE=1 and the speed comes from the
  control word. 1G <-> 100M, boot up at 100/1000, link toggle all pass.
  However, two issues remain:
  1)While the copper link is down, the PCS keeps the old link state and
    speed. On every speed change the MAC link first comes up at the old
    speed for ~40ms, until the PHY's new SGMII AN takes it down and back
    up at the correct speed.
  2)On administrative down/up, phylink_mac_initial_config() in
    MLO_AN_INBAND uses pl->link_config, which still holds the last
	resolved interface (sgmii), while the PHY is back at its attach
	interface (2500base-x). config_inband(ENABLE) then enables SGMII AN
	in the AQR's 2.5G system interface config.
- I also uncovered a random downshift problem with this board + PHY
  combo (PHY negotiated at 2.5G but then it downshifts to 1G).

I have a couple of extra patches that could potentially allow us to remove
the glue interaction with PCS entirely, but they are still a WIP:
https://github.com/ayaan-anwar/kernel/commits/qcom_ethqos_integrated_pcs
(disclaimer: commit messages may contain LLM slop.)

In short, I am fine with the current series if we accept that
qcom-ethqos still needs to fix up the PCS configuration after phylink.
It at least resolves an annoying user-facing issue where Lemans EVK
reports support for just 2.5G and doesn't negotiate to lower speeds on
its own.

While this problem is trickier than I had expected, I plan to continue
to work on it and see if we can properly fix it. Happy to get any
inputs from anyone here, since it's entirely possible that I am
overlooking something obvious :).

	Ayaan
