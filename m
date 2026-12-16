Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431146;
	b=1GXNoSj0pYG0lLFsUR8pa/32ltbW89EhZXdOoRt7+j7rvo8BUimuRl9bJPT6P8K2Gl8c
	 Y3YWR0qrZ5ehvKmfOKpSlqsshnZ8xmL3AbwxKjxfIXaqjjt242swU5svDjuMn7sTykuKh
	 Y7dYV4+EL8LHIlhsFke/NxBZzJDeh+6XnfUZYwZ9vs3VkPLitTNOC1f+eDyAfG41aaybV
	 NGIN1FklykKzIHUo1sQfpo8QfJHTcK1v+a0mLxNfVurC3eto9Mw7gsFKvXBhd/bB791IZ
	 oP4TSwf+zTZXoFqboQdzMCTwmwEFeCJuGQSYFC6Rl9ayTntID6mzJlyQ54eVu0oo2qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431146;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=43sYb7P9gQDpfV8XdGCGBpkwgzMuScMW4nfLVAwsKKM=;
	b=KIFFpNpf3523Z8otRS/thq5cUurS72LA8gE4yXj7gG2faKeXBT5fnjwAzVvxeKpHKMqi
	 /fyk+PxohYMpQ6BWaYGPWUx4a31Rka5d61sfqwsYVHbdQjYQ38PHJfCnKfllQwzhAswTt
	 ohinUVizmZsIoSudNBhA+6QFZrgp6w80SuhoX3+XtoojWI5vcYAgt3ve2Gs9ARsWPuz++
	 nTrp0Cdrhv7SaHXFFaAq79RVUJjyQ1oYXWc3bJwz9Trm1G+BX7JmYcgNSWqYrwy1JLZ2y
	 LktzDuN8n7puk3U/WupBZfvj05PKbslNbGh4yItI/bvTVOj2x6G/foeqXATFhmZeKsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NVCZ9+f4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JTCeGM8S;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15ADB606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 14:25:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15ADB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NVCZ9+f4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JTCeGM8S
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbg53900168
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 14:25:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=43sYb7P9gQDpfV8XdGCGBpkw
	gzMuScMW4nfLVAwsKKM=; b=NVCZ9+f48qryr1YmiaeFDWb05Vm3EimhJQ0edeAB
	/OnR0+zgbhTZHtSQpVywvXCVzRJv0iBwIrkZMBwuHiP0X2xSN6dYHU1oy/EgYArQ
	oF6i3PBjxNrmcIqgHzhJ69a3O6KLw+WTkomIJiEEG8+tYE927CC1ld6+3Ry6JGcL
	oWlQeW3NuM/7aa7zBmGSiTSwO8kCVWyZ0HeFZYH/Qizz7TunH4zamhTLM6H5cEMG
	vhCw1OkksLcSx3UU4XsGVECHI6Mny3GSaXYzUzSiLTluiqQstrzY5T/zr2N9/s5p
	7w6eBVOuZWGha76SAlH7DU0MtwEttd4yC9Oi5WaSgIk4ew==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1t89k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 14:25:44 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-54af6c38092so24197901cf.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 06:25:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797431144; x=1798035944; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=43sYb7P9gQDpfV8XdGCGBpkwgzMuScMW4nfLVAwsKKM=;
        b=JTCeGM8SpC6eaWrQf0S00eCcvgoZQHyRMdG2OPCi9oJNOdytRUyBXGDLfDxsFSMEZo
         jx/DNJKjrBKS7Ygz5+XpoZ+UJpmdeR5RAoqiMD4yGlGuOwpAulLsYENRS+E8JhLxwjW+
         6JQ+w8c7Wy9GJupcwEg3Z59EaCfPqRCIXoEaKm5tSmYxKyeiwDPDHG9zPpZAWwityyUb
         O6mJ9lrmj8le3fAXkxT08X3171PBefsFTehYK3w/8zOHCDtg3y+eyz9GJ8MdwMbV1qeH
         J0MMtHgaDfQuFcOvYl+C8GGA/StU70OE3skcNfWmtyfbod9HtCtbXrb6gJeV9Z4NtiN+
         R8ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797431144; x=1798035944;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=43sYb7P9gQDpfV8XdGCGBpkwgzMuScMW4nfLVAwsKKM=;
        b=BmQp16lRNW0IZaE+OHzJXyznmVbuMt4HNB/2QVWYCQryLtTZfAc6AQdSuALE+EQbvk
         9Y9SF9kts79UUYB8XQwmru2e3sgClCcYro7CAXU8b4EURCoGLZ5QuxmjBzrvdVyol0Lp
         IwPTw4kPVrOKxv5z3DkSea1ir+ZTlEC0l1uzffQJ4rqinEwIspVenZghSG1a942dkOEj
         29dHnz6KuAJqw74CUXv8+7LiC+I4wha18WMJlfg/YTZBWSehWsJ8+8esTbAAsKepNL7/
         T/H4A5OpNUbFn/vvFdNeXPnK65FXDhZSt3c39V+OWHXhKA1d8QrnrRIs6YqiGK2o02BY
         aPmA==
