Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431160;
	b=0tENnJwiXJhohBsYXEV61vZBGNxPqzuIRjZFwC8cVAFcjkF9sO+FEy7OFEPWEsR+jFBQ
	 oF99quJgOIga5oREGjoNkQcKgJAVkrV5Y9OJ/+C0K/33YqZxvM4VM9iMI8lNimxXVd2W9
	 H7O4lrUEzaeqoIEbc1wpCCgDCTGaLWmkR/FuXRZich93EIyS5HrYmQArL9p6PuUTwnvlS
	 RCkX3R6BYH+1YdBllw8tSJXY81DNzYeF9+8w7QXg6EDJ5Ybq4qW9B8xZT7k1CipE4cdhX
	 CFTEPf16ncMchgAK4sTb7pWhynOclS0n1+dTtdj00JFLDWZGiwCw0tM1O/Qbn5e0++w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431160;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4ckLIxfKRHi91aGM60iREkugU2RaRwxFbiHoYOuU7cU=;
	b=JO2hR2WJ+GaEA+x9kqXmHbQsDZg71NDslDMk5PLe64/+putfx0YIvuH/57Eqb4v8CdqO
	 LyVEDsreigFYE1dQvJbI/C2uKX1pWFWKoL/1ztFzQRaIDthx6jW/6HgtlpNR9gWC6K+23
	 urBQ3HnIR8Z8ng8OI0B3wzJxK/AGBQjYGDS2+ICBUegY4qRX6qOMgjj0ilnsbBBsye9fM
	 NX8K4xTMwkpL/+ZFk9MaO3HzwugsY32tVCJGwtrqrvJduBOQkwFaOn6zLTeJBe7SFtV87
	 nSiJuQY6nXWCddVPdURyWmk5Ccy0XQs6KtjUPtFZcbJvsUOuPdrsZCZY0LL4J/q1joQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O2pTFlNC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R2eRGuqx;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94919606A32C
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 14:25:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94919606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O2pTFlNC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R2eRGuqx
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbOQB2030893
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 14:25:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=4ckLIxfKRHi91aGM60iREkug
	U2RaRwxFbiHoYOuU7cU=; b=O2pTFlNCDmGjZleQp9vyumBU40beaUcLUrCc/DI8
	30g0MWUFbHbBY3CVJOWj9h1QxiK1j41FC8tS8TLPJP3tqwF4rjL272PceMPb+G/7
	pNi/7xHT/Xse5VhwIDfHlbQM8oKlWGYdRXxlF4KtNIDPx1KhpuOs24Mn4tEiIja1
	mYyxvp/YUGV4gjJO5rL2oImo0w80CC0Mlc5DObG2146Ut4zWcEWQS5EajOtlQh8B
	xXL8PV8bAqBzYZbgzWXy/vW6rPAy0/y6FSbcf7/ob8lbVm2eHH42bqW4TE5ze03S
	FyJ2jG2VHBqSXiZpdW8fQAlh7sS0TOkaDHcxNe16AlLIoA==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjjvcp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 14:25:58 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7db3623d63cso342837137.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 06:25:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797431157; x=1798035957; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4ckLIxfKRHi91aGM60iREkugU2RaRwxFbiHoYOuU7cU=;
        b=R2eRGuqxoZ5mNDxzqAx1MVzwMwD3NW/5T8cuRlS4iQApTbbnbg3hVmpeeSZHWW8/fI
         JlpIjpaoyiQUSZngCGhVeGvQLIS2CQjRWJw+cwvhzy2aTpqcf5epz85LZQF4NUt4ay9q
         z8IGPT0u4eWxzCh2jtyGrc1Al9Pf3FflkI54PA/yXseWdwdxCiF9Ws4STOLhAUcPR8jT
         07QTzbvK4MLb+PE9T2PfLst8dNrnW5uY/pOfEFfpmdyIrOvnPwF5K5UuErWNtosNWjJJ
         L1mUkC8kx0YXseAEIj9BKrxiq2Gh3PldrLOVqTXbN12++BXdsUmNdxL+b5xvOaJs4GwT
         OeUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797431157; x=1798035957;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4ckLIxfKRHi91aGM60iREkugU2RaRwxFbiHoYOuU7cU=;
        b=Y5AcUy1TtEgOs+Tpr+C0ztfBe7vHRhvIORZmEvoXkQdVnyq+t4mE5jVlnJr/hSdXxQ
         KOvVVQZtLfNBfpZUEvAxhHOu3/OvJtdAJdIiA4gG6IACQHdMh+5GTACij80+QWTkaxJz
         HZoWIb79u0VhTMEXTYfHpeQ3JZ2zlO2g+PASYsebVuxrx5ATuahjWtLhb2/NMbydBFMA
         edIxir4xJfOHfL5c3p9SzZRmKA452hKWw1HT0v9gwsyAu+fp1pcn+WkIoOlPl4mF+P7Y
         Imhj8sjFzmSmM1Keb7bt9fZNHtaLtRfkItHPbR2fghpCuucvGbeks8KXd39k2VPtf4/3
         Xs5g==
