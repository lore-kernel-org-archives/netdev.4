Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423981;
	b=zPSoA30hH42KnWaMqfU+IYxtNVBU3WkuD9C45FoIvdXrUFuRdoq2Nog0bbnQLnhYz7my
	 NwFU2Aq2hiNtRmyIOtfKjoGwirZa1eFfEoei+yB5hERFMWGjH4Wl3BL6ki+LExz3v5Oy6
	 NRUXitboXFb8I6SAVPtNeX0jmOgzIFZJroCfz+XVUZMQcRoDUJuH840aycUTkzBhlhPUY
	 cj3aV1hYelbrxvkPlrHTmTDDJ/nSfZHDxgmh6j3+cEib30l0e74lxyUsXDtdymu6IkKoQ
	 9Jl0k6Jsf00auS/ZF/JxRwPzHwOk4xbqD64EsDBfxJKqwPj5yyVHa6jdKPNJqrKgd6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423981;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LwehvgewRZ7cZ+32SBdkf6nA7g1Tj5cdMtsiMEg7rko=;
	b=v4NeqCMhe/3nXr9ZnGuVDVTENapdB911XZ4XWOyHqo+P1YYqJAT2MDmd0qGlJC43+RKG
	 wgWlE7YdvP2FYt7ZKYBGcvZ7lx+002YE1osjrfHdgWYzu9Sa9tF4w32QWYcbBFETSbtQr
	 qXzK5Q6+bBPwItOCgitP5waVNwpvuYmYTmFZHw2jLGRq+BiRRFu6EuymCqVT3PdletgZA
	 IgNLNLfsBlb/j8P+WxQRQ09wooZzMbIe7w+rxJzjoAl08WC43ajdgqUGMV2KWwMuo4Ym1
	 U3uP3tHxSODk3nHT7WABKdZ+lMfw5WSS8/wU68iwWnrn8HoRwpS5aSjduoK1Ey27IQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FFqVuLPv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MMTVd8wX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED460606A326
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 12:26:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED460606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FFqVuLPv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MMTVd8wX
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbDpQ088711
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 12:26:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LwehvgewRZ7cZ+32SBdkf6nA7g1Tj5cdMtsiMEg7rko=; b=FFqVuLPvOxZSJQHe
	ww6YiXp1uR2hRHXkrM1nnUGybhYiTVoHgkdskH3mhep8S2FNpO1SBtWCRqMMeRDg
	fK0ZxWeuQ6A3ooO9Cf2A4RD9mdu706SOPVHkXz0hSQMKMvQ8NfQP/mNpk1IjZNCr
	/E6faInnHKtIV7lRuuZgQoyggeC07WgRb7ZPeM22b9PuLCsG02IK8KkcsIgLxBa9
	/o9R5NvQBuxaQfVOsWjgG8LD/92yXgn9KlnbS5yhEAJCcxGVAxd+aCaJw7txoFyF
	TRlVj7IyPwecydEhTXfhntq/lcoF6Z7F6gH574a7itw1NcjUWCvYbPDC/tvWSurX
	BePGJg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs2kxr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 12:26:19 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b574438300so2456541a91.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 04:26:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797423979; x=1798028779; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LwehvgewRZ7cZ+32SBdkf6nA7g1Tj5cdMtsiMEg7rko=;
        b=MMTVd8wXmKnlu+pJZuDVni4GwSExa4FyuGFuPNz+SQyBreD1NSWymz/yFhN8S6A8HS
         NIYSh4CPIVj4uP87W9lGSV8QJJ8Yt280ytyYObcbVGhSJjjHeGd6ppcAimbYzfp8CDy7
         EdhQVU1ZpdCE/Y9L1leIBmhd5mPOIR9OZB8bQ6gixOVzb1GmCAohhDzdwI/aJ3XHkjs0
         bze5t6Fp8nJvhzQbMPg1O2xYlK0ZxU7VDIZyh2C6Q5/R6zOwDB5vbUfi+YGrk58ymCr3
         i0+SsFFl70Ypu3BcEzlBKSuEH608tn70lZyV3iYKVt7TBEedMtr/8cF3kVXu/ISgV6JH
         hXYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423979; x=1798028779;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LwehvgewRZ7cZ+32SBdkf6nA7g1Tj5cdMtsiMEg7rko=;
        b=IYEWuL+/N2HAv5FvRlCJkzh223fMaVhppSOnuH8fd0BXYAujtiz9KfFfHtsjS2fbnt
         A4ClPHBcqL88Tdzs/ELlMr+YnbzK1S9eE7ThOaFmD6De5qLXjY9lQPSvIrOwo1CsZpqf
         EL6YuOXUGMlCAKnVtXIdszK2nELqNtAJw1/+Wsxg18a/bkj4RLClFkVdeiXKCcdzXYp1
         Q8xkMECoBJQaKN3DPM7LujNCkm8Q8EliD2tCdqkaljeKSgF4CGD3GsnJqtX3xcc9RlGA
         M5qj5AWy6RqWXS41GtUrJZxWYdA/F/i1W/L82THqJmmJuRg+agbCgMS5Ad5uQkckSFlj
         wuwQ==
