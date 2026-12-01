Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796099016;
	b=wMNh6STIVG6tCLncHO9fSkIiP58an+XORYCfvr84FIsB6UK7vc9+szRQgesmyqRvisUb
	 R448F43jg78nptUppr7TBk4ni855OQL+UnJpeIxyVL1kaMQfntJqLdGCS0URYLRFcIwh6
	 nRxiAs3C0lJOua/Ko9qoD95uoyFcOkdqECxyspSOS3ctv+uzczSlchBCGJNXqN0yG05II
	 1278tbB73rQf0ByB4yad1whjgIbH5pWao5XaTAE2dYHAZIOp44xlAVpY+LlhSJ9Kltkk2
	 SlqN2oO4hUbUdcYCe4etQ6l8bkPPuGotsp7TIRnrBuOaffQ1v5NfIibLUkYjjt1ZrrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796099016;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0d1Phx/900O2E8aQf660fCkQJWeh0rT/mv9kci4mJqE=;
	b=L+aa8RyXaR4huQNQbpftwbunBsuy06Bh2jOPuipArlnzERDXBuI9GgTsbP4TTICaE8Hd
	 Jg/hw2M80f/KaGj93pC3uDbY0ShcsXihbG3a6MNPmG7Is2MldyHKgJf56Shl3NXAqYE5p
	 OSZ1jbzLrhpnAx7hxmw8hH9fGQRmK3YH3SlTxH1cYbRTzB6r//zOkYZsfKDbf6YIKn5GW
	 kTcOK9FJvVrXZX75bqEqoFKO2wPmSSyglGj9OotpLEsfisMy5w7j+KRLBoOafrPYD353E
	 xxE2d8r0yXNk37vv8PRCXUty7ZzN6PZMCPPSEe47BZzg/DzhKL7nNzFam/RTm+pNnhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nbZdCQAD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FPy83lwb;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 858E6606A320
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 04:23:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 858E6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nbZdCQAD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FPy83lwb
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12Koiw305521
	for <netdev@vger.kernel.org>; Tue, 1 Dec 2026 04:23:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0d1Phx/900O2E8aQf660fCkQJWeh0rT/mv9kci4mJqE=; b=nbZdCQADtC4mmkRC
	3ccF0B5/PO6KuBZwee7RQiPkJGkgoKD51FyQvDGcLk3XqkAbbVAOsqlx/y/zFpyt
	nJUdJlBLtPd1Xee0bWWhOS3UoUl9cZt4uer3DIaP6E19oDRe1OAhMdaKcB5gRwJq
	qrxNZLWkctEdOeu4/FcHOv3X/qW+jbd4YelN097BlNlKZPSxkzDY/taoEpmuGVSk
	M1HmTQnaBr7pVVTBXfmrxAvePEGYXeQSPrMs5k/TAhbP7Gr4qaai3xr2QWjvx2g4
	pxHV9t0H9ZKfsfqkGMd+2QbQCI99Agc9AN4z2Hx0LdgBgSQyZvz+pK1xIEOp46ln
	J7FDSQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbhc93-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 04:23:34 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b421417c3cso9759296a91.0
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 20:23:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796099014; x=1796703814; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0d1Phx/900O2E8aQf660fCkQJWeh0rT/mv9kci4mJqE=;
        b=FPy83lwb6BdgloBpfXx790Op8Tu82gzm2d4PTLafessQNxHhXwgBaMmeIaWZPwir+b
         ufdSkU2OvK/OZeGeqdpihxPBh9WFg0k14yBiY6p0KDhzahMc6afP/oKH/I//oRrbtJwc
         +qj8WQC1tRYoChCgYE5FgZ+ecy4xzdeJWhkoZHFduhOmyck8RfmvzqDfM8olVVLr2sme
         1wgJLnc7YEI9W8y/Os2CYAoME6NM4ptCdYsLlOjK/S3cjFzLGEFds90zl9eVXAeSwcJj
         79JjTVGuscax5+shyqdMKN+Q2YGA+4knyGto/W1zAjJV1Te4RhM+6LdGGa6d/i5SRDwo
         Iieg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796099014; x=1796703814;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0d1Phx/900O2E8aQf660fCkQJWeh0rT/mv9kci4mJqE=;
        b=pk+LQZLMW4vKxHBVeP6Ft9RTBHx74kr89QSMS+mFN88prdVEiiWruDtuKfPjOmwdet
         cxcVs5eep3fYlJ/xqwj7V54CH814IF8R0GL17JoxQm1PmAURQHkDShD7QGuOj+cku8i1
         yVacnpgvgYpJ+K+MMh40oiAfrCbeyH4BBJKm6HOgGb7O2sGkNkMYFsV0NBPUzlvO4UgC
         kZf77mPtw4ueQ+XjVKaZs12Bce9KteKXCS0891F06honybH2vV74WVf3ItjKRZFRnPfS
         osOaMEIBNl09VS+sG6pM+nchGHSy7VoFfQrQ7dOdevTv0+xqV8sYXm0MmbM4GdyPA/zt
         Y8bA==
