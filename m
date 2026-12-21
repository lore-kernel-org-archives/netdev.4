Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797832988;
	b=K4dSfK4tV9AW+Vz392mRjbbkWcUsLyH43xVXV4e92wEOwZ2jbxrF+SOZDnWGth0pbLoQ
	 yYCXIYHFBh3y76yqntjtyon0Vj6V5TXTouOPlZ4EVPWrDfEtZW9hwflBJccfbbRNTkhtZ
	 Q6FBUfRqi6IQC12j7Ie/9goUMGrjANEIAJzyUNZo1yvHym6T9ENCMZGo0ELZ3qvv7VoFi
	 3p0J1UMf5KMch8aCpCcr8RLRKu12e26TT21Rt0LyPy5Uq6MxdnQjHA4fZwkjUshlEpmcJ
	 HsZrYFn71tPzItRxYs/fHDd+YJMS4GUAXRMWfvuXDUNsNtZvYoKUk94551/Xrope6Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797832988;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ppBD7sHI6ETnCz+J9LDh0TCkBwlOe2bYysezCHZKcTo=;
	b=zHbbqbnMLMQ2E4Yhn/ufO2WlIYcpZm0HVza3ZAYL5vGblYcSklq9puMXIkPZ1UnK+jhi
	 irS/BJu/lN7F+wqa/8C+BA0T+EMKqWbZQXt6aOcBNkICND8JnnwAEQc7OLf+dkJBnwy36
	 eNKQbZ8qRoPY9zcR5RTVCQGB55vZHgxsKS/FXyZPNLCFSE0T4SsizB/PL0lLYXQB0LXhR
	 jOyZm0bkVVhRPq+Ekd1q5Xobm492grv3a7rG7nPS6oFqd0Dch9f5PI4oDl/j1lW4n3znY
	 R1zoSQ1r3KfDlOFcvFodFDGwOU4XAIL0PJ55jIQOC0ILLLtA3pgRGsA+rvR5XGDdmBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cSWz30JU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=icPauIkQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BEB7606A335
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 06:03:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BEB7606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cSWz30JU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=icPauIkQ
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4aT7K1986088
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 06:03:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ppBD7sHI6ETnCz+J9LDh0TCkBwlOe2bYysezCHZKcTo=; b=cSWz30JUSi9tAUQ6
	7oP17pT39fg3rGII3Ksfe0NQZfKT76PLJa6BGb9AHuFFJqVU48pQr1aqa/zsQdPg
	pwOi3iXzQ35qmg3QcXv2js0NfLTdmifs6P+co6paYfj1aoQdRzY976gkX03Q/aQi
	W6uXUexyZ1p5fL13ojQKfnwA9TvRE5nkdSwtVWZIm3nOTirxwntqXdcpWKxHYHy+
	jg1A+9QEKrv/sR7IkdLqarrzW30T6/i81IA98eWvJH7IA0UBXZ826lP/6/OHnZ5F
	cQT7xCdqkoUyDdO7KIlscNasPI9agFhc+yRQq5cyGZ3S1Orx9wjwdGG3czHvT/yO
	cf+iIA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngvrw2hc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 06:03:07 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bb93a6b92eso455123a91.0
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 22:03:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797832987; x=1798437787; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ppBD7sHI6ETnCz+J9LDh0TCkBwlOe2bYysezCHZKcTo=;
        b=icPauIkQ6JtrJNcljhRFmpjfDHC3bJ9v/RBlevx3m6i+H28c3Qv/EewwBzOsqXSAJ8
         /G7o+A7CeR0z29UMhQ0Jrn1a8He2Xw+OHUzureTxVOAuWXMhp90WnV6QJtcRv/2cauRu
         DVsvoS41D6Qan4kCMqZO1xsk76UoOLliUZGFEGIHuQM8wMPFfI8aOsLoXBqjcv5xfMNX
         tBV4T1S63h7zVAEOHI+QvbDvKwM3cQsimYym2lZRpYPeSY6+8CRgaOuGXBWPONSIQqnC
         5hEEkq4sAyoR3yPZFnqWTtnH0DuUkowivGIdWDE/BW3bxWJZ7oDWUEelRSkfo+TEwrtD
         FNJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797832987; x=1798437787;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ppBD7sHI6ETnCz+J9LDh0TCkBwlOe2bYysezCHZKcTo=;
        b=nGwa5wQODemDopJYz6AnYdCnPgCnZlrQfvJifY+oNv0UkoEj+RxtFuiLcjyDCtpAYU
         XP1B7Vc+qb+OPG2HaJ6Nc6gBActcDca6noCgR1YjiQKN6tdhhMCEdLP2m3RG3KGWERRj
         JQ8N2qzMxV8zx250z2nlAG5l8Rfr6LRSohJEgEwodQPCqE4SVWSqjNRm373kISnWWmkk
         hDj0+fQoD8CuVRwoh050FkKXYL+tUY8Fzy/c7eKnEtzcrrZ3UhCl8YftDpc9DOCoVMhU
         ZYsHSn/OWJYN/L9Dd7XHdKKst8yAn3WUnZiYnVFgQW4wq39e2amVPYmEWWVU2v6ZpAmy
         mv6g==
