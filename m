Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798046777;
	b=GNq/+yaHln/ARNqFTQbbZu0aBd+DcMn4XaJIcQV+mSYK/zmkBvarj4OdQH/cLZaDKKFe
	 8viLeRt93QoQ4g25MEzGo7VYoOEF6EQipMfiCcMnm2ARbGBsrct1++i7EnW/hFSYmVxq8
	 sNH8GtRF2Z1aQTu9rc5zqReWVB8GAPrlUVY6Fk/9dk7sNiUEjnKyqQQt3GwwkyxS1yMrl
	 jAmaoVFUWGhS0xa2loOKRlxKK/mdkv15dUoSCqqaeLTrKshSm1jtLv9K2Ox7q9Zn2XrVw
	 2I7FsqS2MdkBEEup2qZn0b5xpcSX1rLDgDp/Gf3gahy7gjG8tRc0rB/WvIEWpri+THQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046777;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=oDeibHHXV/taU+36E3mDOduZANHvmozwCJx5RdhyWbc=;
	b=ryrWxwQndmOqTFDVwLlTBbozNp5klcy8Knz/XS4fDVj/AzBbvmfGDz5ewQWajGCSXoJw
	 +dP1mDlnVAFtKDdAsSi31nXkUBkiG8d1muXIgGUGPcCdya8cAhqkggOFbiF4twMv3u8dA
	 8Oug9A52/GZgOren+3Eh8wubhAeDL1IpOVePwhWtNkOl0KDMZwAnGlr4SIdin7UW1x2xU
	 LxU39qlNy0MZg8WxcMKZEC8PhwFya9WAGw/UBwHpLFVu3dT8o3unC8tJ3ooNPFGhXN4rX
	 a96I0DttS/0gIJ5MdldoPX+RM1YTg9eZcaxe2/B4pPWyLHilanmaBsczOPGaR6CDsQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i1TQj8jD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RsmdAdzT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CEF8606A336
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 17:26:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CEF8606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i1TQj8jD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RsmdAdzT
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNFpf552701367
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 17:26:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=oDeibHHXV/taU+36E3mDOduZ
	ANHvmozwCJx5RdhyWbc=; b=i1TQj8jDH2omGTZm+z0iK+zykImZtCfNdjKvdlHW
	MESDfZpeDfFde1PACwLY99v0/Yr1/dqZmKTES1Up+ccexIa1d9P7dCpJyPxIbsEj
	vORDmmYNvi5bXSq82eJWkJi1VyAXxQewy/ob7nXfHrHXixjuAvpVLxBe8uLIXe8F
	rhxT+p3oPzmXNEClXLGmILjI3KFcfmwpJ5ut2gqimlgb71694qMFGKceuTsgCyNw
	Yc7sLa5WsATbfbOP2jldkkwT8l7XBt5QMjkQz7q8m4j/ZGZQzcKOdXnRBftUqbsl
	WZ2XHVhf6055zQTt8HTLPB1XchQYxotVxVE19fWeqhWz5Q==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbax9ku4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 17:26:14 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94e09c4d687so306622385a.0
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 09:26:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798046774; x=1798651574; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oDeibHHXV/taU+36E3mDOduZANHvmozwCJx5RdhyWbc=;
        b=RsmdAdzT2rUciaPcwjRUm0PIBoV6ZqbFjPps13AmwJyj4IS3kC2UwNiHNY3wvcXW7N
         iJ4F06zOD2HsY43D6B2qSHO7ufQIxV4KBiyho4FBROEmevTIjTHj5vo/R/65+aNW+8no
         8gUf/R7oEu5iqxglj+g2YSj734mnuB9CtbOpsv11wjqgtueiobZfwLGGE9chB9Cmwvpl
         QUkSdj0sE2or5nUMdfZCdIc7D11cncgaqkMlGT/d+sQtltHmNjILhR7ChiS3rVbRQBge
         DPP0D9HlLNgdQgn1HxyYP/Esntkj6mkWNZ+VH2xqP8xYhY8rb0+0yJucKxm1E2Qm+bjA
         SPvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798046774; x=1798651574;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oDeibHHXV/taU+36E3mDOduZANHvmozwCJx5RdhyWbc=;
        b=jF8wIP7//hAJJpEFRyRtQ97Qd2yUjDew8jd4OjbHk4ytEde3HHAeQIv7UsLyvoK/lJ
         NeMOtEKGq/wTB0ZT+VZKKcWUFUUcvfQq/imeChs1qGHn6WHKAFX5EbggVv7m29w6r9sj
         SrArwUwPi2zhllRpdYCoCPpzOOum98hPlEz/DRxM8fHDrnQa2PLRDahPtZpNlpKfR5+u
         QZhTbA9OVqBP6jkdAhGycnu9w2iX0UQjwtPF2qI+wEIEKHJdhuoSTj3jKyXyQe2MDx/F
         Fqw2f6xD5uHxyf1uKVZO9hW7XR3uQLOSdpFXev4XxntcW49bWCZupYeXkekpIuJ08Cof
         qImQ==
