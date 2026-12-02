Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213738;
	b=Eip4l9GqYN9HOrSLtgDpKnVXqsOXI44B7itppnbipuG4wpNwOrwKDwpnUWdCQ1terBxe
	 p2s0rdLUINwwC+oCJPjPX9whPOJFQLnb7YOPc+W2NTrpI2xADmqVvbHxwxP5cRHv8XP5U
	 +botIYufKyxcVfcB2mvWRcmw8cu0N7UoaeJ7mbTDiWvWQl4poFqosR2vGAN3cuAnHSey1
	 LuUddnwUnQTR69Fb1ZRas1/W4ud/YYnSDHaOqqhdO4MyXUlFAK3yfmr0PdjlwC9rTok/l
	 eEfBfa3muiSWCzg9hWH45qq6cnyrTP+UcWdMcjwqqZxdy23iop/6vu+iMd1D3GAqDaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213738;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cU05nhxQtWmggZbWE3FJqrfHjOBuzi8iRI0xlG4PBUg=;
	b=Tw7oShwuMJMgtK98rgr0UzWAYP3B0pSUfiK8BqKnGI+S4SaCYEzVrxd/DXEvj7BXN6Dk
	 2ykN//B580a5sZyI6xmx47sncjsU6lGPBoZCypWq4UxNuyij9lJgxrfphZoE9XfPm3Yxj
	 WiFDRx+ozbGY1WfGfa7ZGTd9dmVqU/pbeGryEwz7eaGzFQ43qNsR4/usowIrHStqUyw4Y
	 dSmebQIda4NtRM0RJXjG/4XK5V4OFXFqf3HbkHc/BYJfEJZgSOognD98RyhisZExdXiNT
	 vYDZvFEpUh2BEkgTNuw8+kumnMXDSEdFcfsQ+ZAw2zLXp+SR6KoCpEue44m9E2sBLyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Us5G0nWz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L15qFess;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE683606A32D
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 12:15:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE683606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Us5G0nWz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L15qFess
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2Bkcnj2382936
	for <netdev@vger.kernel.org>; Wed, 2 Dec 2026 12:15:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cU05nhxQtWmggZbWE3FJqrfHjOBuzi8iRI0xlG4PBUg=; b=Us5G0nWzESAcMilc
	+LbH4zg2p/2T2xyBBBPZg6Sr18x8LvZ2N8MOKRaD6KSr58Nu4Deql2qZo9NGUWnc
	lfOzuDzPkecljmH+CFfz4uOcPDyKxmhd9LL5uIrxEGf4q3s8V1AVmAI4MSpIPPKy
	zbePtnE+s2FxoYI/5Hy5955G6WJ3foQawZhKxMjpYnYb3K96zRgrJs6wq9zASzCY
	qRtbYI8u+az7VZK9kAA7xTxAJMe9nQzDV+5xNcYct38EDnUVpOcUoA0K61W+nlmi
	ikR4EiC8cV2IRnwYyc9HrFNngQDiMWGvPXo7rSjJWba7JJfOzC50DTja00AQIq87
	rTA+Vw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja5p9k96t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 12:15:37 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94965dfec53so129263585a.1
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 04:15:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796213736; x=1796818536; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cU05nhxQtWmggZbWE3FJqrfHjOBuzi8iRI0xlG4PBUg=;
        b=L15qFessEfomHV/a2L+H6FfpF3nue7FofOICLrOp+DitayAAlD/ps1q0fudBWwupPW
         LcUD/y17Kyqweb0Exi93DaziKObU3h6/+S+AGD7x7aX9UiVTACcXEqaVDvYv8bhnz4cq
         GBCqHyDMIKtFbTpkORUhdC+ZS0S9+KIOnsebAboKC0aGjgUBHbFILhOwx4D7pTxT+lT4
         srlwpvvUSUuFKPDvhj6cIKTqvXYR887RP207VaMxHvXaOtsg0V0KeqSC5Agx+K2+sWb7
         hdxZYjq6LHCxgd/j57ru8vS7Q+qpyXf6sw+aE/rg4ml72zRaZNOl8lX0QB4a7iHSHQak
         FxFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796213736; x=1796818536;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cU05nhxQtWmggZbWE3FJqrfHjOBuzi8iRI0xlG4PBUg=;
        b=Op7dDseay9mHE3kNu5KsBePnF7nOtNTkMeYVAIBDSrRQBVBVNuDDvKwhn52PYDQ+56
         z5giRTNR93QVANWZz3CsU5928qrCbhHnUjPm04uSpgVbSG/33BCqNEdKUPB/vI592fwz
         oVY2cQMLYvk9T//vsVmu6sE14W3TOvsGEA5H5BzcbAkOZrPf3MlcB+KCFDZzSRiND8ki
         pswUcE93IVylyxcjit36CLDZxsHm5g9hHrmxAlKQ4X1N4jb1uy1qkdl6+2ls70VodY9w
         qtPx6pvfmQP92XzwBtmodOskHxvFqsJ9SqN5nqJShkeRlrrAl6vBv2KdUP7d5nsWozze
         ie4w==
