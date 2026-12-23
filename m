Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798040586;
	b=HFcAT6tP0nskp3x6i26gwHyakxTOGcBAT46j33qi7l1x/NBsnSJ6RZJk1AT6JC8AzKtt
	 Tq4JXeeR7wNwp+JV0R9B64FkgEVsVaOVsvWXMcHBc5zIWsI9TOyoPwwdkOSSNzClJQVVm
	 WL1m6KfG6Bq5rlQ0Js3ug/ZQScjUPTD85X5p7iETzY7Nvc8GMNBIII8lbAGMj9bdEZZEX
	 Ua5Jaj9tigR06KP06xbdGqde/mIwcPjQEQnHd1olJMz4jHVrvhzjuX9FXgUe2tACxO710
	 lTDl6eQcUFv/AGNU+6GoD+N1YUYEccUI37n9KlJD33pJpyxSQruMrW2P43+6quumwkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798040586;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aMqQcTYBUWuVxtQpOAP6bd+Itex89DGAjafIZL5M4ys=;
	b=csi0d2ugRsXGX3s4FYeJLpPz4yXTK3XrtTI3bYlEHnV2TqKAwXVDljRuI0NyXAmjv2i2
	 dIi3xzLCyO6YbrKh+D26T9aNtYPFt80SdTEMhQBlbt5FUO4BL/gNUEAJNNl6pBfLHcX/6
	 KKgKglxB4dGZtRLHXBNwGtDB4MwiYg3xlYQU55LrsUxcTZu0pYfg0vmCb72PHNlobHJIN
	 9Kapqs8z/PLhCgm/ImcourLzjVulDNv9Cbr+KmHiU2ZuTS4i8HrPthGfyoboabe8ldmF3
	 FDJMqol0iwvnmSNt7ADyKXuAMay3GbXGHvBHaANB4JOQkKVay2kJg3WODWuaWfOYHOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lOryuQoV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="H/xASu+5";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93617606A31F
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 15:43:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93617606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lOryuQoV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H/xASu+5
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNCaVXb2511467
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 15:43:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=aMqQcTYBUWuVxtQpOAP6bd+I
	tex89DGAjafIZL5M4ys=; b=lOryuQoVSx968ew8PqfPNayO46W8U7xiDIFlm6Wl
	DVFwSbgnBTz098EC3sBJ211OE4CB37r/330NLO8u1lMCzj1qzucqcVGG7KvBXdx9
	UC60bf9BSjJB/f6CjqfTi0o+YHbUvepuffK2mnjhfZFdV7zzYVETBzB6W2qXBpfv
	SiwbBATcj1Dk5k2dRQXwTxizkWE2UlG6EKbUAsnlF74Lgsyu941vQ+4fHS6cPOG6
	CLlnbewnz9f541/UhY2bjDOlGwPNyy/SFUnrdxE6I+gOiMyzzUeaMPhddwM6VtjG
	AMWZqeCZdpFo9rz2MmLMEH+TCr/0XlxX4ML0XYjOxSaTSA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr0bgbjeb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 15:43:04 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-95452706a02so417488885a.2
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 07:43:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798040584; x=1798645384; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aMqQcTYBUWuVxtQpOAP6bd+Itex89DGAjafIZL5M4ys=;
        b=H/xASu+5qtorDG4yQI6C5P/QhUoy1R0JZ6/sgqdSqIewXDtolw3xIzGPp84VGZpOjI
         NxXuSLLW+VPMkgRzeSiHfdChxYa+aDq1TtS9vPkf8ytbTFWhVYA6RMcBgpjbu7Pu0UbX
         249b9y8BQmo2Z4SKMXpHLnnQiiDMzeRzNOsd4qJhLYyQ6/gA++lcFDUK6u9ItXtw/A5H
         hR9iyJSVeNze2pViQeHQECC712j956hVPMErvIxZkb3v3Jw/8bVud5UxJ/RRqbknU4vS
         AOk/S1qZ6nOS+B33ZmREZ3YjZJdQMVvgATODah2j+/ThhrcA5Q2uNI0mjW0S6xT1HXf5
         a8Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798040584; x=1798645384;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aMqQcTYBUWuVxtQpOAP6bd+Itex89DGAjafIZL5M4ys=;
        b=IWFIkJGiM8a9NT2KD2jKvcku1NE+tr2cJyuUGfOZ2BUS/fWkU/TmEje/ryjsi8ss+G
         hFZtlN3/v4jC3wIJq4fUsphL8DEApcC0GuMdxUAPBnifrJy6TPdNPHOJ486lt9yJ7UAk
         i2PQYJtETrlQjy+H3MTarW8BSm7zzkEGbAOU5rsPqhlasaYGKjuuU0p3fuSY6YImsI5n
         +WMBjiqFX3SGtq/oxR2edfWbxpuZNJvNfGuphtXikrdPSQNNzp4VqbAjEqCCVZHM6qYW
         mOEkek5ED8LBzjgFZia4EYQ5rDNtq5mz0HPLlsHGgYaLirj03JGTi4ohbDrZs+BP/tMU
         PKvg==
