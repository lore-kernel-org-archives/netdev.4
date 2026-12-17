Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527580;
	b=L0UYW+dF9i4wiy/iZPjWI07l35mt66XTxXLF20vmyX/582V6rQTjxUJzs/IfFBZZktFS
	 1f/XgeRch2+wxCOd3JkhKXVdDr045envIXk8FHZA9TLHHdImjtKCN6llmRH08j6uO++UW
	 WBe/6wqc/lPZX0Y1iSK9FOoY/CQAwL+cXfd/hXAtX4UaED5LwCZUGcoCvbruP2xNuyErk
	 gX0zj4lClNIcTzUKBrQ6xNYy8xr96zdadhP4mloje5f5em+mPCKEE24geOMatMb3u0CBq
	 NNwNS9PEZIbLOcIkINfS9zgqKrA73TSf6bn3PKkp1oVfmTRJ/mcfBvWNdIO8oOiG/GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527580;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Vdum7kno89dgrt08OmCeLdmnRmmAyUkJEIpuiBOB7jE=;
	b=qeWNYYt5RCSKkWib6G9j3GCILffGCyZ4SaVhDLyxAk7lnVI+Xcn1+Bhw31FKz870l//W
	 j/CuPjMHoR1Zy2tibDSSJfumPbY+k/9LXxiBJtGQVuywOSC6NqqIk4xYLbGMZAWOnfJqe
	 HcTHtCK0bHJ0B+hwPU8dNeZGk3ROshr3/zwrIe4BHwKemdqH3sVj6NhBAVnXNtAa8yHuM
	 VPK5qRdnpxAp2O/oSvfN4tH7uAjrGRITvmwbeXSvLsixvIQKJBawxl+7YthqH8AG9S3IO
	 hL4TLuWsHF4FudMEkzOaYaqiIy9dnV5fYY2XMu/gNhF3EN1ISmX5H2XTVrUybS8G9sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p4gCwN5+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Z2Tpvs/M";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5715606A33D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:12:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5715606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p4gCwN5+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z2Tpvs/M
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8QQv2100886
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:12:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Vdum7kno89dgrt08OmCeLdmn
	RmmAyUkJEIpuiBOB7jE=; b=p4gCwN5+DZ0A53+85qcFA5GzX/sT3PCiQewvZh/y
	YWn+sB47iKJkeJz5ga0wFowSfYo5ELjv8S/TPV4eP7uEKbCKm48myqVvYKwmRW1q
	LhwjyNs0k+DvjTDTd+8Xp0hUc/aegSDbXgb4jD378ldXPWwwWdZi4Du9w9FoMfpF
	y3BxN/koRNEKSC/3zBJ/KaQWxGWIzcdeXcbCJR+5Qc0WHfnn0b3m1VaX3X0QBunM
	MPBrH19t+KGcEWLl1AAv4sdDi8avSXv+JgyjUXZxTcMVjKo1A6Agn1quZCGfaTyk
	nx4a+Zg5yxCJHJGNJv21+oVhySf0PBOikG+AcLYgcChoDw==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcvehvt9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:12:58 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9a189df53acso576449241.3
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:12:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797527578; x=1798132378; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Vdum7kno89dgrt08OmCeLdmnRmmAyUkJEIpuiBOB7jE=;
        b=Z2Tpvs/M78sMR0uvUwNmQwvnYR162zRmq6R+ha6wqKL9NqMDcin6ll5X+c876MRB2J
         qZIcbDNNzxKT90n18Ni8h1izqe1sIQ06TYjovT7XysB2wQroANGaft///C6iCqQeZbDK
         bdxYwJalAO+gAzzucDAERXoe9bqJJsvkaWEINLBVvk/f96YWZ/ZCmY44u5gSeXJYb/IC
         Y/04XYFbrk9Kv0oThmjsltUqLh3uZJW/G5rz6cAaXbEz0515LZ5QFxoWHy+erw4IS/t1
         cJNpTKCff7QwiobZF9V6kGVq7iBOh/JkSM12P5dyAc+vaYKqwSAjts8qkvsYnxF74H5G
         7Ldg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527578; x=1798132378;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vdum7kno89dgrt08OmCeLdmnRmmAyUkJEIpuiBOB7jE=;
        b=nhgfYfbA4K+AIADlBDmzCrRxAFDUG8g2P8a84vAdcCHPXfol9lhCETqNO9iWky062V
         0M8A8WtfXl3OQaO5W5aJ+C3aDSXLTrjiJmgO2YCKjr3sOIO5mdRs2FAYjO6pB5umt44o
         2rJyv8WTdJCNg/rFNAtJ2yktNSP+X0e+L8FTWRRgtL3ZLLOw5eh9oigAe7bXIj/VsWfB
         /3jqaGjIX9FTbD0IyLeLKiVy+9iu8A1zUwTfPqpLwSy7twCoP0Z83a+EnANdvxdgejWq
         IURWggpug98cz8LgLM5WgODt5gYyl1r2Qv7Q+yVgIA9ASmwuxEMi2qXz6FeCj/naL1DS
         xuRA==
