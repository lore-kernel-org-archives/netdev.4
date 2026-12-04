Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796347051;
	b=sqpmJtAzm3s6n6IvvgrPfxSbeb3duj5DIKdUDbK+PcyGZ9q0lNGz2dvEsLgaTYO6cATs
	 L4ioIDc51CleXfZdMAExj+uH+BkBCAxV4iijccAJ15v3K2Ii4XMIsy2oie2to3urj7ASO
	 vpZNCpeJnyHpm2FKjWG/3DGXs9jf/xCjZl1/NAtIJEx5mGvdEFNXF34mTUf/4Dg3Yq5KD
	 TwWcjeL7FSXtdY8EtmMCMbevP4eE+kdaq2GlXk6E560M8Ik4z0AjjHqyIXnIfwzFMEHkH
	 138lAZgB5DK5lboxtTIM2DxuNLl6L3snUZkxfl4k+5cfpnNBjk6s2XDFipjBNGM34Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796347051;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 References:In-Reply-To:Subject:Date:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:Thread-Index:
	 Content-Language:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KQlfF8zus8ZXjmExdT28OzauUcxc14Y1UuVamFq/ncQ=;
	b=QlGVlmXUfUNltFHIu+Ab5PUsQp0lFknYlD0j2louUYIk8IIrCYkhQBTa1buv5tKxDxIN
	 IMXxfBY9upSe7bp1hXz6lOSbKwvSt8PM0Mnkt8KccOVEH8yauYlDurs/xW8Cq6fbZusgr
	 VTk0HAOEjtmMNw/mMEbbUv6BuyOBd8SoDKVwoB+51Va9PZyfkHl7tmtiEdf9RGFW8R3Bf
	 JblwN6JmzkK+bPqwqywCF5AlGjZFnBlPstEovePI1Hh0v1FJ6XwRm+zEkLyELjaHYaWJc
	 LICNMdFsHYSSatdIQ/w1XQVxZneWCtN/6EJN01QNFiXRUQBiSOO2P6hpiVcSugJguDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ldwUZT5E;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G0tBlTGb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14B58606A32C
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 01:17:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14B58606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ldwUZT5E;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G0tBlTGb
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B40l6kQ3060916
	for <netdev@vger.kernel.org>; Fri, 4 Dec 2026 01:17:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KQlfF8zus8ZXjmExdT28OzauUcxc14Y1UuVamFq/ncQ=; b=ldwUZT5EJ4crovW8
	OkDSMPw4O7qMOAE3cuybEGqap7ijXps9uGNc7RVjG/pTQIns1m8revk/5wOoPArc
	z6E8CI/qZV/HnI715NzpVEGCSCu/fQeGMKB4qsFIkDPwDsb+W7Ne8QkoCyouiJeh
	pRk1i74tp831mrHCVz0af42Kss2n8ggh5xcFXKzJkonzRpVHZTfdMNsYiY/L6Bm4
	cfPdGT13b2z+49yLz9yaarQPgG+QgOnaz/oiJHCTV7autfZFT27NFPI/wPMccoUe
	qppW/CA4RepKcRjE1wHDVfWIKABs4xVYdsUIWuY5YfHFH62opOJarUXmV87H2AmR
	U1Opbw==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbg250wq0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 01:17:29 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d5f81059so230980c88.1
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 17:17:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796347049; x=1796951849; darn=vger.kernel.org;
        h=content-language:thread-index:content-transfer-encoding
         :content-type:mime-version:message-id:date:subject:in-reply-to
         :references:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KQlfF8zus8ZXjmExdT28OzauUcxc14Y1UuVamFq/ncQ=;
        b=G0tBlTGbZlpjZnGJLaGJpw9AMduuKaWwD983FkBASLn4cRM3H2g7jfph4Qs0bZs5EF
         RqhUA8X8gQiZ0Tt5SjRsdy+/INUy9hjt/2yYobunN9Y6PNsaYDT6Sg0XqLX5P6alB8ij
         tLcccjQ37GV2Hq7uKkczC6KM69ydLmLiNm9XpQItVwGcjI9MSfaZofj0YMo98bkvdb08
         /pKVtejsbVYLtgEAwZPCruVkDJq0WuZn4Px309HvQ82XPelkrvMBryhZvd/lbEmQM4e8
         xviRySLr2gAsJiqUUgdS0prYtJqppj2gel8oDl0IHWYJ0guyWQX0ya06g9vDpHaxvYMb
         BNRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796347049; x=1796951849;
        h=content-language:thread-index:content-transfer-encoding
         :content-type:mime-version:message-id:date:subject:in-reply-to
         :references:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KQlfF8zus8ZXjmExdT28OzauUcxc14Y1UuVamFq/ncQ=;
        b=pAj1yDt0Cz8n/7Lt6FxKNy+x3gCkfsHesjqlwEyveXh6DwjDKZja9GTAm84wp5Q/CA
         eqOPFM1n4gXX7YLI08BgFQDvNZcueKp8E0knYf/Fi2vJYPDl9tpNyDUPrtA8X+QkuX/1
         2/sY1Id82d2PDZ1K2um2rOHMpfhg8BSQ+pOvBPV3EmRW6akstQgENW5B38L1HC7bwkDJ
         dYTXfJ2Ak+6I3djIfgTDDuUFAQORwdspuLq7nZn8lsefpSSaZtfBmXglxG/pvVs/jxnv
         i2uz9j9PXK60I1kKfGwIUqNfVAUJ2FszvVijHxBr7U24CKu8a9x9kmSGW/sdi/bP4Khh
         0nPA==
