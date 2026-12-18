Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600310;
	b=O303yfYYQArEhPsV8UmbXqgugkCKEg6+SaU5Xxoo8maLJwxBXIhWljjeaoiJ/Eh0JRmo
	 3rJ42u9udciR+6ulGVatrNsPJJdu62LIWQX6CkpBZMbq6vCTEw9ma2fTGZU0yNETxPgFl
	 rz0J5l7pmps10Qu7us/KKdDEHAaP/zyFj4qrqH3AmW5DmKGbnGOxVokksjQUSBvIKbC+5
	 z64FVGSsoMwtx0fh0OBdEeNpJqbyjluEHCPWv8VOxXPp2r+7NVdDgPv8vTNQmGzaZWlNk
	 6r5Bwf4qdrWTfqLs8qsJjj35MgVTTbOIFG5mtHsIt+5hlSm+JOnejzbMcnX9EHzCEcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600310;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zLKruGfSCkrILoZNxTzei2NMO9RrcTiEL19v7DGkWO4=;
	b=HTXaLxem2sOPmXgQ7gtIPjosrGPReM7uLAME/BnqBz8Zd9DHQhfaXPLQpvg7ALSG/UJ8
	 TnY7oRW4qsSx5zRvvNBXULM2kQJnD0PDGJQeAoENdUUQtTgGU8dpQ8p38aumfBEvolxv+
	 7vO2pNewuR0hNJv6xA70moX30LDYTHEaRlBmokTBiioSjHxF2r1YPEFJekE6mdRQbgikX
	 D3sMbVCKislgYVJGR+nevM9XxlnBPktTQZb6FcUK3pPSkMJL0mlBVhd/nSWxkEk0slaqf
	 yG4wTxkTkRLPdsuuawzKkyhAxaxkm84hQQO3f4qHN6Xw/MAex2uJTOr4N0pWEpw6Hdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AVUvFPUu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TPPjKe6R;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5F5E606A332
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 13:25:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5F5E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AVUvFPUu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TPPjKe6R
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BICS6031633747
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 13:25:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zLKruGfSCkrILoZNxTzei2NMO9RrcTiEL19v7DGkWO4=; b=AVUvFPUuGUA4ZFU7
	M49xngMcD4A0XbqKnpPDfq+Fj2i6zuYOKHfBbUrdNQd308LJz7oL/zuWahYQG54V
	nMjMs/K7bN0TF1wChCdvZDjMh/2CRPR3fGsgS7ygBGxkm5hTNT41on3QBuB5V1PA
	6Okb6hIpX+sxi/STrnI2/WtntuH9aKc/svJtKWH9NtF87w/GS3YSVaKmJXsq5Whz
	T5KBJsdJ8OthYKXSUef0smysblkZFNryi1Ji7H/rh4pPzqhAtDfO06Jp3KPsqkP1
	z886luKz4poIr3XGMNg4Qiai03WO8ypZ+DrCZgzLJwzqaej0Y+qvClB2lov/beci
	D9ZSpw==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn4v3r734-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 13:25:08 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7cc2c798d76so39087137.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 05:25:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797600308; x=1798205108; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zLKruGfSCkrILoZNxTzei2NMO9RrcTiEL19v7DGkWO4=;
        b=TPPjKe6Rg4tuX8G+B+lXtaOsdYcoTU1eVzT1yWR+AhOndNSPZOuv/VrVZq1g6dYsRj
         u67p78vdSyxPVXt+gtEEg/m3Wt3D9OCmiZWbjWNl2XM6km38hjPRMq1xSpi2XURHZsAe
         3PqDBiHNMw1Eko+kbjQo7LkAp+f3qXIMSSchsd7mYefNo4MEruen/nbh3nxaw/flthb5
         ciGJQJ6BnBe+sl7VE2I784+eLOav1nV5ldBABizk5OoBgbZonSdLITxQl8FdwHP5LJNM
         sFTApQi+bJRzm9AZS6AFktndSHv9KZgWZIia/gUiDp5uLg5aRpy/EX3AUPeqgto84bN7
         loFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600308; x=1798205108;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zLKruGfSCkrILoZNxTzei2NMO9RrcTiEL19v7DGkWO4=;
        b=gJVW5xlvEw0qyKMsWg3NCB8LBWz3SSKDSUaCghqLSN4zLQ3WOQPdESf3J9LzcvpRH0
         L4WOJRzjgu2MYkyOTtolbzb8GM3VnWEL9A7HjLiCbRfbomF51G3raBSPzoYtum9jZJWc
         0ZwvkhQhlB2ypQm4OHl2fciNbTpojZz68hS88vZja22CBu6R3WEM3kssZHdiCoMGjG8t
         39xH76VxxwH/fB6NknTva4knekPr56hoeCuSYFmPcv93++YTAZuTamoaDTSQEE6Bg8rU
         TkC/RParj6XFyWXuFJdQPnlUcAXetC8qJ8AQTYS1dMkpounA8S9yB2LodkEeqCbI0naB
         INpw==
X-Forwarded-Encrypted: i=1; AL+hErGpNaxHwZSQ86R/dlyIyz+FuPpOKEEf7CEjnxuOIGPxPrX6chNFcYZMBRgcbX/w+E5UAp/jOnI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhFw5zDsvqOAWztpDAvkF91Xkbm4u5g5m0zlLNPeNVEvgUUabw
	jJwbQhX/ofz69oKvJKO6LyAN3BzY/7ngdqvI84oA+TPBvcm9N+r/R8nlVqfHDaIeZRpSUOStid4
	Afdvc/I8PX7p7cA8IIcqUxxdmvSS9hj64y7baBssTpY3t3RLin7ksBccvs0I=