X-Forwarded-Encrypted: i=1; AL+hErEOj0vDY6z05fFgogOdt5n/PJPPjXc9uQ+ohdz9YElqSCFHLHVG8PgQNp2A/BiJKfxBt2Q0h34=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXJMIjnI/J4cGQW0BNzIBso21j4RN278ES89Gk/uGZoQhL/qlO
	0O9C41Q78yszOIumUWtBDVmZTdJL/W5B6HWIdc+vKOctzxWJ9971ecR/srVBoUBoTaFvL3yid0k
	90KHw8lhYJt3NebUlL4bTtAavC7DrIxx+YO2YKcLoDMSskKaKYE/49lTYRrE=
X-Gm-Gg: AZFdTZfaT2dQLcXNBYCacwqk7fErmVjmPuxnfeTVjTDP7m8iR/pHu46UYrYqrdL5H1J
	2yI8lzA7gtbhKLnRsx0Ta67tdQJlgW6CNB+C4M2e3gEUUzlUIj7MwYuSYUII3EaH5Nb5HiEga1e
	NJY80F5yuZpGfaIxREKBAfteJgbdLhXv3AJCl1e2TtpIlNwqjIN+/5klWhvPpViSIzjOQJ6UXPu
	2IdvmcOHl+vcgkmzgl4a+pfkDL/gsGY9ubzC1o0yGM8FWoCVl+5a7gmNESuuv3ykZGtMdIlmyLe
	/YqqCSXLefcAC8EbrCF1pa+WTMXJWBiC0E/F2d56Mkp5OAK35gnV7r89dSxgvekYwMoBeL905L0
	xsTN8io1Z0eKEbXIQhFOnyzMXyBS0soqN2u5NJWJYwqn6FymsBX8iV45ohkU++VVv3+3jZJaFWW
	o=
X-Received: by 2002:a05:620a:3f97:b0:94b:4841:66c4 with SMTP id af79cd13be357-95629a30f06mr1128061585a.11.1798046774087;
        Wed, 23 Dec 2026 09:26:14 -0800 (PST)
X-Received: by 2002:a05:620a:3f97:b0:94b:4841:66c4 with SMTP id af79cd13be357-95629a30f06mr1128056685a.11.1798046773545;
        Wed, 23 Dec 2026 09:26:13 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a5c3sm422246f8f.3.2026.12.23.09.26.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:26:12 -0800 (PST)
Date: Wed, 23 Dec 2026 18:26:12 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Serge Semin <fancer.lancer@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Eric Dumazet <edumazet@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
        netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Jitendra Vegiraju <jitendra.vegiraju@broadcom.com>,
        linux-rockchip@lists.infradead.org,
        bcm-kernel-feedback-list@broadcom.com
Subject: Re: [PATCH RFC net-next v2 10/11] net: stmmac: qcom-ethqos: Select
 SGMII loopback through match data
Message-ID: <aywENLUN3RHplx-V@lore-desk>
References: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
 <20261222-qcom_xpcs_nord_emac-v2-10-8c0578d96f8a@oss.qualcomm.com>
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
	protocol="application/pgp-signature"; boundary="AnQsy1u6z7XE8Yzm"