X-Forwarded-Encrypted: i=1; AL+hErEH9OcsfoztG/Xab+Q5BO53KSo1gIJgT7V0X6uX44sLU3l5SpKtK6KwQ6BeJNgG5werWOBl8vA=@vger.kernel.org
X-Gm-Message-State: APuU4Z80YTBKJB7mtjCAGy6hGwRuabOrJW0whzEClyp4JG00Y1X4ja1Y
	hfkbEh81BQjCqOUs6vLbGfJ36FUNtXmXhGy+t8g3A0KZzDddAh174B2w/M8CTdf8mrhndNkZqIJ
	fjyQvxbTEwgB/XHJN32+VAX49l3my1axOyAWRMWNKAP/FOangVL/r9obRZMA=
X-Gm-Gg: AZFdTZcm0QftwA1wPxJfzhi98uZFsates3+MxZON/KTM0ziysdd6X7XqF/XA5A0rzLR
	xdntBueLxPKUdUDdJdla5L36GGd4CQD7kufZQVVAS0w6l+wGtDmHSJcFFBUAFcRh3oOtx+rvYCG
	BfsfZ2pywtJ2AqWEcCwnL7PC9iIKZ6mdSJ/RXLQ16LP3ZFSl4rIwlWAsuyJSsJiSn+WaHwH9dDs
	eMzvNZg5rTk5j7wiZbwUXilBTNK4w255Du66DjqP/I+w51g13QAKv5PZOUjuP7OiwCCYCPX2h74
	SCH286Ia/YTaEAWKqeHOpTUXw4nFVBor7J3luj92BTzOJHofaCvlf4hQdH3wXWhccii9luniy08
	uPn3SVTLF4e7g6o3wkJvkmEXBfVtCkSXclKlG+EmP2ok1NH3YjzTst8G6vxNFGqBgj/y051TYxk
	yQoBE0IV3AZ5TkzZ4hHXFFqJQKVB7q2mzvr1/JwFnt
X-Received: by 2002:a05:701a:cc95:20b0:1b5:bcda:2c7e with SMTP id a92af1059eb24-1b5d7114b2dmr555844c88.16.1796347048498;
        Thu, 03 Dec 2026 17:17:28 -0800 (PST)
