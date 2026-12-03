Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796325750;
	b=LroFc7D3+n9WfnoiTFrjAXfHM/Zz4vWCR7N0WhXgfVaVwQOuJhtQa2uq72+aBeGXiTsW
	 w6TKxa8UmH9UNOfYQWxfBYqRYFFwt2dk42S2raTuj6OhzH/MbBCfLrtAW1NoXpEBdZ3Na
	 JNdUTv6ObVsQGrMvaIGd76MtCpgv7yPS3A4Xfrcv8bRjhLzU5w8YJF5BTN0heacNaQMe0
	 HFJYQJq8NX8eDp1ruQVGkFE93VTwqGmV6WVGwGG9D/BUgy+Qs2yVkHcXAJ64qspIdoMiJ
	 mP8E22MUV9lFNpn9hA683S9GhNNuNgYN7/1WMW+Dc5FGZ9p9EZwatrNACeQUT3S9sHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325750;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wcPcwmSxIeybL/9Auva2ojZwNUYCtkjqB7g9QpoXT9Y=;
	b=TVopGOrSjC399tmODEkTtjmWUSyEwvQXcL3Ap1EF7Cx3GLQ99CArLPNaOr8tMEEWtIrx
	 AGE5/VDwp7a69oCX1RYMUzHEwxCbGxOmr6eCK+lX2sZIshOkGs7w7VB2RQdHG7bXLIflz
	 I8AA4+QjRjrQ/VTeCyl40iSxZl/TWU9NjklMrlXkB7Jbm9MoOSGbcQ1yyKabJc+0JUf3A
	 QVPcQZHgph31TRzQoLiw3ecAd8UV8IAGNujO5lvWQaUrgp1EtBons+ZczRRWUug1EFqgj
	 RnKqZYVaLgqMAdb7ZNxBK6PnSqGc7cUZNrzY1jsHjj7CpyZ76b5ZBB5XZzYgtC2mPHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i8oCEE0k;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VA7ERDkI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43DBC606A699
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 19:22:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43DBC606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i8oCEE0k;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VA7ERDkI
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3IL53l893376
	for <netdev@vger.kernel.org>; Thu, 3 Dec 2026 19:22:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wcPcwmSxIeybL/9Auva2ojZwNUYCtkjqB7g9QpoXT9Y=; b=i8oCEE0ktCwlmEy1
	GpOr16BDv9Z7p8czV3JNUmoP7UnA85yHmLILQOhyNhTMhFGqxzbvsXhuJsyWrJEL
	Bv7+CRN5oWKWBufUTAe6UHzw939iRSiEWzPJHRvcl0GQkvdLoO3hsI9zQbSc17EP
	g5y2bKUg2V/i2rcyHOcrcpbT3UASnojySeerUr/WpNdNeAb7AU/r2jgQ3ON8cR3c
	1t+/N00e70qmlQPZ+voU2Q/grdsVVVzSHgj69Z942awS4cOED83eHxQ3zE4Vzt9n
	qAehwLtz0Iw6FXHWse+jQcwvJhGjsF2FNNoi1td1tR3VYPH4nK9l1nA4gBwfQkfU
	DSVDgg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb395kc01-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 19:22:28 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94961511b61so13117585a.3
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 11:22:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796325747; cv=none;
        d=google.com; s=arc-20260327;
        b=HjFhV5f8KMZGe+mAylDw1jc9ERmM7vJJ0NmHnvrwNKvONQaCYBBKxqxJsC/VV0+Ss5
         ET7K4d1yDAkbwW2mnr2MQTjUBmYrpAHyESHj0Mu+URk0YPuUxaEx9Oy4vrNS8uSCUrMC
         haLFIP8DkYm1WGuQ7u/pEq0RaH5VUvPfXidVFriKA3o1LP5fKi/rAkYGbFP3/m38XBjC
         /oqkkZKisnEsErtQy4+gi3qqDry5sVhMM3NegWqhy2sjvd1xLx5NbkKgNuVCjsxjPqtd
         2u0dwdhIHPqzaX4EmXKHAJehDaKs5fQxnIt9pTVbSaf7m6ztVfIrmldwh2XIF/sa11iv
         WMlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wcPcwmSxIeybL/9Auva2ojZwNUYCtkjqB7g9QpoXT9Y=;
        fh=OT1BRb2KOcu4WSTS5K1Ey7hFZ0mMsFOJ9xufCMDUgbA=;
        b=CJ/JiRElHi853JgWJefNzufbtFQZecobHYQOql1enSo3zS49WSbIulYfZx7GvgBwjB
         8BsFnUZulFu+9GEs+L4IQNC/XfTlm1VIOhTYz7TTt7z514sCl1G8NEam/ZB/wEvriSLn
         ssNWuhvQXLKTngvVqHU5E4e+CzfEFom0kdWoShNq/e0xznVeDRCN9rxZFYlz+Ik/M+TX
         wH9dApJqehUZPihoV8wgHB4DNFge5y+bHkKYwQsAW+v23ZgBkEoRk/z44doppVYSVCtD
         Z9RDgnjYeS233lsvOiaocds2eZHFOikXz/iSee+/MhFpc9GS6+575NER/AKWcXrFlvLw
         hieQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796325747; x=1796930547; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wcPcwmSxIeybL/9Auva2ojZwNUYCtkjqB7g9QpoXT9Y=;
        b=VA7ERDkIddmAWa1IP8CNiYuQfwnW5u24G0aFSsdCoF4JDZ0J7Nml9y+KAy+Kwx5cgU
         /WwOF45JvbiNtPA6cFPLvPyq6nL/wg4GWMCgUJkjGn0hovDyJTRauhoPnl6j8+JFTq+2
         QNNbIV30e7XFZQrgIvP5tmgmSzevroP8gFuF6DIj1HULfACG5GlshaJtcF7UTp+VgwuN
         ZpJErajZHWZaXiGJVIgz9Oh+0v2Ah7J3/sAMztjX+koBo9Ip+ROHBckLKzHAsDbolXVh
         54Be4NT1HTkUYKixgez4ixpTuQbonSEBsQTA6kD4I5PSVrCp83DBviFAq2rOsVHxcxr8
         Wlmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796325747; x=1796930547;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wcPcwmSxIeybL/9Auva2ojZwNUYCtkjqB7g9QpoXT9Y=;
        b=X1BEiW7pKP220pnHA5TuEkgUR7JMd3wT7bDnMDXGAaqKwQlZM1PxiHJNYkQo5Wqt3Z
         x/sjPBfRJ2LqL73WLBn7yuWRVNMYKO6eiTv5DSJdNRXaEd+V9zAerMxnj8aIaS2EVID3
         mctJ2T3igglSaVvDwnXMPuB7To1rZeJbkNg2KmILTCBw9bMkksQQv5nUxb5SlYeqpIvT
         f8KWVf0KfMuYoJqU/scLSGZ4r6TeYwhYo7+2YkfwzoTspSJvGVKZlJNWUnXNdHyGLuaK
         qX5c/Bf205nbWliRByaKSXbvuU/rtVi5sXt2Jbz5/dttgppqwInkUNtlRiK9oIv2cdBG
         ih2Q==
