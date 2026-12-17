Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527292;
	b=hGiLOxIZGHRBQbDijS2STv/AYl2ioMwqqO/4EmJ3IZr/tFkmfoCfDClEkoiD9lhhTePo
	 tTGj+Oq9SJv4MYsp88v/zFlgdQ5SGfKLNWmZulgPvWTJxyfe1pjniCyp451vzfMhFdnK9
	 wQxS7MaW0Zow+qjNh3lIBtj5C1Pymotolm+CWZS8cF5kcRzxaxp4cVKrdVxG6IGthdaKR
	 X0C6S5zNMSkJofKfOCjyBp8KIwiGjuU6nBICMi9j0ca9dz6VklPWojGftVeZZI55ragya
	 ihBik+delzbnmBFdfxjml8ZXWpinQW2xQf53bFrzPBx6Zg0+tuHvli7hzNA+Kq0G7hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527292;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pPUKy235KPYWvLU/j5qh9NdZKcdh7OxKEdaNjZ47aV4=;
	b=PHroEgI2nl+6dDnJgwhEcD9t1Axv3VlX2D56vWfptBKxAnVk1b+hs4UTNfcfrFx6IzxE
	 3fkqLlE+Zw4ARM/UOSN6AQp6+WNctA8S1fYDbZ9SMyclKdQphZFwU71vDpWh89+KrZO9k
	 gpYW6Ipkyz6nP1eTl6eiR8CJbxtw45FU75bjbdyaM0rEtNRBArmg6ECnlfmj8o9F3zQPd
	 BwNmtK6E4yg0xr3EdOM/DYCljMTSqraGkevb8dBdMMn6iTAyeZrYQQ1W0DBNqmHDLCy4b
	 zFVvF73/aAjiWceO2ZUgjXSK0fJPxfjyb2GYYxNX8e9Ej2dwSLM8swO+JSSp6x5AP9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z4EgFPbR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JzLZMkGP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD053606A337
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:08:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD053606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z4EgFPbR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JzLZMkGP
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHFcd831022078
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:08:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=pPUKy235KPYWvLU/j5qh9NdZ
	Kcdh7OxKEdaNjZ47aV4=; b=Z4EgFPbR3LJA/ZNR9opecJKfthaUec61mm/xMYKW
	5IUimUejlVwBJIppkabuGSqKvljfjDM+pwgxZETNreKI96AD24AFQrUctQXGnaYU
	JMxhUvezQIpUq7hCzpWdsB+uoguIrcLACgZpCNFUThxkRHOtGCBvnMmYvUHV3ZQ5
	u7hXvpO/OgkSTWOZlYbWe7ozXYxEqLPDJt/lY28vYpje5pXKIU2kIPZma/9kr3EN
	NjhyAdKjXcg6LI5RC4VGXWSoudJ0+Hz1KeOZUQQVWZyYtTFoaiwya/T3Yd8DuH/7
	efxt0YuoME9I3baapMUgBDyd647p2gm53iwk+IG+1qxajg==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmbb2ta3d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:08:10 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7dd7794a8f0so121483137.2
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:08:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797527290; x=1798132090; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pPUKy235KPYWvLU/j5qh9NdZKcdh7OxKEdaNjZ47aV4=;
        b=JzLZMkGPEOTS+ZhPpjYWJdUGgolivlhzpZ1ls77MzA+FlOjo3uFBT4aZoCGmt4s7BO
         O1jOxxqTbWCHRuwvHVhXXbGGX8wmS2TWDixIEM2fVatXcDwp8ZC1oqxXxRlpCLJv2hK8
         N2+Q5WsnDfgNta0l5uS8gcnUsp5sTBYkacds4fJ76kuSSsaz84DXFxynzMo6CE48vG4k
         HTHiD9jBJWzJHjGEBilanmTaPUP+r4On70/Su4km8/++aV9IBwDvE1viWSyIgo0xWa3T
         esbYGTkRm5s1/BkqO0ufcmGAFkIZWESzqGsfW5FwxcNjVGCkodZQmItI8xMwE+OTxNF0
         oA1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527290; x=1798132090;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pPUKy235KPYWvLU/j5qh9NdZKcdh7OxKEdaNjZ47aV4=;
        b=A9O8ebm3OR4Su0hTNRLi0MljbIRV/L0375cxOLzVT6zlvQpFvdJ+T9cgG/utSAomM3
         DHEyIyNXuTAD2Yjn0GqO1GQ4F2vzv3XXxjX7e03v4feAutj70bFCw0xr77VEPZ3HQnV9
         NM+yp6dHyDau/U7HwwQpPJ48jQjE3VN3+e7pqKv0JskONw+4tnsCcJRvRCVozlaoPQY0
         dVhr9yxijr3HxRFN3JCrnt/kat0W7OtqV3OO3uFqUVD3IAR1c4xaFugRWTbDJGjQ9PTn
         l9v4W0SHZk1cOBAep1otrOxpcN8gPrFGkm08dLl8JxxinnvbitXqjWZ3GxH4bqsHTh9D
         W8lQ==
