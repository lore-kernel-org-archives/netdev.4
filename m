Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422119;
	b=PJrlRoylfqAhKBGxNEyMvkv9baDawaBZkJ8xK+tEEKPEjX+JEjJrVVduGYcATThDxSTA
	 GEKbjks1PvgAEvO5lpV9FXaQdKGmJP1ZchbZtWhXOi/b2GnZ1pKOiuyQvHAFAjuEMEsTv
	 QQlayX+5Arw3kW5mH11Wc3XGcPky3AIm6FvgWNCBWUuBUwi3vXdDslkm1wXS3T5rHtQRt
	 lvexbph7yyXAc4gUANz5NENYvl/4owX07oJ1PAjPTY6lAPo9j3HVtjqX1RxacLAJPLYwm
	 Ws8VpWdywX9QWsCv8UpKvnoAUAKcOyKcA0gvZ3RGcSj5Bx4Dk7Y+pxR+dyxKUci7cSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422119;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Ri8SbrHT3vODJ+YppPJpLuxVDRcDl7L1Y7yw1Bb/QZM=;
	b=A+JfX0vbbjAQ05bvqb1ca4KvXcC++5+z72h2f9pGaOjoEfGtYx+wq4zoBI8TsIw5cxT0
	 I8yIGitxTdvfJFIMR0wNlWGbEIWxwfq2wgbXU091RP57jnhdPIc+c2vJupzo+knN1Gxdi
	 0F0Wb7Ihc6KK+auHHGnhN92u4EfQvhw1r3soNko4Fxd6uSeEm86g0n9PTcge8zawWfogU
	 iE425qSslggXiflBoXaqZiYnyNsK4r2nPRHVT9DVwPR6+1BsqRJPvP4F1vM3NM0exho89
	 eyeTjzVJ47nY/jDCB10Xf/iLVsZNqgQthzIYAyLcPFnS0Qcq5TXjhXw/cJBx2TVWjaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h66qhqgW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DQcAFYNG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED846606A324
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 11:55:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED846606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h66qhqgW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DQcAFYNG
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb2gJ1449664
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 11:55:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ri8SbrHT3vODJ+YppPJpLuxVDRcDl7L1Y7yw1Bb/QZM=; b=h66qhqgWzuSY+WgV
	3K/ha9d/w6xgA2Ga/dfozYZWe3N2QSqRx+5bx00CQq5LIwOe9Kop/gEqwdmzciOa
	JY+Ff3MEDswVkgtm04nkbkRH5zTjh0jJG7+WayHRZFYUsR/+CR5Ql6QbCsxPNwlD
	i1c1t/RnnlhvbJw/c636kGT3BRxN8PPz8MYE5X6QIVEhEeJqJ5QOUvMB7A19po4g
	hOSLRI4lPZCeGWiKbQxexLiCpcZdjI6yscc+mlHNtRAmZYgczyPdvpqNGTu80DB7
	Y5xcKZvyL4c81zQdSZXHrtUI/h7oeU76p1zEZnZ9uFTWyg6s0QRJO92onWsLHG/H
	rUw5Wg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse706ue-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 11:55:18 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94a7401e7a7so38182485a.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 03:55:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797422117; x=1798026917; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ri8SbrHT3vODJ+YppPJpLuxVDRcDl7L1Y7yw1Bb/QZM=;
        b=DQcAFYNGj/im9S5MJ8x+a+JetAYm7x0yMvonKN7PP1N2qLu1WNkUXb1FAB9bsaxzQt
         ZK68TVnhBvVOa0qDPLhfu7ERKSzQ7Us9YnCOqBK18OwkTJscmT3eDdV+XYTpH3jUnHGc
         m2GMmbno59daamwot6Gr0Q8lDWMERcIbKsVCTxfHpcBsdcozuUZjZqfE9kbLsA13/zFX
         9ZSTK0bMtBZwZWajaU0kBqmBAwBCijZk3QIzJvWvKSTWFXGmndG8S/rt3NwGz/8ca9eE
         zAvDkkdjCAue5+ClsaE1Jd1wMsC6/UZJGlY5t3aZpCqgXOjfDXLr6lA4yJ68wESxw++t
         GeHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797422117; x=1798026917;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ri8SbrHT3vODJ+YppPJpLuxVDRcDl7L1Y7yw1Bb/QZM=;
        b=j4ApVo0VnnrDLB1GGg/+ZmvIgPT06FX0xAQcxO+VUnbc8bbqyWPYbHp3FmzEq+zyt/
         nan77RCmz9oxIhXsAlo2OuKOxgO+qcPo233t+jKz3brZVcCvTOyKI99tiDD4iKujdaLP
         MomlaVhKpjTIV3P2AvN5+FTEPP/PEj48VLDUvNRzUQ+Me8A5EFhIw4V1mr+Ja0h63jZs
         GcdTdnoUXdPNY0bkKnh1BZOTNB/4bljsIpU3eavcD/uLCj9IdaK0jhecTM1VHQVJDgT3
         o/jzkIZ1rlKW5lKwxk75fcsv2108AuvBtbZZv1uiNzHUmCIJSf2bsfrkwaAGGvpgOBHZ
         2W8Q==
