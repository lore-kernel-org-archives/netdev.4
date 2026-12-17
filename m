Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501979;
	b=FE5MtbM9XhwaN3zeevAH0ophNZEQr+tzwM7mQwGMkQZ8Mf9JgNIAsrjqsX7S/Tzqp2VV
	 k+RpS7dH72aqdNxWSIft1MBcZgBOA5L5fgw43Pi74JrbcgsxpeYWSsXXLKGnkwszGT/jM
	 hf1fn3tYSfv9RiUZEjqBjZRSRELwGLmflqvY9tuxUww1TgSbb62rKWWo2O2M0TKU0O/uK
	 xxG2uE1kjKltL8R9mcvk1rnyBkSlCq7eoMtogXSnOmnMnf04DWR3embXW2QacKRXylN+t
	 ogIyvQopwLFExAjTFWku0gw4rgFmaHqnXwmYtpxvto057yJBbKmvRbbaB+16QZGrK3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501979;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Kb4rzi9tsWyOOv/oarSu4vRcDrRqOwNS4ITNNyFBIAs=;
	b=fzW3HLwI4DnQalJgb4kGfhAQEf9/YmcxSDb7nKo1AEDd4SeEOV0V/xMAt+SCizZxV7Wm
	 XEOMpCsLXJh1TtkTpmn/BRGVPQ3bRgWkut19e+u1k0pjzPOuwl25vWVKm1/3GxstLX7mz
	 jf+g138m1L9/v4ECqnnRk3Zbl+ZlT7iPoKDyswP43uJYfShha3V26n2xtxjD3CYCZUuJL
	 xBgY1Nh37QVU5Gp8gWsNgfMQXbfG5iXuANT60LVlDjjY/FQT4+zwNda/ROxjvHxtqvbYs
	 IV3409lejRMlLcgDw3rCJT+KdeL0IsaDJz36qDlRHd5HdlF/2sBW67tii1zVWm2YdxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=izXOfWRj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZShdJORA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72659606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 10:06:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72659606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=izXOfWRj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZShdJORA
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7bkva2773876
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 10:06:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Kb4rzi9tsWyOOv/oarSu4vRcDrRqOwNS4ITNNyFBIAs=; b=izXOfWRjjmMm6wCs
	PrUrGza/+3YuUFXN1ChBSsp20+XhGyvehC6RavCzVvKsfrnF2vpv/jyyAH+S13pw
	rx3oonnuBCK+vRaKmmmh27rGoIXZbPJq0JTkJ+TCFcB6C/BcnVAwkcG/GuL/ldVo
	A2fZgU1QBtvyqASqRKaUz5R0UCJOGk29C1BuMhoOlOmCCpDg3gKZZQvhiiP4kdKv
	weOIxwdpssPt9ay5Bt0kXqlfs7DbPuWMVg/JpkBNg8JNIsUb2Fs7YZu9hJ5M93Qn
	Fj/MGq9paWUC27p9OlzBDqlnkZe2tddcnSMyTSAsnvoNucBbHK83GK+Nml78onRz
	I/SHog==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0ygp2q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 10:06:18 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce131c6d29dso679159a12.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 02:06:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797501978; x=1798106778; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kb4rzi9tsWyOOv/oarSu4vRcDrRqOwNS4ITNNyFBIAs=;
        b=ZShdJORAlfnP78+33pg53gdaLJYEauSr1GDf6eJxWxQAFgg92NCmKQugMYHNxwzXuG
         UgC6y8Ih06GxwzsqSqL0nMYDft7C/Pt66mb+0uYb4XbRXWjyX9pzbQ8QsK4AHn/XWPkR
         znzg0W/9GF9eg8OMObbm9U9aWZ6HmCk2kUDa5NiwNjIhoZv/4V7SsBAlHDVcdqhQcQen
         tNpecDAezJfVl3mkMtMgED9VpPNBGR8E+whsgUcRvoRj4fUG2RqqdvvDdJXntidsB2CP
         sTYyMczvACjWpRKVQkwYkCBX+6g+mYad7K1E/91zdsWamTFiJjsZy2bRkJaymvqja5gq
         YuFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501978; x=1798106778;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kb4rzi9tsWyOOv/oarSu4vRcDrRqOwNS4ITNNyFBIAs=;
        b=oxUFJUrR/lBE4otJtbXBrLVtGhHpRVAQz/aFl5Dr/hruHehizM4Bf0g/C4ANM5Qt6P
         TrepGholU+GJT5rcFgDZn+lpojqgotAzzKgg5IxmRRvLFhAi3kMPx0YiZ19Ov+Xv6t7D
         dS648hebKRuCJVVa0P435pCNxmg7uRIStJRIBvqa7/1oFBWngA0yUiI3lJD33oRaoTJE
         Y2XZXagrXve2pG3vBbyfQME2AskqVd7zq/8nAVry4J+vOCrfqpfsfWtT1ly8LO+Df6F5
         N2R6mpauLU2khMVQroFpnaN6R47s26CZ7q6xmEEj4H9p9pa630AEz3QbDyp655qQK3ov
         UoyQ==