X-Forwarded-Encrypted: i=1; AL+hErEUTMsq1ESNAgcAi7zxo0JEq+mXCe2E7sWfay3Te7yulkxBocppsqJ4h1iWe30ahm50Ru8XT98=@vger.kernel.org
X-Gm-Message-State: APuU4Z8yfbAcyIdREG8CrkAbw7FmV4FHpBAZsnXCPHr1btLGO2d7ntGq
	h0uuFUz96aZN6pU15Dt0uijolbiJf3fmYTc8fgtNqzQS+LjVFuvcJgHz89o8UIETK17RfgDT0ms
	svqaWL/5u0gIHzo+rxw6eA4egrFVHQcEBbZM6U06/suCNLV3kbIYaXszLv8I=
X-Gm-Gg: AZFdTZfEue0qqFalOupfEL2N7FdxKu6hmt7lhJA+xA+4GgDlMaIf0/Xvtjt5NrGMs0l
	prNw0bkxgQ4umQGB2qdacaJZO/2sbqkBttXslFyo85B0QuRyO9hLsfhz/B7FcnFCxNSxH+Y4lZK
	YMKCrpBydoWDjmL0DTh/d4m9pJmDB/RZK0TjYaOch6R9I4r4mEokdY6DgHyvyezO9+fRNxv4E0g
	LK25PREabrUeYBdm5xZrW8bjdsQFhjxiaY4G+RcwB0mGCE85FtbgRrLcMbewlIg05HXAzJ0gvgE
	+4KJJedG3o4rVnshfK43o8u5NP6qEwTJKS64KWvM8DVYseXpp3fsO93Nd1XloUwqcKFDTS2ez+D
	Ag7X9X5T9GHwePhdwLwKcsptByPK0xomBODrgjUA8u258TwwSFcELjmAfP4MFd4HJcMYkJWr6KD
	oCAM8G8sKc0Shsyxur8srmdxwm59k//LiQnZWVlo2FK6Hj
X-Received: by 2002:a17:90b:4ec4:b0:3b4:1926:9e96 with SMTP id 98e67ed59e1d1-3b41c8ff5b6mr34207580a91.35.1796099013946;
        Mon, 30 Nov 2026 20:23:33 -0800 (PST)
X-Received: by 2002:a17:90b:4ec4:b0:3b4:1926:9e96 with SMTP id 98e67ed59e1d1-3b41c8ff5b6mr34207543a91.35.1796099013462;
        Mon, 30 Nov 2026 20:23:33 -0800 (PST)
