Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796986483;
	b=a57Jfqq5cs9rXWynwp73cWR8pxW1NDltT5E9i0ibECA0L63h2lgf1EJzfLIY/RW3lrJ9
	 atRQONB06Kl7HNVX3PWxu4yoeU88h1U4gysJb3Gx+heW+KwUauTkVxfC299bbkC38JJDN
	 HU018DB0s9YDH/IgzouJuQFYisa+Ao++0wYWjL3mMsJV1CHXhfQlTtdAu6CSJFxGqLZxx
	 9JMUeT1I/FyAe9rwXRJaJbQs8kpNCUbG99PVLb5TbnAdEYeLaBYXiP/f6sAld3KKxC9l8
	 JXigEdy5ENpuM2l3411e0JqpEOVDtCyIwUfKZGzXXUGYHCs2/+yDxcABtTTnAWXWFog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986483;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=DMHQM0U8roMqdsZSK4GL/um9KyESEbTm3LikTox1kMA=;
	b=Ah62uaH1RkyjTOypozr4A1X2ftl2ip/HGxD0RsDm4PJVxBfUEFQkyDk1qBX9j6o6a174
	 GBVtIEYaXNMKqmjiLcYHp6CDwB8W0Naw9fCBKe6GGXRICObw/p5GMLz1linPJU2UpKUwJ
	 50x1ZW/s3Y9rt/lWklDPkb8dTPBk9cBgwnjd/WPigXyQMHgLtwT+ysasXRV/a0oCF2N54
	 sdARhw6nk1+gZtEviaBzHpHi32TxK2VJruA20RzPT3JwsLRYDZIf8FRSzDqEstlcxO5kX
	 cZ06Ufoh2HtpLadUaAVhJwGSFPhq4cptlMH1IBnWNnbpYQLJbUJGgGKzZ0E+7hSgZ+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FFSma6mX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F9MtYwZ7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B7C9606A327
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 10:54:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B7C9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FFSma6mX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F9MtYwZ7
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pU4l3512945
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 10:54:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DMHQM0U8roMqdsZSK4GL/um9KyESEbTm3LikTox1kMA=; b=FFSma6mXTQPoB1Qq
	JIfVdeU9WYKGd/S3SgY5x02ZRYF5Zvn+7N9ZJZXAvMrqyLMa7/KeKXo4nv26VecU
	cCRyis2+gCE3GC70J419vtL/xdh0YVlPViZEwaD6908rcjJKDUm+B1c6csxfklDB
	LTfWZo1Eg7AHKC5ojcZQmZFDtEQWY0nNrJlH6CZcs7uiBoWHr5L0RdXEPceFKvR+
	Amj7/ji/yBb1wQuHrE4wcEMsfh9VRSjTjaYYcYLIshytJ6WXeCliXv3tMD/EuOlT
	Rqc7KiirN86Ta5EuQeCG74YqdtnNQbB/fCtOScRoMR+WTzPyR5jdjldyIAa5jxS2
	E9ZRgw==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdaxxb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 10:54:42 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-92135a58c91so17814046d6.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 02:54:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796986482; cv=none;
        d=google.com; s=arc-20260327;
        b=KDNvOT82QGVwXoO3OYnZsEH4AY4PMx7fZqhSCGsBWPPGBAs8BL/nRy7TQmiCdwHAMR
         v86Js/J1G1s0hZrMfwUMHp93jgzbO0EWf7ximSVTEbhUgVeksBNT3WSNBKWU2Vquqf48
         ZJN4TZEIySz4v+Yi6EyIdsqHGzxB9YIWqsy2cfZ5fMTDsYdDQlhxKg4mH1E52f1O1uP9
         Hz3Yjw62zzHw78n35fedfEf00eFdGCmQ5o2vwh5UHZ7IydA8QLkcxs6tK0ZQvNAUK/h5
         W0jyzMwDbQH0f5kPTt9X4DXOQduy8WpKFw8Coa9B9/Ob9B35Nok4TYmIOIZ1fL4tUgv2
         oUyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DMHQM0U8roMqdsZSK4GL/um9KyESEbTm3LikTox1kMA=;
        fh=HQG3v7nBSGGKrErGjSrhys/0YSqUukwT/mnFJPSNr0U=;
        b=erjvBl/TVTbP8jPmeKu4yXaEkH0nXOtycG5cigp8AHrE10300QuFG64IWNFaq66QS6
         hUzvjcHdRvSWPyn+mN9+iL0HcHYCjSCqhR5N7i8QsvepYFVvGYPaPSyDUOr2oH+gwdCU
         HBEvPz1qRuhNkaiaen2WfOyWszjAWP++ENFQ89cLngekYZBb2dnE7rrHDOHqPwE6vx2N
         GUg4aiP5DiBLwHesfTbMI3tc9HcyckVj/eopiaE2pZlpvAUKijpOe064Ezus13GCcpSv
         yMeUX48RknfqPZ8i9bWyGGiJoHbmv071atEkDv5X4nodNFMafyqH2LyJexvHgHBNkVDw
         BUfg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796986482; x=1797591282; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DMHQM0U8roMqdsZSK4GL/um9KyESEbTm3LikTox1kMA=;
        b=F9MtYwZ7/nP8sWwD6PGZbKi9O8sUs2coiT7ZpFcgBIwhee7cvGhZieUU6l0xE1EkZh
         UnbJXgP7YNNYWD4LQdb3ijX2uvhyBAFcan3/Vk4XXO6lCs00O55tWCh56/JkSw0tSAQh
         gJeJkgp6knJiTe7tLEf8sh3P2CbR6jr0LuojIzQE4R3gDe0pw+D+2WdYX4Evcv0IMfiU
         Tu3bA0qKWLxR1PXpsJzqE+761rHPXrecFr7z7FnbQCUcsqf1Qwyvep4dc832tkgRd99L
         cKwlmG0PEZ5Jbr0RIVIFTxmG7A9aH7kQ9iZZgm9DhSBkoSaqnpw9xDxC6eBRrHZP0bl5
         8WoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986482; x=1797591282;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DMHQM0U8roMqdsZSK4GL/um9KyESEbTm3LikTox1kMA=;
        b=kmxyF4U0WXHL0bMyCTVge+wPgBYRkaLvXTOQizbg3YET3vivy5M7bfUSci2TbMX6pg
         8qPrILudnI5pEpiicwhbd1haxsBSnDvFvgmG7wG4C8K1SH5xP3rR/YNJml6eJBWPiVFr
         huLXdyI3N+ICg2wpiiKpAdwUlBQbdnSXttNpKpOFYXJUbhwEIoOurrDOkatYkaH3k7g2
         vofUq8TZMEdcKNtcNn/fzILlYZdkdBLQj1Hy51Y4cH09YLNECoD9w2USLdR8lGZulZxL
         7nltK3s58kz4Jo/GyBX8XXDKengOLKU5EBj+4kMgVx3XaWxdV+HXXrm8C/jouRqKsKmv
         GH7Q==