X-Forwarded-Encrypted: i=1; AL+hErE6ybDRyF2BDVvuPewRkeFaPXUkstJ+4zoFSOLZlA+p7D4OeHx9MqYixUf/bmwtaRpz2SDQR5M=@vger.kernel.org
X-Gm-Message-State: APuU4Z+kFNV4P4nK0bXyVdGiqkXr1+a3Drp93If/9LesuxS65YmpEnhH
	tJnheRB9mWwTNBp7Wa2IgfBg0n8qkn7T3ANDHFlRqwRIsJkBvQlySjdxSBnL0M5enN5L83kcSCb
	3hQHn59q3G3LlKDcUyU2HkoMuQMWiTx4q6NhSIsIuP6J1RFQKJpgdGMGsLl0=
X-Gm-Gg: AZFdTZcb9HTUX1tUQgt4mhccT3OYsTEbhgnySjHgB7sNfw2dMpHXl1WDhHrgCBwZ8XI
	ceiJIbGRbyoedPp/1eJmkzCEk/5DpOUKrVdQFpjYW/QdL5b2yrEhNQ1Ykt7J4QkP0vWgVixwI/m
	iyhiWXBFaE27IWyS2C5aactCKkI1Go6tPjnUVcLic+wvG4KTua79a1xoWKud17MzIoZq1BnkGbN
	/czwm2e4+ZkXJBm5j6rggV++/LXcH5vSfDezL5+BDLBggnx5ojkyPtCO56LA/GVX32uKkjUA81f
	hhHDZKUQgWOIpPKBdVaVXvJxmJ5WgTLz3Fjpd2Ke5XP5/AwjWOlTiW9F5Dnn913Uug4F1OXJOU0
	3vfDD1qZUV7jJc8UYPDi6q1AT3UwLE5wOydfaWwohrtbFp/mOrCqRF//nf8jyhnGC9cmYiA==
X-Received: by 2002:a05:620a:8cd:b0:949:821d:98 with SMTP id af79cd13be357-949baa042abmr7322641885a.4.1796213735955;
        Wed, 02 Dec 2026 04:15:35 -0800 (PST)
X-Received: by 2002:a05:620a:8cd:b0:949:821d:98 with SMTP id af79cd13be357-949baa042abmr7322632485a.4.1796213735416;
        Wed, 02 Dec 2026 04:15:35 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae65965sm1342496666b.23.2026.12.02.04.15.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 04:15:34 -0800 (PST)
Message-ID: <a37ac054-112f-49bd-b062-3a0c2b2f50a7@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 13:15:32 +0100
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
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261124-b4-pdm_clk_gp_mnd_v2-v3-4-98db26a87500@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Ft6QbGrq c=1 sm=1 tr=0 ts=6b100be9 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=Fd0jXNLfNPL6Mm0AG3wA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0OCBTYWx0ZWRfX1VYLwCkjRG15
 dI9+Ke1hjgJZU5Yq3liwxaxUnIuZl/byuEJfcpP+jgHNsfNWOQXdiKit+Qwt4Cz1EvDkp7Vu0Bl
 qyD2Ur6t4BBTcKZDFl+17d0aii21rjE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0OCBTYWx0ZWRfX0/UXNLLgXKa6
 9wmwflYaJG6QC6KN8D2ddZA5fAbhN/irV4SzNz9wZUD+TkZ4fDvdI5CqHXSbpsTWk8qaHCLJKLb
 qKRWZGk2Ehnz7Cy1KnrcDlIL4POBJR8M0y9yGTde/0oc0ctP2KfFzEx5Ocbe/xIofWNUlb7OqSE
 yTGKkQ36EaqwN6ddsABp89dK/DwrCKdQUFPcgSXiFEEG7QcFybKr9Eg1emwFuQ9n9tmDjCVYAgv
 brdxTByuok2AL20S0R3S0GoO44JAzqLc0F/Z7MPtm98LsZdIjglCXRaBPJs+c8kJhvsYjL7Ur4X
 C3WZCfID+qcJRKWVkfI6Lv6FI6deKzaXqCj/WKt7tIROC2S1nnmAl4EM+y1ymL/GEhhydtpKHpF
 +B+Ef4gaOKBmUkpufOl8SdFBBORDTMQ3k0ZjUQ+CRQhUrH1KfLbqjv5aZIyM5RiLquu8I8HQKHH
 uWHTADi4qS67KxQjE/Q==
X-Proofpoint-ORIG-GUID: itSA4qQrS_4fIRqZESuonFpTnN5BZ5ED
X-Proofpoint-GUID: itSA4qQrS_4fIRqZESuonFpTnN5BZ5ED
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 suspectscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020048

On 11/23/26 8:51 PM, Taniya Das wrote:
> Add PDM XO4 divider clocks and make the PDM XO4 branches propagate rate
> requests to them on QCS615, QCS8300, SA8775P, SC7280, SM8750, and
> Shikra. This lets GP_MND select the supported PDM source clock rates.
> 
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> ---

[...]

> --- a/drivers/clk/qcom/gcc-shikra.c
> +++ b/drivers/clk/qcom/gcc-shikra.c
> @@ -3191,6 +3191,20 @@ static struct clk_branch gcc_pdm_ahb_clk = {
>  	},
>  };
>  
> +static struct clk_regmap_div gcc_pdm_xo4_div_clk_src = {
> +	.reg = 0x20028,
> +	.shift = 0,
> +	.width = 4,

My robot found out that on shikra, the register reference claims the
field is only 2 bits wide

Konrad