Content-Disposition: inline
In-Reply-To: <20261222-qcom_xpcs_nord_emac-v2-10-8c0578d96f8a@oss.qualcomm.com>
X-Proofpoint-GUID: Z0XxIyaW6fqkN9oHcPLkCesKRQHPDqb2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA2NyBTYWx0ZWRfXwU1ZMUOQJjzN
 wLvb44hSO7UHE+18HgoXBhQPP0WtGscaugTzmAMMS2lLi/y1lnQzj+o+4X+E3E1tS4x8iwzxW7M
 cd17LYsDsFpU8vCJalUZaP9Y3d9Y1eM=
X-Authority-Analysis: v=2.4 cv=Q+NHcI2a c=1 sm=1 tr=0 ts=6b2c0437 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=TdbIROT6VkbxzaNTYCEA:9 a=CjuIK1q_8ugA:10 a=u95c8BTIuMmpn3_AzfIA:9
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: Z0XxIyaW6fqkN9oHcPLkCesKRQHPDqb2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA2NyBTYWx0ZWRfXyuF4RRvONejY
 DsPSjCn5R2Ii58qoW4L6fU+3v4phox8b+hWtfnFqt8SyW2rxJvYbi1AvzzRNAkYX8itNFTjQczB
 /UHXmTCCa6e3AVsxkRrrbniVs6GmHTUNLNoDqlRzuoWdTe8yvBxUhviGZLwHUd+LcZz91mOP4me
 XXs7kY8mQnUyVTINrozWRUc+PP94d9Rdj/4a8JqihluUB7wyLV1u8CWSDCsyFL6pQRYA3zG0UMy
 y17UKYdYTc6+UjpN+JtyatxIMrruzMLrBKdfVNpqoL3QIxZ1L/DI8ZB/xNBNmIymB7JwOr6LOK3
 x6+WPLJI1UpIGl7m9CtvhOCLR5G+Yb7muivtq0KkAA6y9N1WKWO3nMFM62hEgjMmOtupcb5gppR
 WfzVWT9iWHAUPnBxMxHUHoMKrEaZq2XD3buuDcaBEHfeP2lx27qBB3tz67F21mABjzn0wfueT5H
 aaDozfW4Z4aPoKHaDlw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 adultscore=0
 priorityscore=1501 phishscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230067

--AnQsy1u6z7XE8Yzm
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Replace needs_sgmii_loopback with a match-data callback. Point the two
> existing v4 users at the current SGMII implementation, preserving the
> same SGMII and 2500BASE-X filtering and call order.
>=20
> This lets integrations select a different wrapper register while keeping
> the clock and reset paths free of compatible checks.
>=20
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

