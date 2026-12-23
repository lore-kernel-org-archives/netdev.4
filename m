Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032046;
	b=5RD5WSTjxaSAy8jy2WonStqEHouCbeDixNmoSNkY/aWfLH64a5Q6QRaQPxUiYeCdl2rg
	 SvR3pdocBc38DpguCYyKu4mpJ+o+cKTzkPyPGyKpTR057WqPWsja5tQiPJHEwpS3P0pPA
	 eaBljYfshJUag9b2yb0RHTamWBut5F4ct7Zu2pV++he5ED/K1dk9ZpfLjKPJ3YtgPofdy
	 WnCC0lM5UugmIJQFnmaFDB0u6hOZOV90zz/7oNYR2V44o7BbRWVzjHxHv5wQWivAdZYiz
	 8wHzWcFJHPcSVNpvxepLkcL2nkRNDWEBnyxSIVPwSyIHtUakVPxIf7R70SgLIOMosZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032046;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qJhlDBE+DlLMhDG8for2ZV4dB3FycUNYtOceTML5Wx4=;
	b=AcczCy6sc62BhiZqEsWtghEJeOJdUGi5OSZ5rE3Bss6+KMK6Dd3D6FI76BN3yWBAGe+R
	 mPO3+Bv1xyc6mXVEmt9AqFBVQJs0ejEBqL4Bob6MEcZLKavGdGZnwnI3VkD2QQGHbj0gd
	 ivSWhmBGdzBjTfHHpT6991XbhUeNndbHvqr3JCp+FFhvrRYJLZwY0AIpP7BgL11YxRFCF
	 5KfSTWQYv80kAWDBDiX/RjpFSsHvIUHlD2h805SyO74dG6btuqW6VICTPYX54GfW1f6QY
	 RBYdkwVzvXaP5P+m3gGb0deeaVgmLCzCIIkgUqx/6HMZbq+CWI8GulIQGW331EgXKsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EswosDDv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KVX2tMT9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44C94606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 13:20:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44C94606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EswosDDv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KVX2tMT9
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNCaSXx1459507
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 13:20:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=qJhlDBE+DlLMhDG8for2ZV4d
	B3FycUNYtOceTML5Wx4=; b=EswosDDvkFOAvZx1owcettoQ16dDJeP3huQAZae1
	xvV6L4RdyBkyctDqCf8nWkxrb0vSKQSeGDsgaAVNbP+5tvWubSo8RaU/Z7rPhZC4
	Gti4pEd2s05Ml2Wy5vSFXc0S7HPVoAag3fpU17lXKDFGiP/5hvj6hRza2vXDjY5z
	4ib/0RdqNH2w8cgKkc87EPLV6RcE46piW8Bvxsz8zXvirsC7xqtVHJZZqHmaj+r5
	ctMqH5hpZSFEEZfMP2U1B1tdaXKy5F9PsOJWh72LL8fBn6ftYi7dEQHYpzbA2rJX
	AC3zsDWlS5sLXb03KhYpfBNXT6sbFLLc2W9cH4iqXI1ajQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbceguy1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 13:20:45 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b075c37beso433235385a.1
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 05:20:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798032044; x=1798636844; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qJhlDBE+DlLMhDG8for2ZV4dB3FycUNYtOceTML5Wx4=;
        b=KVX2tMT9JZwgNaAsMLeNSVtTGFopP7Z4W4jeOQmBBEj+bTLRKTciP8rXB7ezvOlVfJ
         sgGiYTmVEj2p54U3S4VRg8t6aTFvU9st/bSgyLFgJQVlVrhKy8GwV7umj9ENqLqn0v/B
         sA1W9nDa12ZBHscV3g5xvV12VxZlG2OjIZpG2eW4Q9eepk/5uxMOQo7WT6a5tAkpNr8F
         Vr7OFVWVsmh+qcjmuv9cfspBHkV24DCFyq+cTkIFCH0bdtDappVdftHf7Ke9geiYvhUj
         2IeYZtjFJy1wfzxFv8Qn2YbkaG1PT6srT8YZdaq+Acw5aPWtVkMUASlWXxWKB/9fqdp4
         xLpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032044; x=1798636844;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qJhlDBE+DlLMhDG8for2ZV4dB3FycUNYtOceTML5Wx4=;
        b=CUaBnnCoTSqRnwsRKkUQXiMgtyR0VKYufTZaJcg/WLTTp3uxnPVce7KkV109ovfJVW
         kU2DIKqzRtEYKKdpaU4svFk7615K7+gCVtP/n+jw7rWWxs4V2W5V3a+jOtYsPsVTKDv7
         ObvD3lD191D5mR2bIzVCOfw7u680C8CyFR9oKs+SkwkBp5uDuL9O6ELIW44DFsYs1ypl
         TlUrZT+oAhfGy4uUEVQOb20D+Bcb9ofd+rP59SUIvMQXj/5f38N45PzPZH7WsJtJ/FUM
         B8afEtqA5HnlWzbmGySExOkhsUEOe+v7q17gqxjskvZZIycHMye9NHTVpu1/Pg7ZNsr/
         rL/Q==
