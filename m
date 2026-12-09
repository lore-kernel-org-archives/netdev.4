Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796821704;
	b=Ywvdpw0J2wyRBqkVkNnXEPNrTaAuVZJ1GNHU+dn5pzTHJnDzupw7ZXeyP1oK9n3XD7A9
	 dhU+nUlfqao9nI9EzF6H0oefanty1AaDlUgnJV+4O+cMnqyLV17k/4pl9Z7EHKDxb+tWM
	 T/tOvKplDTRd/HOJ8gCGBoMtfY4GTL9QP1UDx5cUuvIP0V01qGLovOKB1/gPwfQRhyEfQ
	 SKCQi7mNMNyZDgif8rECcKN8td7inTIgfsx2qVfJH2xZt7g8aYhxahnGyrBlv8Ob4G47k
	 eyTYLjplUZliaZ95B/JXBkRI+RlEorSavAf4X61+c9J2Uv7kXwa/9IpJmtOrBie0MTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821704;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=88vA6s0BXt49p7da2/RbfR+Fc8NGHeUNaGbYjFLNu24=;
	b=nxoSIwiOd/hJbgOcHz+LbDi7Rw8Uz0jAwPhYQDBoZ8FyzW1ji3+WWGct7j/5makDzApQ
	 JKTo2pj1YKgad7PoZfrwCpWwUocaKwJfGhPUzZF+8FwOPBBQR3pabvGsebFrB8PM1PiwI
	 lP8Ld4Br089t1a2+K4MhIhQzW024hpRuMFRN/3dG8fzMEVmiKXpdcjKpfBbZ3MYSszB0m
	 oAVYS8LHv36Ds9HVk8NF+KjL40HmzNdhEx+cGAq4AwCemgbFtZDayNGAe5vGdXjnU7n91
	 pu/LFRtVFZ0p6SwPCuqOpWRMrS6/fSB9PO5i24rjWDe9ISB3ajY8wY3Mk0neTIx6K2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F7jmOEgS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XHX3yhOM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52BF4606A32F
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 13:08:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52BF4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F7jmOEgS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XHX3yhOM
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASV9F3721480
	for <netdev@vger.kernel.org>; Wed, 9 Dec 2026 13:08:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	88vA6s0BXt49p7da2/RbfR+Fc8NGHeUNaGbYjFLNu24=; b=F7jmOEgSzcu1c9Yr
	6dZIuUCuFPejV+0pv9G0dhFYKGFYFknPH67BlRbuEEv28rXohVHsna2/ZKCY1hlR
	q1ejdrCuqVi0mmYqfn9emE94koP6PWok6YolBahoZ76/L7Lqhg/jjSXg/rPn1MSd
	4RyiFQ8VJyIYlYhydaYPDGQtm3WESuqdS+wKmZaXLjUab3E9RsA5T9Qamh3qsjLw
	8oe5ijOaqK3+i1xff7JO39suKFueVF9QbDNO4ghO62vFFP56dFVFQ/BtdHQaK7tV
	/+Jh49IfKdk/stksy2bjwbH4EIGaAb0gmhmIUkF4HKtoRb2KquGEBa9uHf0KSCg6
	LwpBWg==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerf23fxp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 13:08:22 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-92106c98714so17333416d6.3
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 05:08:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796821701; cv=none;
        d=google.com; s=arc-20260327;
        b=hrxeDqvXNG/Wi7nRC144znpw6E86i2n65Yay6H9h121B1p1d+308mO/BIbUX/6yic6
         HgEo5dcLdOeqx/j0WwfcGOeYDXAF7xLtfpKQu1ZE6rf1MVoGVaOjc4BKvjoL39beBcc0
         00TTlypf09ZIp2Qqe+gVkb7nlJPfhSji/u/aeFCpuKUwGXcfxsNweppReXt3HWjOUgkp
         3CfLLlsFclmCeENsUy2IDWYNzLPGjkc0F66vCzZX+M48kt8Li5rFRTtCyw0qlleOoFfj
         8q0FTS298xTXLU8aMxUMbEJ2KucmWDmxWvGNp/Pp+HdOi/GJaQUp97xXQ7eRV6Yhna0+
         +XPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=88vA6s0BXt49p7da2/RbfR+Fc8NGHeUNaGbYjFLNu24=;
        fh=ItXVHmnzOgWPZ6u1nG/mCrw5LN6rWo2Y4N0CSp1qf88=;
        b=kL9cK7FAXlg/m1t1qft3aVAIweKPqhTZj/kvSWpTEZlIGGffhKQapCZxWU43LUPIuk
         HlYq4IZXalUt3RtjOMCSV43Jwvq+GmqcwPdY9pz3UlCVWSmA+LZnvCXCyRp+CIn/KoNg
         SUtPHgSdoG87YPq1hsaJm8L/OUkiK4UZ+S5h6cB/WiX+5onjnpa+/pA7XpjcgO0ZoNpn
         071mWk/xslKGixQsCxAf6LqfFq9Iw3xvizzTVbaJurQvYLyGRkv5FkgsOf9mlgfRJOoi
         ggqPUhpyYKP0JRR07xEt/3P9YPiEC2sxJIRUV0YFLv4ea8DCWLCcX7M5qC9dGD0gfUBq
         NQNg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796821701; x=1797426501; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=88vA6s0BXt49p7da2/RbfR+Fc8NGHeUNaGbYjFLNu24=;
        b=XHX3yhOM/SZjj867aUM1rLHaQkdbFwrk58pQ+claWTH5ePlklRz02BgjFIxtz8iDzx
         kaqqdqVS7BT3CCKP0iV1FsHimS+IImos+RspaTai3Rq04gdkYDSzwQquy0Fa1FRYUsfa
         EZTyHAWqg5bST9yCwf98mqLkh3rT2Q4Gsy0XyUWGlnYCZ+2DlJwTKqTYYsd87uP5Wb4j
         qdqYGoGhJxFZQhIrcWYGV2KpBGHLW7cj4DiJW6f1g7f8ODWAXypmB3XdqCNtsUrt7BFq
         ehqzXnlA67+nGfdvjiw6MRzD5txTXioPwLrLAQDgW8Zbn2v7wSBh3bQliR7BbkxUbEjs
         4SPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821701; x=1797426501;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=88vA6s0BXt49p7da2/RbfR+Fc8NGHeUNaGbYjFLNu24=;
        b=gj+oaBhLPH8aesxnx6AmxMwlPn7zikRlEs8Ax0/11rHV6TYO8nSj8XnW7YpDPkKpeA
         efOqV+AKtoR2qODha9XgIa4Eyr2bksyPcZfqEVvft4Ftyzq00fyj7biwUbAfrk15R/D7
         LKonux2AjiezxtMfTbPZYWhP45WBcC9UEw6M8A4d9qYOpLtIpHwB8Y6DUoH9GM+YHQSO
         3PLO9ujJ0xbkr3ytvO36q/N222xI924zmkjj4RT4McDORdGByUpNanh6AxhqlXGWPH78
         3dm7uv8ZKdy8MB6/R2may1CRfcmyqDxxEiwf5gZiXb8f6Q3zAbytMtRSsUuqTtFE1Vec
         OVAQ==