X-Forwarded-Encrypted: i=1; AL+hErFnJO3rUVZ1JCLzWbs88kAsaO01Rh6LwRmmwIib9SfpIL1FtZLNM3qjdZROjTmdaGD3LpHXrk4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/UEJ5X4kpYPOXrPuK/DvV18Hdm/vU2eeKv4m/HqKqSD9Are+Q
	otk8uTfP+G+V/AZWrB6PGyaqjUuR0vPn+JTVYsOy24d8NESzCXBI1FLtXKteTPqR6rzgIq5Pp4t
	tzRfMYwBXk7w7PNyybbfDwbmFyb7tE6i3qhnvUS3R9lNDyay7gfOZ91SISJIFD+cBAGQHfXnB0f
	yxmEbFJLmgjhy8nZhkKeUv9ulqiYRkTFPOTQ==
X-Gm-Gg: AZFdTZe9OSa6QSO4xEBMTV+LJvepx0WMirpiOHaGHHNfu8nh5bybs5pFstIuvM1eqpf
	KIRMnCsfuZiW3MfWoGvfi3sdo/GW4Ng2Fi12Nys+LR7OC1eCHGpysmVmtLjrTacKwY+V4YygWKb
	PyNwHpYRTiUxYzDgk5pitgG8mUmFZfzi29JveAavCrPCrG2i4zKYuvO5LANJA1/epyZNwk8askK
	avys1IHit4Kg148IAOPbfjucOqS7HJuxWyCOJ/YHLXs8kxzEsORkjSW9TtohxkskGWU1gYn+c4Y
	i5rgoLbQ2A==
X-Received: by 2002:a05:6214:5bca:b0:921:8138:409f with SMTP id 6a1803df08f44-923e573c1a2mr28187776d6.29.1796986481376;
        Fri, 11 Dec 2026 02:54:41 -0800 (PST)
X-Received: by 2002:a05:6214:5bca:b0:921:8138:409f with SMTP id
 6a1803df08f44-923e573c1a2mr28187496d6.29.1796986480770; Fri, 11 Dec 2026
 02:54:40 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-qcom-bam-dmux-qmap-v1-0-abc2e80a03af@oss.qualcomm.com>
 <20261203-qcom-bam-dmux-qmap-v1-3-abc2e80a03af@oss.qualcomm.com>
 <CAFEp6-0y_p6uERq-RG0ivxijGyF3ROYs-R-PeRFh0Ry38ifLZA@mail.gmail.com> <8acb1731-4ab5-4a4d-a275-ba0099eb917c@oss.qualcomm.com>
