Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648906;
	b=Vz3rTzFtPskCJJD3p83N7X/QxmnCMJDVOOa2gZVzTZO/Lb7VBFvkLx8HNlnehrwNExb6
	 UNlvw6EtDNYxuZIjKHNFtajtd8viZDuMBj7HdLTyUz3/CGnSpI0+m9/jPMY8HQ4aRPTsS
	 FuAKWAZmejrowgAUBZVIxLl35CQOTGrTDn2NNRTtuN+uwfLSCVhnr7A+bwFpZCgf2Avp6
	 ka7cZ1IBNffFmAU7snYJpCkfgkSu6IwAHCVlsFCmuFCheBEg30i/ucVYiG03RprEBbusP
	 cYZm5aL1nKzzUSlYLpTzyZI0tW+rg9TXd5aIqsW3DSPCwztmSheVVTKSKmJtkLpl2vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648906;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4Nkis4voj8+4FTJfd5/LFnUMpF8TGDY6YuYtB8AR+Nw=;
	b=Elo0Mmp06lp2moeleVLs4CekS5Ms6S+ET/ag/X2qaYCTqjoGwd65X0biJj8Dd1/fr0zG
	 +ZQwpTTBhnT3JjALi2mpJlQe1SW3VEWHB7sLeP4TlF0gLhtrjBZPnDQR7bsnG4+tlzmXb
	 8vgccLmfkUyfvQkyWIlW+T8aiqPtQt/i2VK+RWyOLvfG1jsNOSJ7HWOKJrc/pKIFZQkZw
	 wY51Fq/W9W1puBXUIYAh6XkR7xaJ63eLb4x1e3Nwb0BHDHVl/4D5MHDPFd8LbCtzr+Av9
	 xv8cpJUCmUs2mgI3sSYpnw2SfciGzaD1f9xjLZTSrV5QlhfT0eatZL8bYRuewHmcE5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XwL3A2gI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ChGAIGDE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6335F606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 13:08:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6335F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XwL3A2gI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ChGAIGDE
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AjTQK3090629
	for <netdev@vger.kernel.org>; Mon, 7 Dec 2026 13:08:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4Nkis4voj8+4FTJfd5/LFnUMpF8TGDY6YuYtB8AR+Nw=; b=XwL3A2gI/+4QDB2/
	WlC4k/+wbvm4TwgVjQvkkQtnlN+sNw6RrdNjsTwiQc2ZWdKMZ8C1xIBWRVNHaO+N
	2IFvzy228xx8XJJ+wLTcJFKLvzfXn7uZMk/kBT9VYtHHcPC6Bx764DmSOahEz7d2
	l/49jI6FeJLwfc5owD5sYGttJQPz3CXqEz39hZK4jJtS5FpmU40Ef7YX50lr0WEw
	pUvVh9+y3NWN4qRsv+2/deXJ23hz5wkq7a9/4TCdv2Vud1Zl8D2RMkDGK2ijL0Sb
	s6V+ue6zA8vB7hagLnsl5gcnuVsdKGmvKvqG/QITThrAZPUcgZ7qdOP8two9nyLY
	8rr8tw==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduaygjub-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 13:08:24 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99edaa71f8fso54447241.3
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 05:08:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796648903; x=1797253703; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4Nkis4voj8+4FTJfd5/LFnUMpF8TGDY6YuYtB8AR+Nw=;
        b=ChGAIGDEzlLq0TBxmFrs3cMVd6bcDGwpIX7du5XSJlaym/lf1sIIEvUIMAyGwoNhI3
         tDKHdy+zinOcLy8m9hL0u68k2vxX3ylbUuqXQCU2kTnBBfHzDV9QLKjDmWOiyHWaoWGV
         CiVYGe8etpvNUpH5ZvE88Dczq3rly7zkAu8Yg/IK6f7R5UyP+tsdkzvGuZV+Fz6dp8S5
         sIizHGPQkbOMBfViORZZR1xNQcTJwpwb1CLKwRpHCwcqNSIes3gN+H7VL1bpVuCMcqML
         bFWX6nHkpGccR+iOj74cSYOegTyhb1RgZqN6eHWCM7iSSHuM0910WsuumHKExAaW79JP
         HWGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796648903; x=1797253703;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4Nkis4voj8+4FTJfd5/LFnUMpF8TGDY6YuYtB8AR+Nw=;
        b=YgtVRbCnc2BO5pZvuTSS5xJ98vCIFbuzNBRFSFGAOBCwEPfZUMreHzRA7f21YIUZ8+
         gxaeMxq0dCKZumeBQosjciua9ks8nQvWpRULZqFEwFoaA0+dmywgAuIJVEbH9mu7LxCm
         mhtuLPdRope/XU+wNkqAMGHy7S9yZWYKbJ/FkS05WCka0PIOLk2EShDT+J8zecywjsNc
         9RlQVnD0xy/t8PprlKD2eW6EOKAAmbLAnq8vI3nQz9M6oqYS3folw8lxDRmXExzx49Zk
         BEcqsuMe7Ilq+2vmMhXnB36qakZqnc2UIaKZn1D2LWao/LA7m38eoL3km8nm1JwVh8w4
         EpNA==
