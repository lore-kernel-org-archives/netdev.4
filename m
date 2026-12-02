Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213900;
	b=ZXSHvpBVtEa2SgjgttV4yYFj0qDPH0UL3i4c+1nb2TncHZG2FsNI5KA+O8zqB5MUBvsy
	 dkMjLvFv7KPzOdqkj48YN5gdmzR5VFg7BtacVy8brftHEEsW9lPU6A4fEGI3OiUH18cQP
	 hHeAOaqcULKNYh+1sxv+Ik1MRPO8DwdykHY3WmiaunanQU1G5rAP0c/4Gzg3q/xDVjxcz
	 AfCy7vOcOjMHsTbxprTaXdeTD/IrQYsNAQ2d3WFsOgtIL5j6k6rlpt4F4XwBCNomYKeTX
	 63Up37TUQbpf41J/jdWkwy38GKKzvOMYxbLKOq/mgGiaQzEurCJgay6INSx3HFHku2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213900;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=g8TWPBzd0yN0cskMinOxcc1Iquukur8ZQzbZvnJx+sk=;
	b=n1zCar5Hmudxrj7IpTc4q1T1E5MsQYUaiesGaYYy6sCSqUbyeNyC2jsg+0s4F49M3GAk
	 PdYp74K3CdtfFHZOhq/gpQnXqZMIFXwDp64H7hHGhljtnHIuCGOi49blA7DtUyqd6d0I6
	 PZDS3w4hvv0Kdxx3GgEDP4IkhCUgpv8nB2fjdsNrRNLs0NNLlrdWIriqeSmZaSFzDe6F8
	 wrx2+Zlz9xJiG6VwmsZNhVOLIYeH+1q3jo3GimF3j1e0T1uSUT70DNz4FasWJJJxjGvpa
	 IxXhDYMoZrzXYj8tb2virFVKdTHpFwfjnpXObzRcWeRAQeW1wHLkveJAywJlIlHIAYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=afZIfq47;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kJWAsdh7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E26BB606A31A
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 12:18:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E26BB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=afZIfq47;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kJWAsdh7
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2C4Zj32201543
	for <netdev@vger.kernel.org>; Wed, 2 Dec 2026 12:18:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	g8TWPBzd0yN0cskMinOxcc1Iquukur8ZQzbZvnJx+sk=; b=afZIfq47ATvGk0KH
	dGsZLVBfSbagyLck7jCEfh3mlTZ43Y9jzL5sTge7UElS0TON9nb+g/vpeW1VDW3q
	mPob/GKC6AWMFmvEiSCQ3gvWaETgMCfH4x2bvjMLCxFYPbtyn/qJAvdp6PZFkJLw
	uZbrSTqcGX/3z3jNbyzk8VvFKYP9dN6BSF2ar7qC/cchHlS5kFRX0Vl2g/e/JSkD
	FDI8bSQVBstK/uvxj4q3GfL7N2TvZJvUA65XrFLdbHC/xKtPt/5qQHW6+rOt3ITk
	SZylLI3NjSgqP7Mv6Ln7y+3syaq9Eyk3wuREqy1k+TqG4yPAMxJOSHljfxHE7vgG
	zz+9JA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja7v3jry5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 12:18:18 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94993a54a73so130435785a.1
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 04:18:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796213898; x=1796818698; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g8TWPBzd0yN0cskMinOxcc1Iquukur8ZQzbZvnJx+sk=;
        b=kJWAsdh71CysEjoG+eIS7jqYntUAVGVmBxXWqTh/xKCsclAtWvcACDw0yOeRmaHzc0
         I7jKVIusIb6fwSxIMRrEncPoZ79eePd830bu6hmdy5sl2QQMOHXlmO+5rkdgLam/6oBA
         qBWJiRndRYas+aD/QW8GwcCQmWGm8cRCTgV7wK10nT6Fi1T3txuzakvohhPqaUGz4TAT
         upxJwfxezuRnJxbbR2b8a6ivlIDlm6tba+0Dsi7rf4s3zbuYvHnhT7etN7tsb4VRmDm/
         ymLG5mGzoeYnexf5tLQGBvZMo8+UYaUZu7fHO/LfcWsekxJq6yE1PiNju+74GpHDjU/+
         K/vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796213898; x=1796818698;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g8TWPBzd0yN0cskMinOxcc1Iquukur8ZQzbZvnJx+sk=;
        b=UZuKAUDEJzWUMRgTqu/Dtqarh9eiplX4MTy9kVmu0ZatLlW+tBP84JFxOuRh9VNatd
         M+bzoRoOpVUZyznQBvua/2hg5BUO38c7lNMH2j35DZPJL5MX7DOOlE/ui2x/bsvA7cXR
         EF2FD02swhOY2843XkmLpNqyFq0+BqA/Scf6XJYF23YQDmXp5jA1VlkIN5fC8ZE+k00Q
         fDUnQIaV0zp3yltd/9rrAQ5+d0paCNb4da30oTPAHfppT6IspgfKAY3/yB8tw0GfYwH6
         opaTXhNF72TF0zlFNkhxhsb/FFAVtSTp3upUhBFrmu5TWmt4ClKz9fzzvE3zOyvWH1Fp
         T9ww==
X-Forwarded-Encrypted: i=1; AL+hErEWRAdk9iiTWzHIpBEsP4k7lVyAyypyPCfGi8cUc4LS2BhQhX8ov4A/0GW5tq1FH4AbgcVDxFI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+gxgcDq9eEI0hwdPFn/1iIF3uiqMTDlhOOo3m39rcBEBlhAgie
	zxocGI8bm1fsBgysgsAMMk48KMNNnZ+boA6+kIP4rZILBIWbhV4Cwc/LrD5QXBv4Aeqo4DMjzv/
	/ixJyjX6MwFeJza9uPJ0KsttzlcfIsFLqUTvl998MxbBVvU0AmqFOW12YN90=