X-Forwarded-Encrypted: i=1; AL+hErGCDwsYWOTlTbvqNnbjekNuNtG8w574M3DaQssIABpaPxLWUFLGTdUJPIWA7vY+nH9vhuv65HY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGox8XkqmGaoCDpZXK+YxiETSdFj9SBGAo9FFtrmpQerjroJBW
	qokL5/49HqBcckrXryx3u3WAz3XTg2H/plg3jV27m892XAZOlcxB0E6Datm38YnykHmsHUhG9UR
	alS3yu0MbJtq97jdm0Rgj7udpKNgEAXVO5Hezvewk+eLr/aEohl7CHv4PZmo=
X-Gm-Gg: AZFdTZemthuajc6+jUW3u9AzgkdaAr/53jVTAdSk72x37eFTss0ndIapFYvbaEE15JH
	5vlHKfs3A1EhP2dJ60v3WBw3UbQ0zwOA5uDnz8BXPU26E3zxfTQp49RH+x+1jR15oprzEQK8BDr
	B7499D1V57Ep7gCrIN9UZV4aYOqUyodxEqXGw/OtCijNTGhm4b5jnDiyaEwT8JzN9BjiMmm+ouw
	3LZ0/SXS+fAIwZQFei7y5RYnwWfHkHyJddAQ2DpOCAsiyXuQhdfTJuwaPAq7SYR8L6PO2iQyMX7
	kmsRaDCyJkaCul8Lw+hkCg6B4NVDl2IySP9TQFFmoNDFICJ1/yug/W+LBqvuNfEUT5Ic4VCsaw0
	S/kd5BOgCu5bU74KXJf9XNQXNdGLZgxtEUAqKicsBo8PGcO94VssF2AEhLsnVErcD232zS+Y5RB
	I=
X-Received: by 2002:a05:6102:3ec7:b0:7db:13da:e31f with SMTP id ada2fe7eead31-7dd6c387c7cmr1391636137.28.1797527289601;
        Thu, 17 Dec 2026 09:08:09 -0800 (PST)
X-Received: by 2002:a05:6102:3ec7:b0:7db:13da:e31f with SMTP id ada2fe7eead31-7dd6c387c7cmr1391546137.28.1797527288923;
        Thu, 17 Dec 2026 09:08:08 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb891csm208548965e9.3.2026.12.17.09.08.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:08:07 -0800 (PST)
Date: Thu, 17 Dec 2026 18:08:07 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andrew Davis <afd@ti.com>,
        Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>, netdev@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next v5 07/10] net: stmmac: qcom-ethqos: share common
 GMAC4 address table
Message-ID: <ayQW9416qGGyGTMD@lore-qca>
References: <20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com>
 <20261214-shikra_ethernet-v5-7-ea0221089a80@oss.qualcomm.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="47WHX3y7ulNXw6+s"
Content-Disposition: inline
In-Reply-To: <20261214-shikra_ethernet-v5-7-ea0221089a80@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: Thegs-MilsyhD6ZmfduMgKHZGNC_167Q
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2OCBTYWx0ZWRfX4fLFy+Ca5WIq
 rT2XRjVpSvx5LCjQ7/BO9nbukLXINQZldnJU9iK924SHS/J0BykWxtogc1mjavM/dt3i3LRcipY
 jz8BF+0KgMsbZzS5hz4doRjmBU3j8K8=