X-Gm-Message-State: APuU4Z++4kEzwrNJVh6/rEoB/qUdXsufW8iHfTO9ZmUNEHRiJzCdTRN7
	T4wkmnqj8SReWcr+fXBgNo7/A61Twdmic4+rRpkhwCTtZe5Ij4opcZHBs5ziMfejA2z/PWCOnSk
	RTjeBYUedmvm/DDJnOlOBu7pOTMWq072dsgg2mkBGEy1Y8fHz3aUERhv3oaRhaVAwB/U=
X-Gm-Gg: AZFdTZfJK9LZa9/HcyGJfpUIgurn0NH3AWFrrGzOlb++uqrTtSgaqBuFNE1nGbmjt2g
	r4fNJOsYoiUTlq8Jc8PC1BAwB4zvCziBS3Yu4mmsBY2ZHPoCiwhw633rcikb/LYtwKDIws19kFG
	S5S1AIgbb6J0l1zFMn1WmayE0VK4Ug6nhri+HZl8pE1ByTBDSjizmgCn9YM4Tm5ot5HvN1GB7TU
	eZlFbwj9c/VDkzs6Gdin51FaaViqjXtwI5T/xRmKVeRgNGDl2b5Ti35zJWZn2HHgV6CYGUyV8sn
	D0dPLF2/OPoVyP+vtxgmgBrHekyTb0IOOG7mw9FE+1dMJQlB8fp9pzRCXXBQKgj4TCGlEy3VWQi
	8jcJRaFb6w48ASlHZylcrnGQTTfd/62/dV9x90QhoDdh67sEeXP7tF05ZefOZUcZfjUB1EA==
X-Received: by 2002:ac5:c00b:0:10b0:5f0:98f:b8d3 with SMTP id 71dfb90a1353d-5f026319eccmr4484871e0c.1.1796648903471;
        Mon, 07 Dec 2026 05:08:23 -0800 (PST)
X-Received: by 2002:ac5:c00b:0:10b0:5f0:98f:b8d3 with SMTP id 71dfb90a1353d-5f026319eccmr4484840e0c.1.1796648902994;
        Mon, 07 Dec 2026 05:08:22 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5271778b86sm342506766b.58.2026.12.07.05.08.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 05:08:22 -0800 (PST)
