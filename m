Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156796;
	b=HqOxkex55kki/jJ2hJ7uMdbIOJGT3l5jHkD7Y1gc32Hp7+FkGZrfkUGVMMk88uUxnUI6
	 LLq12dN6uA8N9UIl66hDnggJ3gvHaz1jbT5UPBgzklHV32IqvGOHaLtzBk1huMUUk2NgY
	 pP8Y87gO+DCdriyfHI8dXMDG8VgE49ViSF99U6JyciOg3/kxyrzMrAqKmjpm1iuymdfAw
	 ZqCaPw5pv3pec5iG3aaZla1wz/VjPV138rnQC2OwhSHr53CkNe3fu8cYeVVtgVrNX1MtX
	 kBPpKdiDc11hbcwuW7PBBk39yHG55NnUB5pW64ygUt0kh/dJVHm7KYtCsqeoP603l/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156796;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uEr+5UuLQFm0RkFYTFuAJjO3xjRi5THHEf2Heo3Etag=;
	b=J84ixk0OM2KgE05FLElpTr11psKgxVbTUMVKwXd3Fc+uq7nqOUIHEX4E3LVFZ/HXNtBJ
	 sG3f2P/SlL3mDLS6XvOvb+MLtWpKq6vQ+F1VwHBLwfyhiXhev2QTRfw8J2GdPpcgKDht0
	 aSk0wTdm29Spno1aQRYeTpHSlFPMd4tHUWelPSmpnnHK4sHDK6z7m5ZPxqAWvf6CnWqkk
	 XwGyOHfLnJ2qapEugWGiGcyDVvZYUCKUoDq1IIstwy+DkcKIJ9wfenHlxXT8/WStpIwcW
	 5tiM/KTJRQb5oKyMy7wd+KnZxUE2kRzPxpROBNzfImK2lYQFSpJhUYpL5k9F18tocgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AXCIm15Y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KyaDOY9z;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66859606A68D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 10:13:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66859606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AXCIm15Y;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KyaDOY9z
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaxeH2225417
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 10:13:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uEr+5UuLQFm0RkFYTFuAJjO3xjRi5THHEf2Heo3Etag=; b=AXCIm15Y3OPqIiz0
	IVGHXcaiWyrmtGiiOkU4A+1nGtjcVCZbTiUI1uei9mIbpZdc8r2UmOXQb1NmFGvi
	DSk8rHj3bPEOC/KgIr7AT486IY4iqHfUUszMNglTEGP+BifphWWgJD6LplqVDw08
	NkPjMlGLJHsZYjK8jdTAn8ltXfP3iGnFSpFEV6Sb3DxANfjFciABczQSJ0vqmQab
	E6wPCHKT1U5d/ehpmI9jP+2tCqbeUPxsplCLh9eQKDON+1qQorrfA8qx0YyqH8rY
	taHciV8JfN0wUeNFke/bu6U5IwSNIkKu+Ln910HnhFDRmdKjhCDuDBir0j62oNuS
	bCXOrw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfrjfwk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 10:13:15 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2edd25534afso24682545ad.2
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 02:13:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797156794; x=1797761594; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uEr+5UuLQFm0RkFYTFuAJjO3xjRi5THHEf2Heo3Etag=;
        b=KyaDOY9zHmno7gq9KB0RR4Co9eLcyxxFeeIJc+ayf9qKRuOx3obfPSaLqpA21v7H+l
         i+EKhK2cNyJ4ba+QXuiexBxdFwxIKWrQcRgvhBf8W02XFeE+pHHFDuaZEXrKnU/P9B4h
         OZ0BBk66/xaodqroFtmfyBqUQ253F3GOugebqWYT8L+ZbWXKqtB7y2JcttUS9HtYfpIR
         IlE772BwppL5a3A+Gb6jEZVZ4gQosTGkftOKOaRzB+tvds6l5FhoCd9LK1efEbMs03ju
         BonUlYSvsRAiWExWJEf9iA3XOUXrpvTvvb3/4UbhYOC3QYxPdjAwpPv/ikP9RpIDOJ3+
         dT5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156794; x=1797761594;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uEr+5UuLQFm0RkFYTFuAJjO3xjRi5THHEf2Heo3Etag=;
        b=lnpablVB7EGWUih9/XI/krPS465EZsMJabognnoe2rkhvy4k5yn9J5ZlYY0HvkXe4Q
         SvevxkRvsUegn1KmDwPbqia8QHXEjaabNrh8EwhXPmASnRowTiMbWSc+2/fuKLwoHNgF
         JRS+ctNNPxKqfFopbY9ZnvYp5u7e64fLfQFNXwZBflXjJtHZl4BHWIW7pLQ5BHeG5IUJ
         vRBAaTNmcTFFHXePoxN3N52F0I/om5kGVNETpZv70gcjyVltvOB9cVuJ424okGbPusXM
         wHjpwcACK4m4eiu7Cyu3qfYmpW7+U5S5e4cxB56Lbb5gRvPJ8eGR6fJb6TLTeKE7Dmgj
         iMkA==