X-Forwarded-Encrypted: i=1; AL+hErGNlXbieIOqaT2ayoRIN42mslRisWRMvYTRJYGLV9qsUGZenmrdjVxfLPcYCqwg/OfCFekdhCM=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2jdLob2lcgH5fxOHhYyGGGTF2nNCpeJ8X1nXxatK2hsFEy7Ym
	/SL4HasyoZjP8PkxG7IGYIs5ldom3oLR3XOUTyRvUee5XEeJpVuwJU4frfoOOVBgpKwrg42yrna
	DmGRjnwYVOhdIiUi8PjCV2+09DrSE4WIACj5nheKHm2ZurBcDIRGYcHjy0eC7pHQasZQ=
X-Gm-Gg: AZFdTZccT1Z6Kc8zsQKtf3+tL+I/5CuAWMN6zY2c6/o27/KYMVGLWg3VdAN7IME59SQ
	VlkDEiEyOt+BTj/Vhb7V0Oaee7MRhCqclLHUXzFdK9rTq58sCGcxIiZczk1dN3EiVQ/p5v5Bx5p
	iizpywy1yN3uS8VFcM9Xl4Utm+MBalHmk9rmW1x/meXuqYhTNa45WMIgMTEEzO0pOsINmjOYB+r
	dNfyZr2/3ZZLAxcMa7/B4HGJs4kIAdwAeq/IgPWt0BElOo8+am+fkAgnaYKSrHPD/8HahbyYr9x
	kAngVKUw50sfsFw/0KfGkSTMQHBfZKRhrx7pPtA2aYBpdHTjzspkUC/uNfm/mhcO63mH4UzJhDO
	v6hH5RJsVafzRNLqJO2puq1iiAhjP/xb4aIMhE8sVHhBdM7GCEsWFJY8cBy6jWz4UPNcmsdjQeH
	8=
X-Received: by 2002:a05:620a:430b:b0:94e:54ca:2d4d with SMTP id af79cd13be357-9562d36e0b7mr762509885a.76.1798032043824;
        Wed, 23 Dec 2026 05:20:43 -0800 (PST)
X-Received: by 2002:a05:620a:430b:b0:94e:54ca:2d4d with SMTP id af79cd13be357-9562d36e0b7mr762504685a.76.1798032043208;
        Wed, 23 Dec 2026 05:20:43 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm191325105e9.13.2026.12.23.05.20.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:20:42 -0800 (PST)
Date: Wed, 23 Dec 2026 14:20:41 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Anandu Padinhare <Anandu.Padinhare@electrifex.com>
Cc: "maxime.chevallier@bootlin.com" <maxime.chevallier@bootlin.com>,
        "andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>,
        "davem@davemloft.net" <davem@davemloft.net>,
        "edumazet@kernel.org" <edumazet@kernel.org>,
        Jakub Kicinski <kuba@kernel.org>,
        "pabeni@redhat.com" <pabeni@redhat.com>,
        "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
        Nazim Amirul <muhammad.nazim.amirul.nazle.asmade@altera.com>,
        Rohan G Thomas <rohan.g.thomas@altera.com>,
        Jakub Raczynski <j.raczynski@samsung.com>,
        "mcoquelin.stm32@gmail.com" <mcoquelin.stm32@gmail.com>,
        "alexandre.torgue@foss.st.com" <alexandre.torgue@foss.st.com>
Subject: Re: [PATCH net] net: stmmac: reset the flow action before parsing it
Message-ID: <ayvKqYklJFWbMaWs@lore-desk>
References: <MA0PR01MB9217AA53B80DEE7EFAA09B3DFD27A@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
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
	protocol="application/pgp-signature"; boundary="1ov/CL4M8AtqW/pB"
Content-Disposition: inline
In-Reply-To: <MA0PR01MB9217AA53B80DEE7EFAA09B3DFD27A@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
X-Authority-Analysis: v=2.4 cv=Jb0pPkKV c=1 sm=1 tr=0 ts=6b2bcaad cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=XLvKn1FcAAAA:8
 a=EUspDBNiAAAA:8 a=Vm7TwTYnXN1wSjx7t1IA:9 a=CjuIK1q_8ugA:10
 a=Tf4lLEZhkH9YqKtwH9wA:9 a=IoWCM6iH3mJn3m4BftBB:22 a=dHlOxnuW44bjfRMq0w86:22