Message-ID: <5af63cd1-031f-415f-bec7-af9866718111@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 14:08:19 +0100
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
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-qcom-ipa2-support-v1-2-b8c03d7f69d2@mainlining.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MiBTYWx0ZWRfXxHT1nNElkxO8
 S2aORtEsSqZCXvjUy8rafPNpi/sy7K8lsYk0tCB2mhn7kwYAPBVxIhS/3ZIpY6KZVyJD7P1XEkm
 a6aP7QMiNti18AR/jIwOKM4g6Snlxi8s2D40CljxpKt86WwdrX38HWhSlO0KbtRwtcrrVWHwVoS
 Tcb/cQwdiuVdvbcZqNUNXrYmIlTUhj/c+zIcHC/uuRvFa2jlI3Kwrc6Ds9M7mIiZ80iHHkQEzRF
 MIe/txHIF2h2CGMB4v9hverv4KjC3LZ4o/45hzDBJ0q/r0oMs6nC3S03MT+CsKTTRZBOWbU4P/c
 cAdyMLF/bQHP9L8zcaCrO0smxqye1bjq58fWdyX1/mLqmN/BZTXRxrjwacv4Zoo1laWzDzGDYJz
 vDDwHZK28SfPBFJCOFKAOAkRY+0eJhhkdrnudKQ17pBrj1YVj3ep8y7Vh6qiD7BKjkPJY0M7KGj
 RR33NypdM0JLSxvv7qw==
X-Proofpoint-GUID: eEMuYUFI1ndrAjdkgmseH2BQd464oGe1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MiBTYWx0ZWRfX+e/51WwB9JCu
 lTB6wH4hmqvYKyB9QoKde2erPfm9fGZwAZ0/4xpj3XiLjvSGqMw+L51aXtDtCebJimJ2MCdkZ/e
 HGgiGa84o6lEWJbtjSXN5xuHzwTV+eQ=
X-Proofpoint-ORIG-GUID: eEMuYUFI1ndrAjdkgmseH2BQd464oGe1
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b16afc8 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=OuZLqq7tAAAA:8 a=Om024kZWvubvkG7QvgIA:9
 a=QEXdDO2ut3YA:10 a=TD8TdBvy0hsOASGTdmB-:22 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 phishscore=0 malwarescore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070042

On 12/7/26 1:46 PM, Nickolay Goppen wrote:
> Co-developed-by: Vladimir Lypak <vladimir.lypak@gmail.com>
> Signed-off-by: Vladimir Lypak <vladimir.lypak@gmail.com>
> Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
> Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
> Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
> ---
>  drivers/net/ipa/Makefile                           |   2 +-
>  drivers/net/ipa/gsi.c                              | 319 +++++++++++----------
>  drivers/net/ipa/gsi_reg.c                          |  12 +-
>  drivers/net/ipa/gsi_reg.h                          |   8 +-
>  drivers/net/ipa/ipa.h                              |   6 +-
>  drivers/net/ipa/ipa_cmd.c                          |  78 ++---
>  drivers/net/ipa/ipa_cmd.h                          |  20 +-
>  drivers/net/ipa/{gsi.h => ipa_dma.h}               | 183 ++++++++----
>  .../net/ipa/{gsi_private.h => ipa_dma_private.h}   |  61 ++--
>  drivers/net/ipa/ipa_endpoint.c                     |  74 ++---
>  drivers/net/ipa/ipa_endpoint.h                     |   6 +-
>  drivers/net/ipa/ipa_gsi.c                          |  18 +-
>  drivers/net/ipa/ipa_gsi.h                          |  12 +-
>  drivers/net/ipa/ipa_main.c                         |  16 +-
>  drivers/net/ipa/ipa_mem.c                          |  14 +-
>  drivers/net/ipa/ipa_power.c                        |   4 +-
>  drivers/net/ipa/ipa_table.c                        |  28 +-
>  drivers/net/ipa/{gsi_trans.c => ipa_trans.c}       | 185 ++++++------
>  drivers/net/ipa/{gsi_trans.h => ipa_trans.h}       |  89 +++---
>  19 files changed, 632 insertions(+), 503 deletions(-)

A 1000+ lines of diff with no commit message doesn't spark
confidence. Please describe follow the obligatory:

https://docs.kernel.org/process/submitting-patches.html#describe-your-changeslore

and if possible, split up this commit into smaller, more
digestible chunks

Konrad