X-Forwarded-Encrypted: i=1; AL+hErEATXJTdcDx0pc5mVCiViaE+UDoBu1pfl9keEiJIX3EUaC6CsmyWoFBMv6H92MN7hRwuyxC2PI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvMFb86jycDzBWofw/HMRdd4RoubKfTXls6vN3xoP9PX6jjjEr
	gIKak6geKt+f19FrEADsYY+Fb3ZMXQNvq6RTYMMe7OyMFQOiKx4LWimh9JGbCOzywqq6rdpIcwT
	vZTu6H5gTBrZE/G2GN3AoD+Rar65t7IRQ0kv7797QvygPM3KI6IgL0i1ysEQ=
X-Gm-Gg: AZFdTZcThQB+AQbVHJ8Gwb7CO5W33/ZLlyzQ5Ccx6c56eMwanmZAPJxfzXNzvYVIiZZ
	h+glZUg83fwtUs3f26R/DipfWRPs7Ix6NuRoSMyeG8LSYIBTDQXRP70h933DSJ4VG2SmM2z1gVQ
	cRZU/AsvyL/8uSrDtNwlBhUO8z4QGF1kLDVmuGkWq/RvkOFhA0LtdKnaCYFvVDOLNgxUm5myOnQ
	kVYtQNRrReCnmMUfn4uUmLsQc13VT0PTKBMZmz41AhRK87LiDUJdftWDGQJOdEs/XWeMgty2DHi
	kHQ7rqfA/Ct7ln4PoKfsGrd2HZ2yEKKJJhzB9QQipql0VgNBVs8o0hywBNQkM5ZLbA/62gn5I8c
	GTSAZ4cnkp7SbFa2Pdq7hGIpCIXatcAWWZl4Xa9mvXhgcgQaB0KH4Jlax/qA7MLmn1YioKZYFIk
	LhcmsRHoHGmvo=
X-Received: by 2002:a17:90b:39af:b0:3b9:be4b:9850 with SMTP id 98e67ed59e1d1-3b9be4ba3c4mr4228257a91.14.1797832986247;
        Sun, 20 Dec 2026 22:03:06 -0800 (PST)
X-Received: by 2002:a17:90b:39af:b0:3b9:be4b:9850 with SMTP id 98e67ed59e1d1-3b9be4ba3c4mr4228223a91.14.1797832985740;
        Sun, 20 Dec 2026 22:03:05 -0800 (PST)
Received: from [10.217.216.99] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb830e7970sm3307387a91.15.2026.12.20.22.02.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 22:03:05 -0800 (PST)
Message-ID: <b8083abc-18f1-4509-86cd-2b3dff354918@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:32:57 +0530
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
Subject: Re: [PATCH v3 03/10] clk: qcom: Add a driver for PDM GP_MN fractional
 clock divider
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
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
        linux-gpio@vger.kernel.org, netdev@vger.kernel.org
References: <20261124-b4-pdm_clk_gp_mnd_v2-v3-0-98db26a87500@oss.qualcomm.com>
 <20261124-b4-pdm_clk_gp_mnd_v2-v3-3-98db26a87500@oss.qualcomm.com>
 <640bd0cd-5a44-40fc-bd22-4d0e9ff153ec@oss.qualcomm.com>
Content-Language: en-US
From: Taniya Das <taniya.das@oss.qualcomm.com>
In-Reply-To: <640bd0cd-5a44-40fc-bd22-4d0e9ff153ec@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNiBTYWx0ZWRfX4oohv+j8szFN
 9qNkmwgxATZTw+BdCIC27jRRsepVNLghwXYJS/6N8zYUZTBS+uxP2DH7WmK1gyoVkOR1qXsh66U
 7ziR/AGGSmdrloHZ11ygN8WtpKKl/YuuC3tL4bjXdWvYAGNKFr1DtSlX4wxsVdl2X1U2KjIWYWv
 hAX1++Gb9Io7rSUXoy1gauWGl+ueoBxjdm2lkVQZm2y08RFVcWhS2FdqHgUgyW4lv4cCw7gAG0P
 GTiQAeni5emLLaKjF8PCPHmZckSkrBnWTLRskJOO4fFYK11seV0nQPEnN8ErfUSMtxIMnOhwe8g
 2VAvbPPCaqdFCGnWJmRhl7uu8v3qwGL3Lwxd/eArNtX4BqjqLJjKMi9G8ONmGGAH6dVvHxN8Yok
 P1QgZBWOzpFDpd1hrkTpCOBZk7+vMHu0VMhP8QctdNUV+TBtKph6I72QigzOovzRyDmGphXv12f
 dNDaJUYahtJT8nF1FJQ==
