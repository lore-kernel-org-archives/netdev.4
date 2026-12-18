Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797609628;
	b=iHxxZVV1lTCRWpXj7ZDr/4KU7y85JBESV4XARZrrMDw/NCR24iPYceRzaFUi/zDrMOfa
	 KiRZGvPA5TUn0GvL7x9fVxDiRywnV+sljn3yrfhnBvnslmE3X3qnUpAFzuS7lF36Xn7lX
	 eRPdkQDkx/nJvxhm/dgrw3+EJauga4GMoC+1DFsXhQYQfYpHt64+8E7QZuekqncu9YgoK
	 Z51xIBvV6ju8bWnb1dif0Nic9ZalHNQYGnzj/zcAXF3TkinDRTNAwJZfGzkDIOJz96IV0
	 1UUYUkISkxtgV/KvFDjA4JeHmKUAqU1XuBJMlF1YXPIx5m6zIASemlmUUE0GvM9KHUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609628;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FQkwr+nza0yN1JlOMk5zBNEHDcLzFFO8+kbwtGFkOx8=;
	b=04Y1PXSwnclG1u9L76oN9N5N/2pZkOPtUR0VJhZVAuOShwn+wN3FdHZcNNUBzv5Ye8db
	 awlWC7sV3xZaZ9rjXyGWmTNWMrhzsRlLUZQqLtGt3vjPb43Md4mYYTikIGDm5hr+fCxfa
	 9DTV3nw5MPljNfBI1+HGddyXzwpw75ruNCHVz7ohxwPi53pS/cgCb0eqJHJCpyjlV2elk
	 8kfdsqw0dCipp73vTK3rsoDh2BaQGFAwgDIH9LLTG7i6gfvE7wIjop5qotsFQzzM6Zb8+
	 8disIKB4ZlWnFJd3ywABYVgv0sTVGrzA6XCrLq5VGIJPSrrNoqC1BGq+MB6o4K0iIaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OtqllZ28;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D6bQtNZj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64424606A32F
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 16:00:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64424606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OtqllZ28;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D6bQtNZj
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIFu3js1661481
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 16:00:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FQkwr+nza0yN1JlOMk5zBNEHDcLzFFO8+kbwtGFkOx8=; b=OtqllZ28QEB2j60T
	cgzgxxGz05auzQa1HF0OkBkVXS5Y3/BWq+WEOVAXw5xWyOzx9hihqOVumP6kHLCd
	Y+EUo91UYWFg7fc18Dy+NDIMsn6GN+o3g1UNJqUh/qAu+KXcAIf0H2YEzL4Gsz2w
	ZJyvLsxQ3KQS54I/ms5/KuBQ2UZA6CbFwWwPOUC4bDPTTVmhMC6LcgIVvPKWBWvP
	ajsEi1HqAvip1hO4+GdW+3D6p6++ty4DB6LOp75tzoua32AYavGACH+WJXbUcZi2
	SorRBeMzFMqeFCDZgPf1HIuMOiuegg+wDOZ0b8LAAHCdGy+j8TpDXjz9nckueZCb
	OXSZUg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn7ve014v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 16:00:25 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94960131b4eso449489185a.3
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 08:00:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797609625; cv=none;
        d=google.com; s=arc-20260327;
        b=U1Y+rh7BLY28edjrxw1XjXdyLU40HDjwMNeSTAQp9zwcGuRAxuO2AdmHDR3+OZexEc
         9PxxgThMx3g1G5GE4AnAxDKCCh/PlnCa8W4+0Rb7AyZ4e7X1ZivES+hP7BVzL01oUh4+
         RKUE/hoF5qeoVo9FGfU+/Z68B5F1A15ZagIdQcbp92wJpfmiasKQClQ/OIyeOHrGMdN8
         aFxFR8dUMGsyhdSIYkhaYHs89yn8nhY4OySMMKnPhsIMNT876ptyXGL5fxPx2eGeb+rk
         sG0v9Pp2VyYM3Hpz/5QcrKl55uDohoC3Lyd3lWV4gutIDR+tqGD7J5bLK8IHvhEFvi8E
         XUxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FQkwr+nza0yN1JlOMk5zBNEHDcLzFFO8+kbwtGFkOx8=;
        fh=4ZKkxm/XTM9U0bq6GmBudGvSKNIdl+kMZQbD3Q3Kbog=;
        b=EGQ7+r58TYnuswQ0ZBcUgF7VLng88izxfZ/OparMOvb/gK41cc9zkaPHfD+nwSzXI7
         fHLExr8W9i2yuXmAzzN3Y5PqRlzCpmG56f729xoxpel9q5s38v0wRdZHxFG4RCOvBx3C
         OfGrmtvwf9KAynGNbGi6tBV9e5oDZeUaodOM07eXku2jPVxHK4dutSjHBqhVthj8KqYk
         ZwKbCFSKZGzIYbNIsFHb3EKRfcPbB2n92NApEQpSMqo42OX1HSE8UQtygL7eod1Lo7R4
         wsPwWqUpGoWO53wCdya/QdA5Q2QceJwiArXubHEkzyaNF2dnWNXbcY1Fp71VAQLai8MH
         +NpQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797609625; x=1798214425; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FQkwr+nza0yN1JlOMk5zBNEHDcLzFFO8+kbwtGFkOx8=;
        b=D6bQtNZj1rpUEx6L27yPbYXc8e5O9ad8bAesAaGZcqyySrT8jZiwr1U1cJgRWWr/MN
         ywfLXqpw0GPzcagCrxXk3mcsYriqSV3GJFiF+ljQe5Fo1v3ApyrQzJBpE1BZcEY2Sxct
         VKsjcphSmRVqE8U/rsrNmwLzCwp18CzRks3C0RAWL4LhR3IVMcn6bDDQVNhEnTkDFkVu
         W5CQuYCU6dcuj5iYvdnzQh+Um2p89G7p9iEHFCMojULr7m/RjLgKKGWtWr98fExkk5nx
         qXYMHL0KMxre2swApwCqM8GbwHVIqTDjhuGowqTMY823nmK2vTfP15LLBhvu8cmo/kNJ
         fB6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797609625; x=1798214425;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FQkwr+nza0yN1JlOMk5zBNEHDcLzFFO8+kbwtGFkOx8=;
        b=gWvBzBt2AmKvJqduQt1rj3pj9Nb6WBqH13TD28kMZYolEysH/59oSaKVdT5JuG5ni7
         hekuffzQPmwWvN0nhXZXIKtroptC6hXM2QyR6Bo5sflVUlN6JApjM3aaY3Yj09FM+E3C
         vQRzW5yTKIqW7SzqvDzHtN3n4lYwuY8wwNn/uO39bf8J5GpP6Pt9PGSqUXX1zkHp8JhO
         96sjrRTMMQfylqHFSSDViJR2VOOqtiRtRZjZAbiJ1Xliwy4wF7+YdLLD9EQBrKoOHBxU
         6Ncl1hE2FinbJq+QY6NcEdHkzs7+HPF11MOonRE0xtH8fZmsvCyWaH+EjNvvk47I/g3N
         cJOQ==