X-Gm-Gg: AZFdTZe2R+YKEJSM8TuKbZsBFWOs65ihy0TYYsjjd01MPsHhUbBtCZClA5U6rKupfxB
	4WTxhuHoL0O4W0TEWvJWxqCpGuO0AS5Yu1JQWQoUtc0GGoCfJqgU6anpflTSbkviD+c48Ruq+jQ
	0/AGSllRFoee6pMKz1xjoEcLHj1d2aSL/DSMBLfk7+Qz+zn7c0/2TN0E42b/e3WPsxyCZpuHnv0
	jmTDXrWK2eXEftytaIcbD5ghwP+UBXtLm1Qt//JZ2Kyx1LPFXVA9iS8OabzG8mVUsP/GFx0FPKt
	SPzDCjooBzDPAJ0pnh/PKtXbUFNzZLUkOmbCpBWjuS2oJg/FHyxnEMfFqhQUdQ8ICxRZG5Ak9Vi
	o7CEYLCbIo9+sMSOomhCgL+Xmf4QU92C0pvr/4iXJkIbvxcJThsiIHt4eIwbTn60eJlPU6w==
X-Received: by 2002:a05:620a:a786:20b0:949:6e6a:e85c with SMTP id af79cd13be357-949ba997457mr7558734885a.4.1796213898153;
        Wed, 02 Dec 2026 04:18:18 -0800 (PST)
X-Received: by 2002:a05:620a:a786:20b0:949:6e6a:e85c with SMTP id af79cd13be357-949ba997457mr7558727485a.4.1796213897681;
        Wed, 02 Dec 2026 04:18:17 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae65965sm1342699366b.23.2026.12.02.04.18.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 04:18:16 -0800 (PST)
Message-ID: <8e021606-a95f-40ff-83a0-7d7b348d268a@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 13:18:11 +0100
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
Subject: Re: [PATCH v3 04/10] clk: qcom: gcc: Add configurable PDM XO4 div
 clocks across targets
To: Taniya Das <taniya.das@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Richard Cochran
 <richardcochran@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-gpio@vger.kernel.org, netdev@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261124-b4-pdm_clk_gp_mnd_v2-v3-0-98db26a87500@oss.qualcomm.com>
 <20261124-b4-pdm_clk_gp_mnd_v2-v3-4-98db26a87500@oss.qualcomm.com>
 <a37ac054-112f-49bd-b062-3a0c2b2f50a7@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <a37ac054-112f-49bd-b062-3a0c2b2f50a7@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=WJ7qzXsR c=1 sm=1 tr=0 ts=6b100c8a cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=rkni7ciD8VbCVJYVBPIA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: -GI29VeXxpQNRGGZ1p7GoezJ8pkCv9S4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0OCBTYWx0ZWRfX4D5WzyAfJeiy
 CGPFRfN2y7m0yLZdf1ojJSaS8+nZyU/BDfUFtr9z25FlC3ZXnHH+vIlC6NqJsxfg9RW9saZUGwU
 41i/bdWeNompejkwo0xUr60Nsk3Bb88=
X-Proofpoint-ORIG-GUID: -GI29VeXxpQNRGGZ1p7GoezJ8pkCv9S4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0OCBTYWx0ZWRfX6anT63ETEQUb
 ryKhCSV3n7q2fxUVXrP8/39JyB5ZAM0SqRW7cidVD7+Q2TSpndojfeOmdDPEL8l8lTljpgulMgz
 BOfiBih4mDPhcOdGETwU5lNK64EoW1fUPKJ2/cufDvR4rCHuWITTyUiSWXdoR+r5GUsP4gczllq
 09hDAjH3Mlq44L/cqsEpch/1hlLXtAireiUuoE5FDjIEp1Iu2+RSqlwEoywtfha3n6Z7vXzIdGI
 VLuZv4sM7uZDjFDY04AOEb1mAXXfusjGt84Fy7OLhUMcIs6oEsOiX6a6/NtN8ekuDmpDxNw+9Wp
 vpK7Jw0ncMOa3n+exKFXMfO94D62a3iQmKxmVK/iGWM0LEi07+00jiBptFy9Pr2ZIL5MYFDpyG5
 GklG0U3Jlg7pJNvWQvPlCPMUs4y8Wcpm1b0X8pMwYCvuuOTAO9R7DjVBpqMp/k2Kybqy8XqthB0
 RKVIdImoivRXoyCkGVA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 spamscore=0 phishscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020048

On 12/2/26 1:15 PM, Konrad Dybcio wrote:
> On 11/23/26 8:51 PM, Taniya Das wrote:
>> Add PDM XO4 divider clocks and make the PDM XO4 branches propagate rate
>> requests to them on QCS615, QCS8300, SA8775P, SC7280, SM8750, and
>> Shikra. This lets GP_MND select the supported PDM source clock rates.
>>
>> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
>> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
>> ---
> 
> [...]
> 
>> --- a/drivers/clk/qcom/gcc-shikra.c
>> +++ b/drivers/clk/qcom/gcc-shikra.c
>> @@ -3191,6 +3191,20 @@ static struct clk_branch gcc_pdm_ahb_clk = {
>>  	},
>>  };
>>  
>> +static struct clk_regmap_div gcc_pdm_xo4_div_clk_src = {
>> +	.reg = 0x20028,
>> +	.shift = 0,
>> +	.width = 4,
> 
> My robot found out that on shikra, the register reference claims the
> field is only 2 bits wide

And on talos

Konrad
