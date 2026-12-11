Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983684;
	b=rRvq5eNmyNPcIxOTTv2PSYqIeG01o6kvH+1CG13HWn7Z9oUr0U2Dstg4rmpTQyWtzG45
	 WbA8OAzk3L+njt9J9yhgKqL+YQE8WUfLAlsZL3rNI6FSYgRKvL+OJ/o2ZFnHDPD9lrEdY
	 SPxvV6CQZxwvrC9RG7Y9RPP3/4av4vtuP6kQY0qaUc1Mzw+C3QFKYTI+fKNHOmpJNBMRC
	 JMNeXxGtDxaou/ZaUHVFt/GwOGoeZ3lkzMVkvvhMXOAsqxgiC/U8CoyP5rUDD32t0az8r
	 3S7MtO6NJjInuim+Sbp4Yf3QKNdg/lyLIu5cQ0LaFMTsFjle+C2ibtj0ego812FqcRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983684;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/leDKMRkU5308iXgwGGQxDkWjPpo3ACY74Xc5FbVDew=;
	b=qhPzuZ2UUXGMP78TTCt3B3LSbn0Wa2KhuczOknXajFTw6AmptD2WjvwnbLZqkL2EZCrE
	 tN4jXpXo++kX9rHJ6oWKHt53k2SW+PlZVLOv330SO6DyiXyI5/YvuwjXnsZmeDGG/gJ9f
	 Mq/Lqr2nKpaRJ1vv7sCwM+ogJUhiRwxXK23XVA5qLSpJNYRCa+iLvxFCAHfel2G2pqtrc
	 TJRboVcs9/g7jf3VMZBSS6dwmnWllCbM3ANpCkBdFG3G+gOeCvKBh4Sp387gX2kIXFPFz
	 sfOQiMIGdYCVDHgFUsW7yKsEu4RoosWQ3ap/Hks5wB6aqd2qAiTA8r8SBNaLyq1yd4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=muIC+0Z+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ELSsu91h;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 783B6606A325
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 10:08:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 783B6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=muIC+0Z+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ELSsu91h
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pGaT3882442
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 10:08:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/leDKMRkU5308iXgwGGQxDkWjPpo3ACY74Xc5FbVDew=; b=muIC+0Z+tA9YmbmX
	fwzYns8mdS/wPpYcCyXJ9IcfbI2nVorXo+AlUPq/19Mxrsz1615/3cT40+3wnR1v
	i+YPQ2Wyb8SGsPm194SgDbJbDfj4SIVNdqu9kfwgqT9BOcjHnMS/cpI/0repRidk
	t5ohlJ/oe7B9DL1i3MpbVoBaDY+qQEQIAdBZHumzuzdTc8ndJGNL3DcoK5t3PICQ
	20ACTLauEUVbI1eN+VZRiEJgac14pcsy6mnlI+HEtuuOlROc9mkDoCTqAgY9bUut
	JLC03Xv5jnW2Nmz7K/qKDjbGYEbS2ixn8aptesshHz2Afi7tKf7QlWM4d1Bkgm3P
	Ww9Ejw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv0uee-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 10:08:02 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f045e399acso8532105ad.2
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 02:08:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796983682; x=1797588482; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/leDKMRkU5308iXgwGGQxDkWjPpo3ACY74Xc5FbVDew=;
        b=ELSsu91hICJYXRPSXnS0slHB+v+EUBBFltwS7fIrb4/x42TEunnrhdRZKdKaQK8/F/
         X41rn0zmXzjHiPpQN7EdmBfsjnTANaqzgce5VS1KNqUkRHiWQIpc0jeJlwzFiJM0PM7+
         hlvf5Oq+41ZJnsRMG2HoNBTwoP6Mpe148X1HrDaNZgeyY2xQ8330Ze331OiDCFK11lCG
         SLugPXJRiqrucv1SgObQS0aBPCMgxFQdQaGPBHtNdA74qdJyIFy19jzPtVeJGE/tEY2m
         PxddPPNv2GkKCMYf2XCFULF60NUfno60PSQd28PXdFEwY5aehBVkXoZ7897M1iOSu/Tp
         tPFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796983682; x=1797588482;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/leDKMRkU5308iXgwGGQxDkWjPpo3ACY74Xc5FbVDew=;
        b=W4vV1fVgEOIhDzv7+gtXlUUF3n52ZUghOtuFmXZd3lmKnPrFZoAV7Yl2qnm8pa+rJL
         obeWt8ulvHYAwAgiydDdQc47XXmJbOUikIwSygJf2pA+4c4j44WKOzYYEfmSTUvwikXz
         erQpWdfubq9SodM7/MHXYjcgID8JewRSB8rR72OMbCYGfW2elMXHF9mQgTpMlivLyEbr
         /75jyod4IeT1Ym3gBB4Keb/5jPdpTRClc9pmiLtogm+5chkq7Bh44fwEE/E7pg8KzOfQ
         dFJwk4UaOSb1vyw2F8ED/oxX/8GL8ORy2cvsOyrb4SDuFd8kYVifeF+rTxVvX6XolMW0
         TXgQ==