In-Reply-To: <8acb1731-4ab5-4a4d-a275-ba0099eb917c@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:54:28 +0100
X-Gm-Features: Aa3M54qk00t5_oVTBiikIi_NbcesU6QbGiKOz643RPy7-CFIrcIea1s0dsoIPXI
Message-ID: <CAFEp6-0foqcPHsqqrpfsh8ZFSZNY7Scb8q_R_qd2sGfJjj9ycw@mail.gmail.com>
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
X-Proofpoint-GUID: _fpIFqHDJLAmifF-HBeVQd8nwCn2mjfu
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1bd672 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=e5mUnYsNAAAA:8 a=EUspDBNiAAAA:8
 a=P8EOnnYCTJC1Y5i0SQcA:9 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-ORIG-GUID: _fpIFqHDJLAmifF-HBeVQd8nwCn2mjfu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfXznSxy7KCGl3U
 TY5HhBjQRQjC6eey5aQopRuezc+FMljhYrcXYw2sJmqwmwpQMNeM/YvRYMGFMSiHJRIBn4BNw2l
 5iXAkIdiQWMLjjH/n/4JlTIoGb7IT3w5iIfF58P0KsHR6t/cE5KEj5iT91s1Rd8DDAn+5m/KLF3
 95lfd3E4xNULlEfzPnM+6EX0IIvGKTfq1t/wNFHX12p60a+qOn3RhzxKE4cfd0Y+nwzt8Jp90VA
 kN0jxhwhEEdwQ8O+aej1Ud+at2wznss0yC21U0Y+wFuHxTFnYHLWZfGazvRyNlyanUL2F/cnQ9t
 NoLsOhDFPYGCpPhwvYSgch1ivI0F1SuWp/2LTB0TtDWO0GVuPqGjdn4/2cqJOhHPFKQwj1OlO+q
 mDdkbFCotE+Bgwsm6oXnBrsBSb5LwLRNVAV47PDFK25eQlPZ+tXYeNx8e5Sp6se10XLvWVAxx47
 sP+n0NvrR7lWE3wpnBQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX36pnVzloLkHP
 X4wd6oZOTDddF6/OgWXOVEkvJ6kk7EstZ9NAuw2M06Pa/AYYYB9kskymQkVhy+Xd5C5EH00PJtb
 9fMaGHy7EvE0xoNvUom/uV2m7Dutwjk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110043

On Fri, Dec 11, 2026 at 11:36=E2=80=AFAM Vishnu Santhosh
<vishnu.santhosh@oss.qualcomm.com> wrote:
>
>
> On 04-12-2026 12:52 am, Loic Poulain wrote:
> > Hi Vishnu,
> >
> > On Thu, Dec 3, 2026 at 5:11=E2=80=AFPM Vishnu Santhosh
> > <vishnu.santhosh@oss.qualcomm.com> wrote:
> >> Newer modem firmware can use QMAP to carry several data connections ov=
er
> >> one BAM-DMUX channel, with the rmnet driver handling QMAP on top of th=
e
> >> BAM-DMUX network interfaces. The modem only enables QMAP on a channel =
if
> >> bit 1 is set in the signal byte of the OPEN command it receives. The
> >> driver always sends 0, so QMAP stays disabled.
> >>
> >> The modem sets the same bit in its own OPEN command if it supports QMA=
P.
> >> Remember the bit for each channel and set it in the OPEN command sent =
to
> >> the modem. The modem always opens a channel before its network interfa=
ce
> >> is created, so the bit is known by the time ndo_open() sends the OPEN
> >> command. Firmware that does not set the bit is not affected.
> > How the user side knows it has to use QMAP/RMNET vs using the
> > interface as raw IP.
>
> Checked with our ModemManager team on how this is handled in userspace:
> ModemManager selects between QMAP and Raw-IP based on the multiplex
> property in MMSimpleConnectProperties [1] (for example,
> mmcli -m any --simple-connect=3D"apn=3D<apn>,multiplex=3Drequired", or vi=
a the
> driver default in ModemManager).
>
> When multiplexing is enabled, ModemManager configures QMAP on the modem
> via QMI WDA / DPM and creates rmnet interfaces on top of wwanX;
> otherwise it uses wwanX directly as Raw-IP. Echoing the signal bit in
> the BAM-DMUX OPEN command is a prerequisite for the modem to use QMAP,
> but does not switch the channel away from Raw-IP on its own.

