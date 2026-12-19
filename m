Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679757;
	b=iE+AtIBl+/ucsgcwl4DO4PHfhPVLX/FYcxVYl/HAlurywGHk1YJOCyRA5c2qVC4nDAxi
	 xQOSW+PdN0ZzyK9evm/oE1ARAR0rB/OCXR5mCYZ2LhMQCR0NLVu1dwDtCxbmd78ZHv0CL
	 fKO15IBzSdoukbheujvwduO9wS51bdiWGAGGhMNGj2+EuqSsDJ+Rohq9VqqvFo1lmrZ5S
	 Fp3RcpiaheF1LgefBqyaHBWC7Sji3MQovC0ympl4sqXeO7e39WhYHXHR9S67v2JWFUnWi
	 MMuOpptwr7FCW99E23EIBKMHy4xjWEGjJphFCc7qQ1V9BKntmITh4QO2oXiR2eReQIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679757;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gLdRSbqCLXLZobaiiAXIoqdUhPrsvKnqcZnqvULmjmc=;
	b=1MFQv7dfY/oB+vdxZXZ60m3+rr9naMbhKMVi/QhLxDDhWi/Iy+vle3Kn7hfbKVnW1kp4
	 3ZTpKjtYxFCkKxIn9N8NERp8xeuF5eGqDxJDdIB1Te23oY7a6G6xaGIZCvFX0NO+pac5P
	 /vLVp3F/kWd3KtuglWyFVwIyQlQrXkD9IZoQrxVDvv85JD3qe8TnfNBYZOuQbj9wqrtO9
	 Zvt0hRp3GbpnnRI2yTKPoPTG6Vs8IxlX0GtbrG7U7vLQdEBRgOhSn61ty+mcXTgTDj5Np
	 1ckyDLeFk2zrEaEY8RrQJHputCAanSgdFB486Nv7V4ZoPaI/uCRg5lntDtsjbh+I5Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ORqJrWsX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G21PAA7p;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61ECC606A332
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 11:29:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61ECC606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ORqJrWsX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G21PAA7p
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6u7lN427402
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 11:29:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gLdRSbqCLXLZobaiiAXIoqdUhPrsvKnqcZnqvULmjmc=; b=ORqJrWsXXMDaMie0
	kSnPOWeVWuEL0k0e8vcEXDuaiXeYdgW+oR0nAZ3gycR9avy/SxOTKJhKtJTPWpYs
	KEGanJ9apD+pYoMFkDu1+WC6VIPUujB56AiM0Z1RSqM/1RyeXYaa78GOM7NTp+ZQ
	0UFlpZyWh86SEasaHqXW7XU/Dmc2Yk/IoOSA1+fGv22UCU2sjMWdTFiz/tTScGKt
	niEoj4UAG51KYu3o+p77uKBE80ECwbWSBP8eU9n2eJOOGQjhlB3xJss4rXIGKZd6
	BFHdULWkf1zsDRNmpaBD5GRZakagXJvH4lN0wc6JRR7cpkjsuv8HGmqDw4IUp5pC
	ZhGhSg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngvrryyq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 11:29:15 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94e38b1d393so73676285a.0
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 03:29:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797679754; x=1798284554; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gLdRSbqCLXLZobaiiAXIoqdUhPrsvKnqcZnqvULmjmc=;
        b=G21PAA7pU+b4PvsfVNyiQofcX4Hj/UJjiVBaPAqQ8KJnMtJ+VrtHE2M77dfOPCHQlR
         sXIZijEeKowUqi24bdIzqWG2A9Mlcb94lfJEH326rnUTg7MDnRdjE5IrpAigye6cZqNr
         GLO7pAbBz9gy8ZqAw7rfsi5ODrMltL1tpaNZXafPWxZxIuEpEUzXbTfm0wclA4xApFgT
         9pCM5P1n1b5m6lVM9uc5Xzf/UxQzfZdYlMLg1UYlN9TB3+rhAmiPH/MoefD34fE5VcRh
         kl/JJWPu6i1569WOIOodmDwlzVgFqOlfNs6viNTTZDBux3YT6yXMNcCZtNWPl7jzW0pM
         J+XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679754; x=1798284554;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gLdRSbqCLXLZobaiiAXIoqdUhPrsvKnqcZnqvULmjmc=;
        b=SWPGvb2Z2fL/Z+vRTO0RryNQ+5oxhRyeXdtsLhTkuRC9LVAwcMmdDbVK0idVzMN6/v
         WpLLJCy9799w+H+hk+9XUtMxjiV6x90q4rnIeP9NM7SuxyKG3jV1ri7YAZUqb6DolEt8
         CdP0Pe7eFvD/5g/Jh7IV2YpiVGquJm2QI3Ri0N3cqXZVjAtiAGWNQnoZDYj0lgWhLeOu
         JaXpOBUDb7GuUVOgHgHl0td/bbuk8oVjenQ/fmchVz3wXVtzJHcPkFUMqA9pO8mg68La
         kkatKSm1zf9MK7TzbP7FQQZS/lDFPOY7rYAc3yaTLyMahx8aXARrF/WIddodr5cALWX8
         7EUQ==
X-Forwarded-Encrypted: i=1; AL+hErHAR+dFOginYYguCsrG1XmDunTahHUZV+dGXJlCpc/ho55oimeSQWg7piG/812bT7cOH4guWNI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGu6W0JISQRGGHMFVTW9ZIAbwCWRmq80qQeoEEVriHvsQlsQRmY
	szfcH7sSZgMN6cXOoh/4fWBiE+tnh1xguyMeR/dhL1AmehS7aIb1hXPXs1SVutoZoD0VD2GcTfL
	plnSplj+X+5iyB0nW1FF+COVVlNB2DODGx8eDO1c+WWAvCqezRJuXzjoTiF0AQpOTVUM=
