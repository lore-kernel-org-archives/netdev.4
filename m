Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649566;
	b=jIupcwdfSPSBaRz/0bht++qIngCHgQ8LX9mQRSpwoNyNz0EZQQll4Sby6kcTlCVLpdVs
	 WTyV9vw/1a+3dWafZctwhpsBkJOLQ166AKdjpTFIcn/GmlM1lS0caSwY5dGtrAjTp5VvN
	 wpSZTMRVY+YlIDFZmgbb92hrTP3LIXEVSY2OGkSm5+4/WwYgwqswdwccEfXHOruOj7q7I
	 Oru6c1hb46yAryxVo/Ni5p3+vPDY+nnobEFV9j44AtDv6hjp/Z31/Uopw+vbjWO9yWbGs
	 +2JBSz0PMJNSqxRxEO49wKLQtdfciUNNLCgbF9sY84tCCq87VQIMYRzjDz9UX2Rth7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649566;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RlpktgWAXdCjLZcw/X7wDxdx4LRD2ocW/Qxps3HYIcE=;
	b=XFbFACg6FTaPL5jc9G8a9Nox4uosT2CLbmRwFnepKGC5F4+EWOgPNOaBBY6BttRVJDv2
	 VS15zTqYb3QvPRvdr8VXCFU56XNroJaCZz+MeV1wmTSvkY6gWkvD0vif+6L6cKUyZcoKM
	 Ywwi9Yggm0DVtPPz210OETPAVHSUt3kks2qMaaEuJVXkWwKl7E9mP4HsuTT8IRsnX6MDj
	 1qRwApVEmLLQfOy5zjap2ykHcLqbP+cvHquFMqo7NvFDbvrlkxcTrl9SVi5zkWUiTvI7p
	 /VWuTD/uWpA3KL194XuQutUnQEzP9jaxr513tiIB+x1TCS+2G29+PhphO6dcKGOz7og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nhmnc8Cf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JrkTYmTm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1516606A321
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 13:19:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1516606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nhmnc8Cf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JrkTYmTm
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQG6X2405019
	for <netdev@vger.kernel.org>; Mon, 7 Dec 2026 13:19:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RlpktgWAXdCjLZcw/X7wDxdx4LRD2ocW/Qxps3HYIcE=; b=nhmnc8Cfz8FP7YRk
	UpTatyOReam1j5xyOg/jLXN/y7Re9luAwsi/nZZAqbzBFbwQscb9ztZM3hkuD5ES
	pfecCHeh+RAZ18P1XzvuoSt9t/uYxOmvWpQV3zmeDJyNFBJ+h50iz8i7BhwasN0c
	31LT7jFehY0kKBcaiYwpxlRCRuerHEwHsk2TKBH5hlMKoG0z105magnwLNn0uVbq
	CWFWRlAhIXYKaZGP64xS0AOVuQDOofpO9yGgVYUBw+xbYeY0zmsDQroh0xnTOcpn
	hu/G+8u/b+zlHcU2sqnTcovZGrltvoVPeIH2WXUDvvti/QuYU9o2zHQVEeoZrfW4
	Wp12fQ==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdpk0sw9g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 13:19:24 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99f16253540so38798241.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 05:19:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796649564; x=1797254364; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RlpktgWAXdCjLZcw/X7wDxdx4LRD2ocW/Qxps3HYIcE=;
        b=JrkTYmTm2+kGrq+9PsnTF3JV/VzdgciYIlxZEGPN1PWb4fevZX7Pt4Yto9ZUjyxV8D
         ZfbHtqacjOyXm9vnQ9gsJ9ipKGpq/jLAQPgAEg7GstwU//V0Bmtt55pjEYiH4JJlIsk4
         Wr5fpjzVUoptNevX7VTd4HZBVBQHmu6VBsaqRlzbLPyJFoHQq1zYE3ky4z3WM7oeI9LX
         F0/jtM+H5JsDB6ug9NnorkYphzvuMrDcXwfwTyM0Sve/jwdGotkKdb3/siankAopqy1b
         GYDhJqq9JuDsRvR0ck1/KgtZzx7gWiM1VcCuRAP2Kl2GppmO/qKNlHIYCZd+RxuFxaH3
         +u7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796649564; x=1797254364;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RlpktgWAXdCjLZcw/X7wDxdx4LRD2ocW/Qxps3HYIcE=;
        b=nkpVrqdX0ezeBJRIy6nEMiIbRuEJ+ZYjab8yLWo9rKqs/mLIj4R+0m7jEvuJs0L/cF
         xLyd4lPMefZhYQaQnnwEg+MS7aOfWmRP3gM6G7RlXBBB6E2v6fhGn1bkDtRfvnRcgkTK
         yhM/KJrjog4wdIkdEk/mzS4W11QGlu5xRy/9nJ+gzQx1cWvlc9JOHt7/ejU+CcvR0afl
         ExI+vIrMTjB9GR/ujOcRW/+mL6YODwDB3HuUSPQMZSafHkFiwZuT0FDW1tn3sA4KGYUQ
         oVjEO3RDPFK6VoyuKZnY6vslo1Zw9/mS7Bwzpdri9rT94JmSiqy/jdynYmkolev3aSgt
         9ijQ==