X-Gm-Gg: AZFdTZc6ycFGJCxkDvogvDzR+bFtYMZ9qfKC1vCIqLnZjkYtyY3/ibTetdN2ybsztmS
	iGdDI1vz4JmIuW55OgfkbiMilUBosD4MiIouPlTNp4DwBY7bwKrHpxDDXK0Jfh57pqVVVOHs0wP
	D5kLhX86zS1GLaGZo11uOr0tZz4spwR6dRS9e1tdVyA+xl4DDwSHHgpyNPr6XfZAUH7Tn/cgN2P
	TKR+gLx4bP8xMIHR76C2n51vl9/sYtTxPk8HvnqjOgLxxFZpyzNyw+9wX1b1xktZt/jQ8fvd+++
	2Kn4rqMfCSWFDTDtVe2ESk/Jd+Ohg7jJT+2V2a1Z3nvZhwDuVER9iJcEEcliXlRa4Ug/07r2CNN
	zgfxwSYPYNNRDfjbkNTQHLaaJQsuxlpVQYRSUCWKPh1rpQMPx3n5QovtVZPtjNmrgmAFPjAJYxj
	P9RWY8Ug==
X-Received: by 2002:a67:eb5a:0:b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7dd6bd400e7mr2809707137.0.1797600307743;
        Fri, 18 Dec 2026 05:25:07 -0800 (PST)
X-Received: by 2002:a67:eb5a:0:b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7dd6bd400e7mr2809683137.0.1797600307334;
        Fri, 18 Dec 2026 05:25:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cb55f0f2adsm1620486a12.32.2026.12.18.05.25.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:25:05 -0800 (PST)
Message-ID: <cc9e601e-8574-49b5-bd00-385dc5a77402@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 14:25:01 +0100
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
Subject: Re: [PATCH v3 4/4] arm64: dts: qcom: ipq5210: Add NSS clock
 controller node
To: Luo Jie <jie.luo@oss.qualcomm.com>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Georgi Djakov <djakov@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Richard Cochran <richardcochran@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pm@vger.kernel.org, netdev@vger.kernel.org,
        quic_kkumarcs@quicinc.com, quic_linchen@quicinc.com,
        quic_leiwei@quicinc.com
References: <20261116-qcom_ipq5210_nsscc-v3-0-1eaf92698379@oss.qualcomm.com>
 <20261116-qcom_ipq5210_nsscc-v3-4-1eaf92698379@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261116-qcom_ipq5210_nsscc-v3-4-1eaf92698379@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 5XoEzJUk4lqv8e4kuhEmejHTcoTy9HAL
X-Proofpoint-GUID: 5XoEzJUk4lqv8e4kuhEmejHTcoTy9HAL
X-Authority-Analysis: v=2.4 cv=dZYVTnXe c=1 sm=1 tr=0 ts=6b253434 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=ZWAtO4WHPcvey9G0lJUA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MyBTYWx0ZWRfX3F2BdbtzdTB8
 rOVeT916mgWdqasBioGGn8ojeqbJKrizpB4FRtv2quOVj8VTv0Z7SUFhl390JTTaeBBmpYOJdOt
 mEcSyIcQwQGEnAGGHJLIaJbZeE1CozCP/c7kjRSvct2Ds7Ovxi1TfMh0N5OhCw2g8btlVJCsWRp
 mhi7m6vdT93Sa6PT+7ICw8dS+/vVymk/67o86/ua84s/DWiqVqVmPvg4ZlFj0a5oMN437hHtS6n
 aNRiM3BICQpX7DMxUUTqaBFT3/Czel9I3q63HC3GCEnXDAKN/mLg6DyQoFydPPe+8hwvmhRNfzI
 k4x7IUiZ0f7dyaDMkosIezv+xPLokaamNAvBJ0x/nS4Lunt9w6uBVI8m5dDDcHnqm174EzMMcN0
 9ZB5eGP3iE4ND0E62HWroeFkUCwz8oC4JkBXUwPbM6Gi71mqU3avNkDXd8V4qgsUFBZcbgy40eI
 92cw5cq+wM91SKZQHCQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MyBTYWx0ZWRfX/qkwF0YTgZb6
 o4AjLlHtqWmIy73FymOybalCqfJ2JBAedHb8nHU/4tiDBF0P6QUa9nc9H8u5qdz9wuxpbW+xODD
 RNkjFa3Y/6Aq/buJHebxFrlVQzMoHa8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 spamscore=0 bulkscore=0 suspectscore=0
 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180053

On 11/16/26 11:19 AM, Luo Jie wrote:
> NSS clock controller provides the clocks and resets to the networking
> hardware blocks on the IPQ5210, such as PPE (Packet Process Engine) and
> the integrated EPHY.
> 
> Note that the CMN PLL output clock names are reversed with respect to the
> hardware block they actually feed: IPQ5210_PPE_CLK is wired to the NSS
> hardware block, and IPQ5210_NSS_CLK is wired to the PPE hardware block.
> Documentation is added in the DTS file to call this out and avoid
> confusion.

But is that a SoC-level confusion, i.e. are the internal connections
mislabeled, or is that just a mistake in the Linux driver?

Konrad