X-Forwarded-Encrypted: i=1; AL+hErEYOfZJOWR++1TBNs3EhikWft18w2aakGTa9wjpoXSDYazVliRrskc41CT3bKByULrLPQfEVbk=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7Bgs+BK+0UnFN08CLiXMaecU2g/0477ywtIAlQN6K8tnzVHL6
	4Uv2K6ESKzphl2DWze3TM5kI6kWVFTeQ3ejRJPG9Dhk15keZQdqcqG5MCLo6bYQVKcbY/jHUUi1
	zIOaGGFW1slO2O2x0Af5S2RMUKNyDXN0T7WvRH9FPHMLMJdfaucd4x7r7Q48=
X-Gm-Gg: AZFdTZcFIt99jncHKAUmglr6yTdNQfcFylrHfNq+Zm/mWuK3x455BhXI7wFgGZ5qnEG
	7b/NA+2E/PQtmrUYWoRTtP8oz0+bWcAIjwpGDEt91pNiOPglocU/y/JB/RuSZOLeY+k4gsEg2jH
	D27nUzwhGEEUYT/6tuXnWI6Bnv2JpkIkDkC/ACqlRd4OypgdC8wqAxnAbG65qwP93hR7QVucPCm
	dxLwN5U/CtGgG7q+C2ET479sKiwNcTCUnTRoHK3tTAgbmfq1ciA5l+DxaoIyR3rU0aiSCQLI9dC
	reNgOHbmWApY8PdruAh0aVFc2dL2o3KKonlO5F/tTovG17TXhorsfdvSFlFnYmKH9djsf9anVcD
	ufS7qEOKQQZ/74yihxTwL0iDbgl4y9wXHz8rwDuRx82IxF6bcEo6F+T5BCn6cAvsEvfisxfedCh
	YrV4cpTBwBN6vT/VYk9Khjid+uuVoeiXo7jJB+
X-Received: by 2002:a17:902:ce8f:b0:2ed:a96:8a03 with SMTP id d9443c01a7336-2f47bb3b80dmr24420845ad.55.1796983681970;
        Fri, 11 Dec 2026 02:08:01 -0800 (PST)
X-Received: by 2002:a17:902:ce8f:b0:2ed:a96:8a03 with SMTP id d9443c01a7336-2f47bb3b80dmr24420555ad.55.1796983681479;
        Fri, 11 Dec 2026 02:08:01 -0800 (PST)
Received: from [10.133.33.51] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9b670fsm13746505ad.70.2026.12.11.02.07.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 02:08:01 -0800 (PST)
Message-ID: <b9ce6f49-02f4-4f45-978b-bd2a28ec4b4e@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 18:07:55 +0800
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
Subject: Re: [PATCH net-next v3 1/8] dt-bindings: net: qcom,ipq9574-ppe: Add
 IPQ5332 support
To: Til Kaiser <mail@tk154.de>, netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
        Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap
 <rdunlap@infradead.org>,
        Lei Wei <quic_leiwei@quicinc.com>,
        Suruchi Agarwal <quic_suruchia@quicinc.com>,
        Pavithra R <quic_pavir@quicinc.com>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-doc@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261210193823.1419650-1-mail@tk154.de>
 <20261210193823.1419650-2-mail@tk154.de>