X-Forwarded-Encrypted: i=1; AL+hErFw8mtXZc42KpjrVjws+yALtZRztnQAQl3qkgg7yzRAbPvQkMD7soMXAGFZ2ciALh14PiL4y0I=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0aYrmYAAaKMOL9NW8TxZcsB/LJMmZIL7Y026Na+UqbzC+otB9
	K0RpH09u84D8K3Bt83CogZJeBvA/FgpRukymxWtohmKVhj1nbDwmpB6p16s5tFZF1zJrhy46rnc
	dWCulBktIjPI9rGWgIF/5tguQrRf1X00vTD6DqmkrkZRqEkL9QAiaL2YUd8g=
X-Gm-Gg: AZFdTZdc3vx2yj4eALfGYsDgHc9UpXRWJW+f/sAQVra293qJn3LCs+tILdBRIApErGf
	gl3Y5IrZXR3x/bfappMG/fzqnweMEw2Y/2agRYTD6DLrcnaKVNNzIc8u2e+xr1qB0Ihis7WRUsh
	rRF9MRNMSChXRxq/sQsoKeeWS8EuykpTNGGeCh1nmgsGfNM32Xe+YKiJhIDksJE39cAQ7XYW8VO
	UGwK7fu/mT2qAvNUd0A97LEOLV7p2NGwboGhnYEFHC7Lo2iSdztKx1QNXntdrytAB6jnZk7FJNx
	CSAcG9kBy/W20BVg2uiD3nCraeD/QuCDGWjIQlQ/opwIJ/8lEW3eiFOO80kd9BXQTZGZZERiR8a
	h/TBw640cwRuePOZ/lhHtbrQ4hLshBIyjIVdve687GTbtoRONw38ZmhexvfeBvdsZQKypPbxkUD
	4=
X-Received: by 2002:a05:620a:40ce:b0:955:dc18:cadc with SMTP id af79cd13be357-9562ce9a262mr986804685a.65.1798040583352;
        Wed, 23 Dec 2026 07:43:03 -0800 (PST)
X-Received: by 2002:a05:620a:40ce:b0:955:dc18:cadc with SMTP id af79cd13be357-9562ce9a262mr986796785a.65.1798040582599;
        Wed, 23 Dec 2026 07:43:02 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0d5ec9fsm360565885e9.0.2026.12.23.07.43.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 07:43:01 -0800 (PST)
Date: Wed, 23 Dec 2026 16:43:00 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Chen-Yu Tsai <wens@kernel.org>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        Arun Iyengar <aiyengar1990@gmail.com>,
        David Laight <david.laight.linux@gmail.com>,
        James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
Subject: Re: [PATCH net v3 1/2] net: stmmac: Explicitly limit normal
 descriptor buffer sizes
Message-ID: <ayvsBKuOAvxendnx@lore-desk>
References: <20261221184837.3003136-1-wens@kernel.org>
 <20261221184837.3003136-2-wens@kernel.org>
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
	protocol="application/pgp-signature"; boundary="OHvua4lWxMKdNBPf"