X-Forwarded-Encrypted: i=1; AL+hErHUkwmwQ4Q+9qGCXbXzjdcwzsOXN5FrwyoVV9F3GUPL448p1vIEg2H5C5lwo+AAbpupYaaRyPU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEWBi8z2Xs/zaixLPOFSr8aY9cX/KpTKVzn5BHVzPckI4w8/Pz
	vl7a7Owtbm5/KMerWCq/uanQQ9jpJ0HLlnkFHcOJRP+1c05+kJ/w1X3L3wkHkXkOwPVPP5qgLwJ
	xyuKcWK1Q44z7UAOfnYjGAfPGbWrYGeEob/a4fGcRKETPGb1F6aRQwIDPyAI=
X-Gm-Gg: AZFdTZcL5lG3bRiQdd0TiWZpk2W2Ft1sWeLy2pEdzpYqll65ppQbEnbhFrvg48FFJqz
	aVV8ywvHtJM5ko53vLQTj/j2Yxd6+d6iWDSxtR0Vqw6k7V+aRU2GALkRfWuT+HbEkcPH//wjtAb
	WgsMb8CEnlLG/B8eQG6wqnaJvGMs3cYdE1pT/UC11y6iHYnNDpxc4ZOPcX3IdmYkhJvf//+w4l2
	m/KFpiiYYkymonnrxvRoZZ68pNg6TobX/Lb/ED7tyR9lgy8N5B6B7HbW1Gv5qrVCgRqYaqFEqIy
	tGdjN02MjtS9SHZhKTk4U84EM6j8xzCX7WGxrgCysGRH9+u09G6y9ReCmxmQSLPXfZJzprbgFLX
	BbuuD4I+EJiJsd/FQT94O9gYsnPhOBPfyXDykz5LH9hgU5q0Mei+5zwpV5bUFyBydK2JcRSycyh
	7NlvNZHMQhV25g8/t4nSKceeW/6MVx24vagRg=
X-Received: by 2002:a17:90b:264d:b0:3b3:b417:607d with SMTP id 98e67ed59e1d1-3b96fe685d5mr1054198a91.18.1797501977582;
        Thu, 17 Dec 2026 02:06:17 -0800 (PST)
X-Received: by 2002:a17:90b:264d:b0:3b3:b417:607d with SMTP id 98e67ed59e1d1-3b96fe685d5mr1054181a91.18.1797501977152;
        Thu, 17 Dec 2026 02:06:17 -0800 (PST)
Received: from [10.133.33.87] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b95ed7sm16183525a91.6.2026.12.17.02.06.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:06:16 -0800 (PST)
Message-ID: <fa22e91f-f4a6-4c8c-8276-d3d5af62a35c@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:06:11 +0800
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
Subject: Re: [PATCH net-next v2 2/2] net: mdio: Add AHB MDIO driver for
 IPQ5210 SoC