> ---
>  .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 22 ++++++++++++----=
------
>  1 file changed, 12 insertions(+), 10 deletions(-)
>=20
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/dr=
ivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> index a5f0be3dbfd1..8ae1fe3beffd 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> @@ -99,7 +99,7 @@ struct ethqos_emac_driver_data {
>  	u8 dma_addr_width;
>  	const char *link_clk_name;
>  	struct dwmac4_addrs dwmac4_addrs;
> -	bool needs_sgmii_loopback;
> +	void (*set_sgmii_loopback)(struct qcom_ethqos *ethqos, bool enable);
>  	/* Fixed PTP reference clock rate, used on SCMI platforms where
>  	 * firmware does not implement the clock protocol allowing linux to
>  	 * query it.
> @@ -197,9 +197,8 @@ static int ethqos_set_clk_tx_rate(void *bsp_priv, str=
uct clk *clk_tx_i,
>  static void
>  qcom_ethqos_set_sgmii_loopback(struct qcom_ethqos *ethqos, bool enable)
>  {
> -	if (!ethqos->data->needs_sgmii_loopback ||
> -	    (ethqos->phy_mode !=3D PHY_INTERFACE_MODE_2500BASEX &&
> -	     ethqos->phy_mode !=3D PHY_INTERFACE_MODE_SGMII))
> +	if (ethqos->phy_mode !=3D PHY_INTERFACE_MODE_2500BASEX &&
> +	    ethqos->phy_mode !=3D PHY_INTERFACE_MODE_SGMII)
>  		return;
> =20
>  	rgmii_updatel(ethqos,
> @@ -300,7 +299,7 @@ static const struct ethqos_emac_driver_data emac_v4_0=
_0_data =3D {
>  	.rgmii_config_loopback_en =3D false,
>  	.has_emac_ge_3 =3D true,
>  	.link_clk_name =3D "phyaux",
> -	.needs_sgmii_loopback =3D true,
> +	.set_sgmii_loopback =3D qcom_ethqos_set_sgmii_loopback,
>  	.dma_addr_width =3D 36,
>  	.dwmac4_addrs =3D {
>  		.dma_chan =3D 0x00008100,
> @@ -323,9 +322,9 @@ static const struct ethqos_emac_driver_data emac_v4_0=
_0_data =3D {
> =20
>  static const struct ethqos_emac_driver_data emac_v4_0_0_scmi_data =3D {
>  	.has_emac_ge_3 =3D true,
> -	.needs_sgmii_loopback =3D true,
>  	.dma_addr_width =3D 36,
>  	.ptp_clk_rate =3D 230400000,
> +	.set_sgmii_loopback =3D qcom_ethqos_set_sgmii_loopback,
>  	.dwmac4_addrs =3D {
>  		.dma_chan =3D 0x00008100,
>  		.dma_chan_offset =3D 0x1000,
> @@ -677,11 +676,12 @@ static int ethqos_mac_finish_serdes(struct net_devi=
ce *ndev, void *priv,
>  	struct qcom_ethqos *ethqos =3D priv;
>  	int ret =3D 0;
> =20
> -	qcom_ethqos_set_sgmii_loopback(ethqos, false);
> +	if (ethqos->data->set_sgmii_loopback)
> +		ethqos->data->set_sgmii_loopback(ethqos, false);
> =20
>  	/* The interface mode is only known once phylink has resolved it and
>  	 * may change at runtime, so keep it in sync for later
> -	 * serdes_powerup() and qcom_ethqos_set_sgmii_loopback() calls.
> +	 * serdes_powerup() and set_sgmii_loopback() calls.
>  	 */
>  	ethqos->phy_mode =3D interface;
> =20
> @@ -710,7 +710,8 @@ static int ethqos_clks_config(void *priv, bool enable=
d)
>  		 * cycled. The actual configuration will be adjusted once
>  		 * ethqos' fix_mac_speed() method is invoked.
>  		 */
> -		qcom_ethqos_set_sgmii_loopback(ethqos, true);
> +		if (ethqos->data->set_sgmii_loopback)
> +			ethqos->data->set_sgmii_loopback(ethqos, true);
>  		ethqos_set_func_clk_en(ethqos);
>  	} else {
>  		clk_disable_unprepare(ethqos->link_clk);
> @@ -769,7 +770,8 @@ static int ethqos_hlos_setup(struct qcom_ethqos *ethq=
os,
>  		return ret;
> =20
>  	ethqos_set_clk_tx_rate(ethqos, NULL, plat_dat->phy_interface, SPEED_100=
0);
> -	qcom_ethqos_set_sgmii_loopback(ethqos, true);
> +	if (ethqos->data->set_sgmii_loopback)
> +		ethqos->data->set_sgmii_loopback(ethqos, true);
>  	ethqos_set_func_clk_en(ethqos);
> =20
>  	switch (ethqos->phy_mode) {
>=20
> --=20
> 2.34.1
>=20

--AnQsy1u6z7XE8Yzm
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaywENAAKCRA6cBh0uS2t
rM6sAP4uL2G09vHSS5tZXsDcNqgld4ITvZRAPT7ddbDUJ6WlhQD7BAN6tdz7Y6lG
k4fzXXqqX+YICFcozikbPL0egtcIlAM=
=NV2M
-----END PGP SIGNATURE-----

--AnQsy1u6z7XE8Yzm--