X-Authority-Analysis: v=2.4 cv=WrW+otfv c=1 sm=1 tr=0 ts=6b2416fa cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=zKwOmMrpyJZTHoPfYYEA:9 a=CjuIK1q_8ugA:10 a=lqJ5xS2B0M4b1lEahjgA:9
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2OCBTYWx0ZWRfX4kPttXe7PzWy
 HL9KJOJY+qB3IGslm+4bRMXNbRwxlT4B7dB0zJQv6zOnwroudDHWWfpg84dPaaNJ1OJQjZ/iOyK
 nDNRvMMzb7J5gqws/9IrjRzblEourj2AR65j/JCGbH3T+XwmfyvP9nLCo9/35hMaFb/E+42+tAD
 RoBD5PAeBMHAFpuThGjd5/yWcUiwO5i6GyyGaHpxmhwVdTa3MdxziRTtle1KmHE38DIY+nJPg4j
 qw1UbZmsB1CDdYBnn8zGgwTHblKrcI3FxprWRsiQoqSVukIiiPfGitruQFTQqSAdn4NIpvpFMfc
 lBoDL+oeDpBBzeWHqqJpMGlhBTXDK5YsAx4AP+wxkVajQ82D7PikSb64TwV5btNZOOi2CVgk+7P
 2Y1sebKZgLI4eYYsw6/h3ELYyBP4uJ0z1krfHlsLBJLyZc42K2bM/ejQFfAQKLUedztAGldalxV
 ypct+RtVGgtVSNNyv2w==
X-Proofpoint-GUID: Thegs-MilsyhD6ZmfduMgKHZGNC_167Q
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 suspectscore=0 bulkscore=0 spamscore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170068

--47WHX3y7ulNXw6+s
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Several ETHQOS versions use identical GMAC4 DMA and MTL address offsets.
> Store the descriptor once and let per-compatible data reference it.
>=20
> Use its presence, rather than has_emac_ge_3, when passing it to stmmac
> core. This keeps address-table ownership independent of the feature
> flag.
>=20
> No functional change intended.
>=20
> Suggested-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