X-Forwarded-Encrypted: i=1; AL+hErEtO6TedpWawFrDmXL6U2EKBJanzt7AMGjuzJ8/vADxjRQDHZLdaoqg+XGs3ADqTkrCIed2QCY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRwS+1VEMHr56dVssICISsZp8GUTwEXR7yLiPYb/9Pfnwf4NF2
	Ij9mjGlXf8Gph4p9dYfO7TlkenHXLuQoKAgbluM+drIbMsCJV7wKtmniF1cxo1hmGxnOrJb2JWC
	pjrZgdYU8v0924XjmWdvfKLu7dNXEUjGI0ZeXEOOAVDSEAkpm8gROCW6mfn4=
X-Gm-Gg: AZFdTZf/3Dkg6mxB4712CIvpvtBTBTYv3hxi3a309GhPJjB17xdkrjHtz3PNdeFWh9u
	LgtKCll82tp9EMhJWwDAAcKRVgWEXOkH6pvTV8Y4STWYl0C9mlRaIYSJUY9yljDwZMLfQFrKpIA
	JqFbqGY0Rq8ts768VQzZ2zFwT9K9Aha3spLkpeTqliu+6pRSOX0qofYTj6eq6F8l7bFUiQYZ5Ok
	p+fhhAqAGOiBuleUtLSfW/8WlIKtk+kzkN1fAqi9zGLnf/VdFDgLHagM2JBegFjl/iNf7FuwyMQ
	SdRQ8iyI+dRyiXoLu9gSDoWi4gNqPAyI+8hA3s9Cl+kM+bh0lT3nRYkx+i6NjSpBwWxfW4EtFRi
	GHZoN1tqCxmB5uWUZSyndNktgc3Q3NShRxPbj/u5NwbH0Lmhzjs3NmV6X4Yh4p/kJp3hSxkqzf6
	ayfAgL5A==
X-Received: by 2002:a05:620a:a8c5:10b0:94a:ff6b:335e with SMTP id af79cd13be357-94d437f4151mr379942585a.2.1797422117208;
        Wed, 16 Dec 2026 03:55:17 -0800 (PST)
X-Received: by 2002:a05:620a:a8c5:10b0:94a:ff6b:335e with SMTP id af79cd13be357-94d437f4151mr379939285a.2.1797422116627;
        Wed, 16 Dec 2026 03:55:16 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d7f8bsm1654724a12.31.2026.12.16.03.55.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:55:15 -0800 (PST)
Message-ID: <c9317bdf-c2e6-42ea-874c-aa7bb989fa46@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:55:12 +0100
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
Subject: Re: [PATCH v3 3/3] arm64: dts: qcom: add Monaco Draco EVK board
To: Karthik S <karthik.s@oss.qualcomm.com>,
        Faruque Ansari <faruque.ansari@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Vishnu Saini <vishnu.saini@oss.qualcomm.com>,
        Khalid Faisal Ansari <khalid.ansari@oss.qualcomm.com>,
        Dipa Mantre <dipa.mantre@oss.qualcomm.com>,
        Sravani Tella <tella@hu-tella-hyd.qualcomm.com>,
        Monish Chunara <monish.chunara@oss.qualcomm.com>,
        Ajinkya Inchure <ainchure@qti.qualcomm.com>