X-Forwarded-Encrypted: i=1; AL+hErFyr4awnNfOhiOUo8ZNz4D5VswG6nDqskULJz1dqTb8WSdu+xvjYI67bcaC+XDsGp1qhLT+36I=@vger.kernel.org
X-Gm-Message-State: APuU4Z+DuzRq+pGmg0GIO8qkJAtIf8N8Uf84+XBm+XSLZO1h5gRvR1jY
	mDQ8Dofpt5q5RQfDkgz8r84IzIZC63SShaxAEs7onF2vDAiIoyJOZxGsip0y6vkqdfdj4xkmLBO
	N/3jPCJJ7hpmUw9fBfkrJowPUeciwc9pCcD1w4zhbTUBR2K6ucrM/ItXRCivYlx4GJuyxofb+Hv
	pUw0vlEoPg1yjAVIQgEO3OqeaM4kurIjZ3jw==
X-Gm-Gg: AZFdTZdAuIiVfZrqPNd2VmTxN1bL+B5PUmm1MKrwOhJn2+VXpifirljqzX7flzhrFwG
	3jBe8r8BBjZ/7oHbPrZNAVjeVRac5yggL2qsRnxREoDfksbs0ihCzRd7nhhAa/z4nkV/QU68Sus
	J/JprYgqFkd7bHQz3yoAnoObH3NHZFFpaZDXUsvSn1M7FFU4un1yoNIyYrPPh4ns5AX8p74TMha
	URgNkPgx7Bhf1QeSJxD2xP9YbUl5j/iWcwxxaKpfNG6xB6EKxRKzKShRhV3V0zkQ9WxJz9kuna5
	UDKT8ygkPumzu1g5YtY2zGGz2kY=