Content-Language: en-US
From: Jie Luo <jie.luo@oss.qualcomm.com>
In-Reply-To: <20261210193823.1419650-2-mail@tk154.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: TmTJgEoo49hdrU9xSNT5q2TpPi3VqQTz
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1bcb82 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=nSWylTmFGROYY2x7j-oA:9 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MCBTYWx0ZWRfX+OrPaoK7RuHQ
 1A7iDMCtbbglXEOCzB0nMFtqemzCdfaF0Vc4xT6e0Udm1vQ3oX+NPklU943Rv2bHDmN4KnE75K9
 2S1mLJ/FDaYE5X9i2uPRlP0XJQWYDw99L2GNR6vihFxS6HsO/Owb8hbXD9xdIi4FFnOF1XwG/Ye
 7HNPOMBZsScMMKsan2eihAbmhmfniAFPVZka3Iz+IOBL6UcASG/BDPYswACAvhnhl/1sXYI2e69
 gAiUN9EfHaDWtv2zm6aducgXwwmxxcicmGxSfCkx7jeDAYSelMyOyHy0vIYHV31+iEFskb9owJi
 8/Cyp8lMZAc6y73tiw9WguDF5Px/zy5TuU+VA9DzhodgQplDdHZL0qHh0ucVBBf8Ju5D22NDST8
 kFkAdwcX8t8RxE+Lv9MgL8Oqrmt+YX2FRq9fMltFLyeh5DFEy0dp0940xFfyOKQUL/Ze0TClRcO
 ZZ3SjnT0zwB62Gp88Aw==
X-Proofpoint-ORIG-GUID: TmTJgEoo49hdrU9xSNT5q2TpPi3VqQTz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MCBTYWx0ZWRfX5mv5VrTo/Fnv
 WPiSJpMW9FMGPDCYyLzxIVpe9khXHRF3TfftB5pHPCAqKNGxqfVAHAcyUcR0H7FSaasxP0Uh940
 Co/cypWb61SpWko/ROtbCVyJrknDp/Q=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110040



On 12/11/2026 3:38 AM, Til Kaiser wrote:
> IPQ5332 uses the same PPE architecture as IPQ9574, but has two front
> panel ports instead of six and four interconnect paths instead of seven.
> 
> Add the qcom,ipq5332-ppe compatible and constrain the interconnects
> and port nodes per SoC. Apply the port-count limit to both container
> and port naming forms.
> 
> IPQ5332 also needs the GCC IM sleep clock. Keep the shared EDMA sys
> and apb resets, and constrain the PPE clock counts per SoC.
> 
> IPQ5332 EDMA has 24 TX/completion rings, 16 RX descriptor rings and eight
> RX fill rings, so the full EDMA interrupt set comprises 49 interrupts.
> Constrain the interrupt counts and ring names per SoC as well.
> 
> Signed-off-by: Til Kaiser <mail@tk154.de>
> ---
> Changes since v2:
> - Dropped Krzysztof Kozlowski's Reviewed-by: the reviewed binding used
>   positional EDMA resets. This version uses the named sys and apb resets
>   already in net-next.
> 
>   .../bindings/net/qcom,ipq9574-ppe.yaml        | 91 +++++++++++++++++--
>  1 file changed, 83 insertions(+), 8 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/net/qcom,ipq9574-ppe.yaml b/Documentation/devicetree/bindings/net/qcom,ipq9574-ppe.yaml
> index 96e9b9420892..f3708a33ce47 100644
> --- a/Documentation/devicetree/bindings/net/qcom,ipq9574-ppe.yaml
> +++ b/Documentation/devicetree/bindings/net/qcom,ipq9574-ppe.yaml
> @@ -74,6 +74,10 @@ description: |
>      +------->|             QCA8075 PHY             | | PHY4  | | PHY5  |
>       (clock) +-------------------------------------+ +-------+ +-------+
>  
> +  IPQ5332 uses the same PPE architecture with two front panel ports and two
> +  UNIPHY (PCS) instances. Its Ethernet datapath has a CPU port (port0) and
> +  two GMAC/XGMAC ports (port1 and port2).
> +
>    The IPQ5424 PPE reuses the same switch core, but wires up only 3
>    front panel ports (GMAC0-2) and the single EDMA FIFO interface; it
>    has no EIP FIFO and no ports 4-6.
> @@ -81,6 +85,7 @@ description: |
>  properties:
>    compatible:
>      enum:
> +      - qcom,ipq5332-ppe
>        - qcom,ipq5424-ppe
>        - qcom,ipq9574-ppe
>  
> @@ -88,18 +93,22 @@ properties:
>      maxItems: 1
>  
>    clocks:
> +    minItems: 4
>      items:
>        - description: PPE core clock
>        - description: PPE APB (Advanced Peripheral Bus) clock
>        - description: PPE IPE (Ingress Process Engine) clock
>        - description: PPE BM, QM and scheduler clock
> +      - description: PPE sleep clock from GCC
>  

The GCC IM sleep clock is not for PPE, so it should not be listed in
the PPE clocks, please remove it.

>    clock-names:
> +    minItems: 4
>      items:
>        - const: ppe
>        - const: apb
>        - const: ipe
>        - const: btq
> +      - const: sleep

Same here.