X-Forwarded-Encrypted: i=1; AL+hErEXIbzPR/RYV7A9thCgNpCHvw50EajfugTJsJBMZZluNUq331VPUbM23evJcYGfGbWYHNPmz9E=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7cwAFuVCIidObru+DT9FnTkwDnqY77hOC9Nx2Kz/VfhldS/Yo
	003qBqQdsICqvS9Avd12hROD7pGSEE+apDW5aEno0NSvTqmigV3VSCcWzwx+yLm3wCHzbYu/NlR
	zhtRRa1YBXPCMEo+jU4agVb4jTlz+Uoczn5NVACT+bSbTtCslYyr/doO9n9Q=
X-Gm-Gg: AZFdTZfiK4R/siZ/qMLuRyxBJAEkL9hYb53eajoV7I81sr5hrb4r+NbTgwwvCwNp8w+
	UwtvZwkjGt39ZwKzvCEWUKmqkYjm724yua3RYGpGoYCwqg0b62PcbVtoN7TmFjO2yeCQBDQLAzC
	AjqbT4ZhQn5wGmrG/8DS3IRzTw00MhwR+2Xl61cqrSHn3Fey5YUcCN8GNb7V2GU4ulfoKot92Lv
	mg4PfGfsQnOUGVA+s7Ayu90Yl3MEWNZS6cUu43V9dxrhjYCvk4CkLE/ICF25IKByvj63uhAuDCd
	mp2iDNg1k3f571z14Gn8kpIbtrrksBH0GPeHd8AgAjJU0Ttz8TWjSCcj7PPfWG1U/vdF+5TGetF
	T5uirYvpoZFI/UbXe2/KlLgjdkXsq4IffOAJgJFNsoYK5DyOR7G9i/2skLK06nyctkAUU4/ktQE
	g=
X-Received: by 2002:a05:6102:1481:b0:7a1:f951:664f with SMTP id ada2fe7eead31-7dd6c356fc8mr1381724137.22.1797527577661;
        Thu, 17 Dec 2026 09:12:57 -0800 (PST)
X-Received: by 2002:a05:6102:1481:b0:7a1:f951:664f with SMTP id ada2fe7eead31-7dd6c356fc8mr1381653137.22.1797527577015;
        Thu, 17 Dec 2026 09:12:57 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1b24sm242464055e9.11.2026.12.17.09.12.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:12:56 -0800 (PST)
Date: Thu, 17 Dec 2026 18:12:55 +0100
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
Subject: Re: [PATCH net-next v5 09/10] net: stmmac: qcom-ethqos: add Shikra
 EMAC support
Message-ID: <ayQYF-WF9mq2gcs_@lore-qca>
References: <20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com>
 <20261214-shikra_ethernet-v5-9-ea0221089a80@oss.qualcomm.com>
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
	protocol="application/pgp-signature"; boundary="k67b6VAZddAezzxA"
Content-Disposition: inline
In-Reply-To: <20261214-shikra_ethernet-v5-9-ea0221089a80@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2OCBTYWx0ZWRfX4A7/Q03bN8fl
 JiY9PlxzLA67BR0eNI4jMdZsYgFgCB0yLbqIzQ5CFK0TYIX8m15KOVAUTVtfmyCNP0Aw7zM3iCt
 DE9+doAh8a7eerokvianbBYEb4cNTC8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2OCBTYWx0ZWRfX7mC/iP59m5YD
 TJNccFav2yN+bPnZNVnCxH6vhInIhSQu4aBQqo96On+0FKmkOb/Fmb4GkoU1iEfIVwqAsy4AYC1
 T8BzcaCMom7jpJszQOkTIFdbv5VQFDT6FCGd24i05sYwwxHwCnPWDP25cyJIwxOB9G5tQX/pu2R
 faoR2FWhcBO9JBv8AqAMlDjjrtVuoFaTP3T/hHoDPQYMBROLuRxFyFzbd8seDM2zkqwtjFqe6Z+
 hcu3/uEyobzTv5w+4ag4ugPWuhA2gEstarFcFb1fSu8a28PApC8p079gUaPazWV9HhBDo6Ep4yq
 h9B2PmqvaRk9eMTdrqgAvcqwFQNysDix/VEhlzkWm1mr88BfQ+qqvYa9YwgErqxYN5HssccmykX
 j4mnkNIgGvftq+ed8/jBcrRvQDjSniSpZCjsIBoKzp/Ob7y9ESwEvMlOyTvGYFte7clpa9qX0/e
 CjybYYoWprBu16pEaNA==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b24181a cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=-f9DuFLVxWfUW0TeItQA:9 a=CjuIK1q_8ugA:10 a=G2emDI0Jf_Pwz7Czb5QA:9
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-GUID: p2P7FwzUjIVfRjIriqTClQ6D2f0sfY0-
X-Proofpoint-ORIG-GUID: p2P7FwzUjIVfRjIriqTClQ6D2f0sfY0-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170068