X-Forwarded-Encrypted: i=1; AL+hErH1djN0MuRGfii8DroM/cn8zTeyKGEAl6+17tv1tZWtE7jkowV2pDFg2Yv4GpubE/ikHMrPR4Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNeDH45SFnT+x0RwtzGQUU55WTEri9q6L20XgTOOC9z0V9llmb
	5fzvDu5q7Y/1faSz3cr2Sc4JKMevXBguWsorpM28IS43VcfWK3CFQw1f0MFq0MR+ZvIk0vqBSqz
	VrmbgRoYa8EDnnDxwSxAFyWzhnFvIo76w1sr9yhjxkO+7xXJgKNxHnhX591I=
X-Gm-Gg: AZFdTZeRTGUQaIuEY8IDetvukQDgoi0YuB7wj/0tox2kdxseJHAy7lI1DFeYwuilgj8
	8wBS1ZEaM/xzDUdNEBFjyiqduNFTbtuRM5/GjN9/m8iX4zhNgZYxISCbx2OQeqPqH5NrRNNAIYn
	gr+wtcIIy+cQ4g7awHg3jSwrMJ5kV5fNRI1SW23imFwWNbqFxUTrb3m2N4jF75WHZD5XTpAtNYd
	wqkOLw3Va829giej9Ep3nm9CYkgQahpAc9gWf38yL6T+mJETCfPPRGMo6gEZiHxP5wa0RxaOsnV
	3dJIK3K/KuTqj1On0MckLad6zZjXk2gStz18u532eolpjgQZMGttflSpSx3nb7hkD5PkeaXwx/B
	fHRDQHZbeVZxanq/AzeLYKiajhMLdLIupHQtxCV5l6b0Apwxx8hmquPK2bKm3CEKh+owYxVJkwF
	M=
X-Received: by 2002:a05:622a:7e0a:b0:534:e675:4712 with SMTP id d75a77b69052e-5603ff71ccdmr31191341cf.52.1797431143624;
        Wed, 16 Dec 2026 06:25:43 -0800 (PST)
X-Received: by 2002:a05:622a:7e0a:b0:534:e675:4712 with SMTP id d75a77b69052e-5603ff71ccdmr31190641cf.52.1797431142898;
        Wed, 16 Dec 2026 06:25:42 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8a50d642sm134770085e9.5.2026.12.16.06.25.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:25:41 -0800 (PST)
Date: Wed, 16 Dec 2026 15:25:41 +0100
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
Subject: Re: [PATCH net v2 1/2] net: stmmac: align BUF_SIZE_2KiB to 16 bytes
 within 11-bit descriptor field
Message-ID: <ayKfZfoIQL9MIpqh@lore-desk>
References: <20261213112607.477267-1-wens@kernel.org>
 <20261213112607.477267-2-wens@kernel.org>
 <057d3c58-1dc1-49fa-923b-765e583b93fc@bootlin.com>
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
	protocol="application/pgp-signature"; boundary="/+tF26hLDq87v/SS"