X-Received: by 2002:a05:620a:2681:b0:949:752d:31e2 with SMTP id af79cd13be357-949bab3e8d1mr7568967085a.82.1796325747355;
        Thu, 03 Dec 2026 11:22:27 -0800 (PST)
X-Received: by 2002:a05:620a:2681:b0:949:752d:31e2 with SMTP id
 af79cd13be357-949bab3e8d1mr7568962385a.82.1796325746876; Thu, 03 Dec 2026
 11:22:26 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-qcom-bam-dmux-qmap-v1-0-abc2e80a03af@oss.qualcomm.com> <20261203-qcom-bam-dmux-qmap-v1-3-abc2e80a03af@oss.qualcomm.com>
In-Reply-To: <20261203-qcom-bam-dmux-qmap-v1-3-abc2e80a03af@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 20:22:16 +0100
X-Gm-Features: Aa3M54oHn4-dI0UJZQpy_4HYehtCOkregAPKbd_bg-rDZAAr6ezKN2kG1mzS30g
Message-ID: <CAFEp6-0y_p6uERq-RG0ivxijGyF3ROYs-R-PeRFh0Ry38ifLZA@mail.gmail.com>
Subject: Re: [PATCH net-next 3/3] net: wwan: qcom_bam_dmux: enable QMAP if
 supported by the modem
To: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
        Stephan Gerhold <stephan@gerhold.net>,
        Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, linux-arm-msm@vger.kernel.org,
        dmaengine@vger.kernel.org, netdev@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=DK8acCNb c=1 sm=1 tr=0 ts=6b11c174 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8 a=StVHgFPQ5YFMKzf-z-8A:9
 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA3NyBTYWx0ZWRfXyi0bkNMRTBLF
 4vg6c6Ac9Ie5K0aTLcuh4kJcf3s0d5OxKlXmF6mr2HYr5sZfbLQo0OA00ur8Kr96EIAkIrYOPOR
 3XY9mbSjuyVp7CIIDZz1fXm2TKlnrKo5q6L0IIPiD8dbX1JEn3hccAMw9loTbaW6ndXNOPNcYLr
 29bIVOj2tsSXWzDKge3sryd0A0nnymzcH0Xj5YeStn/ujQ0NxYIgNd7RnQpW+sy5K0wRoRH2YXH
 y7j38PJD/H3UHqrvpPpW8tltpYjB5AQuNECXIea2hUxysVD7MunZXQYzBIegCsH3aGiaFy2/f/3
 tO2aRW7PoO+caJXvISG3YDWRe/YbtE8hAng/uhAi5DpBPVY9lJ4nUpmQTe0DFPjow/WzKF9NEAm
 rt6ZmnJpeir5y23QQSQ8SV71WypEAZJ88sK7If9WqV+t6LeW+NNUIJpnmMGkcgCBx94eV5idz6m
 +eb83LoQcKEGNcbF5tg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA3NyBTYWx0ZWRfX7rt84HtVxr4a
 JRQ/TQR3o8M5qgefXwogNpMdBW0tpIxM7RpuGl9/OLRbiYKBDMxkpkGESY16rVXyko4fozwlM+4
 2ileZkXr791DCbmkhcxuiyaO8pUwng0=
X-Proofpoint-ORIG-GUID: NEWhAggVQCr_AYAwc2XF7jSg4Zw_7CfS
X-Proofpoint-GUID: NEWhAggVQCr_AYAwc2XF7jSg4Zw_7CfS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 suspectscore=0 adultscore=0 phishscore=0 clxscore=1015 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030077

Hi Vishnu,