X-Forwarded-Encrypted: i=1; AL+hErGZp5iRPnOST7HrSYPWudhnojs15oPNjBg+KHKm16P4vUioEQYQ9146xRigeq/1Y8rZP1x85Ic=@vger.kernel.org
X-Gm-Message-State: AB4q+uEOSSDnkGPHSEs0fBJNfc1FHAMz1W0mVOGQnVKw+4ZZSTB0eya+
	+GyXC5j0BfZf3pEzMGKsFgKYTt/XgkxDurYWP6H4n0tl8MdILkASfNmXSARUDqGNJG5iy3QQ5oF
	ntG76MSfx2k+kNpu5+F8JQxLHf/VH42RuR2phD5Id2RPWsGF0XrqKvuvN2b5XrAq3QfKk+bR/zw
	lnvLf+giNTnP7fToggpQPOu6qmZ2knOJ0e2w==
X-Gm-Gg: AZFdTZdKW6h/b9c/VH0ngidHdOIZ3QjEhdPPJicM8huwUVx7BZDhaZMUFYx5pcjEEfo
	6U8NTzmuqg5Q5hfY+XDOuM9wZevAWWkrD5ImY2LrNK2TyXct6OIMV1Gkn7/TYyBl3JfHHSKAaZu
	OPcy/XynD538tGruRI+kOQvyvh4VJpJFNfNkRQ0lV0w8qOcLd3RTbiErdHEM+uXtg034AhLhQN+
	CPV8cBn0bEEYbg86joOZr2nHPzovOCf76+E7diijVyPQoPunyY5f56+HKVIkM30U15ZFaca08eO