X-Received: by 2002:a05:701a:cc95:20b0:1b5:bcda:2c7e with SMTP id a92af1059eb24-1b5d7114b2dmr555814c88.16.1796347047734;
        Thu, 03 Dec 2026 17:17:27 -0800 (PST)
Received: from QCOMk1gASIiYhG (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642e254sm2215898c88.4.2026.12.03.17.17.26
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 03 Dec 2026 17:17:27 -0800 (PST)
From: <subash.a.kasiviswanathan@oss.qualcomm.com>
To: "'Antonio Quartulli'" <antonio@mandelbit.com>, <netdev@vger.kernel.org>
Cc: "'Sean Tranchetti'" <sean.tranchetti@oss.qualcomm.com>,
        "'Andrew Lunn'" <andrew+netdev@lunn.ch>,
        "'David S. Miller'" <davem@davemloft.net>,
        "'Eric Dumazet'" <edumazet@kernel.org>,
        "'Jakub Kicinski'" <kuba@kernel.org>,
        "'Paolo Abeni'" <pabeni@redhat.com>,
        "'Daniele Palmas'" <dnlplm@gmail.com>,
        "'Koen Vandeputte'" <koen.vandeputte@citymesh.com>,
        =?utf-8?Q?'J=C3=A9r=C3=A9my_Jean'?= <Jeremy.Jean@oss.cyber.gouv.fr>
References: <20261130220200.3378310-1-antonio@mandelbit.com>
In-Reply-To: <20261130220200.3378310-1-antonio@mandelbit.com>
Subject: RE: [PATCH net-next v3 0/3] net: qualcomm: rmnet: fix TX aggregation bugs
Date: Thu, 3 Dec 2026 18:17:26 -0700
Message-ID: <000101dd838d$39b4cac0$ad1e6040$@oss.qualcomm.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
	charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailer: Microsoft Outlook 16.0
Thread-Index: AQGWj1dnFdTy5cQ6gTL5NdLOT2q1MLfZ+yDQ
Content-Language: en-us
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAwNCBTYWx0ZWRfX08YSDIOtUhLt
 zTD0PpDexzWHeZ1T1tQADGWguYEUBlz6kJr6Ec5zdI6d3amJY7Cyu+awmoZmmVwmzevRyzd//XJ
 shR1HtDG6RClTDPwlprIQA8alvEu6QI=
X-Authority-Analysis: v=2.4 cv=Z655j3RA c=1 sm=1 tr=0 ts=6b1214a9 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=R7-U5TooAAAA:8 a=EUspDBNiAAAA:8 a=J1Y8HTJGAAAA:8
 a=20KFwNOVAAAA:8 a=pGLkceISAAAA:8 a=QFAKVwsTAAAA:8 a=0QSgLu1HZP6B0CLXhm0A:9
 a=QEXdDO2ut3YA:10 a=vBUdepa8ALXHeOFLBtFW:22 a=0qitgU11kHl69ATa7WPA:22
 a=y1Q9-5lHfBjTkpIzbSAN:22 a=wXmVC0lu8MC-e5yWuEYI:22
X-Proofpoint-ORIG-GUID: uNi2cHq3q_C25SHEFJbPClvnjcfWEMp_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAwNCBTYWx0ZWRfX5GihZBUr/g0w
 wzI2aemCEd4QFaCPTX567VSeL9BJayBKZUwieuzuO/v1UlwItQaajPN+STq0Hhe0dhUMdV3pOgV
 RJz/veACrSuSQOpPrKEsOWGIFlHho4eY75HRD9ZynirI7/VPr9AK3InEo5UpNHNeYkUVism4Fx5
 9L2WcYl/eqFxuID1Ymx0HZBwDQcDWlwG/2yoYcZbumiINYxle4lLdjETO6wNL880gYIuDlkKttc
 i9eM9GVfDVMVuKzDrVrQj5w3TaoNUCS4BOuqxZESgyuW+MPsz5hpCyw3wlIJwSmhrMC2cvtQXf7
 U2i5zyV7ubOpkW5vB4ciCIgaTgxwhbpFjYGPHIOd9a6iUSBc9CzoCB/NxXNrt6UQuZGGAKb8Zt+
 hv33qAkE5F2+5hrPJY+8ybrDMjUisynklZgwm+7UcuNcQC7+vS/grZo0bSuEo8JpnAnASK+hxTj
 GUWCLp5lIlBLQ1aF4Fg==
X-Proofpoint-GUID: uNi2cHq3q_C25SHEFJbPClvnjcfWEMp_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 clxscore=1015 suspectscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612040004

> -----Original Message-----
> From: Antonio Quartulli <antonio@mandelbit.com>
> Sent: Monday, November 30, 2026 3:02 PM
> To: netdev@vger.kernel.org
> Cc: Subash Abhinov Kasiviswanathan
> <subash.a.kasiviswanathan@oss.qualcomm.com>; Sean Tranchetti
> <sean.tranchetti@oss.qualcomm.com>; Andrew Lunn
> <andrew+netdev@lunn.ch>; David S. Miller <davem@davemloft.net>; Eric
> Dumazet <edumazet@kernel.org>; Jakub Kicinski <kuba@kernel.org>; Paolo
> Abeni <pabeni@redhat.com>; Daniele Palmas <dnlplm@gmail.com>; Koen
> Vandeputte <koen.vandeputte@citymesh.com>; J=C3=A9r=C3=A9my Jean
> <Jeremy.Jean@oss.cyber.gouv.fr>; Antonio Quartulli
> <antonio@mandelbit.com>
> Subject: [PATCH net-next v3 0/3] net: qualcomm: rmnet: fix TX =
aggregation
> bugs
>=20
> Fixes for rmnet TX aggregation bugs still present in net-next. Each =
commit
> message includes a reproducer; all three were reproduced in a VM =
(KASAN,
> kmemleak, DEBUG_OBJECTS) before the fix and are gone after it.
> Patch 2 needs a debug udelay() to widen the race window, patch 3 a =
32-bit
> kernel. The bugs were found while reviewing [1] and reproduced with AI
> assistance.
>=20
> Patches 1 and 2 build on 7bcccc40cdb5 ("net: qualcomm: rmnet: bound TX
> aggregates on byte-limit update"), which touches the same lines.
>=20
> Changes in v3:
> - patch 1: refresh the timestamps on retry and flush at most once per
>   skb (Sashiko)
>=20
> Changes in v2:
> - drop patches 4-6, already fixed in net-next by 0af0e210b5bd and
>   4f89bcfa1e16
> - rebase on net-next, retarget to net-next like the related fixes
>=20
> [1] https://lore.kernel.org/netdev/20261002143529.3217189-1-
> koen.vandeputte@citymesh.com/
>=20
> v2: https://lore.kernel.org/netdev/20261127150827.785753-1-
> antonio@mandelbit.com/
> v1: https://lore.kernel.org/netdev/20261126163219.1744750-1-
> antonio@mandelbit.com/
>=20
> Antonio Quartulli (3):
>   net: qualcomm: rmnet: recheck the aggregate after flushing it
>   net: qualcomm: rmnet: always arm the flush timer for a new aggregate
>   net: qualcomm: rmnet: fix TX aggregation timeout overflow on 32-bit
>=20
>  .../ethernet/qualcomm/rmnet/rmnet_map_data.c  | 19 ++++++++++++++---
> --
>  1 file changed, 14 insertions(+), 5 deletions(-)
>=20
>=20
> base-commit: 02e8a63b4685a4321c60d562edabecc097f4a0d9
> --
> 2.56.1

For the series -

Reviewed-by: Subash Abhinov Kasiviswanathan =
<subash.a.kasiviswanathan@oss.qualcomm.com>


