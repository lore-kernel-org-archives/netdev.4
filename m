Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900717;
	b=rLlYzAfsPWIZp3wLpcJFZl10FLWVN4LkMF+/n23BPSZP2JxFnbdxdHS2fEDKzP3wNzsq
	 S6z1f7CLndRcODX6C3xRX1XaMKoycUDnPCfZ0N4FMtAbkSoklSQdRwHWrB4UpQZoB0yB+
	 0I20bWi9kqhZKsEvqlpJnlztC6eC/aorgCEdvsFiiL9dnXZRJdQV2Wid/B8CDaj6us3ER
	 Lx0+A4nZ5+tMdMaTxKP28olAlWSgkQ6uJwhVVjpd60jMqN7+GGsZ7TdyrRS9ImvyvxYpc
	 IEX5RA8h6pqU6JpAA7LG7wN6C2JYRJJ3h+G+nBBLK2NIp6T164ee/21rXnS3lWniR1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900717;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zl9pzla9vKgEr1Lt/BCCwCzMmTZl6s4kdRIqlnvXlEA=;
	b=FKAyJscQDPV27H61Jhl3Y7s/IAnSndBt2Ielk1nyJU9pXZSiFh8y2MwlSWX0TQTjjujA
	 yaSiN0qm+NILogyiMR6LusnNupMnFbeIjUbbYfWCKJyH3IJ43fZlz1eOGbDeBuyzoee1p
	 XjicpWMm4f5KkyvpeVTIlCrE6CtPBu3yRwwgi7suEOH6qY5CMA2ZuBUUhpakIdCY8W9Tu
	 AyJOqzGda/TF4CxfiC3nHMex5hTtPOzWJUtrIqO54FriHdN05VF6H8T1vbruqkVPE2NtV
	 /8UKvilj/PY1gz7QWEJUHmBMH2LA1gD/pQ9mlgF4Jnb0ZJvyQFCc+4wSKyzvFXa25Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C9DOFs97;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AoCOhyzQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67B83606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 11:05:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67B83606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C9DOFs97;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AoCOhyzQ
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7NofC097817
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 11:05:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zl9pzla9vKgEr1Lt/BCCwCzMmTZl6s4kdRIqlnvXlEA=; b=C9DOFs97ggHHkfzo
	mOwZjfbKb5ZmUHDR7p1ngy2nqhKhgsBo3L2etIRBuMID+IEWi5btU12NqXC4Kaik
	8xnHyrYDiNG0f5HovEIBWdo2J1cj7GY/EMXDhL48kPkNXroDuVQPG9fOfnGwumBl
	rKVOdZSWQFtLl7ESY/D8NR0t0mmV1kPaNdnkB0t19Gqnxw5KVq8mG1E0ug8Vg4iV
	3W4gHM0cdTrLwGTtORyK/jY5H4VjSv6CssHXC7qWtLj+nhi5+wqzEcaBjT7bMsKa
	28/1AiieMxdjS5g7NWwJhfG2tyIvEcjNiaKnzS4lb7VW5avcL2Eth5aW9tsjGJAg
	DUF3aQ==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnggv2s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 11:05:16 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-73a1cf1638fso58939137.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 03:05:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796900716; x=1797505516; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zl9pzla9vKgEr1Lt/BCCwCzMmTZl6s4kdRIqlnvXlEA=;
        b=AoCOhyzQAfKDzGkOGUJ1s1Ze3m+moBKCG1Qq/HLhyGHR9dEWlgh8N/iivWvjenbrd2
         rmTlJvVHQbjNGoWoZOWsRSVpzqUYssHub5dWyA6FNH3Vwc/66kMPced640ENfy7CB5VC
         g3AC8FnrvhS32MPOmmeZ5i9SDlswDGWkcAobTibhNd5bN7z+JalzlROOUAjzbr+ofG70
         cpRQDJ766g2JuT1uL17e68tOwqIzR3K+qUAaOg5lhQmOk9Bat9jkZFlmhgZzqrxvIsdQ
         q60yK+nD2D3AW7Np/Nn0odgdKo6JJNKvmGJTviqyNfomYwiWwacHK817f7uzOgFWZ001
         e76A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900716; x=1797505516;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zl9pzla9vKgEr1Lt/BCCwCzMmTZl6s4kdRIqlnvXlEA=;
        b=xpSiuC5OyvoGihSiRvLTLZzweHPZGAQH2JTey3g9bstfkzCufa03n5OHBpeaPVWJZh
         tETgrH/kyCkTXVOn/gYqno4t3JpF+wtCy+Li865Uv8OVzz1ZmO8piSivFAgm55hexmxR
         Q/j04BT38MtpSJRZuPyOCUuIhkctgwdnaaANn1EJ7r9BE6T9mNAs4sKMAPii0DtK/Q/l
         CJ8hBP88PRAG0x7dyHsaOOCSap2zciZNgu+dp5lmy16+iGSDYh83VjXwhsdrC0tpYhMq
         uTzVOA223sWw6pPvjCfmO1V3PGlukaUm8bomkfFfchxRQ3StHkOTtuqH6pBG42S+jdDk
         V8lw==
X-Gm-Message-State: AB4q+uFq+1DVX2mdJvbjpljC/ugj/1T4knMS8J+IAg/ETxlWDyvu/zvV
	OYKH/CDV4egMx2IK/ZneB2Quknd6UFSkRTHPTOsu6KiPnLGUGiTHm9ztPAwogEwEtDfNyCzy/+o
	4E4Xdo+o+bSR9GXcWPvzV3e+uw1CEGeneaLSKQ3LEcmOdus535xA4vQXFxVE=