Received: from ?IPV6:2403:6200:8872:d30d:4166:bb69:f86a:b5e8? ([2403:6200:8872:d30d:4166:bb69:f86a:b5e8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b457a58d04sm24510906a91.0.2026.11.30.20.23.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 20:23:33 -0800 (PST)
Message-ID: <4dca2612-b841-49d8-929e-1c76aa46ad15@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 05:23:24 +0100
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
Subject: Re: [PATCH net-next 2/2] dt-bindings: net: dsa: Flag unexpected
 ethernet ports
To: netdev-bot+sashiko@kernel.org
Cc: hauke@hauke-m.de, andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net,
        edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com,
        woojung.huh@microchip.com, UNGLinuxDriver@microchip.com,
        jensemil.schulzostergaard@microchip.com, ansuelsmth@gmail.com,
        arinc.unal@arinc9.com, Landen.Chao@mediatek.com, dqfext@gmail.com,
        sean.wang@mediatek.com, daniel@makrotopia.org, marex@denx.de,
        john@phrozen.org, netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org
References: <20261122160907.200727-4-krzysztof.kozlowski@oss.qualcomm.com>
 <179545031306.3135.11482802242328622537@kernel.org>
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <179545031306.3135.11482802242328622537@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0e4bc6 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=yC-0_ovQAAAA:8 a=Pnk15Aihtki_9u04L6cA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAxNyBTYWx0ZWRfXwhKjqiFjBxfB
 Sjqo6WbbS7/pWApHSK+7aiJk+e2VEUoSX/SFwIYtbEYv9O7jS1Ki8mTYd4KR51q/GhgGMjLarh4
 ZhX11OFZPHhIw8mpVYmIcvAe315i144=
X-Proofpoint-GUID: sOtBv4NQuL5OrNGTh_fwI9PLc7avIjH5
X-Proofpoint-ORIG-GUID: sOtBv4NQuL5OrNGTh_fwI9PLc7avIjH5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAxNyBTYWx0ZWRfX8Xq2YYGSJjaC
 76qUmkuEIedKVzO7zGquc7DI9I4FJy+hCcxOZLDwlMFLgiBbwulaYfS3/l8fzmLQlYfU2/L7906
 a0zFwtismWSxfm0L1jf5PciFdNsO6gKFkWWOforkPysMBYevLrxDU8bvG2RpJwkkSsEPb9ql6fE
 oFu7PTQ60R9hNZAO9E/XANmPO31xCVzz+Pupip/Nha94ccM40PwhybVQJbFkTtFaWTKa6BIDQKw
 JsNmURUBbcErosmh/38RizWIyC/8gIJgvQJWPiemo5LcTM7HldFNc+xLIfcQDmrOj/TIXUQkpIT
 4Am2zw/ofkYkF77u3FqOd+o3+XVgzEV7+sopXvi+OBR6FKCSf1DSHtaNFjt8vDZAU1XHZVkrL32
 d8UQkeG3JuPOKe+99cDAdcwMUxZCSu6+9L4j/4lIn++p2fKYBiqaDllUUkW5LOl2dzvbFxYysqF
 XsuNmzmST/a0Ow/YUAA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010017

On 23/11/2026 17:11, netdev-bot+sashiko@kernel.org wrote:
>>  
>>          $ref: dsa-port.yaml#
>>  
>>          properties:
>> +          reg:
>> +            maximum: 6
> 
> [Severity: High]
> Was renesas,rzn1-a5psw.yaml left out of this conversion on purpose? It
> looks like it has the same problem the commit message describes. It
> references dsa.yaml ports, its ethernet-ports node uses
> additionalProperties: true, and its port pattern still limits the unit
> address:
> 
> Documentation/devicetree/bindings/net/dsa/renesas,rzn1-a5psw.yaml:

This is fixed by Lad's patch:
https://lore.kernel.org/all/20261120002549.1908299-7-prabhakar.mahadev-lad.rj@bp.renesas.com/

> 
> allOf:
>   - $ref: dsa.yaml#/$defs/ethernet-ports
> ...
>   ethernet-ports:
>     type: object
>     additionalProperties: true
>     patternProperties:
>       "^(ethernet-)?port@[0-4]$":
> 
> Under a renesas,rzn1-a5psw switch, a node such as port@5 or port@7 does
> not match this pattern. It does match the generic
> "^(ethernet-)?port@[0-9a-f]+$" pattern in dsa.yaml, so only the generic
> dsa-port.yaml checks apply and it passes validation. This hardware only
> has ports 0-4 (4 ports plus 1 CPU port).
> 
> Would the same change used here for qca8k.yaml work for that file too,
> i.e. "^(ethernet-)?port@" plus reg: maximum: 4?
> 
> nxp,netc-switch.yaml has a weaker form of the same gap:
> 
>   ethernet-ports:
>     type: object
>     patternProperties:
>       "^ethernet-port@[0-9a-f]$":
>         type: object
>         $ref: dsa-port.yaml#
> 
> A node named port@1 (no ethernet- prefix) or ethernet-port@10 does not
> match this pattern. Instead it matches the
> '^(ethernet-)?port@[0-9a-f]+$' pattern in ethernet-switch.yaml, which is
> reached through $ref: dsa.yaml# and only applies type: object.
> 
> Such a node skips the NETC port schema, including dsa-port.yaml and its
> unevaluatedProperties: false, and passes without a warning.
> 
> Should this patch cover nxp,netc-switch.yaml as well?

As Rob explained, that requires a bit more effort than this simple cleanup.


Best regards,
Krzysztof