X-Forwarded-Encrypted: i=1; AL+hErEI9bHrlKHrn47WlarnxShrLCgxsM2pRUj2cKgi7kDYEV3HjtN6Bb913teXlNB5gOAXKdSi0qQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/AF/J22g4lhF64sMm5ID/zoDE6m0X7eNQiwATiBAQDSc+xAfd
	O/tNDDnTNDBSr6OuxRIsoy2YRJ1B/x6QweepRVeUPpvZuzff9QORRBwhy+3ed4P29pTYWW617VW
	Cud9MCCQZJSXKW93/kB/JoDp597ExvI9jfsoxxHWYpNlsWBvnRRS9aefE66A=
X-Gm-Gg: AZFdTZetbsYI3xuuWjk5akl/5/EqLW5l3hFRN4KZO8u0bOLUaA+Ddkr2hpFoIBzq7nC
	WO1eZ47bNenANesfyle8WSZlmcYhdP2WWGWlhIxcl6TsmwyuliSU0e8fo926wFECdGCtDmky1Ch
	8buNNi7g6oMg3lahP0hKqwMqc7qjugTIQ/ZbmXKEVe7Fla0C0hyR7BXUNcURbA41KpZLJdwTO4J
	Xp/kQZuZ8dmrPmV8PIPSck1dW/nh+HnSQDeYWCtCjze5psa+OXGlGnj7cQ3giA4g0SDqzReEVFU
	AagAQ/OeM0L/UwDTWK0bMIsUkkzymy3t2X/z1xmpLk/mFy5vvrAQgvFoTxlDzz8tPzrkizAFlna
	7C4w+ib7xHx7zHmwXEJqPwGzwNGn2dJJZwGwqYQPEDlnBZrqxKrhSmDZWg/i3s3FmjzJUhngQzs
	U=
X-Received: by 2002:a05:6102:2911:b0:7dd:604a:25ff with SMTP id ada2fe7eead31-7dd604a2968mr41761137.32.1797431157265;
        Wed, 16 Dec 2026 06:25:57 -0800 (PST)
X-Received: by 2002:a05:6102:2911:b0:7dd:604a:25ff with SMTP id ada2fe7eead31-7dd604a2968mr41722137.32.1797431156643;
        Wed, 16 Dec 2026 06:25:56 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd030cesm136568065e9.0.2026.12.16.06.25.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:25:55 -0800 (PST)
Date: Wed, 16 Dec 2026 15:25:55 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Chen-Yu Tsai <wens@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        Arun Iyengar <aiyengar1990@gmail.com>,
        David Laight <david.laight.linux@gmail.com>,
        James Hilliard <james.hilliard1@gmail.com>
Subject: Re: [PATCH net v2 2/2] net: stmmac: align BUF_SIZE_8KiB to 16 bytes
 within 13-bit descriptor field
Message-ID: <ayKfc9JVnNhEvjDW@lore-desk>
References: <20261213112607.477267-1-wens@kernel.org>
 <20261213112607.477267-3-wens@kernel.org>
 <d4e1c803-8c45-4577-916b-da8673f189d2@bootlin.com>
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
	protocol="application/pgp-signature"; boundary="6czNrF8IqeZpUU8d"