X-Gm-Gg: AZFdTZeJ1eQwe7YgGJqKdbkHYDaAS3+APbKSpMYwKNqK8AB1ohw2WD2c6XtimjgMLhc
	vRNAcIQmncX944o83GvgLMqzectJCjPbyP7R6A42ve2jD4JUnIDIebSgQrZ+WdcDsOhPq6F3SJU
	ONEumgECGzFgaWJLiMfFRqai+yOA1lElPIVfgqgvg/SpC/BX9f/445Enh4cnDmEM82vlEOtEitr
	ojCeFdl7ih+xEhYOclhfi0trNc3cncXLSfjV0SOceiHGo72G8UOlzRGoBXOdEDCy+Q9jakuQwCY
	MmDbjwh9L13sxhYnlQ1Xt/MIH6s/+H0isyuk6t54YbO1fYcO9iAdCwVaWg/xvQ1+2oVdD0dLhW/
	KgacuVNlfygxQx6NTWY6WYdKlNPTCuphdVsMkfdtDHX/zG492uX8OeDJt27TH6GjGnGQKG9Q=
X-Received: by 2002:a05:6102:6818:b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7db4fd0d665mr2778107137.0.1796900715852;
        Thu, 10 Dec 2026 03:05:15 -0800 (PST)
X-Received: by 2002:a05:6102:6818:b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7db4fd0d665mr2778073137.0.1796900715371;
        Thu, 10 Dec 2026 03:05:15 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66643be1sm1652292a12.18.2026.12.10.03.05.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 03:05:14 -0800 (PST)
Message-ID: <9815cf23-313c-439f-b43d-f437d1e843d9@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 12:05:11 +0100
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
Subject: Re: [PATCH 16/16] arm64: dts: qcom: sdm630: add IPA node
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
        devicetree@vger.kernel.org
References: <20261207-qcom-ipa2-support-v1-0-b8c03d7f69d2@mainlining.org>
 <20261207-qcom-ipa2-support-v1-16-b8c03d7f69d2@mainlining.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-qcom-ipa2-support-v1-16-b8c03d7f69d2@mainlining.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: VGP6DnK-hllt6ldhbysglgbkXgGS273P
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX/TnjYgCVLffs
 OVNoBoVPlwYBM8JZMfQXc49UEa7JcWPvU5YWANmgd7gtPatKx1nuoa/gTes8/tlC3wmwEcrOorM
 KqraNWf5gFipZeKR+DRvAmjcbvZWBb4mvhUlNah5YXZXShG18FSegne3DnqR4Dkrgfkkp0DTPdr
 5pNfDDS3rBaH7RlM/ZgHXgvCTvvYA31fCoUfV1wqp8uQeo5TIVUTbLzYtz1JE+c6S6q8ygL9Ror
 CB09cXZwR+doyNHu2uGwXJjjNVaaR2dxHPC+YSFNIyRz2vZGn6a7mJNEe7y9ai1i/Vnv0FTPby7
 G5fJC2+/4Sl/i+1ZpE+CGEq7/quuiGCuePEWsVY6Mm6kjWkNuURmPxXm7Iy+POgye4tXptW3EzN
 DZ5SgjpirdeveDKGRZ13ljWS5Cat447dMlzO3rU8QzOMGKkZqxknH12kRMEzCn+J/JgQZ2Ldlb+
 oR3SmWU+Hcw8qr9+5mw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX3oekVHxXg73o
 yUvSCr2i2TVAFEy1LsPD4F5wy2csQTdmVHUBKMb3luXVgzmttGEroq5/kTPV/kxfYVEplX9aBKG
 9ZnHPaKFAxjvSiFtaSPKgvv6t1F1qWk=
X-Proofpoint-GUID: VGP6DnK-hllt6ldhbysglgbkXgGS273P
X-Authority-Analysis: v=2.4 cv=S4ZMU4sP c=1 sm=1 tr=0 ts=6b1a876c cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=OuZLqq7tAAAA:8 a=hZJ-lWvpJyOj25JA5RoA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100043

On 12/7/26 1:46 PM, Nickolay Goppen wrote:
> Describe the IPA v2.6L node on SDM630, including its register and
> shared-memory regions, IPA and BAM interrupts, clocks, interconnects,
> and the four AP BAM pipes.
> 
> Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
> ---
>  arch/arm64/boot/dts/qcom/sdm630.dtsi | 67 ++++++++++++++++++++++++++++++++++++
>  1 file changed, 67 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sdm630.dtsi b/arch/arm64/boot/dts/qcom/sdm630.dtsi
> index 327a8049f707..62444d06acba 100644
> --- a/arch/arm64/boot/dts/qcom/sdm630.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sdm630.dtsi
> @@ -2324,6 +2324,73 @@ mmss_smmu: iommu@cd00000 {
>  			status = "disabled";
>  		};
>  
> +		ipa: ipa@147c0000 {
> +			compatible = "qcom,msm8953-ipa";	/* v2.6L (SDM630/636/660/632) */
> +								/* or "qcom,msm8996-ipa" for v2.5 */
> +
> +			/*
> +			 * v2.x has no GSI, so only the IPA register and shared-memory
> +			 * regions are needed.  Split of the 0x47000-byte IPA block at
> +			 * 0x14780000 is illustrative -- verify against the SoC memory map.
> +			 */

Please tame your LLM's appetite for comments.

Highlighting such arch differences would be useful in the
individual commit messages, and perhaps in the dt-bindings
patch

Konrad