X-Received: by 2002:a05:6214:400c:b0:91c:74ce:a452 with SMTP id 6a1803df08f44-923c37116d9mr35301856d6.46.1796821701076;
        Wed, 09 Dec 2026 05:08:21 -0800 (PST)
X-Received: by 2002:a05:6214:400c:b0:91c:74ce:a452 with SMTP id
 6a1803df08f44-923c37116d9mr35301106d6.46.1796821700466; Wed, 09 Dec 2026
 05:08:20 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796814618.git.zwq2226404116@163.com> <94f44f8e72db6dd8dd9167e2aecd8309706e1ecc.1796814618.git.zwq2226404116@163.com>
In-Reply-To: <94f44f8e72db6dd8dd9167e2aecd8309706e1ecc.1796814618.git.zwq2226404116@163.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 14:08:05 +0100
X-Gm-Features: Aa3M54rmb1iS1rconvUj_s8fI3bhsi9n6OnLxMGskSQJZ5euc9BNyBbB7mS1Cb8
Message-ID: <CAFEp6-0+UXCpzEirgRRVod_W8dn2RsEC79Wb9kNvebTLWRvyiw@mail.gmail.com>
Subject: Re: [PATCH v8 1/2] bus: mhi: pci_generic: add Rolling Wireless
 RW135R-GL and RW151 support
To: Wanquan Zhong <zwq2226404116@163.com>
Cc: mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org,
        Manivannan Sadhasivam <mani@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S . Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: -oqC4xE2jZPQBnoa9R61yn8rekJN1PRf
X-Authority-Analysis: v=2.4 cv=CdOdd7rl c=1 sm=1 tr=0 ts=6b1952c6 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=Byx-y9mGAAAA:8 a=XrlltpYZvoYI4AURJBsA:9
 a=QEXdDO2ut3YA:10 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-ORIG-GUID: -oqC4xE2jZPQBnoa9R61yn8rekJN1PRf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0OSBTYWx0ZWRfXyD5UuxeJm3pL
 wa3FPujBenLZ5SfSTL2BFbbmGmG1b8IxzYtceStioCljFIlazJRflshlVs7BHdcuPIkZluTfbDK
 6hBfmmpvx6XKLYnAhY5w+sUMiHs8roHc7Y644rYb4XWGMdJ3cU2rT5Qnf8Z8CQEkixmmIGpl3r9
 //NN6IzVNLBmQEohavDDo1QryM730+h8OQq6Rq0GtBD1ftnnvdlNTqNA70qyjxhxDPvcJU+8NRH
 z7qHIn+V9V0k/EQc0urCTvlLQpQjwLNe/AWHYi67wP6UegFei1/akKQSrxANGqpI8p6j+Dc7j8i
 bfqe9ePRvqkFlDXyFOTLQCYFLadzPFPZnEcXiCn7HZLJ8pM0jSp+f6zlQ9r4aPBoI+NKuCwA0vr
 u1RJE1pdm9TwDXiC3PrxEdgOxzcmmFy5R9tKusbHA8IyeWNqChdMMDAaTbXKqui4JDrkTo454VX
 rkPD9sjYxfK9oKFOwhQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0OSBTYWx0ZWRfX4xRF3moM7VY9
 IoY27ulE0DhYxYGQ9XCtlhO+JyihP+FgSV91G5KOMxQJLG2GxsIthNKyAmD8mUq9eSPuGuk3L1r
 jL/p+1JGOAQS6xW69UFlfmJeNzoAyOc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090049