X-Gm-Message-State: AB4q+uHogudty+y9Itvsx4cuaAoLCK4BHUXkkHWeNYJHLAZ1QTTnnzjr
	fnsh4uy6/5MpJXzBIv0X0UKQj6c+7OjUdkG2IyHxsNkVvdEXjIafB1YeyVNza/4UL6Ol5K4Z7K1
	jMAv3lE4bZF9VXKo1YgvA6A1xcDVQCIWx4EjmH952Uq11B/OEphmNzU0gBL8=
X-Gm-Gg: AZFdTZfIMair5wUlgICIsdrIcsNyZ4MEXEccjeHwRezke6Hr8C8bBryFhofw13ae/ku
	8uAshjTeR2PaQrtzQU313nD4Fmsw9/62L8htfmlZ/YLYudBPQIfeEVhF6R0DHquM1SBy7G/KOW/
	r4uDwhzcJ/TWedB+7Pa9iuQcQ7NZ0sdQGChD18IBsY3ks4ClxIA3HhOIq4mnjVtLOWzj1nYUDTw
	qbRM8WViTETrFHqYKnQb2qH/in31n4MIeE5daf8zv3z6gli8hSFPFWcomV3uYpqUWpfxtbx+EQU
	G8MoNd7rzRhEj83KGl9elnFAwYD7hxfq2myJATltxclY9sD/MGm9V8OW0HSzsBcsRfQXkZnmF88
	yuABXg6Q6ZCO9z2xpq9jDGUxD0HHLHh3BZNcmXXsj2Xrh/9UcRIy+2oPIHoKgxiYYRitoFQ==
X-Received: by 2002:a05:6122:6d05:b0:5f0:3d21:edbc with SMTP id 71dfb90a1353d-5f03d21f3d4mr1557702e0c.3.1796649563774;
        Mon, 07 Dec 2026 05:19:23 -0800 (PST)
X-Received: by 2002:a05:6122:6d05:b0:5f0:3d21:edbc with SMTP id 71dfb90a1353d-5f03d21f3d4mr1557674e0c.3.1796649563148;
        Mon, 07 Dec 2026 05:19:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b91a1sm429551666b.8.2026.12.07.05.19.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 05:19:22 -0800 (PST)
Message-ID: <b6148897-af01-4e76-ba4e-375a6f3d3d42@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 14:19:18 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 02/16] net: ipa: refactor GSI code
To: Nickolay Goppen <setotau@mainlining.org>, Alex Elder <elder@kernel.org>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andy Gross <agross@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org,
        devicetree@vger.kernel.org, Vladimir Lypak <vladimir.lypak@gmail.com>,
        Sireesh Kodali <sireeshkodali1@gmail.com>
References: <20261207-qcom-ipa2-support-v1-0-b8c03d7f69d2@mainlining.org>
 <20261207-qcom-ipa2-support-v1-2-b8c03d7f69d2@mainlining.org>
 <5af63cd1-031f-415f-bec7-af9866718111@oss.qualcomm.com>
 <b2255c18-7e73-42b9-bf09-50d13d05c2fa@mainlining.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <b2255c18-7e73-42b9-bf09-50d13d05c2fa@mainlining.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MiBTYWx0ZWRfX6Ou1aoLku+e4
 AlRjedoYUXxlK2hLF2/1br8Xenjn8aJYLJcIeSan6uMivi4iecEiSuhjsgqzIWge7pchjS0z5WO
 JJpzos9SY61OkosCjaJeElpM85XxFli8MFNYfddiG3NbDCRTB4o0WZtjOatT3lO/SUHSKExERq0
 +5cZc3wdYMa310Yd6/nz/WWwA2x5SSIsnpq4NKGCRiUhBFGUYfgdSXGmRE4f4Pf5IbNLAx+u+g9
 M2XBlCVwbO4pNK9M4TTEd1TslEkLNtWtTQOiA+O12QWIpRI6Qv2+GNFg9Ho2OAgoQcefqfrUQL5
 y5qf97ONVoty8ODxSQHVP4PEFUGJRDB+yabS+eWHjWj37DWLCMzOrCrqxjUBcrlx6trQ4jtrmS3
 0YiCC2RkPwDC7745MhjXkU9CFySsQK+ppg4uePIuZMM2kmeDZ6iUhOq7BwTWLyVEVfyrEcrIsoc
 j0Z8j2e8dg7TTBldwMw==