X-Forwarded-Encrypted: i=1; AL+hErFwXshZsPyg1MaNG/JzSXEs3+/YsRiDSzJxuuyaTDF4CDt43MAmiTI1UVHM0pSCaF1wbWHTli4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxufdvXKM1wK9G4P3nBJZUuaAYOo1/By4aIyyGfq/Yc4xT4u8S
	ygV80O6aZO4tfUf0lLNa7fHSQ4t9b+M3Z9k0K05JBX2KbggUejP3M1Hm1P7p0t7cwnR0MIV+qm/
	dQiDEKWZI2tE/yh4X/LmfhpT8CO1MwHOlbyBKo9OXuKtNtR3fkcpUi4HJnbKpoZ2SveOlxyKsS0
	xCjaxpV/ZKZbXv+Uoa7KUNYigc0qMJcmScLQ==
X-Gm-Gg: AZFdTZfnGoYno35ULLgGQrYe2vEl1BnwA10cdqf2g2bcOGsafZzek8uohl8+pyZX/z7
	8czlQqMenwa/ZmNaKWWkEIq2SSZb38QkBWTY1SsXd99Il2ku9ZMlPUBtyq2YEV/yIpxVnDJBie9
	88qlSZmqq3lZNIvLGc2GgK7j9EGFbD8cJ3mNvpVwcNG0ZNMqAR9/JDYyIdaAKFjkpj1vXIFArgA
	Jbr8erfaVenCxw48/srLxmoTCaPPBA9vVUAJ6+kueyK3KeUSC7tu5oIo6CPcF+sFMRrju58/yIo
	rn2XGIXQDEu3BvugUEsqMTauRflLkwh0LzBcnRo=
X-Received: by 2002:a05:620a:294c:b0:949:6d95:f63c with SMTP id af79cd13be357-94f12e8ed94mr1022360385a.56.1797609624976;
        Fri, 18 Dec 2026 08:00:24 -0800 (PST)