On Wed, Dec 9, 2026 at 12:15=E2=80=AFPM Wanquan Zhong <zwq2226404116@163.co=
m> wrote:
>
> Add MHI PCIe device configuration for Rolling Wireless modules:
>
> - RW135R-GL (Qualcomm sdx35): SAHARA, DIAG, MBIM, DUN, FIREHOSE, ADB,
>   NMEA and IP_HW0
> - RW151 (Qualcomm sdx75): MBIM-based config for most SKUs
> - RW151 SP (2099:1502): QMI on channels 14/15 instead of MBIM
>
> Share one channel and event table for RW135R-GL and RW151 MBIM SKUs.
> Keep a separate channel and event config for the SP variant so future
> SP-only tuning does not affect other Rolling modules.
>
> Register PCI_DEVICE_SUB entries on QCOM 0x011a (sdx35) and 0x0309 (sdx75)=
:
> Rolling sub-vendor 0x2099 with PCI_ANY_ID sub-device where MHI layout is
> shared; explicit 1502 before the wildcard; HP OEM via PCI_VENDOR_ID_HP
> and PCI_ANY_ID.
>
> Add PCI_VENDOR_ID_ROLLING_WIRELESS to pci_ids.h for the official PCI
> subsystem vendor ID; pci_generic uses numeric 0x2099 in the ID table.
>
> Use Rolling-specific EDL firmware paths under qcom/sdx35/rolling/ and
> qcom/sdx75/rolling/.
>
> Tested-on: Rolling RW135R-GL hardware (MHI probe, MBIM, DIAG, ADB,
> suspend-to-RAM)
> Tested-on: Rolling RW151 hardware (MHI probe, MBIM, DIAG, ADB,
> suspend-to-RAM)
>
> Signed-off-by: Wanquan Zhong <zwq2226404116@163.com>
> ---
>  drivers/bus/mhi/host/pci_generic.c | 127 +++++++++++++++++++++++++++++
>  include/linux/pci_ids.h            |   2 +
>  2 files changed, 129 insertions(+)
>
> diff --git a/drivers/bus/mhi/host/pci_generic.c b/drivers/bus/mhi/host/pc=
i_generic.c
> index b636e2c23b4d..7444b314d635 100644
> --- a/drivers/bus/mhi/host/pci_generic.c
> +++ b/drivers/bus/mhi/host/pci_generic.c
> @@ -948,6 +948,121 @@ static const struct mhi_pci_dev_info mhi_netprisma_=
fcun69_info =3D {
>         .sideband_wake =3D true,
>  };
>
> +static const struct mhi_channel_config mhi_rolling_generic_channels[] =
=3D {
> +       MHI_CHANNEL_CONFIG_UL_SBL(2, "SAHARA", 32, 0),
> +       MHI_CHANNEL_CONFIG_DL_SBL(3, "SAHARA", 32, 0),
> +       MHI_CHANNEL_CONFIG_UL(4, "DIAG", 64, 1),
> +       MHI_CHANNEL_CONFIG_DL(5, "DIAG", 64, 1),
> +       MHI_CHANNEL_CONFIG_UL(12, "MBIM", 32, 0),
> +       MHI_CHANNEL_CONFIG_DL(13, "MBIM", 32, 0),
> +       MHI_CHANNEL_CONFIG_UL(32, "DUN", 32, 0),
> +       MHI_CHANNEL_CONFIG_DL(33, "DUN", 32, 0),
> +       MHI_CHANNEL_CONFIG_UL_FP(34, "FIREHOSE", 32, 0),
> +       MHI_CHANNEL_CONFIG_DL_FP(35, "FIREHOSE", 32, 0),
> +       MHI_CHANNEL_CONFIG_UL(36, "ADB", 32, 0),
> +       MHI_CHANNEL_CONFIG_DL(37, "ADB", 32, 0),
> +       MHI_CHANNEL_CONFIG_UL(60, "NMEA", 32, 0),
> +       MHI_CHANNEL_CONFIG_DL(61, "NMEA", 32, 0),
> +       MHI_CHANNEL_CONFIG_HW_UL(100, "IP_HW0", 128, 2),
> +       MHI_CHANNEL_CONFIG_HW_DL(101, "IP_HW0", 128, 3),
> +};
> +
> +static struct mhi_event_config mhi_rolling_generic_events[] =3D {
> +       MHI_EVENT_CONFIG_CTRL(0, 128),
> +       MHI_EVENT_CONFIG_DATA(1, 128),
> +       MHI_EVENT_CONFIG_HW_DATA(2, 1024, 100),
> +       MHI_EVENT_CONFIG_HW_DATA(3, 2048, 101),
> +};
> +
> +static const struct mhi_controller_config modem_rolling_rw135r_config =
=3D {
> +       .max_channels =3D 128,
> +       .timeout_ms =3D 8000,
> +       .num_channels =3D ARRAY_SIZE(mhi_rolling_generic_channels),
> +       .ch_cfg =3D mhi_rolling_generic_channels,
> +       .num_events =3D ARRAY_SIZE(mhi_rolling_generic_events),
> +       .event_cfg =3D mhi_rolling_generic_events,
> +};
> +
> +static const struct mhi_pci_dev_info mhi_rolling_rw135r_info =3D {
> +       .name =3D "rolling-rw135r",
> +       .edl =3D "qcom/sdx35/rolling/prog_firehose_ddr.elf",
> +       .config =3D &modem_rolling_rw135r_config,
> +       .bar_num =3D MHI_PCI_DEFAULT_BAR_NUM,
> +       .dma_data_width =3D 32,
> +       .mru_default =3D 32768,
> +       .sideband_wake =3D false,
> +       .edl_trigger =3D true,
> +};
> +
> +static const struct mhi_controller_config modem_rolling_rw151_config =3D=
 {
> +       .max_channels =3D 128,
> +       .timeout_ms =3D 8000,
> +       .num_channels =3D ARRAY_SIZE(mhi_rolling_generic_channels),
> +       .ch_cfg =3D mhi_rolling_generic_channels,
> +       .num_events =3D ARRAY_SIZE(mhi_rolling_generic_events),
> +       .event_cfg =3D mhi_rolling_generic_events,
> +};