Content-Disposition: inline
In-Reply-To: <d4e1c803-8c45-4577-916b-da8673f189d2@bootlin.com>
X-Proofpoint-GUID: -v6hifH7L7U7RIBA0EfuzHk-QJgoPN_G
X-Proofpoint-ORIG-GUID: -v6hifH7L7U7RIBA0EfuzHk-QJgoPN_G
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX7jaHH8cOqDPx
 m/dc60PhoVl6uFXwoNxGWrury05pywvLum0lbzZifcEJSyfn/4fuG4RT2pBeTF8BU/x7gpd6VwB
 eT41ouNrYosYKAK2/ViYYAukCXV2UfY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX6MsDALHshpCr
 R9rWB+ipFchpqPvsqZafMOKFrdPDCoNEqSEuWUVPVjgiOS+MEdHG9ZCAorYdCddLJuEdvgTTNDa
 +Pi88D6QaE79vTR0BoCpp8bGwqHXgHiY4HP0TUyzRGBGomgQZk6ygBbFyqXfIpIY5YHWrrZw0LZ
 E0PdV4LhE9SLbd4yxHqL3nt2p5NN1fIwCimKGktSDbhRHVDOttOsl5OpaS4pzB7lStqP23Moe8+
 0/0U3b3LXcaQdE43HlbUe9WMek+QJc2AGVGsz2OcmseM8fZlAWXWXHWXvrGgKdnu5FoXD/JHTRG
 VYS66fhlZKkBbyFyfjN/oxiHXpQ6idnmvoXnveQgH07wTpSmNDg1IYOpoqq48RA5w2xvhWZsvjW
 eEdGco1MIs85qsr0+yvjWNWyQ5Q6TPnD2Wegyg0XfPw7e1ypRLtu2xxKuxnmIJUe9VjEzzzpSYc
 IRFkFnLAD+3VsbJcIFg==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b229f76 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=yBYpec10AAAA:8
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=P-IC7800AAAA:8 a=6olbXb5c8WQWUXb5WsUA:9
 a=CjuIK1q_8ugA:10 a=bQsdNwDlPAliOmd58EEA:9 a=-aSRE8QhW-JAV6biHavz:22
 a=zbxmTX4fiVD2UiCe4Dha:22 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160057

--6czNrF8IqeZpUU8d
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Dec 16, Maxime Chevallier wrote:
> Hi,
>=20
> On 12/13/26 12:26, Chen-Yu Tsai wrote:
> > Commit 8137b6ef0ce4 ("net: stmmac: Fix RX packet size > 8191") changed
> > BUF_SIZE_8KiB from 8192 to 8188 so it fits in the 13-bit enhanced RX
> > descriptor RBS1/RBS2 field (ERDES1_BUFFER1_SIZE_MASK) and is a multiple
> > of 4 bytes.
> >=20
> > However, DesignWare MAC DMA engines require RX buffer sizes to be a
> > multiple of the DMA bus width (4, 8, or 16 bytes for 32-, 64-, or
> > 128-bit buses) [1]; otherwise hardware behavior is undefined. Because
> > BUF_SIZE_8KiB is used as the RX buffer size across DMA descriptors and
> > registers, 8188 (0x1ffc) is only 4-byte aligned and violates the
> > alignment requirement on 64- and 128-bit buses. In addition, in
> > enhanced ring-mode 16 KiB RX (where des3 =3D des2 + BUF_SIZE_8KiB and
> > RBS1 =3D RBS2 =3D BUF_SIZE_8KiB), 2 * 8188 =3D 16376 exceeded BUF_SIZE_=
16KiB
> > (16368) and pp_params.max_len by 8 bytes.
> >=20
> > Align BUF_SIZE_8KiB to 8176 (8192 - 16), matching the 16-byte alignment
> > of BUF_SIZE_16KiB (16368) and BUF_SIZE_2KiB (2032), and keeping dual-
> > buffer ring-mode RX (2 * 8176 =3D 16352) within BUF_SIZE_16KiB.
> >=20
> > Also cap dma_buf_sz to BUF_SIZE_8KiB in stmmac_setup_dma_desc() for
> > enhanced descriptors in chain mode, where des3 holds the next-descriptor
> > pointer and hardware can only write up to BUF_SIZE_8KiB bytes into
> > buffer 1. Otherwise, lowering BUF_SIZE_8KiB shifts the stmmac_set_bfsiz=
e()
> > 8 KiB/16 KiB threshold down to MTU 8151..8162 and allocates 16 KiB
> > buffers that chain-mode descriptors cannot use. Note that until
> > multi-descriptor RX is supported for enhanced descriptors, frames of
> > 8177..8188 bytes in enhanced chain mode (on 32-bit DMA where 8188 was
> > previously valid) span two descriptors and are dropped by
> > enh_desc_get_rx_status().
> >=20
> > This issue was found while auditing the other BUF_SIZE_* definitions
> > against the DWMAC DMA bus-width alignment requirement. This patch and
> > commit message were drafted with Antigravity (AI coding assistant)
> > under the author's direction and review, compile-tested with W=3D1 C=3D1
> > on arm and arm64, and hardware-tested on DWMAC4/5 cores on Allwinner
> > T527 and Rockchip RK3566/RK3568 (enhanced descriptors were
> > compile-tested only).
> >=20
> > [1] STMicroelectronics STM32F4 Reference Manual (RM0090 Rev 22),
> >     section 33.6.8 "Rx DMA configuration" (RDES1 RBS1/RBS2);
> >     Intel Arria 10 Hard Processor System Technical Reference Manual
> >     (683711, 2023.07.23), section 18.5.3.2.2, Table 192 (RDES1):
> >     https://docs.altera.com/r/docs/683711/22.3/intel-arria-10-hard-proc=
essor-system-technical-reference-manual/mac
> >=20
> > Fixes: 8137b6ef0ce4 ("net: stmmac: Fix RX packet size > 8191")
> > Signed-off-by: Chen-Yu Tsai <wens@kernel.org>

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