X-Received: by 2002:a05:620a:294c:b0:949:6d95:f63c with SMTP id
 af79cd13be357-94f12e8ed94mr1022350785a.56.1797609624413; Fri, 18 Dec 2026
 08:00:24 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-t9xx_driver_v1-v15-0-14d1ca382e75@compal.com>
 <20261209-t9xx_driver_v1-v15-3-14d1ca382e75@compal.com> <CAFEp6-0_k21HmvWbGbLCGh6+RfyHb-MuzHf=2P7Ns_X-v-dA6g@mail.gmail.com>
 <90b01206d7754a3aa45c1978cbb45f8c@compal.com>
In-Reply-To: <90b01206d7754a3aa45c1978cbb45f8c@compal.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 17:00:13 +0100
X-Gm-Features: Aa3M54qH8fVtYXIo2-0QgjZGEPcmJHI2BA6a4qrM2UrNv-ExNXYeXIOdCG3OgD8
Message-ID: <CAFEp6-0whC3MU_c2bFLDrBnU_MgRbQNYMBsscT7VpeW+SbGSnw@mail.gmail.com>
Subject: Re: [PATCH net-next v15 3/6] net: wwan: t9xx: Add control DMA interface
To: "Wu. JackBB (GSM)" <JackBB_Wu@compal.com>
Cc: Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Wen-Zhi Huang <wen-zhi.huang@mediatek.com>,
        Shi-Wei Yeh <shi-wei.yeh@mediatek.com>,
        Minano Tseng <Minano.tseng@mediatek.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        "Yu. Robert (GSM)" <robert_yu@compal.com>,
        "Chang. Jeff (GSM)" <Jeff_Chang@compal.com>,
        Eric Dumazet <edumazet@kernel.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
        "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
        "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
        "linux-mediatek@lists.infradead.org" <linux-mediatek@lists.infradead.org>,
        "linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=GoHXaU1C c=1 sm=1 tr=0 ts=6b255899 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=3D83DlupAAAA:8 a=EUspDBNiAAAA:8
 a=BNOLbXI2znTtrP9slawA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
 a=LLo2LcjZcqwTTUQ_I4Ao:22
X-Proofpoint-GUID: jF6rPUgQQ8GmAsPWmCAR0hD3alAC3lFX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MyBTYWx0ZWRfX2f3p83lRCQh5
 Ibwre8got958Vb42XpVOCl9yXIn1Kv3iWZ9FbBY4WIneXNB8no7/Kocl1O1wDqm5BH1XGVqoOW/
 44QPMfiCgqjL4eW0DSiCD9f35ce78P+NQEDKAQFmhmqhAUB7Lf+Jkxy2WKfD6mekt6QCNxNih7N
 yHvap3yFYrcoAxYX7sbZ7BKP3jAH3JkyvvvcPsHp8vHLcaEMPCzhYOHJe9kL9HTbF3NCjgQjGP8
 jQNUV3TVZUwURKSrGWDt5twPHrFbx0LdtVXbvEGD5qDEB0YhEws7iwS3h9PT71yvtgVIjVBZWgF
 IC22zy41m2d1+RZAqWSlHburJLMf0UsqK3rCybx/h9EPinJrc3yO+n7RUCXmkkJHi0bsjcHpBiw
 B3+uZPrrmbozVSehqrvr8Dl99w3/PmyDbovimCF5WGn/4de+Im/51c6Xg4VlHqxQOctreGcwR+0
 aoN3FDZk4gLRMHFXaqQ==
X-Proofpoint-ORIG-GUID: jF6rPUgQQ8GmAsPWmCAR0hD3alAC3lFX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MyBTYWx0ZWRfX12rm0c5a/j1W
 vBxZY9XQD4oQzdr4Kw37P7ntInIg5i+D/Ho97IHUKJCpMLk9R6qzHboxfK8z27j/OH7D4Ujoo0/
 Ubn6u3AjtLvzZVFylRsHu2/JnpaOsh4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 spamscore=0 clxscore=1015 adultscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180063

On Wed, Dec 16, 2026 at 2:43=E2=80=AFAM Wu. JackBB (GSM) <JackBB_Wu@compal.=
com> wrote:
>
> On Tue, Dec 15, 2026 at 8:20 PM Loic Poulain <loic.poulain@oss.qualcomm.c=
om> wrote:
> > Took me some time to review this, and overall it looks good. One thing
> > I'm not entirely sure about is the need for the intermediate
> > cldma_hw_regs table to store the register offsets, but maybe you
> > expect some hw variation at some point.
> >
> > Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
>
> Thanks a lot for taking the time to review this.
>
> You are right that the table is not strictly needed today: only one
> chip is supported, so there is only one set of offsets. It comes from an
> earlier design that was meant to cover more than one chip.
>
> I would prefer to keep it for now. It does not change how the driver
> behaves, and it keeps the offsets in one place should a variant with a
> different layout come up. But if you would rather see it removed, please
> let me know and I will do that in the follow-up series.

You can keep it as is.

Regards,
Loic