To: Andrew Lunn <andrew@lunn.ch>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Philipp Zabel
 <p.zabel@pengutronix.de>, linux-arm-msm@vger.kernel.org,
        netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, lei.wei@oss.qualcomm.com,
        quic_kkumarcs@quicinc.com, quic_linchen@quicinc.com
References: <20261215-qcom_ipq5210_ahb_mdio-v2-0-3f94c718e1d1@oss.qualcomm.com>
 <20261215-qcom_ipq5210_ahb_mdio-v2-2-3f94c718e1d1@oss.qualcomm.com>
 <73ba8762-f9b2-4289-b598-bdd8b58bc21e@lunn.ch>
Content-Language: en-US
From: Jie Luo <jie.luo@oss.qualcomm.com>
In-Reply-To: <73ba8762-f9b2-4289-b598-bdd8b58bc21e@lunn.ch>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b23b41a cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=mqn6YTqNp3iJm31GWRwA:9 a=QEXdDO2ut3YA:10 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX6fMpf1kNmksO
 FZadW6R7qWHv/NBPR77W+DobroQNsxoZX635JUR2ghCuvfVGQxjs3Q37G7k9bE74XwuBGlnot6Q
 rN0hjOmFcbNR7mbHw7obn/j1zffFvOI=
X-Proofpoint-ORIG-GUID: Jad2X9SdUO6QCNtHiCzzU9t3NqTucINg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfXynyhMpkYLl1P
 h0bygkNTGVz3RXcnFXlxGBlzQFA0f3+HqjjiOcUL0CUVNBNPVHoDHoQAVPsaVUe0OcqJwNWco5X
 gf0OQ7uz3wRSLtbywVqL10Z+HRopzDValDMHGeVFwlD+t1v0U3XATQlKehOqVyiQ7nJpHieeRj5
 GFAbpAInt9qfZcBDQAtOjpXUXT+T0CfYOKg71Wpkt9XHiEv4cNa6VPZnqiOqyJa0XIgJ0pqWL2o
 mqr7LqRWJeFB1co76ygFp5kLu9QVRqKx4c2s4W7coEWuk0SIaA2a+uAGKDuFTjcEQseuB9wmUQg
 6GLvm45q7CMj89Sysfhey8Ma9nL2SVQDUPCP4OGxro91NXZxeQbxBgglpAFgs7KulhT5dzUvWtk
 O+bAL6ct0tbChW1IujgNDIVQkmfsIzEmFSms7EyQUAoWh49l5+1WWsFVY3pZ2AFRq7o+974ywVA
 MxZuHEwPZfuLvT1xF1g==
X-Proofpoint-GUID: Jad2X9SdUO6QCNtHiCzzU9t3NqTucINg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170040



On 12/17/2026 4:25 AM, Andrew Lunn wrote:
>> +static int ipq5210_ahb_mdio_probe(struct platform_device *pdev)
>> +{
>> +	bus->name = "ipq5210_ahb_mdio";
>> +	bus->read_c45 = ipq5210_ahb_mdio_read_c45;
>> +	bus->write_c45 = ipq5210_ahb_mdio_write_c45;
>> +	bus->parent = dev;
>> +	snprintf(bus->id, MII_BUS_ID_SIZE, "%s", dev_name(dev));
> 
> You can set phy_mask here to limit which addresses will get scanned
> for devices.
> 

Thanks for the review.

I looked at this, but since the bus is registered with
devm_of_mdiobus_register(), __of_mdiobus_register() sets
bus->phy_mask = ~0 before registering the bus, so a value set
here would be overwritten and only the PHY described in DT is
probed. On top of that, probe rejects a DT PHY address other
than 0, and the read/write callbacks return -ENODEV for any
other address.

If you still would like it set to ~BIT(0) for documentation
purposes, I am happy to add it in v3.

> Otherwise this looks good.
> 
> 	  Andrew