It doesn't look different from modem_rolling_rw135r_config.

> +
> +static const struct mhi_pci_dev_info mhi_rolling_rw151_info =3D {
> +       .name =3D "rolling-rw151",
> +       .edl =3D "qcom/sdx75/rolling/prog_firehose_lite.elf",
> +       .config =3D &modem_rolling_rw151_config,
> +       .bar_num =3D MHI_PCI_DEFAULT_BAR_NUM,
> +       .dma_data_width =3D 32,
> +       .mru_default =3D 32768,
> +       .sideband_wake =3D false,
> +       .edl_trigger =3D true,
> +};
> +
> +static const struct mhi_channel_config mhi_rolling_rw151_sp_channels[] =
=3D {
> +       MHI_CHANNEL_CONFIG_UL_SBL(2, "SAHARA", 32, 0),
> +       MHI_CHANNEL_CONFIG_DL_SBL(3, "SAHARA", 32, 0),
> +       MHI_CHANNEL_CONFIG_UL(4, "DIAG", 64, 1),
> +       MHI_CHANNEL_CONFIG_DL(5, "DIAG", 64, 1),
> +       MHI_CHANNEL_CONFIG_UL(14, "QMI", 32, 0),
> +       MHI_CHANNEL_CONFIG_DL(15, "QMI", 32, 0),
> +       MHI_CHANNEL_CONFIG_UL(32, "DUN", 32, 0),
> +       MHI_CHANNEL_CONFIG_DL(33, "DUN", 32, 0),
> +       MHI_CHANNEL_CONFIG_UL_FP(34, "FIREHOSE", 32, 0),
> +       MHI_CHANNEL_CONFIG_DL_FP(35, "FIREHOSE", 32, 0),
> +       MHI_CHANNEL_CONFIG_UL(36, "ADB", 32, 0),
> +       MHI_CHANNEL_CONFIG_DL(37, "ADB", 32, 0),
> +       MHI_CHANNEL_CONFIG_UL(60, "NMEA", 32, 0),
> +       MHI_CHANNEL_CONFIG_DL(61, "NMEA", 32, 0),
> +       MHI_CHANNEL_CONFIG_HW_UL(100, "IP_HW0", 128, 2),
> +       MHI_CHANNEL_CONFIG_HW_DL(101, "IP_HW0", 128, 3),
> +};
> +
> +/* SP (2099:1502): same as generic today; kept separate so SP-only tunin=
g
> + * does not affect MBIM SKUs sharing mhi_rolling_generic_events.
> + */
> +static struct mhi_event_config mhi_rolling_rw151_sp_events[] =3D {
> +       MHI_EVENT_CONFIG_CTRL(0, 128),
> +       MHI_EVENT_CONFIG_DATA(1, 128),
> +       MHI_EVENT_CONFIG_HW_DATA(2, 1024, 100),
> +       MHI_EVENT_CONFIG_HW_DATA(3, 2048, 101),
> +};