X-Gm-Gg: AZFdTZcZauYuq5YrdWAFaLPadxp4tMhNdYjcqeGrluUQ4VZR4Ebgsy9CfOT/WgbFHE7
	AilwyOwWloKjwZOI67DjfcG/B1x94jbMp88wx1+Mj6GZV6TH3A/bvVsfU6pBGWcGOXneRXxHcej
	10TozAa5T1d6fKfXQvl/j85RlTpsj/2FJxnIzcRTruXAQCV4Qcif69V53VkbZi3Hglo3uuwKfGj
	pxa2qCYb/av3u84fTtJVof+QR0WPO6gykIGIyY+bDBPWOHIdTEGeCPF74Bt4Yc15DDNors8ITbm
	824/uatZkmScnZR4cm3uAKJj9nwjHkClzw1PVhMvj3oKxJE+8r+I35t8rjmxb2byjmbzzRiQ9VO
	BgvzXGqqmo2QqHLGOEvAmrICKtSDrLG/EvUyW28fmkD8S3Ke7IbJHr7LZ2i3BgW92u5LLTRbsfO
	UHqwC73g==
X-Received: by 2002:a05:620a:8c96:b0:94c:b836:6ba8 with SMTP id af79cd13be357-951da1e170amr245737985a.0.1797679754517;
        Sat, 19 Dec 2026 03:29:14 -0800 (PST)
X-Received: by 2002:a05:620a:8c96:b0:94c:b836:6ba8 with SMTP id af79cd13be357-951da1e170amr245735985a.0.1797679754139;
        Sat, 19 Dec 2026 03:29:14 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce43f618c5sm357453a12.9.2026.12.19.03.29.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 03:29:12 -0800 (PST)
Message-ID: <274f4eac-9d34-4694-b15a-2229bf58387d@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 12:29:09 +0100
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
Subject: Re: [PATCH v6 3/3] arm64: dts: qcom: talos-evk: enable ethernet node
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Yijie Yang
 <yijie.yang@oss.qualcomm.com>,
        Yijie Yang <quic_yijiyang@quicinc.com>
References: <20261218-qcs615_eth-v6-0-540d2af629e1@oss.qualcomm.com>
 <20261218-qcs615_eth-v6-3-540d2af629e1@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-qcs615_eth-v6-3-540d2af629e1@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfXy19VwB2m5Dae
 es8nRYeGO+9a9YNj7/zmNb5De+S0TjdmIwQo6Cm5LVMAjTqta9Xhhwt9QF1YiaqCJwOcXSnoOv7
 TovTg9cOki3tx9pnTY+/FdzoUaQlKcE4rewsnWVpwZ4/c4YYwqNyduub/N0f+PyRbXC6fPJCwrn
 Dh5i931KlMPSirZzZ7++2WtNBI/NJMR8wHliHv2A7UCBtDMek1bqMP9MPgCzMCyOygPJSqSb/R8
 l8QDrIHvChVuHtJsfFMR6oJaaXKRrzuLjp6L4pkSVSNxOOBpDQQhSTKrtsPw7JHtj/5Iesi61iy
 4Crmq3yjbCgi9FpH05ciSRhnwdCTPMy4ZpZ85UP47WcISXyquPU5WpUGSXxmb7ppvymChfFNKaX
 AJvZkW5S2BRVMwo+6BSkLmd39oN5vS/mtqelTSC4LowcEmlCyn35UYFtM9zjQwhClDtJBCk6GpM
 jmGKPgtdChktA9oopVA==
X-Proofpoint-GUID: p-83lzj67qDwI6PiYWC7AK-vbD9sW4BF
X-Proofpoint-ORIG-GUID: p-83lzj67qDwI6PiYWC7AK-vbD9sW4BF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfX6N36mmJVgODK
 RJfsXbiASxXIFXt9J5/+39sgzfwm5LBYiYbKPMzgN1B4vBxTrSi29UDcup4t8hZrcrbSOCUe+bb
 3my2K/sdjYo6+miuZkmsIGb9giz7pWI=
X-Authority-Analysis: v=2.4 cv=FM2OVOos c=1 sm=1 tr=0 ts=6b266a8b cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=bVJd_MHG0ZOnrdf6twAA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0 spamscore=0
 impostorscore=0 phishscore=0 malwarescore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190045

On 12/18/26 5:52 PM, Mohd Ayaan Anwar wrote:
> Enable the Ethernet node on the Talos EVK board.
> Configure the RGMII PHY, its reset GPIO, and its interrupt.
> 
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
> ---
> Changes since v5:
>  - Move PHY related pinctrl states to the PHY node.
>  - Roughly sort Ethernet pinctrl states by GPIO#.
>  - Use "ethernet-phy-id0022.1620" for the KSZ9031 PHY on this board.
> ---
>  arch/arm64/boot/dts/qcom/talos-evk.dts | 45 ++++++++++++++++++++++++++++++++++
>  1 file changed, 45 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/talos-evk.dts b/arch/arm64/boot/dts/qcom/talos-evk.dts
> index 2ec3710a227a..c95ed55eab6b 100644
> --- a/arch/arm64/boot/dts/qcom/talos-evk.dts
> +++ b/arch/arm64/boot/dts/qcom/talos-evk.dts
> @@ -112,6 +112,35 @@ vreg_v5p0_out: regulator-v5p0-out {
>  	};
>  };
>  
> +&ethernet {
> +	pinctrl-0 = <&ethernet_default>;
> +	pinctrl-names = "default";

Hmm.. my views from patch 2 are challenged :) is there no eth PPS
on this board? Would muxing that pin be wrong in principle?

Konrad