--k67b6VAZddAezzxA
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Shikra integrates two Qualcomm ETHQOS controllers based on the Synopsys
> GMAC IP, similar to previous platforms. Register qcom,shikra-ethqos
> backed by a new shikra_data descriptor that enables the three NOC clocks
> required for DMA memory access (stmmaceth, axi-noc, pcie-tile-axi-noc),
> and the 36-bit DMA address width.
>=20
> Set the NOC clock rates through an OPP table to ensure proper voting of
> the VDD_CX power domain. The stmmac core enables stmmaceth before the
> glue driver applies the OPP vote, both at probe and on resume. The
> glue driver selects the OPP before enabling its link and NOC clocks,
> and releases it after disabling those clocks.
>=20
> Shikra's rgmii-id configuration supplies both TX and RX delays in the
> PHY. Therefore, enable phy_managed_delays to select the DLL-bypass
> sequence. This descriptor supports RGMII_ID; no POR table is needed
> for that bypass operation. Other RGMII modes produce the shared probe
> warning and are not supported by this descriptor.
>=20
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

> ---
> v5: describe the OPP sequence in detail in the commit message and clarify
> the implemented RGMII_ID support to address queries raised by Sashiko.
>=20
> v4: set phy_managed_delays to true for Shikra and reworded the commit
> message to clarify concerns raised by Sashiko.
> ---
>  .../net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c   | 19 +++++++++++++=
++++++
>  1 file changed, 19 insertions(+)
>=20
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/dr=
ivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> index 1da727fb8c59..0201ba2e3158 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> @@ -333,6 +333,24 @@ static const struct ethqos_emac_driver_data emac_v4_=
0_0_scmi_data =3D {
>  	.setup =3D ethqos_scmi_setup,
>  };
> =20
> +static const char * const shikra_noc_clk_names[] =3D {
> +	"stmmaceth",
> +	"axi-noc",
> +	"pcie-tile-axi-noc",
> +	NULL,
> +};
> +
> +static const struct ethqos_emac_driver_data shikra_data =3D {
> +	.dma_addr_width =3D 36,
> +	.has_emac_ge_3 =3D true,
> +	.noc_clk_names =3D shikra_noc_clk_names,
> +	.num_noc_clks =3D ARRAY_SIZE(shikra_noc_clk_names) - 1,
> +	.rgmii_config_loopback_en =3D false,
> +	.phy_managed_delays =3D true,
> +	.dwmac4_addrs =3D &ethqos_dwmac4_addrs,
> +	.setup =3D ethqos_hlos_setup,
> +};
> +
>  static int ethqos_dll_configure(struct qcom_ethqos *ethqos)
>  {
>  	struct device *dev =3D &ethqos->pdev->dev;
> @@ -1109,6 +1127,7 @@ static const struct of_device_id qcom_ethqos_match[=
] =3D {
>  	{ .compatible =3D "qcom,sa8255p-ethqos", .data =3D &emac_v4_0_0_scmi_da=
ta},
>  	{ .compatible =3D "qcom,sa8775p-ethqos", .data =3D &emac_v4_0_0_data},
>  	{ .compatible =3D "qcom,sc8280xp-ethqos", .data =3D &emac_v3_0_0_data},
> +	{ .compatible =3D "qcom,shikra-ethqos", .data =3D &shikra_data},
>  	{ .compatible =3D "qcom,sm8150-ethqos", .data =3D &emac_v2_1_0_data},
>  	{ }
>  };
>=20
> --=20
> 2.34.1
>=20

--k67b6VAZddAezzxA
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayQYFwAKCRA6cBh0uS2t
rERDAPwLy8Wtzs/w5MUPLPY8vYylnUlm9OOzg2hczcqLEXITQwD/RRGRZn4ZPs89
pIKjEa/r7GlbNx5z9cA34CLQDAe51QQ=
=dxgR
-----END PGP SIGNATURE-----

--k67b6VAZddAezzxA--