On Thu, Dec 3, 2026 at 5:11=E2=80=AFPM Vishnu Santhosh
<vishnu.santhosh@oss.qualcomm.com> wrote:
>
> Newer modem firmware can use QMAP to carry several data connections over
> one BAM-DMUX channel, with the rmnet driver handling QMAP on top of the
> BAM-DMUX network interfaces. The modem only enables QMAP on a channel if
> bit 1 is set in the signal byte of the OPEN command it receives. The
> driver always sends 0, so QMAP stays disabled.
>
> The modem sets the same bit in its own OPEN command if it supports QMAP.
> Remember the bit for each channel and set it in the OPEN command sent to
> the modem. The modem always opens a channel before its network interface
> is created, so the bit is known by the time ndo_open() sends the OPEN
> command. Firmware that does not set the bit is not affected.

How the user side knows it has to use QMAP/RMNET vs using the
interface as raw IP.

>
> Co-developed-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
> Signed-off-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
> Signed-off-by: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
> ---
>  drivers/net/wwan/qcom_bam_dmux.c | 12 +++++++++++-
>  1 file changed, 11 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/net/wwan/qcom_bam_dmux.c b/drivers/net/wwan/qcom_bam=
_dmux.c
> index a7d05b1b8b1230d1d54e9a7abcbc16a16681797e..9e82a30b16a68d786cd7523a8=
d6a8bb52dd9fe89 100644
> --- a/drivers/net/wwan/qcom_bam_dmux.c
> +++ b/drivers/net/wwan/qcom_bam_dmux.c
> @@ -32,6 +32,9 @@
>  #define BAM_DMUX_HDR_MAGIC             0x33fc
>  #define BAM_DMUX_LEN_FROM_DMA          0xffff
>
> +/* Signal bits in OPEN commands */
> +#define BAM_DMUX_OPEN_QMAP             BIT(1)

It would be good to make the name reflect the field this bit belongs to.
Perhaps BAM_DMUX_OPEN_SIG_QMAP

> +
>  #define BAM_DMUX_AUTOSUSPEND_DELAY     1000
>  #define BAM_DMUX_REMOTE_TIMEOUT                msecs_to_jiffies(2000)
>
> @@ -90,6 +93,7 @@ struct bam_dmux {
>         struct work_struct tx_wakeup_work;
>
>         DECLARE_BITMAP(remote_channels, BAM_DMUX_NUM_CH);
> +       DECLARE_BITMAP(remote_qmap, BAM_DMUX_NUM_CH);
>         struct work_struct register_netdev_work;
>         struct net_device *netdevs[BAM_DMUX_NUM_CH];
>  };
> @@ -247,6 +251,8 @@ static int bam_dmux_send_cmd(struct bam_dmux_netdev *=
bndev, u8 cmd)
>         hdr->magic =3D BAM_DMUX_HDR_MAGIC;
>         hdr->cmd =3D cmd;
>         hdr->ch =3D bndev->ch;
> +       if (cmd =3D=3D BAM_DMUX_CMD_OPEN && test_bit(bndev->ch, dmux->rem=
ote_qmap))
> +               hdr->signal =3D BAM_DMUX_OPEN_QMAP;
>
>         skb_dma =3D bam_dmux_tx_queue(dmux, skb);
>         if (!skb_dma) {
> @@ -548,13 +554,17 @@ static void bam_dmux_cmd_open(struct bam_dmux *dmux=
, struct bam_dmux_hdr *hdr)
>  {
>         struct net_device *netdev =3D dmux->netdevs[hdr->ch];
>
> -       dev_dbg(dmux->dev, "open channel: %u\n", hdr->ch);
> +       dev_dbg(dmux->dev, "open channel: %u (signal %#x)\n", hdr->ch,
> +               hdr->signal);
>
>         if (__test_and_set_bit(hdr->ch, dmux->remote_channels)) {
>                 dev_warn(dmux->dev, "Channel already open: %u\n", hdr->ch=
);
>                 return;
>         }
>
> +       /* Use QMAP on our side of the channel only if the remote support=
s it */
> +       assign_bit(hdr->ch, dmux->remote_qmap, hdr->signal & BAM_DMUX_OPE=
N_QMAP);
> +
>         if (netdev) {
>                 netif_device_attach(netdev);
>         } else {
>
> --
> 2.34.1
>