>=20
> Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
>=20
> Maxime
>=20
> > ---
> > Changes since v1:
> > - Cap dma_buf_sz to BUF_SIZE_8KiB for enhanced descriptors in chain mode
> >   in stmmac_setup_dma_desc() (addresses Sashiko finding for MTU 8151..8=
162)
> > - Document the dual-buffer 16 KiB ring-mode fit (2 * 8176 <=3D 16368) a=
nd
> >   the 8177..8188 B chain-mode drop trade-off
> > - Dropped Maxime's Reviewed-by due to code changes in v2
> > - Testing on DWMAC4/5 SoCs (Allwinner T527, Rockchip RK3566/RK3568);
> >   moved detailed test notes to footer
> >=20
> > Testing details:
> > - Allwinner T527 (Orange Pi 4A, dwmac-sun55i / DWMAC4/5): verified
> >   DMA_CH0_RX_CONTROL =3D 0x00083FE1 (RBSZ =3D 8176) at MTU 6000.
> > - Rockchip RK3566 (Quartz64 Model B) and RK3568 (ROCK 3A, DWMAC4/5):
> >   verified RBSZ =3D 8176 at MTU 6000.
> > ---
> >  drivers/net/ethernet/stmicro/stmmac/common.h      | 2 +-
> >  drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 7 +++++++
> >  2 files changed, 8 insertions(+), 1 deletion(-)
> >=20
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net=
/ethernet/stmicro/stmmac/common.h
> > index 947eac0170aa..fe47760058d7 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/common.h
> > +++ b/drivers/net/ethernet/stmicro/stmmac/common.h
> > @@ -533,7 +533,7 @@ struct dma_features {
> > =20
> >  /* RX Buffer size must be multiple of 4/8/16 bytes */
> >  #define BUF_SIZE_16KiB 16368
> > -#define BUF_SIZE_8KiB 8188
> > +#define BUF_SIZE_8KiB 8176
> >  #define BUF_SIZE_4KiB 4096
> >  #define BUF_SIZE_2KiB 2032
> > =20
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index 428f8759b048..d30b3871fe14 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > @@ -4201,6 +4201,13 @@ stmmac_setup_dma_desc(struct stmmac_priv *priv, =
unsigned int mtu)
> > =20
> >  		if (bfsize < BUF_SIZE_16KiB)
> >  			bfsize =3D stmmac_set_bfsize(len);
> > +
> > +		/* Enhanced descriptors in chain mode only use buffer1,
> > +		 * which is capped at BUF_SIZE_8KiB.
> > +		 */
> > +		if (!dwmac_is_xmac(priv->plat->core_type) &&
> > +		    priv->descriptor_mode =3D=3D STMMAC_CHAIN_MODE)
> > +			bfsize =3D min(bfsize, BUF_SIZE_8KiB);
> >  	}
> > =20
> >  	dma_conf->dma_buf_sz =3D bfsize;
>=20

--6czNrF8IqeZpUU8d
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayKfcwAKCRA6cBh0uS2t
rCRwAP9oPNmurTEQsvm5/aUvqMVO6y7/MAtCIGyq2zrEPkIRBAD/dRr1fnflsfrf
YrloJXbOHH4hwDFv5zMHlwUXddD5oQU=
=wyqi
-----END PGP SIGNATURE-----

--6czNrF8IqeZpUU8d--