Acked-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
> ---
>  .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 74 +++++++---------=
------
>  1 file changed, 23 insertions(+), 51 deletions(-)
>=20
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/dr=
ivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> index 3c5b0acbb2dd..0d626247c61f 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> @@ -100,7 +100,7 @@ struct ethqos_emac_driver_data {
>  	bool has_emac_ge_3;
>  	u8 dma_addr_width;
>  	const char *link_clk_name;
> -	struct dwmac4_addrs dwmac4_addrs;
> +	const struct dwmac4_addrs *dwmac4_addrs;
>  	bool needs_sgmii_loopback;
>  	/* Fixed PTP reference clock rate, used on SCMI platforms where
>  	 * firmware does not implement the clock protocol allowing linux to
> @@ -263,6 +263,23 @@ static const struct ethqos_emac_driver_data emac_v2_=
1_0_data =3D {
>  	.setup =3D ethqos_hlos_setup,
>  };
> =20
> +static const struct dwmac4_addrs ethqos_dwmac4_addrs =3D {
> +	.dma_chan =3D 0x00008100,
> +	.dma_chan_offset =3D 0x1000,
> +	.mtl_chan =3D 0x00008000,
> +	.mtl_chan_offset =3D 0x1000,
> +	.mtl_ets_ctrl =3D 0x00008010,
> +	.mtl_ets_ctrl_offset =3D 0x1000,
> +	.mtl_txq_weight =3D 0x00008018,
> +	.mtl_txq_weight_offset =3D 0x1000,
> +	.mtl_send_slp_cred =3D 0x0000801c,
> +	.mtl_send_slp_cred_offset =3D 0x1000,
> +	.mtl_high_cred =3D 0x00008020,
> +	.mtl_high_cred_offset =3D 0x1000,
> +	.mtl_low_cred =3D 0x00008024,
> +	.mtl_low_cred_offset =3D 0x1000,
> +};
> +
>  static const struct ethqos_emac_por emac_v3_0_0_por[] =3D {
>  	{ .offset =3D RGMII_IO_MACRO_CONFIG,	.value =3D 0x40c01343 },
>  	{ .offset =3D SDCC_HC_REG_DLL_CONFIG,	.value =3D 0x2004642c },
> @@ -277,22 +294,7 @@ static const struct ethqos_emac_driver_data emac_v3_=
0_0_data =3D {
>  	.num_rgmii_por =3D ARRAY_SIZE(emac_v3_0_0_por),
>  	.rgmii_config_loopback_en =3D false,
>  	.has_emac_ge_3 =3D true,
> -	.dwmac4_addrs =3D {
> -		.dma_chan =3D 0x00008100,
> -		.dma_chan_offset =3D 0x1000,
> -		.mtl_chan =3D 0x00008000,
> -		.mtl_chan_offset =3D 0x1000,
> -		.mtl_ets_ctrl =3D 0x00008010,
> -		.mtl_ets_ctrl_offset =3D 0x1000,
> -		.mtl_txq_weight =3D 0x00008018,
> -		.mtl_txq_weight_offset =3D 0x1000,
> -		.mtl_send_slp_cred =3D 0x0000801c,
> -		.mtl_send_slp_cred_offset =3D 0x1000,
> -		.mtl_high_cred =3D 0x00008020,
> -		.mtl_high_cred_offset =3D 0x1000,
> -		.mtl_low_cred =3D 0x00008024,
> -		.mtl_low_cred_offset =3D 0x1000,
> -	},
> +	.dwmac4_addrs =3D &ethqos_dwmac4_addrs,
>  	.setup =3D ethqos_hlos_setup,
>  };
> =20
> @@ -313,22 +315,7 @@ static const struct ethqos_emac_driver_data emac_v4_=
0_0_data =3D {
>  	.link_clk_name =3D "phyaux",
>  	.needs_sgmii_loopback =3D true,
>  	.dma_addr_width =3D 36,
> -	.dwmac4_addrs =3D {
> -		.dma_chan =3D 0x00008100,
> -		.dma_chan_offset =3D 0x1000,
> -		.mtl_chan =3D 0x00008000,
> -		.mtl_chan_offset =3D 0x1000,
> -		.mtl_ets_ctrl =3D 0x00008010,
> -		.mtl_ets_ctrl_offset =3D 0x1000,
> -		.mtl_txq_weight =3D 0x00008018,
> -		.mtl_txq_weight_offset =3D 0x1000,
> -		.mtl_send_slp_cred =3D 0x0000801c,
> -		.mtl_send_slp_cred_offset =3D 0x1000,
> -		.mtl_high_cred =3D 0x00008020,
> -		.mtl_high_cred_offset =3D 0x1000,
> -		.mtl_low_cred =3D 0x00008024,
> -		.mtl_low_cred_offset =3D 0x1000,
> -	},
> +	.dwmac4_addrs =3D &ethqos_dwmac4_addrs,
>  	.setup =3D ethqos_hlos_setup,
>  };
> =20
> @@ -337,22 +324,7 @@ static const struct ethqos_emac_driver_data emac_v4_=
0_0_scmi_data =3D {
>  	.needs_sgmii_loopback =3D true,
>  	.dma_addr_width =3D 36,
>  	.ptp_clk_rate =3D 230400000,
> -	.dwmac4_addrs =3D {
> -		.dma_chan =3D 0x00008100,
> -		.dma_chan_offset =3D 0x1000,
> -		.mtl_chan =3D 0x00008000,
> -		.mtl_chan_offset =3D 0x1000,
> -		.mtl_ets_ctrl =3D 0x00008010,
> -		.mtl_ets_ctrl_offset =3D 0x1000,
> -		.mtl_txq_weight =3D 0x00008018,
> -		.mtl_txq_weight_offset =3D 0x1000,
> -		.mtl_send_slp_cred =3D 0x0000801c,
> -		.mtl_send_slp_cred_offset =3D 0x1000,
> -		.mtl_high_cred =3D 0x00008020,
> -		.mtl_high_cred_offset =3D 0x1000,
> -		.mtl_low_cred =3D 0x00008024,
> -		.mtl_low_cred_offset =3D 0x1000,
> -	},
> +	.dwmac4_addrs =3D &ethqos_dwmac4_addrs,
>  	.setup =3D ethqos_scmi_setup,
>  };
> =20
> @@ -1006,8 +978,8 @@ static int qcom_ethqos_probe(struct platform_device =
*pdev)
>  	plat_dat->bsp_priv =3D ethqos;
>  	plat_dat->ptp_clk_freq_config =3D ethqos_ptp_clk_freq_config;
>  	plat_dat->core_type =3D DWMAC_CORE_GMAC4;
> -	if (data->has_emac_ge_3)
> -		plat_dat->dwmac4_addrs =3D &data->dwmac4_addrs;
> +	if (data->dwmac4_addrs)
> +		plat_dat->dwmac4_addrs =3D data->dwmac4_addrs;
>  	plat_dat->pmt =3D true;
>  	if (of_property_read_bool(np, "snps,tso"))
>  		plat_dat->flags |=3D STMMAC_FLAG_TSO_EN;
>=20
> --=20
> 2.34.1
>=20

--47WHX3y7ulNXw6+s
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayQW9wAKCRA6cBh0uS2t
rIs/AQDZLU6pge2Nr9a+Xrxlvf1AIJ8EWmcq2YpclGPttVGx1QD/Xd+YVHXiAEFd
bX8oze/wpQJjI52+jkBzb8WvzXd2oA0=
=A5o9
-----END PGP SIGNATURE-----

--47WHX3y7ulNXw6+s--