References: <20261126-monaco-draco-v3-0-0b603afa1328@oss.qualcomm.com>
 <20261126-monaco-draco-v3-3-0b603afa1328@oss.qualcomm.com>
 <5826e50d-d1ce-486f-a3ea-9310ea660b4e@oss.qualcomm.com>
 <13afecce-9f5f-498d-b820-9e3ee0546759@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <13afecce-9f5f-498d-b820-9e3ee0546759@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfXy0N6dMqswF7A
 Go0ob2pNlbiOY8gh44j12SFb9nQLREudWPj6JQ4UZmo1Os9yHjnXzVyDRV303A8lsP5p4AOxSW1
 ByD+p8LcqQy2B2Gvm1BtIRM/WIc//Qw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX5vh960KI+D2z
 vOtGtb7Duh4GlQFivxjcGDzPNJaFIwHUAkunUxT764HllAJaGxNGwQX5dtLkMwE4yUttZB0+tkx
 z+2RtIFdm6AG+8ocphMtOwNUUFCDaaDiczgCyrTrE4+BCE33xyQ8Kw9j7oziWL6lbHuV2VNqZEs
 pRUO+aTMPOWXCDwWJ+3GWrOiE+hL5wmTdaho6EEJ+E2IRW9UIuicObD6IZ3bYrgnfaw5zn6cE0q
 5WSFre3K0q0UQuXVdZ8xerMgOFsc5xikZRdYkdO3KvmbsX3ZVp1LRZGJZOXRJ9RM+eiqXRt/33F
 VqswHmKkgAVTyfjpB04LxXO9L/7F/SGM73fclTDNY8Ddgs82sHa0pD7GQqOA2QMfP4QpLF/dXC5
 AzWUKrtmXA6SZxcSNjrQ4bHKIdC0CIdlqQfCsgFN2nDnzxK7p19ctRU4B54Dw6Sv1KyGbpyu33K
 rsaa5pFLWuZwOwllAoQ==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b227c26 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=qgzyzCSUDnQUnFa6LEMA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: cT1LdbKtDHuqiJxtB405RgDuR79fiEK-
X-Proofpoint-GUID: cT1LdbKtDHuqiJxtB405RgDuR79fiEK-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160047

On 12/15/26 12:11 PM, Karthik S wrote:
> 
> 
> On 12/3/2026 5:57 PM, Konrad Dybcio wrote:
> 
> Hi Konrad,
> 
>> [...]
>>
>>> +    sound {
>>> +        compatible = "qcom,qcs8300-draco-sndcard";
>>> +        model = "MONACO_DRACO_EVK";
>>> +        pinctrl-names = "default";
>>> +        pinctrl-0 = <&mi2s_mclk_a>, <&mi2s2_data0>, <&mi2s2_data1>,
>>> +                <&mi2s2_sck>, <&mi2s2_ws>;
>> property-n
>> property-names
>>
>> in this order, file-wide, please
> 
> sure will fix order as mentioned above, across the file
> 
>>
>> [...]
>>
>>> +&soc {
>>> +    lpass_va_macro: codec@33F0000 {
>>> +        compatible = "qcom,sc7280-lpass-va-macro";
>>> +        reg = <0 0x33F0000 0 0x1000>;
>> I am not reviewing this further.
> 
> codec@33F0000 will be changed to codec@33f0000
> [reg = <0 0x33F0000 0 0x1000>] will be fixed to use 0x0
> lpass_tlmm node will also be fixed to referencially redefine rather then overwrite

No, you missed the point. a board DT must not define hardware that
belongs to the SoC - that belongs in monaco.dtsi. The board DT
should only enable (and perhaps add some specific wiring).

+ you must use a SoC-specific compatible. If the hardware is
perfectly identical between kodiak and monaco (which I doubt it
is), you still need to introduce a fallback compatible in
dt-bindings

Konrad
