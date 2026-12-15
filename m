Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333122;
	b=Uy7gOTMevLtAm/tdD+nTCK3R0dVpbXoKRl5mKush/pG/7HlvNqub1rm91Hy4f/+zGPag
	 dx8E7eBU2dExKblSN8czKnZgZAVMRySxivWA1JUYXE9sBTkIonD4zVvgI68Z+1GeRe0xz
	 k9A+OH8TQxkLmB+YBtCEViT5lSaDWhYSr5Qaf7qUpTxLWwHPuJUIQ531J2ILf0M2b4NN1
	 YgyIP489Jq2GiXo1VuJjJaLPl9kOe6eCKXkNc38qO6SAwPMyld4TrzkQ7J9F4u7Mla278
	 h9tSDnZr4VdJjh84dy8qeBdliMEqG5DIp7dzBx4yp79hkfrh93aAcHC8pJz1EtC6lcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333122;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hfj2mKfdWQRsd+BTjpDGWZCLYsO2nfiaH3yxA58Xoxc=;
	b=oq1R9DoLwZyUdMmHQYxoaNv4gDNVbd/V7Codzu2mZ+cmMJDh+mdtnXT8eoNh0jLItuFm
	 vA5KSz0QJP8KJnTnRUnIfCAHRBCfH0PRmpu8w2sqENEZJP/ba/fjgRxWWUZ5su3JOk3HU
	 1tRPTbTpEIgSBL0qZX+sWc+Q+1+xVNT7A8jrVAmeQ5eyt5v++e9YL3OTUtZBhU379DXwl
	 FsoJL/pq0kj6lOza9mbPBVlYEYI/9wiXP1okhXfY/7JZVf/RsWUSx0X1F0ObTe0iP6O77
	 84Nig9BRCQltLlo/JOuPqA9wg860BsUpZ/ol8o74pLVO/ksp5j5qI+Cns5JP6+mgWQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pwyWdwvS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=epq95FEL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12110606A31F
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 11:12:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12110606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pwyWdwvS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=epq95FEL
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFA3uPE1465427
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 11:12:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hfj2mKfdWQRsd+BTjpDGWZCLYsO2nfiaH3yxA58Xoxc=; b=pwyWdwvSLBxO+imX
	3LextkUd18Sm5NswVXkTPGP1+eg6XwVJUp76Yyi+XlxzYlco/5n6ltlaVrKiIlcV
	nlDDsWfZwVsSPyAdFGw4W/ofSslORJEr+mhAYmJVQtD9Rgk63bkLWLQoPYz427y3
	Mnx00AcIGV37cY4tO5W2Hu+ylM4KuMPKcr/shsd9+kg6+eYTetbVfw2TNB5ixJAJ
	UMuM98RjoehHEPpm1Q4hDFj1icPe9m2QCpKo2agAi27YfCrwhAYxbMGqIdY586rO
	mojrxU4fjInumluPDI1MddrH9xmKK2CVRqj7dnB1g5nfS9l1EFz84zD0cFiLUiO3
	7k/unA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy41jdk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 11:12:01 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b5c5797c3eso667040a91.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 03:12:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797333121; x=1797937921; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hfj2mKfdWQRsd+BTjpDGWZCLYsO2nfiaH3yxA58Xoxc=;
        b=epq95FEL/HXcql9ReMkIqMk4pOg4wOBjt7BeKany0feSftHegV/RXVodFHfpAv69Sk
         kzJZ7SBDD4tnbKC9nqHebmPmYCuhHSkJ0H8qmFw0P6C1tRHpGswEG23ZwUzV0vRmxgQ4
         2tf+0LBWgf5wTAN+UvWsojL06sGZRgWXQ6jGSU8Ye4jI1OIfEg2lGAfHp5+oDanNT9PC
         gG9CQwrSmbYcgoqPX+aaJu+6eCxn8uovSaf2uKsdJoBANMlzJidT2vGxxuy81uNyvIcz
         Nqu/g3dwxyYcvtBUDoDWojM44VznXMWq2UGxqjV9zdv4M7PclwX1PQSJJ+IhR3FpV9kC
         vvYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797333121; x=1797937921;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hfj2mKfdWQRsd+BTjpDGWZCLYsO2nfiaH3yxA58Xoxc=;
        b=Ww9IuGYF99Uz1nzSka34/sIvM9D8hrRPvH4ljhADGYgMSRAunfgIQ3nQiZMsIl92dK
         xughSInmyI6Ze81GPad18xk19bveHptoc9tcYDD+q98AM9jAyFrcW5BaIwUsiHUG6CuL
         Qisf2+ZWoWRiIrMDBH86QyJ1CDl3QhTdr6yVZJKnYm7sOdpvCsRB7vy1oXQnaxfuZNAL
         yz3L6qQ8huzdrrF5/Aoc+dC49QO2W/aksmAy9cqO7E/jjXO10lPwwrQRuQXXbL7+LljW
         uroyowq1Sq8eMqTyJ4oDxPCGl0fIgPlUSAY2ADf7z20oVntYQDt62Jy0L5/D102C1q4a
         Y7gA==