X-Proofpoint-ORIG-GUID: FIiwQxE2jrOnygq7LfCxIsduo8qorw-w
X-Proofpoint-GUID: FIiwQxE2jrOnygq7LfCxIsduo8qorw-w
X-Authority-Analysis: v=2.4 cv=SvIFe/O0 c=1 sm=1 tr=0 ts=6b16b25c cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=OuZLqq7tAAAA:8 a=GXe3awW-x_Uqrz-KQJUA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=1WsBpfsz9X-RYQiigVTh:22
 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MiBTYWx0ZWRfXyD7HDWgrKztS
 rXdTq8LAGg0SHYawZoWshwUOEDpXHcthk/U5LYlE4QWLICao5wAEpVweL+XfZ+2Z11OpgAesrfL
 qc4Q1zqnebgGd12esh3xHXBDI56YLcg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 spamscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070042

On 12/7/26 2:09 PM, Nickolay Goppen wrote:
> 
> 07.12.2026 16:08, Konrad Dybcio пишет:
>> On 12/7/26 1:46 PM, Nickolay Goppen wrote:
>>> Co-developed-by: Vladimir Lypak <vladimir.lypak@gmail.com>
>>> Signed-off-by: Vladimir Lypak <vladimir.lypak@gmail.com>
>>> Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
>>> Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
>>> Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
>>> ---
>>>   drivers/net/ipa/Makefile                           |   2 +-
>>>   drivers/net/ipa/gsi.c                              | 319 +++++++++++----------
>>>   drivers/net/ipa/gsi_reg.c                          |  12 +-
>>>   drivers/net/ipa/gsi_reg.h                          |   8 +-
>>>   drivers/net/ipa/ipa.h                              |   6 +-
>>>   drivers/net/ipa/ipa_cmd.c                          |  78 ++---
>>>   drivers/net/ipa/ipa_cmd.h                          |  20 +-
>>>   drivers/net/ipa/{gsi.h => ipa_dma.h}               | 183 ++++++++----
>>>   .../net/ipa/{gsi_private.h => ipa_dma_private.h}   |  61 ++--
>>>   drivers/net/ipa/ipa_endpoint.c                     |  74 ++---
>>>   drivers/net/ipa/ipa_endpoint.h                     |   6 +-
>>>   drivers/net/ipa/ipa_gsi.c                          |  18 +-
>>>   drivers/net/ipa/ipa_gsi.h                          |  12 +-
>>>   drivers/net/ipa/ipa_main.c                         |  16 +-
>>>   drivers/net/ipa/ipa_mem.c                          |  14 +-
>>>   drivers/net/ipa/ipa_power.c                        |   4 +-
>>>   drivers/net/ipa/ipa_table.c                        |  28 +-
>>>   drivers/net/ipa/{gsi_trans.c => ipa_trans.c}       | 185 ++++++------
>>>   drivers/net/ipa/{gsi_trans.h => ipa_trans.h}       |  89 +++---
>>>   19 files changed, 632 insertions(+), 503 deletions(-)
>> A 1000+ lines of diff with no commit message doesn't spark
>> confidence. Please describe follow the obligatory:
>>
>> https://docs.kernel.org/process/submitting-patches.html#describe-your-changeslore
>>
>> and if possible, split up this commit into smaller, more
>> digestible chunks
> Oh, my bad, forgor to add a description

Please also run b4 prep --check for the next submission which
will run checkpatch on the whole patchset, it will point out
some obvious problems like this one.

If you're into that, you can prompt an LLM with something simple
like:

"""
We're in a linux kernel tree, don't build it, don't edit .config.
Review the patches on this branch.
"""

It's not as good as sashiko, but it gets you ~80% there for a
couple cents (with the cheap models at API rates) or next to
nothing if you have subscriptions/a local setup

Konrad