Content-Disposition: inline
In-Reply-To: <057d3c58-1dc1-49fa-923b-765e583b93fc@bootlin.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX3oRFV4z09Yny
 qfRKSip0E7XYbtJG6bm5wX3iDevowK0nMVYb/pKwKcTe/v+Q0ZCCUxTyloZ2+Ptq+B5b3n8UEHN
 l5+RNaOUk2UV7oWTWIiT49r/i1Y20dZWomjOIAwSPJTkuWPWDxoRE8p4m+Njm9ylUE5mbzbnuX6
 SiD39J9+1UO6k3S4/MMx/yBOOmbrpD+++1sBCOdfTbn+5iFstygO/TRfAsaQNnRXqQ/A3LuagSZ
 ISdb0Ewm4F4r9/LsWVo17ouzjK1UgiNNFS5mN0hq1s/bEy6kbe6zAixO/lcq8/xmEvtsdZOUL/i
 1uMEtQk+yRgIZ99aKwppKizQGNQ6XJ2GzngshAZYt3/T+t9so60oUQFAjOOMeby3tWqFRVdOCXz
 /ex/F5zEWov8ksmX9+fOFulK5st1OW4fOYQrZmoxzjGpVk0HdQXhzElQxnOD/x4jCliK3AtsyA7
 QUrQvo1Z2ZnOj20SIAQ==
X-Proofpoint-ORIG-GUID: dsOhKos24M1CnykMVeVDH-vw0crexvTd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX8yZTbrLWwQ/N
 UHofmftzc5QhCUQCOCditcIQObGYz6InWLBkX9yhtyCbU9igSHf93gNDmMFNSPtAnFiSk8Qxq+b
 fnsj4MAJfubhozLZkt9rphFIUCP4gKE=
X-Proofpoint-GUID: dsOhKos24M1CnykMVeVDH-vw0crexvTd
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b229f68 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=yBYpec10AAAA:8
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=P-IC7800AAAA:8 a=EUspDBNiAAAA:8
 a=9oAJL46OC9Vi9E3NJAEA:9 a=CjuIK1q_8ugA:10 a=vNFx97Y7xPFP8BRcseYA:9
 a=dawVfQjAaf238kedN5IG:22 a=zbxmTX4fiVD2UiCe4Dha:22 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160057