X-Forwarded-Encrypted: i=1; AL+hErFfpFLn0USuPYWVO+A/pRdD2SEvn0Uy+FeNRIh7Cw7YwzqbbaszlmkpAxVgZaGOJVrhtiJx+d8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEG5JHaP+NBmViFXtEUWQE88nUbPqOQJ1J6IcQBfrCip8sxybXZ
	oWZKwxfx73pIKdq9xFeOPTKMXnAYN3nTr9X+Rg+Ba1/q5jTXeQe8n2JCheabuPx7o+cXpDo058I
	/pJsbfRU0A5REmzIURjHtLcFPvli1/+GIQcTB9WDdfni6lV4nxtG3FfYePiE=
X-Gm-Gg: AZFdTZegA7nCOoVb9vfp2JLg17wPXq4xs+MYiN4iW34d8ITlZ1qHEo3t/ccmn47SyYo
	0pufyshP8351PtBdUQ2UjHNOuHytv3p+r7a/AIkuxQXYDc4rpp4L86V4m7AUCAJ51QPNp5e36h8
	7G4pw/T9or9qnNgsCP1WV2Z5JasjalGWiJZXpDS3htWFjGX+WgQd2BQbC/vwnqVgc0OwacWvtFR
	U+v653VwoiUadEY94BkWKRrSHfA/eKIDCrNjQg9E1dXqJZObKt5M9j/mPoptRp2EjSvUP26wTFK
	HzrdGOVlhkO49LHJhGRw9Ze0oZKMHz8PZq/ipF/4qk0kXFvs9fjxf7w/XRo/6i3yj11b7XE/VQ6
	5ot8wXDmISZeaMrzceE2jjKp66dQCzJeKCx9pGAnYVC6Xi8AGIJuI0vLyBLua9IJPtrlDSGFVu+
	sznTJC1Dr3Tx4OsqFg/iS32O88ST1EfiohOL2jiA==
X-Received: by 2002:a17:90b:314e:b0:3b4:f260:72c7 with SMTP id 98e67ed59e1d1-3b8e06a150emr2935144a91.31.1797156794240;
        Sun, 13 Dec 2026 02:13:14 -0800 (PST)
X-Received: by 2002:a17:90b:314e:b0:3b4:f260:72c7 with SMTP id 98e67ed59e1d1-3b8e06a150emr2935127a91.31.1797156793761;
        Sun, 13 Dec 2026 02:13:13 -0800 (PST)
Received: from [10.133.33.25] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b92b9a82sm7009829a91.1.2026.12.13.02.13.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 02:13:13 -0800 (PST)
Message-ID: <217fa178-7531-4831-9d73-ce20faaa9bac@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 18:13:07 +0800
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
Subject: Re: [PATCH net-next 2/2] net: mdio: Add AHB MDIO driver for IPQ5210
 SoC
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
References: <20261211-qcom_ipq5210_ahb_mdio-v1-0-74e61b918ae2@oss.qualcomm.com>
 <20261211-qcom_ipq5210_ahb_mdio-v1-2-74e61b918ae2@oss.qualcomm.com>
 <275f6ecb-e9e8-48d4-8390-67bdbb7753fa@lunn.ch>
Content-Language: en-US
From: Jie Luo <jie.luo@oss.qualcomm.com>
In-Reply-To: <275f6ecb-e9e8-48d4-8390-67bdbb7753fa@lunn.ch>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzOSBTYWx0ZWRfXzMkfZiyY0Irq
 9vyuABXtVcPVKvGz5KYRp/pwSr5IcPo3/qx23KBBldQI9B4X+sqxFAPmPIwhfCWeLlU+Qo+ZsUP
 8kMWLUbaf8GvAzbLfH/Hk5aBM/UfXVSI2Yc+HlJmjh9DLtT9DIWhT8zVamZsTwGOB4i7xaZ7Utl
 qHWRtH7c+7xCF0oKShw0S10RKKtlQFbDRzLltPofS+zR/MZ6SD+y+a26YnSRjIQmUP49VYCAmKS
 lKXV32m1iBUiRWJgMu2LtcaVIaMO0Fh4jU7ezQs7DOC3TDlMJ24GISJP5IWpejsTTMcsDVqcVOK
 uGQxnfCPl5VdT2/9MQTx8/1eoTwqdLIAMdMxI0eHBUEmior8toqMm6kVKu3UZk0X/vCjjoLZEqk
 SQn45AbYCF+oacxmwD/1ktUA7OONdBntM+Rutddt1Z0KCics31q3cw7M2JIQudoNhPLE9i9nA4+
 PuvNAvgjktHu4JpP4OA==