X-Proofpoint-ORIG-GUID: r7153FUXXPuJqLc8nYowq2dlvioZx8Rp
X-Proofpoint-GUID: r7153FUXXPuJqLc8nYowq2dlvioZx8Rp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA1MCBTYWx0ZWRfX3syuCidfeark
 Pj7T1rKyRr04W2oAMLB6qzyQGYLUlRGMwpPbh637EKBwUMarx6JR3XwsJIe5gsnZ4TY2BfJAJW4
 JeJtKPRvlhkwv8/dd2QHoI9QY3IFwq4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA1MCBTYWx0ZWRfX5W3kAVYoFlfT
 dRk+7XvdB/+/HXOxLGQBGP5W+UXfihZbFcfl2bEtaWtnNlsuAKEjxdlUqKdaiaRYwuVSTN7xc3h
 ozt1eeUjS77iFsUqUdgp/1CBTwv41uXq2TeVLXH+Jeop+mZOi7mN98eg4W/DcZ0iPfoSqcGpQZ0
 nRy1zUulENW88VuOEs11LIc73l3rtnGIkydTjAaar7A+lJLF8IZvshT3xH923yEHfIYa4c7wZXw
 By2CoKtGqpoxmYtFOgKy5klMvyzuIxSUrF8DfgGFfk6y//p0PHUVuzt7hsI2TZCMdWFhznJmgrF
 sl3uR8ymq0CcT3KXWpRp+N7rxeKZVe6VoC6n/7lmEq82547SCL7gy/pvItRerlifK/JAztLjJ+l
 cTfHUngXzvFUrlEponZAjKcqG9I5FhK5YtZo5qnZLlNdLYimbas0PQQAYZSkpRsU92l0z3v3gFO
 ilYI+dHlyTSYb1LVt5A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0 priorityscore=1501
 suspectscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230050

--1ov/CL4M8AtqW/pB
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> tc_parse_flow_actions() only sets STMMAC_FLOW_ACTION_DROP in
> entry->action and never clears it. Since commit 5536d7c84363 ("net:
> stmmac: fix l3l4 filter rejecting unsupported offload requests"),
> tc_add_flow() returns early when tc_add_basic_flow() rejects a drop
> rule, e.g. ICMP or IPv6, leaving the parsed DROP on the free entry. The
> next L3/L4 rule in that entry then gets the inverse match bits, even
> with "action pass". Without skip_sw the rejection is not reported.
>=20
> Reset entry->action before parsing the actions.
>=20
> Found by an AI code review agent. Reproduced without instrumentation
> on an ADSP-SC598 EZ-KIT (snps,dwmac-5.20), with eth0 up, hw-tc-offload
> on and an ingress qdisc:
>=20
>   tc filter add dev eth0 ingress protocol ip flower skip_sw \
>           ip_proto icmp action drop              # rejected
>   tc filter add dev eth0 ingress protocol ip flower skip_sw \
>           ip_proto udp dst_port 5001 action pass
>=20
> devmem then shows GMAC_L3L4_CTRL(0) =3D 0x00310000 (L4DPIM0 set, as for a
> drop rule), and 0x00110000 with this patch. "ethtool -t" passes as before.
> Kernel selftests were not run.
>=20
> Fixes: 5536d7c84363 ("net: stmmac: fix l3l4 filter rejecting unsupported =
offload requests")
> Signed-off-by: Anandu Padinhare <Anandu.Padinhare@electrifex.com>

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

> ---
> Also checked with an IPv6 rule, without skip_sw, with an L3 rule and on
> the second filter entry. Traffic through a pass rule and XGMAC were not
> tested.
>=20
>  drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c | 2 ++
>  1 file changed, 2 insertions(+)
>=20
> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c b/drivers/ne=
t/ethernet/stmicro/stmmac/stmmac_tc.c
> index 5df6ef1dd438..b1124fad3939 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c
> @@ -424,6 +424,8 @@ static int tc_parse_flow_actions(struct stmmac_priv *=
priv,
>  	struct flow_action_entry *act;
>  	int i;
> =20
> +	entry->action =3D 0;
> +
>  	if (!flow_action_has_entries(action))
>  		return -EINVAL;
> =20
>=20
> base-commit: c7e9456f54e0ca943a63b627386add955565b9fb
> --=20
> 2.53.0
>=20

--1ov/CL4M8AtqW/pB
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayvKqQAKCRA6cBh0uS2t
rFr5AP9o0E0OgqOS/Nq7Omp7jGwMRWb3FGzmujaqhsyRytjk/AEAgTLgrHuL0SmB
3D5G0MBqOK58PVeM31XbG3ntXqULyQI=
=cI+2
-----END PGP SIGNATURE-----

--1ov/CL4M8AtqW/pB--