It doesn't look different from mhi_rolling_generic_events.

> +
> +static const struct mhi_controller_config modem_rolling_rw151_sp_config =
=3D {
> +       .max_channels =3D 128,
> +       .timeout_ms =3D 8000,
> +       .num_channels =3D ARRAY_SIZE(mhi_rolling_rw151_sp_channels),
> +       .ch_cfg =3D mhi_rolling_rw151_sp_channels,
> +       .num_events =3D ARRAY_SIZE(mhi_rolling_rw151_sp_events),
> +       .event_cfg =3D mhi_rolling_rw151_sp_events,
> +};
> +
> +static const struct mhi_pci_dev_info mhi_rolling_rw151_sp_info =3D {
> +       .name =3D "rolling-rw151",
> +       .edl =3D "qcom/sdx75/rolling/prog_firehose_lite.elf",
> +       .config =3D &modem_rolling_rw151_sp_config,
> +       .bar_num =3D MHI_PCI_DEFAULT_BAR_NUM,
> +       .dma_data_width =3D 32,
> +       .mru_default =3D 32768,
> +       .sideband_wake =3D false,
> +       .edl_trigger =3D true,
> +};
> +
>  /* Keep the list sorted based on the PID. New VID should be added as the=
 last entry */
>  static const struct pci_device_id mhi_pci_id_table[] =3D {
>         {PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x0116),
> @@ -961,6 +1076,9 @@ static const struct pci_device_id mhi_pci_id_table[]=
 =3D {
>         /* Telit FE912C04 (sdx35) */
>         { PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x011a, 0x1c5d, 0x2045),
>                 .driver_data =3D (kernel_ulong_t) &mhi_telit_fe912c04_inf=
o },
> +       /* Rolling RW135R-GL (sdx35) */
> +       { PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x011a, 0x2099, PCI_ANY_ID),
> +               .driver_data =3D (kernel_ulong_t) &mhi_rolling_rw135r_inf=
o },
>         { PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x011a),
>                 .driver_data =3D (kernel_ulong_t) &mhi_qcom_sdx35_info },
>         { PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x0304),
> @@ -995,6 +1113,15 @@ static const struct pci_device_id mhi_pci_id_table[=
] =3D {
>         /* Telit FE990B40 (sdx72) */
>         { PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x0309, 0x1c5d, 0x2025),
>                 .driver_data =3D (kernel_ulong_t) &mhi_telit_fe990b40_inf=
o },
> +       /* Rolling RW151 (sdx75), SP variant */
> +       { PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x0309, 0x2099, 0x1502),
> +               .driver_data =3D (kernel_ulong_t) &mhi_rolling_rw151_sp_i=
nfo },
> +       /* Rolling RW151 (sdx75), Generic variant */
> +       { PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x0309, 0x2099, PCI_ANY_ID),
> +               .driver_data =3D (kernel_ulong_t) &mhi_rolling_rw151_info=
 },
> +       /* Rolling RW151 (sdx75), HP variant */
> +       { PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x0309, PCI_VENDOR_ID_HP, PC=
I_ANY_ID),
> +               .driver_data =3D (kernel_ulong_t) &mhi_rolling_rw151_info=
 },
>         { PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x0309),
>                 .driver_data =3D (kernel_ulong_t) &mhi_qcom_sdx75_info },
>         /* QDU100, x100-DU */
> diff --git a/include/linux/pci_ids.h b/include/linux/pci_ids.h
> index 63774ae2bf71..e4c5eb9fa3a1 100644
> --- a/include/linux/pci_ids.h
> +++ b/include/linux/pci_ids.h
> @@ -2644,6 +2644,8 @@
>  #define PCI_DEVICE_ID_SPACEMIT_K1      0x0001
>  #define PCI_DEVICE_ID_SPACEMIT_K3      0x0002
>
> +#define PCI_VENDOR_ID_ROLLING_WIRELESS 0x2099

You add it but you do not use it.

> +
>  #define PCI_VENDOR_ID_PICOHEART                0x20fa
>
>  #define PCI_VENDOR_ID_HINT             0x3388
> --
> 2.53.0
>

Regards,
Loic