X-Authority-Analysis: v=2.4 cv=AMzCycPh c=1 sm=1 tr=0 ts=6b1e6fbb cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=X6-Py-XEPCrQe9NCFKkA:9 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: -w3qsOWfnCVY4ssdKWUNAfj3ZqWSwEqm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzOSBTYWx0ZWRfX3EOKoijBEFDW
 IvP5I2O4N0Rp1D4IxcTq8Mhaif+6tdu7yjoXgX6ZTAcU3xRdBqV7nhd13u/M9MYST4/Dgct8vSL
 o2ozdZ/nTQJ7hHR1PdkWD99ODbuD3SA=
X-Proofpoint-ORIG-GUID: -w3qsOWfnCVY4ssdKWUNAfj3ZqWSwEqm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130039



On 12/12/2026 9:26 AM, Andrew Lunn wrote:
>> +static int ipq5210_ahb_mdio_offset(struct ipq5210_ahb_mdio *priv, int mmd,
>> +				   int reg)
>> +{
>> +	unsigned int offset;
>> +	u32 index;
>> +
>> +	switch (mmd) {
>> +	case MDIO_MMD_PMAPMD:
>> +		index = IPQ5210_AHB_MMD1;
>> +		break;
>> +	case MDIO_MMD_PCS:
>> +		index = IPQ5210_AHB_MMD3;
>> +		break;
>> +	case MDIO_MMD_AN:
>> +		index = IPQ5210_AHB_MMD7;
>> +		break;
>> +	case MDIO_MMD_VEND2:
>> +		index = IPQ5210_AHB_MMD31;
>> +		break;
>> +	default:
>> +		return -EOPNOTSUPP;
>> +	}
>> +
>> +	offset = FIELD_PREP(IPQ5210_AHB_MMD_MASK, index) |
>> +		 FIELD_PREP(IPQ5210_AHB_REG_MASK, reg & 0xffff);
>> +	if (offset + sizeof(u32) > priv->size)
>> +		return -EINVAL;
> 
> Can that happen? Is the window not sized to allow all 65536 addresses
> in MMD31?
> 

It can't once the window is the right size. The offset decode covers
bits [20:0], so the window is 2MB and the largest offset used (MMD31,
register 0xffff) is 0xffffc which is well within it. I will remove this
check in the next version.

>> +static int ipq5210_ahb_mdio_parse_phy_addr(struct device *dev,
>> +					   struct ipq5210_ahb_mdio *priv)
>> +{
>> +	unsigned int count = 0;
>> +	int addr = -ENODEV;
>> +
>> +	for_each_available_child_of_node_scoped(dev->of_node, child) {
>> +		addr = of_mdio_parse_addr(dev, child);
>> +		if (addr < 0)
>> +			return addr;
>> +		count++;
>> +	}
>> +
>> +	if (!count)
>> +		return dev_err_probe(dev, -ENODEV, "no PHY node found\n");
>> +
>> +	if (count > 1)
>> +		return dev_err_probe(dev, -EINVAL,
>> +				     "only one PHY node is supported\n");
>> +
>> +	priv->phy_addr = addr;
> 
> The binding says only 0 is allowed. There should be a check that addr
> is actually 0. And since only 0 is allowed, you don't need to store it
> in priv.
> 

Agreed. I will add a check so that probe fails if the PHY node is not at
address 0, and drop phy_addr from priv.

>> +static int ipq5210_ahb_mdio_probe(struct platform_device *pdev)
>> +{
>> +	struct device *dev = &pdev->dev;
>> +	struct ipq5210_ahb_mdio *priv;
>> +	struct reset_control *rst;
>> +	struct resource *res;
>> +	struct mii_bus *bus;
>> +	struct clk *clk;
>> +	int ret;
>> +
>> +	bus = devm_mdiobus_alloc_size(dev, sizeof(*priv));
>> +	if (!bus)
>> +		return -ENOMEM;
>> +
>> +	priv = bus->priv;
>> +
>> +	priv->base = devm_platform_get_and_ioremap_resource(pdev, 0, &res);
>> +	if (IS_ERR(priv->base))
>> +		return PTR_ERR(priv->base);
>> +
>> +	priv->size = resource_size(res);
> 
> You know how big the window should be. So validate it here, return
> -EINVAL if it is not the expected size, and then you can simplify read
> and write.
> 
> 	Andrew

I will validate the window size (2MB) in probe and return -EINVAL if it
does not match. That also lets me drop the size field from priv and
simplify the read and write paths.

Thanks for the review.