Content-Disposition: inline
In-Reply-To: <20261221184837.3003136-2-wens@kernel.org>
X-Proofpoint-ORIG-GUID: HPSUpqrmg6y1_1N5MdirCyYf1K2OpwfG
X-Authority-Analysis: v=2.4 cv=c/0+0h9l c=1 sm=1 tr=0 ts=6b2bec08 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=yBYpec10AAAA:8
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=gOQt5rukfO3s7rVZKmAA:9
 a=CjuIK1q_8ugA:10 a=VyYEQGA0wTgbTrCw9MMA:9 a=NFOGd7dJGGMPyQGDc5-O:22
 a=zbxmTX4fiVD2UiCe4Dha:22
X-Proofpoint-GUID: HPSUpqrmg6y1_1N5MdirCyYf1K2OpwfG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA2MCBTYWx0ZWRfX5hbiszXADEAy
 QLJ045TCF2QLt5Riwk2Gdn9EdGXKh8CqDMQJcIk7PuzJpLWd06sLzEloyw/bsFpMfRX4KuC1bg1
 /bDP7lmEDtNKFA7SRmjApCHbGdckGdI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA2MCBTYWx0ZWRfX0zdGBp/Ma8TN
 h2wWe8sVUqKx/FG/Qq1IAZb8KF3oq828BB7rO+GAf/UmvI+DL+CahdzsHdiYYbCxNToVF1fXXgd
 HDJTgdmnD6XXBf+Jc14U1FmWKCd4wXIQD3gyRU6ppY34k5TDDsDLIdNunChwz5B69dDiRD4RJoZ
 D6qGctGz0phzDaKOdEFJt3RfE+DLd6CSzz8Sr71wAbwS3y6+uBCuUgG7LdZ2J1Mh0PPXMyDXXTS
 nbFEYTR7xf8/gizOi+Z2qJi6XImnrEW+wGC5XXYpTX4Xjt+g7zDyLKzDd0EfcgkK6qGIMbKcRTC
 +KhU/mSLHydeynfk7D6flpmrUSHhLxzoSV5bYNi6Ajfz3IhVDGvqWkYTBfUxTMvcKNC8laad4TU
 fCP8b3MjFyXp6KUwv8RtgTwBh1PQWDGnuMn/FtYk9+t9f1+8+3H3oL2BN3XGVC1IqVozTIEoqgk
 SYILOH4iPfGbDk859dQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230060