X-Forwarded-Encrypted: i=1; AL+hErEZiNSOhMPESOkKhAYBI4LwbrXarnEplXVNxcqKmE9TvVYaa3zVLBIpOSkKkHjrSvAyfbZvPCs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPeWPWSJ2LHLtrI4olK5gHcUSeYIrcOTw8x3mJs7jyfjKzFp8x
	unm2/6BrXKkKT9z6NDsrbH8PG+mWhzgDSxtdmbYyPvQw00RTDf96wsMv8voQJMfruRNLgKIRliE
	WQF4JkwOJB1aEvfqX/iLp03ew8pQFjXfAxyIqSqZV9wVVbnz+Ujz9PZjg/pQ=
X-Gm-Gg: AZFdTZerRUfQ2OrTAvtrM/MDvYMceuRNjMVYz5g0rgCpokfIS4QSrDlCUCOXCPaCQbB
	FeuBx252x7QOSvCsDPzrnuWyXXUhspb06TouwMLGlOSLlHBbIrNKY/CmCXl7AgAgui00mQdcVKd
	X8NXhXMsfP5bIgMoPa8M3rTFUxWpiuCJAurpMQe8H1cW2k6WeYCwwOMI9gVo/WPTDaBG2cOp3dd
	/E7A1YtPVcqdDFfJhXUmjPyzWmd34AeRz+EhDVsxNDGEC0QHQ+wiM43MX6S/xRbx4i99a69Mrvn
	X8n57L946pdp5P9L9BqnxQfGPqgQai87RtxznEJV636UaKdj/PEBseacEhk0p186csUZVW9hNqq
	3f3mDLbZAnsLm1OWRbABNdN1gasEvqyFfjQcsmQTmLgdPXJk+n3UH/oIPJfshLC1WO79STqmn0w
	==
X-Received: by 2002:a17:90b:5810:b0:3b4:6094:2f9e with SMTP id 98e67ed59e1d1-3b9313d49b4mr1851181a91.46.1797333120638;
        Tue, 15 Dec 2026 03:12:00 -0800 (PST)
X-Received: by 2002:a17:90b:5810:b0:3b4:6094:2f9e with SMTP id 98e67ed59e1d1-3b9313d49b4mr1851161a91.46.1797333120169;
        Tue, 15 Dec 2026 03:12:00 -0800 (PST)
Received: from [10.219.2.244] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4ccbsm3490719a91.8.2026.12.15.03.11.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 03:11:59 -0800 (PST)
Message-ID: <13afecce-9f5f-498d-b820-9e3ee0546759@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:41:53 +0530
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
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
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
Content-Language: en-US
From: Karthik S <karthik.s@oss.qualcomm.com>
In-Reply-To: <5826e50d-d1ce-486f-a3ea-9310ea660b4e@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b212081 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=k-VbekUVBQB-toTUry4A:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: nOo722hNvW8mx-JCPRTTXi21rRuYCK2q
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NCBTYWx0ZWRfX6/vJy8rjGS09
 UAxCX780zBmHFQItnRtKXQTk2cMU7+7oXwS6uS73cLo+H26yQ4Pxd5GmgGplwy/KkevYqPMgqc5
 q84A4LqpFthesKeEnaWjPKaavAbACzYf+jNId28y+zshXscCeMc9DJRLjO9+JkFLwu2aFz5Ggj7
 cpib2YtC6PncNf9FRBzF5ke+bAiNtja/qtX299bC6HbcAxosIsk/8TeOY+kjgfePe9m3T+bUWmY
 wzRRzyQhJn75QKAM/iihLJ/zzyDnE2L1yIA9AlHqgOiJWMhbotauJ/Gk+rBBJlf51K24Ix1ImAA
 V3wD7LwKFkQQI0UC/VIG4Zn2h9PysPnjNmNdT1J5kc5WZpRi+gQ6JwibOzONOyxEmhHN5aLcMyl
 YUc/pTv6mwAiaibTN18Dz1w9hERPruFEdmwOysTLU5T4DuWA/gmfeNh+zQxtb8QeJEOkFikv4v3
 Z4Bmqp9U2WIc2oC+tCA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NCBTYWx0ZWRfX7caMEiRrmEKx
 BdFJ0iDw8TxF8fm4AVbPZMrQhUPIpRAFcfKjd9yNuwErz3M+TAjM6gkXUljRBo9elcKPNuOElUR
 QYm2AMT15+lL9Gen9LGnSe1q5wA28jU=
X-Proofpoint-GUID: nOo722hNvW8mx-JCPRTTXi21rRuYCK2q
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150044



On 12/3/2026 5:57 PM, Konrad Dybcio wrote:

Hi Konrad,

> [...]
> 
>> +	sound {
>> +		compatible = "qcom,qcs8300-draco-sndcard";
>> +		model = "MONACO_DRACO_EVK";
>> +		pinctrl-names = "default";
>> +		pinctrl-0 = <&mi2s_mclk_a>, <&mi2s2_data0>, <&mi2s2_data1>,
>> +			    <&mi2s2_sck>, <&mi2s2_ws>;
> property-n
> property-names
> 
> in this order, file-wide, please

sure will fix order as mentioned above, across the file

> 
> [...]
> 
>> +&soc {
>> +	lpass_va_macro: codec@33F0000 {
>> +		compatible = "qcom,sc7280-lpass-va-macro";
>> +		reg = <0 0x33F0000 0 0x1000>;
> I am not reviewing this further.

codec@33F0000 will be changed to codec@33f0000
[reg = <0 0x33F0000 0 0x1000>] will be fixed to use 0x0
lpass_tlmm node will also be fixed to referencially redefine rather then 
overwrite

Thanks
Karthik S