X-Proofpoint-GUID: 35zDumPJ7-jsZsBB-r90gtxr2THGTKyR
X-Proofpoint-ORIG-GUID: 35zDumPJ7-jsZsBB-r90gtxr2THGTKyR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNiBTYWx0ZWRfX53frNghcj5mQ
 LT6ipe3WrUEIlhrfTbOz10QJQabX4l0MN1OQB04cmIhbBjNPapF2pWFzDGJWakxjY6PQi9jtEfe
 bxv3PZB9/dMp3Pate/9j8uCo8yZSIg8=
X-Authority-Analysis: v=2.4 cv=FM2OVOos c=1 sm=1 tr=0 ts=6b28c11b cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=vzxzzSuvkxf35BCqmGkA:9 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0 spamscore=0
 impostorscore=0 phishscore=0 malwarescore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210016



On 12/2/2026 5:25 PM, Konrad Dybcio wrote:
> On 11/23/26 8:51 PM, Taniya Das wrote:
>> The PDM (Pulse Density Modulation) hardware block on Qualcomm SoCs
>> contains a GP_MN clock divider that produces a fractional output
>> frequency from a fixed input clock (typically TCXO4):
> 
> [...]
> 
>> +static int gp_mnd_clk_runtime_resume(struct clk_gp_mnd *gp)
>> +{
>> +	return pm_runtime_resume_and_get(gp->dev);
>> +}
>> +
>> +static void gp_mnd_clk_runtime_put(struct clk_gp_mnd *gp)
>> +{
>> +	pm_runtime_put(gp->dev);
>> +}
> 
> These wrappers are totally unnecessary and confusing, just call
> pm_runtime_... directly
> 

Sure, will fix it.

> 
>> +static int gp_mnd_clk_set_rate(struct clk_hw *hw, unsigned long rate,
>> +			       unsigned long parent_rate)
>> +{
>> +	struct clk_gp_mnd *gp = to_clk_gp_mnd(hw);
>> +	unsigned long m = 0, n = 0;
>> +	unsigned int d_val, n_val;
>> +	int ret;
>> +
>> +	rational_best_approximation(rate, parent_rate,
>> +				    (unsigned long)GP_MND_MAX_M,
>> +				    (unsigned long)GP_MND_MAX_N,
>> +				    &m, &n);
>> +	if (!m || !n)
>> +		return -EINVAL;
>> +
>> +	if (n <= 2 * m + 1)
>> +		return -EINVAL;
>> +
>> +	ret = gp_mnd_clk_runtime_resume(gp);
>> +	if (ret)
>> +		return ret;
> 
> Use PM_RUNTIME_ACQUIRE_IF_ENABLED() to shed all the gotos
> 

Will take care.

>> +
>> +	ret = regmap_write(gp->regmap, GP_MND_MDIV_REG, m);
>> +	if (ret)
>> +		goto err_runtime_put;
>> +
>> +	/* N divider holds the 1's complement of (N - M), N_WIDTH bits wide */
>> +	n_val = ~(n - m) & GP_MND_MAX_N;
> 
> FIELD_PREP, please
> 
> 

Will take care.

> 
>> +static unsigned long gp_mnd_clk_recalc_rate(struct clk_hw *hw,
>> +					    unsigned long parent_rate)
>> +{
>> +	struct clk_gp_mnd *gp = to_clk_gp_mnd(hw);
>> +	unsigned int m_val, n_val;
>> +	int ret;
>> +
>> +	ret = gp_mnd_clk_runtime_resume(gp);
>> +	if (ret)
>> +		return 0;
>> +
>> +	ret = regmap_read(gp->regmap, GP_MND_MDIV_REG, &m_val);
>> +	if (ret)
>> +		goto out_runtime_put;
>> +
>> +	m_val &= GP_MND_MAX_M;
> 
> Likewise, FIELD_GET and ACQUIRE
> 

Will fix it in the next patch.

> [...]
> 
>> +static int clk_gp_mnd_probe(struct platform_device *pdev)
>> +{
>> +	struct clk_parent_data parent_data = { .index = 0 };
>> +	struct clk_init_data init = {
>> +		.name		= "gp_mn_clk",
> 
> Is there always at most one instance?
> 

Yes, it is one instance.

>> +		.ops		= &clk_gp_mnd_ops,
>> +		.parent_data	= &parent_data,
>> +		.num_parents	= 1,
>> +		.flags		= CLK_GET_RATE_NOCACHE,
> 
> Is this really necessary? i.e. do we expect the rate to change
> without Linux knowing?
> 

The intent is to let DT configure the PDM XO4 output rate without
retuning GP_MN's parent clock.

In v4, I will remove the probe-time clk_set_rate() call and
CLK_SET_RATE_PARENT from GP_MN. E.g. DT now requests 4.8 MHz for
GCC_PDM_XO4_CLK, which CCF propagates through the GCC branch to its
divider. GP_MN uses the existing parent rate and adjusts only its M/N
ratio to achieve the requested output rate.

>> +	};
>> +	struct device *dev = &pdev->dev;
>> +	struct clk_gp_mnd *gp;
>> +	struct clk *clk;
>> +	void __iomem *base;
>> +	int ret;
> 
> nit: please keep a reverse-Christmas-tree sorting
> 

Sure.

-- 
Thanks,
Taniya Das