--OHvua4lWxMKdNBPf
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Dec 22, Chen-Yu Tsai wrote:
> Normal descriptors use an 11-bit buffer size field (RDES1/TDES1 bits
> 10:0, maximum 2047), and the DWMAC documentation [1] requires RX buffer
> sizes to be a multiple of the DMA bus width (4, 8, or 16 bytes for 32-,
> 64-, or 128-bit buses); otherwise hardware behavior is undefined.
>=20
> Currently, stmmac_setup_dma_desc() sizes normal-descriptor RX buffers
> through stmmac_set_bfsize() using BUF_SIZE_2KiB (2048) and larger steps.
> As a result:
>=20
> - ndesc_init_rx_desc() works around the 11-bit overflow with
>   BUF_SIZE_2KiB - 1 (2047), producing an unaligned RX buffer size. On
>   Allwinner H616 (dwmac-sun8i, 32-bit DMA, chain mode) at MTU 2030,
>   RDES1 =3D 0x10007ff (RBS1 =3D 2047) only fills 2044 bytes per buffer [2=
]:
>   2042..2044 B frames (w/ FCS) pass while 2045..2047 B frames spill into
>   a second descriptor and are dropped (rx_length++).
> - ndesc_rx_set_on_ring() splits buffers >=3D 2048 B by programming a
>   non-zero RBS2, even though the second buffer address (RDES3) is never
>   programmed for normal descriptors. On Rockchip RK3328 (DWMAC1000
>   v3.50a, 64-bit DMA, ring mode) at MTU 2030, hardware truncates
>   RBS1 =3D 2047 to 2040 B, writes trailing bytes to 0x0, and passes stale
>   unwritten buffer data back to userspace with CHECKSUM_UNNECESSARY and
>   zero errors.
>=20
> Leave BUF_SIZE_2KiB (2048) unchanged so enhanced-descriptor, GMAC4, and
> XGMAC cores are unaffected, and explicitly limit normal descriptor
> buffer sizes from their 11-bit descriptor masks:
>=20
> - Add a new macro for the 16-byte-aligned 11-bit RX buffer size limit
>   (2032 bytes) and use it for allocating RX buffers and setting the buffer
>   size field in normal RX DMA descriptors.
> - In stmmac_setup_dma_desc(), use either the default buffer size or the
>   new limit for normal descriptors without calling stmmac_set_bfsize(),
>   and remove the broken RBS2 programming from ndesc_rx_set_on_ring().
> - Replace BUF_SIZE_2KiB - 1 with FIELD_MAX(TDES1_BUFFER1_SIZE_MASK)
>   (2047) in norm_set_tx_desc_len_on_ring() so the normal-descriptor TX
>   buffer 1 limit is likewise derived directly from the 11-bit mask.
>=20
> Note that until normal descriptors either cap max_mtu to one aligned RX
> buffer or support multi-descriptor RX, reducing RBS1 from 2047 (2044
> effective bytes on 32-bit DMA) to the spec-compliant 2032 means RX
> frames of 2033..2044 bytes span two descriptors and are dropped by
> ndesc_get_rx_status().
>=20
> This patch was inspired by Arun Iyengar's recent patches. The author
> found the referenced manuals and reviewed the bus width alignment
> requirement; the patch and commit message were drafted with Antigravity
> (AI coding assistant) under the author's direction and review.
> Hardware-tested on Rockchip RK3328/RK3568 and Allwinner
> H3/H616/T527/A733.
>=20
> [1] STMicroelectronics STM32F4 Reference Manual (RM0090 Rev 22),
>     section 33.6.8 "Rx DMA configuration" (RDES1 RBS1/RBS2);
>     Intel Arria 10 Hard Processor System Technical Reference Manual
>     (683711, 2023.07.23), section 18.5.3.2.2, Table 192 (RDES1):
>     https://docs.altera.com/r/docs/683711/22.3/intel-arria-10-hard-proces=
sor-system-technical-reference-manual/mac
> [2] Arun Iyengar, "[PATCH net-next v2 2/2] net: stmmac: dwmac-sun8i":
>     https://lore.kernel.org/r/20261112-sun8i-emac-jumbo-v2-2-aca0cf23cf17=
@gmail.com
>=20
> Fixes: 48febf7e6476 ("stmmac: allow mtu bigger than 1500 in case of norma=
l desc (V4)")
> Fixes: 583e63614149 ("net: stmmac: use correct DMA buffer size in the RX =
descriptor")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chen-Yu Tsai <wens@kernel.org>

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

> ---
> Changes since v2:
> - Leave BUF_SIZE_2KiB at 2048 so enhanced-descriptor, GMAC4, and XGMAC
>   cores are unaffected (no order-0 -> order-1 bump for MTU 2007..2022),
>   and define NDESC_RX_BUF_MAX =3D
>   ALIGN_DOWN(FIELD_MAX(RDES1_BUFFER1_SIZE_MASK), 16) for normal
>   descriptors in stmmac_setup_dma_desc() and ndesc_init_rx_desc()
>   (addresses Sashiko Low finding, per discussion with Maxime).
> - Correct first Fixes tag from 286a83721720 to 48febf7e6476.
> - Fold runtime reproduction symptoms (H616 RDES1=3D0x10007ff drop and
>   RK3328 RDES3=3D0 silent payload corruption) into the commit message.
> - Drop Maxime's and Lorenzo's Reviewed-by tags due to code changes in v3.
>=20
> Changes since v1:
> - Remove broken RBS2 programming in ndesc_rx_set_on_ring() and cap
>   dma_buf_sz for normal descriptors in stmmac_setup_dma_desc().
> - Switch norm_set_tx_desc_len_on_ring() to
>   FIELD_MAX(TDES1_BUFFER1_SIZE_MASK).
>=20
> Testing details:
> - Ring mode (normal descriptors): Rockchip RK3328 (ROC-RK3328-CC,
>   DWMAC1000 v3.50a) verified on unmodified kernels at MTU 2022/2030
>   with UDP frames across 2032..2047 B (RDES1 =3D 0x800007f0, RBS1 =3D 203=
2,
>   RBS2 =3D 0, RDES3 =3D 0).
> - Chain mode (normal descriptors): Allwinner H616 (Orange Pi Zero 2)
>   verified on unmodified kernels at MTU 2022/2030 across 2032..2047 B,
>   and Allwinner H3 (Banana Pi M2+, arm32) verified at MTU 2020..9000
>   (RDES1 =3D 0x010007f0, RBS1 =3D 2032).
> - DWMAC4/5 (BUF_SIZE_2KiB =3D 2048 unchanged at MTU 2020): Allwinner T527
>   (Orange Pi 4A, v5.20a), Allwinner A733 (Radxa Cubie A7A, v5.30a), and
>   Rockchip RK3568 (ROCK 3A, v5.10a) verified across MTU 2020..9000.
> - Compile-tested with W=3D1 C=3D1 (sparse) on arm and arm64.
> ---
>  drivers/net/ethernet/stmicro/stmmac/descs.h     |  4 ++++
>  drivers/net/ethernet/stmicro/stmmac/descs_com.h | 12 ++----------
>  drivers/net/ethernet/stmicro/stmmac/norm_desc.c |  4 ++--
>  .../net/ethernet/stmicro/stmmac/stmmac_main.c   | 17 +++++++++++------
>  4 files changed, 19 insertions(+), 18 deletions(-)
>=20
> diff --git a/drivers/net/ethernet/stmicro/stmmac/descs.h b/drivers/net/et=
hernet/stmicro/stmmac/descs.h
> index 0af819a98fda..f513dd2e72d1 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/descs.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/descs.h
> @@ -10,6 +10,8 @@
>  #ifndef __DESCS_H__
>  #define __DESCS_H__
> =20
> +#include <linux/align.h>
> +#include <linux/bitfield.h>
>  #include <linux/bitops.h>
> =20
>  /* Normal receive descriptor defines */
> @@ -36,6 +38,8 @@
>  #define	RDES0_OWN		BIT(31)
>  			/* RDES1 */
>  #define	RDES1_BUFFER1_SIZE_MASK		GENMASK(10, 0)
> +#define	NDESC_RX_BUF_MAX		\
> +	ALIGN_DOWN(FIELD_MAX(RDES1_BUFFER1_SIZE_MASK), 16)
>  #define	RDES1_BUFFER2_SIZE_MASK		GENMASK(21, 11)
>  #define	RDES1_SECOND_ADDRESS_CHAINED	BIT(24)
>  #define	RDES1_END_RING			BIT(25)
> diff --git a/drivers/net/ethernet/stmicro/stmmac/descs_com.h b/drivers/ne=
t/ethernet/stmicro/stmmac/descs_com.h
> index 9d1a94a4fa49..9ac37f53d556 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/descs_com.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/descs_com.h
> @@ -55,16 +55,8 @@ static inline void enh_set_tx_desc_len_on_ring(struct =
dma_desc *p, int len)
>  }
> =20
>  /* Normal descriptors */
> -static inline void ndesc_rx_set_on_ring(struct dma_desc *p, int end, int=
 bfsize)
> +static inline void ndesc_rx_set_on_ring(struct dma_desc *p, int end)
>  {
> -	if (bfsize >=3D BUF_SIZE_2KiB) {
> -		int bfsize2;
> -
> -		bfsize2 =3D min(bfsize - BUF_SIZE_2KiB + 1, BUF_SIZE_2KiB - 1);
> -		p->des1 |=3D cpu_to_le32(FIELD_PREP(RDES1_BUFFER2_SIZE_MASK,
> -						  bfsize2));
> -	}
> -
>  	if (end)
>  		p->des1 |=3D cpu_to_le32(RDES1_END_RING);
>  }
> @@ -80,7 +72,7 @@ static inline void ndesc_end_tx_desc_on_ring(struct dma=
_desc *p, int end)
>  /* The maximum buffer 1 size is 2KiB - 1, limited by the mask width */
>  static inline void norm_set_tx_desc_len_on_ring(struct dma_desc *p, int =
len)
>  {
> -	unsigned int buffer1_max_length =3D BUF_SIZE_2KiB - 1;
> +	unsigned int buffer1_max_length =3D FIELD_MAX(TDES1_BUFFER1_SIZE_MASK);
> =20
>  	if (unlikely(len > buffer1_max_length)) {
>  		p->des1 |=3D cpu_to_le32(FIELD_PREP(TDES1_BUFFER2_SIZE_MASK,
> diff --git a/drivers/net/ethernet/stmicro/stmmac/norm_desc.c b/drivers/ne=
t/ethernet/stmicro/stmmac/norm_desc.c
> index d19bf7ca4db3..8ce97a8fdec3 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/norm_desc.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/norm_desc.c
> @@ -115,13 +115,13 @@ static void ndesc_init_rx_desc(struct dma_desc *p, =
int disable_rx_ic,
> =20
>  	p->des0 |=3D cpu_to_le32(RDES0_OWN);
> =20
> -	bfsize1 =3D min(bfsize, BUF_SIZE_2KiB - 1);
> +	bfsize1 =3D min_t(int, bfsize, NDESC_RX_BUF_MAX);
>  	p->des1 |=3D cpu_to_le32(bfsize1 & RDES1_BUFFER1_SIZE_MASK);
> =20
>  	if (descriptor_mode =3D=3D STMMAC_CHAIN_MODE)
>  		ndesc_rx_set_on_chain(p, end);
>  	else
> -		ndesc_rx_set_on_ring(p, end, bfsize);
> +		ndesc_rx_set_on_ring(p, end);
> =20
>  	if (disable_rx_ic)
>  		p->des1 |=3D cpu_to_le32(RDES1_DISABLE_IC);
> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/=
net/ethernet/stmicro/stmmac/stmmac_main.c
> index 296ada1990f9..3517f1718552 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> @@ -4125,13 +4125,18 @@ stmmac_setup_dma_desc(struct stmmac_priv *priv, u=
nsigned int mtu)
> =20
>  	len =3D mtu + ETH_HLEN + 2 * VLAN_HLEN + ETH_FCS_LEN;
> =20
> -	/* Returns 0 or BUF_SIZE_16KiB if len > 8KiB and dwmac4 or ring mode */
> -	bfsize =3D stmmac_set_16kib_bfsize(priv, len);
> -	if (bfsize < 0)
> -		bfsize =3D 0;
> +	if (!dwmac_is_xmac(priv->plat->core_type) && !priv->plat->enh_desc) {
> +		bfsize =3D len > DEFAULT_BUFSIZE ? NDESC_RX_BUF_MAX :
> +						 DEFAULT_BUFSIZE;
> +	} else {
> +		/* Returns 0 or BUF_SIZE_16KiB if len > 8KiB and dwmac4 or ring mode */
> +		bfsize =3D stmmac_set_16kib_bfsize(priv, len);
> +		if (bfsize < 0)
> +			bfsize =3D 0;
> =20
> -	if (bfsize < BUF_SIZE_16KiB)
> -		bfsize =3D stmmac_set_bfsize(len);
> +		if (bfsize < BUF_SIZE_16KiB)
> +			bfsize =3D stmmac_set_bfsize(len);
> +	}
> =20
>  	dma_conf->dma_buf_sz =3D bfsize;
>  	/* Chose the tx/rx size from the already defined one in the
> --=20
> 2.53.0
>=20

--OHvua4lWxMKdNBPf
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayvsBAAKCRA6cBh0uS2t
rDZAAQDInL2S7saARybmhCUhCxFErIoT4gE7V/fn1bVRTeJ/dAEA0xsaeQNzCKMP
1wA3gedb/fgFItFJthJ2M7EFqwiDAgQ=
=ekIR
-----END PGP SIGNATURE-----

--OHvua4lWxMKdNBPf--