So, does this mean that a channel opened with BAM_DMUX_OPEN_QMAP can
send and receive both raw IP and QMAP payloads?
If so, please clarify this in the commit message and/or an inline comment.

Regards,
Loic


>
> [1] https://www.freedesktop.org/software/ModemManager/doc/latest/libmm-gl=
ib/MMSimpleConnectProperties.html
>
> Thanks,
> Vishnu
>
> >
> >> Co-developed-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
> >> Signed-off-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
> >> Signed-off-by: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
> >> ---
> >>   drivers/net/wwan/qcom_bam_dmux.c | 12 +++++++++++-
> >>   1 file changed, 11 insertions(+), 1 deletion(-)
> >>
> >> diff --git a/drivers/net/wwan/qcom_bam_dmux.c b/drivers/net/wwan/qcom_=
bam_dmux.c
> >> index a7d05b1b8b1230d1d54e9a7abcbc16a16681797e..9e82a30b16a68d786cd752=
3a8d6a8bb52dd9fe89 100644
> >> --- a/drivers/net/wwan/qcom_bam_dmux.c
> >> +++ b/drivers/net/wwan/qcom_bam_dmux.c
> >> @@ -32,6 +32,9 @@
> >>   #define BAM_DMUX_HDR_MAGIC             0x33fc
> >>   #define BAM_DMUX_LEN_FROM_DMA          0xffff
> >>
> >> +/* Signal bits in OPEN commands */
> >> +#define BAM_DMUX_OPEN_QMAP             BIT(1)
> > It would be good to make the name reflect the field this bit belongs to=
.
> > Perhaps BAM_DMUX_OPEN_SIG_QMAP
>
> Agreed on including SIG in the name. As Stephan pointed out on this
> patch, bit 1 of the signal field is the dynamic MTU bit
> (DYNAMIC_MTU_MASK downstream), which the modem requires in OPEN before
> using QMAP and 0xffff-length packets. I will rename the macro to
> BAM_DMUX_SIG_DYNAMIC_MTU in v2, so the name stays valid if full dynamic
> MTU support is added in the future. Does that look fine to you?
>
> Thanks,
> Vishnu
>
> >
> >> +
> >>   #define BAM_DMUX_AUTOSUSPEND_DELAY     1000
> >>   #define BAM_DMUX_REMOTE_TIMEOUT                msecs_to_jiffies(2000=
)
> >>
> >> @@ -90,6 +93,7 @@ struct bam_dmux {
> >>          struct work_struct tx_wakeup_work;
> >>
> >>          DECLARE_BITMAP(remote_channels, BAM_DMUX_NUM_CH);
> >> +       DECLARE_BITMAP(remote_qmap, BAM_DMUX_NUM_CH);
> >>          struct work_struct register_netdev_work;
> >>          struct net_device *netdevs[BAM_DMUX_NUM_CH];
> >>   };
> >> @@ -247,6 +251,8 @@ static int bam_dmux_send_cmd(struct bam_dmux_netde=
v *bndev, u8 cmd)
> >>          hdr->magic =3D BAM_DMUX_HDR_MAGIC;
> >>          hdr->cmd =3D cmd;
> >>          hdr->ch =3D bndev->ch;
> >> +       if (cmd =3D=3D BAM_DMUX_CMD_OPEN && test_bit(bndev->ch, dmux->=
remote_qmap))
> >> +               hdr->signal =3D BAM_DMUX_OPEN_QMAP;
> >>
> >>          skb_dma =3D bam_dmux_tx_queue(dmux, skb);
> >>          if (!skb_dma) {
> >> @@ -548,13 +554,17 @@ static void bam_dmux_cmd_open(struct bam_dmux *d=
mux, struct bam_dmux_hdr *hdr)
> >>   {
> >>          struct net_device *netdev =3D dmux->netdevs[hdr->ch];
> >>
> >> -       dev_dbg(dmux->dev, "open channel: %u\n", hdr->ch);
> >> +       dev_dbg(dmux->dev, "open channel: %u (signal %#x)\n", hdr->ch,
> >> +               hdr->signal);
> >>
> >>          if (__test_and_set_bit(hdr->ch, dmux->remote_channels)) {
> >>                  dev_warn(dmux->dev, "Channel already open: %u\n", hdr=
->ch);
> >>                  return;
> >>          }
> >>
> >> +       /* Use QMAP on our side of the channel only if the remote supp=
orts it */
> >> +       assign_bit(hdr->ch, dmux->remote_qmap, hdr->signal & BAM_DMUX_=
OPEN_QMAP);
> >> +
> >>          if (netdev) {
> >>                  netif_device_attach(netdev);
> >>          } else {
> >>
> >> --
> >> 2.34.1
> >>