--/+tF26hLDq87v/SS
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Hi Chen-Yu,
>=20
> On 12/13/26 12:26, Chen-Yu Tsai wrote:
> > Normal descriptors use an 11-bit buffer size field (RDES1/TDES1 bits
> > 10:0, maximum 2047), and the DWMAC documentation [1] requires RX buffer
> > sizes to be a multiple of the DMA bus width (4, 8, or 16 bytes for 32-,
> > 64-, or 128-bit buses); otherwise hardware behavior is undefined.
> >=20
> > Because stmmac_set_bfsize() is shared across all cores (including 64-
> > and 128-bit DMA cores), BUF_SIZE_2KiB must be 16-byte aligned just like
> > DEFAULT_BUFSIZE (1536), BUF_SIZE_4KiB (4096), and BUF_SIZE_16KiB
> > (16368).
> >=20
> > Previously, BUF_SIZE_8KiB was reduced from 8192 to 8188 (13-bit field,
> > 4-byte aligned) in commit 8137b6ef0ce4 ("net: stmmac: Fix RX packet size
> >> 8191") along with dropping the - 1 workarounds for enhanced
> > descriptors, and BUF_SIZE_16KiB was reduced from 16384 to 16368 (14-bit
> > field, 16-byte aligned) in commit 8605131747e7 ("net: stmmac: 16KB
> > buffer must be 16 byte aligned"). However, BUF_SIZE_2KiB is still
> > defined as 2048. As a result:
> >=20
> > - ndesc_init_rx_desc() works around the 11-bit overflow with
> >   BUF_SIZE_2KiB - 1 (2047), producing an unaligned RX buffer size.
> > - ndesc_rx_set_on_ring() programs a non-zero RDES1 buffer 2 size
> >   (RBS2 =3D 1 when bfsize =3D=3D 2048, or up to 2047 when bfsize > 2048=
), even
> >   though nothing in the driver programs a valid buffer 2 address in
> >   RDES3 for normal descriptors (init_desc3() and refill_desc3() only
> >   handle BUF_SIZE_16KiB using an enhanced-descriptor BUF_SIZE_8KiB
> >   offset, and ndesc_ops has no set_sec_addr()). Ring-mode RX buffer 2
> >   for normal descriptors was therefore already broken, leaving RDES3 at
> >   0 or a stale timestamp and risking DMA writes to an invalid address
> >   when a frame exceeds RBS1.
> > - As Arun Iyengar measured on an Allwinner H616 (Orange Pi Zero 2) [2],
> >   even with 2047 programmed into a normal RX descriptor, the 32-bit RX
> >   DMA only fills 2044 bytes per buffer: a 2044-byte frame (including
> >   FCS) is received in a single descriptor, while a 2045-byte frame
> >   spills into a second descriptor.
> >=20
> > Change BUF_SIZE_2KiB from 2048 to 2032 (2048 - 16) so it fits in the
> > 11-bit normal descriptor size field and satisfies 4-, 8-, and 16-byte
> > bus width alignment across all cores, matching BUF_SIZE_16KiB:
> >=20
> > - Drop the now-unnecessary - 1 workaround in ndesc_init_rx_desc().
> > - Remove the broken RBS2 programming from ndesc_rx_set_on_ring() and
> >   cap dma_buf_sz to BUF_SIZE_2KiB for normal descriptors in
> >   stmmac_setup_dma_desc() so normal descriptors never allocate larger
> >   RX buffers or program RBS2 without a valid RDES3 address.
> > - Switch norm_set_tx_desc_len_on_ring() from BUF_SIZE_2KiB - 1 to
> >   FIELD_MAX(TDES1_BUFFER1_SIZE_MASK) (2047), since TX buffer sizes do
> >   not have RX's bus-width alignment requirement and lowering the TX
> >   split threshold to 2032 would cause 2033..2047 byte ring-mode TX
> >   buffers to spill into an uninitialized TDES3.
> >=20
> > Note that until normal descriptors either cap max_mtu to one aligned RX
> > buffer or support multi-descriptor RX, reducing RBS1 from 2047 (2044
> > effective bytes on 32-bit DMA) to the spec-compliant 2032 means RX
> > frames of 2033..2044 bytes span two descriptors and are dropped by
> > ndesc_get_rx_status().
> >=20
> > This patch was inspired by Arun Iyengar's recent patches. The author
> > found the referenced manuals and reviewed the bus width alignment
> > requirement; the patch and commit message were drafted with Antigravity
> > (AI coding assistant) under the author's direction and review,
> > compile-tested with W=3D1 C=3D1 on arm and arm64, and hardware-tested on
> > Rockchip RK3328/RK3399, Amlogic S905D3 (ring mode), and Allwinner
> > H6/H616/H618 (chain mode).
> >=20
> > [1] STMicroelectronics STM32F4 Reference Manual (RM0090 Rev 22),
> >     section 33.6.8 "Rx DMA configuration" (RDES1 RBS1/RBS2);
> >     Intel Arria 10 Hard Processor System Technical Reference Manual
> >     (683711, 2023.07.23), section 18.5.3.2.2, Table 192 (RDES1):
> >     https://docs.altera.com/r/docs/683711/22.3/intel-arria-10-hard-proc=
essor-system-technical-reference-manual/mac
> > [2] Arun Iyengar, "[PATCH net-next v2 2/2] net: stmmac: dwmac-sun8i":
> >     https://lore.kernel.org/r/20261112-sun8i-emac-jumbo-v2-2-aca0cf23cf=
17@gmail.com
> >=20
> > Fixes: 286a83721720 ("stmmac: add CHAINED descriptor mode support (V4)")
> > Fixes: 583e63614149 ("net: stmmac: use correct DMA buffer size in the R=
X descriptor")
> > Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
>=20
> Awesome,
>=20
> Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

>=20
> Maxime
>=20
> > ---
> > Changes since v1:
> > - Remove broken RBS2 programming in ndesc_rx_set_on_ring() and cap
> >   dma_buf_sz to BUF_SIZE_2KiB for normal descriptors in
> >   stmmac_setup_dma_desc() (fixes Sashiko critical finding on ring-mode
> >   RX DMA to uninitialized RDES3)
> > - Keep norm_set_tx_desc_len_on_ring() at FIELD_MAX(TDES1_BUFFER1_SIZE_M=
ASK)
> >   (2047) instead of BUF_SIZE_2KiB (fixes Sashiko finding on ring-mode TX
> >   spilling 2033..2047 B buffers into uninitialized TDES3)
> > - Drop inaccurate chain_mode.c/ring_mode.c TX overflow claim from commit
> >   message and document the 2033..2044 B single-descriptor RX trade-off
> > - Dropped Maxime's Reviewed-by due to code changes in v2
> > - Additional hardware testing on more SoCs; moved test details to footer
> >=20
> > Note on BUF_SIZE_4KiB: BUF_SIZE_4KiB (4096) does not need to be changed
> > as it is already 16-byte aligned and is an intermediate step rather than
> > a hardware descriptor bitfield limit.
> >=20
> > Testing details:
> > - Ring mode (RDES1 0x800007f0 =3D 2032 B, RBS2 =3D 0): Rockchip RK3328
> >   (ROC-RK3328-CC, ROCK Pi E), RK3399 (ROC-RK3399-PC), and Amlogic
> >   S905D3 (AML-S905D3-CC, dwmac-meson8b / DWMAC 3.70a).
> > - Chain mode: Allwinner H6 (PINE H64), H616 (Orange Pi Zero 2), and
> >   H618 (Orange Pi Zero 3).
> > ---
> >  drivers/net/ethernet/stmicro/stmmac/common.h  |  2 +-
> >  .../net/ethernet/stmicro/stmmac/descs_com.h   | 12 ++---------
> >  .../net/ethernet/stmicro/stmmac/norm_desc.c   |  4 ++--
> >  .../net/ethernet/stmicro/stmmac/stmmac_main.c | 21 +++++++++++++------
> >  4 files changed, 20 insertions(+), 19 deletions(-)
> >=20
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net=
/ethernet/stmicro/stmmac/common.h
> > index 17cc0dc7e79d..947eac0170aa 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/common.h
> > +++ b/drivers/net/ethernet/stmicro/stmmac/common.h
> > @@ -535,7 +535,7 @@ struct dma_features {
> >  #define BUF_SIZE_16KiB 16368
> >  #define BUF_SIZE_8KiB 8188
> >  #define BUF_SIZE_4KiB 4096
> > -#define BUF_SIZE_2KiB 2048
> > +#define BUF_SIZE_2KiB 2032
> > =20
> >  /* Power Down and WOL */
> >  #define PMT_NOT_SUPPORTED 0
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/descs_com.h b/drivers/=
net/ethernet/stmicro/stmmac/descs_com.h
> > index 9d1a94a4fa49..9ac37f53d556 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/descs_com.h
> > +++ b/drivers/net/ethernet/stmicro/stmmac/descs_com.h
> > @@ -55,16 +55,8 @@ static inline void enh_set_tx_desc_len_on_ring(struc=
t dma_desc *p, int len)
> >  }
> > =20
> >  /* Normal descriptors */
> > -static inline void ndesc_rx_set_on_ring(struct dma_desc *p, int end, i=
nt bfsize)
> > +static inline void ndesc_rx_set_on_ring(struct dma_desc *p, int end)
> >  {
> > -	if (bfsize >=3D BUF_SIZE_2KiB) {
> > -		int bfsize2;
> > -
> > -		bfsize2 =3D min(bfsize - BUF_SIZE_2KiB + 1, BUF_SIZE_2KiB - 1);
> > -		p->des1 |=3D cpu_to_le32(FIELD_PREP(RDES1_BUFFER2_SIZE_MASK,
> > -						  bfsize2));
> > -	}
> > -
> >  	if (end)
> >  		p->des1 |=3D cpu_to_le32(RDES1_END_RING);
> >  }
> > @@ -80,7 +72,7 @@ static inline void ndesc_end_tx_desc_on_ring(struct d=
ma_desc *p, int end)
> >  /* The maximum buffer 1 size is 2KiB - 1, limited by the mask width */
> >  static inline void norm_set_tx_desc_len_on_ring(struct dma_desc *p, in=
t len)
> >  {
> > -	unsigned int buffer1_max_length =3D BUF_SIZE_2KiB - 1;
> > +	unsigned int buffer1_max_length =3D FIELD_MAX(TDES1_BUFFER1_SIZE_MASK=
);
> > =20
> >  	if (unlikely(len > buffer1_max_length)) {
> >  		p->des1 |=3D cpu_to_le32(FIELD_PREP(TDES1_BUFFER2_SIZE_MASK,
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/norm_desc.c b/drivers/=
net/ethernet/stmicro/stmmac/norm_desc.c
> > index d19bf7ca4db3..7ba26e319e2b 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/norm_desc.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/norm_desc.c
> > @@ -115,13 +115,13 @@ static void ndesc_init_rx_desc(struct dma_desc *p=
, int disable_rx_ic,
> > =20
> >  	p->des0 |=3D cpu_to_le32(RDES0_OWN);
> > =20
> > -	bfsize1 =3D min(bfsize, BUF_SIZE_2KiB - 1);
> > +	bfsize1 =3D min(bfsize, BUF_SIZE_2KiB);
> >  	p->des1 |=3D cpu_to_le32(bfsize1 & RDES1_BUFFER1_SIZE_MASK);
> > =20
> >  	if (descriptor_mode =3D=3D STMMAC_CHAIN_MODE)
> >  		ndesc_rx_set_on_chain(p, end);
> >  	else
> > -		ndesc_rx_set_on_ring(p, end, bfsize);
> > +		ndesc_rx_set_on_ring(p, end);
> > =20
> >  	if (disable_rx_ic)
> >  		p->des1 |=3D cpu_to_le32(RDES1_DISABLE_IC);
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index 033e1a1bd3b6..428f8759b048 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > @@ -4186,13 +4186,22 @@ stmmac_setup_dma_desc(struct stmmac_priv *priv,=
 unsigned int mtu)
> > =20
> >  	len =3D mtu + ETH_HLEN + 2 * VLAN_HLEN + ETH_FCS_LEN;
> > =20
> > -	/* Returns 0 or BUF_SIZE_16KiB if len > 8KiB and dwmac4 or ring mode =
*/
> > -	bfsize =3D stmmac_set_16kib_bfsize(priv, len);
> > -	if (bfsize < 0)
> > -		bfsize =3D 0;
> > +	if (!dwmac_is_xmac(priv->plat->core_type) && !priv->plat->enh_desc) {
> > +		/* Normal descriptors have an 11-bit buffer size field and RX
> > +		 * DMA requires a bus-width multiple. Cap dma_buf_sz to a
> > +		 * single aligned buffer1 (BUF_SIZE_2KiB) since normal
> > +		 * descriptors do not program a buffer2 address.
> > +		 */
> > +		bfsize =3D min(stmmac_set_bfsize(len), BUF_SIZE_2KiB);
> > +	} else {
> > +		/* Returns 0 or BUF_SIZE_16KiB if len > 8KiB and dwmac4 or ring mode=
 */
> > +		bfsize =3D stmmac_set_16kib_bfsize(priv, len);
> > +		if (bfsize < 0)
> > +			bfsize =3D 0;
> > =20
> > -	if (bfsize < BUF_SIZE_16KiB)
> > -		bfsize =3D stmmac_set_bfsize(len);
> > +		if (bfsize < BUF_SIZE_16KiB)
> > +			bfsize =3D stmmac_set_bfsize(len);
> > +	}
> > =20
> >  	dma_conf->dma_buf_sz =3D bfsize;
> >  	/* Chose the tx/rx size from the already defined one in the
>=20

--/+tF26hLDq87v/SS
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayKfZQAKCRA6cBh0uS2t
rG7aAP4qe+hBdZ2exUYWufx/TRTqO7LbPl1ETA6hewzYT7EJSgEAojZrOOQXcTMc
R6eOUhK5I6cwMFCWrSOKvMs+vVEsWwA=
=2t0d
-----END PGP SIGNATURE-----

--/+tF26hLDq87v/SS--