X-Forwarded-Encrypted: i=1; AL+hErFKtHPCE/0mJ+4OWfV0ydQeQwxYeiRw5d5t2FBkxGqErrfJ539RFvfqe3TuT+nbLwYyU+8uiXw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEu6cg8aFmp7sITGMR/EWpj6RfUeUDoGGl2bGOOlUhrWj1tgI2
	Ew3fM4HhtuKYfKSuH3kfi5Z5sMPnsOsxI/g26VunVzBBBK7LGh9xhxuX8v85gSQvX+b5NPkf0tu
	QyMIsFKHR1O4i0M7Mx3Tuk3ZEdR8dDTK1+lQD0n8AdNSySCyoscBv1TQxpKo=
X-Gm-Gg: AZFdTZdUHkJmlTzRhhnrEgzGblGCj2kceQyHM3bZ2lUQtJGp63HR5UnjNRp3ZY9wWBs
	zVGzV3KyO60FLapWmtqvnbFiZ2vyeRJs+KrIc5/4z+W+Ifi+ouowXhL7Og/t4zUV4GwOYketndk
	ea64f2ay0cdNAVpuyIlO/naYUYwL7xDeLHGxD7exjsUyIszXgVvMDJYaUZkT2C0fR/6I6Ojr8rv
	+1/2rKq2k9JauW9iKlJ2yRx7zu893RQJlrCZR8elXlHw25lfiukXk/zr1klle3jLG3jTfZGwhV9
	JXWgG1AJAgW7RX6n/WhH+gkFXSNPYYsyxg35AZD0BmTLD9G854UKhxrvzBaqPVXrK8BwuBeufWb
	07pKgcWkEnDhWeC1nEV5Vci12NpbX6Uik/ejKvDxeOzcFrvXUWmaMe3WATCf4pDRBJ2JgwbIR4Y
	41BJkagqgFPbzZHVo=
X-Received: by 2002:a17:90b:4c8d:b0:3b9:592c:38f1 with SMTP id 98e67ed59e1d1-3b9592c39acmr521538a91.44.1797423978941;
        Wed, 16 Dec 2026 04:26:18 -0800 (PST)
X-Received: by 2002:a17:90b:4c8d:b0:3b9:592c:38f1 with SMTP id 98e67ed59e1d1-3b9592c39acmr521492a91.44.1797423978322;
        Wed, 16 Dec 2026 04:26:18 -0800 (PST)
Received: from hu-imrashai-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b935319f81sm10253467a91.16.2026.12.16.04.26.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:26:17 -0800 (PST)
From: Imran Shaik <imran.shaik@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:55:40 +0530
Subject: [PATCH v3 05/10] arm64: defconfig: Enable Qualcomm TSC driver
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-tscss-v3-5-28cc093b4321@oss.qualcomm.com>
References: <20261216-tscss-v3-0-28cc093b4321@oss.qualcomm.com>
In-Reply-To: <20261216-tscss-v3-0-28cc093b4321@oss.qualcomm.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Eric Dumazet <edumazet@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Eric Dumazet <edumazet@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Imran Shaik <imran.shaik@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b22836b cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=VwNPhHur-d9dQeroUnUA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: u4VicERkgAICZFunGl_sAt_eUfgFtt3w
X-Proofpoint-GUID: u4VicERkgAICZFunGl_sAt_eUfgFtt3w
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX7hv7dK9Er4CR
 zAcfUCTz6eHfHNSjokJa7mlP8f9MsB6RKZzQlqvMNYAL/rs+2JYRGWOjzTQqfbwti+bNKMRdXCE
 o2w8VJWOAUNz2IbGYkxfpwoRhE/RJgU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfXwzli8RrKRlk+
 qNoCzLOVRFt7YuuceroUzub3j2g/ZqD6+eu5+nhBonbpWMy2mHvNSke0pCvu7GL82M9dZoeFXLc
 YM3X1jm6btK5V1LT9shV1MSON6PlHEt3BL4vqqb0jwRMaDeF+TFoE+SqpIxl6fwevBZvJXy+rBG
 FXHh/zeVyznIf01Y/JhgwZfCMwzYWnBFWodi5fP99G9I3GamBzRdt1wp7jsxTEJ+JmMiRdQYU8x
 4Q+YciSspx05Ok1XbGVD9ARNjJJeNFi09Abm+WPBdHTuqq9cEIJPsQS3WqDA38R/1vCxKzMQIY2
 WxYopzRvqSKLgaTRKK3LpBCCd6Es+fWnT2+R/pMSM25213BnNW24WbrVDXA10GMzv2cExEMw0jo
 KX8HuMLEWs4/Baut2xiXk66NZQ87gRSi5bzLWtb/WGUBYdJJdRsMRdbSeUR8ugIz7SaIvjq4i1A
 pUtfbkf+rjkHGVcge7Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160049

Enable PTP_QCOM_TSC as a module to support the Timestamp Counter (TSC)
synchronization functionality on Qualcomm Lemans, Monaco and QDU1000
platforms.

Signed-off-by: Imran Shaik <imran.shaik@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index b1d57aa26cff..28a9dfde1a68 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -691,6 +691,7 @@ CONFIG_SPI_SPIDEV=m
 CONFIG_SPMI=y
 CONFIG_SPMI_APPLE=m
 CONFIG_SPMI_MTK_PMIF=m
+CONFIG_PTP_QCOM_TSC=m
 CONFIG_PINCTRL_APPLE_GPIO=m
 CONFIG_PINCTRL_DA9062=m
 CONFIG_PINCTRL_MAX77620=y

-- 
2.34.1

