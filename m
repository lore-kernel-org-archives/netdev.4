Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797933558;
	b=eYAdPyEVZtMNzNAb7ktNE0Am94viYttf47Hks5n3X+XTZmw2ln8SAfD8p+dS0huHAzNf
	 dp3lGz2Vt8IqrP1LizKydH1WZNu6alMIkj021P9vK/4/hE9XInJeKcXHF/Dbvz1r8tJwC
	 GJc5c+7aNOfvWA40a1O5fQUHGhCTxi1X/S6Cw//2RfprQtHd4Dr5SYxV57Zv8hjjlEwFU
	 lClNNVBGPL8VEV8NVYb4TkVgdIQ++/jt8pQWMad8NOKlielJ9ELz+hz7K9WqdpWucllzP
	 0lvc95uoPHqc09nD8aoPuKQ89bsJFFmC/Pk5zdNWV9yS5UWrJ6zr9w+iOoY4htuk8qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933558;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=QeWdJ+umtoVe9MnglHnSIu/xXOQ/cL994X4kPbHMKzQ=;
	b=DWktxh4eydWkrk57sAKcQDytwYe42uosZpiKg/XWsGTsPpFnUzbasWUqwtk8FSRTLzde
	 JFgBIIiOxwXUAJ7E/3LoRU9D2BpHbFud+y25Vz09vEeAe3r1pBIzsxzIpHPOCt2seGrNR
	 S1hf16JOF2UoEpHADMwAstxg9UJXWmzEFzWT6GxpypIVVjZmsVt+9DFLCwSR2zXntSDY9
	 lM6fGhwsW27JamSuA3wVfZjLiJ/qm90KXak80H7FyXFlp1OXXVouRvj5COo99QiutScAc
	 G8xVb2j7wp+CWNQ7nGBTJE/Ds60hCLZ5oFvpgI/thYUwmqEFBP9GsA1+vzue1nuA8hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CMdqZ17r;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YauNXTbd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57832606A684
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 09:59:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57832606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CMdqZ17r;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YauNXTbd
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BKsj3260018
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 09:59:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QeWdJ+umtoVe9MnglHnSIu/xXOQ/cL994X4kPbHMKzQ=; b=CMdqZ17rRRsHVpah
	PE4QrtafyVv3EEtR0k90h6xHSo7yucbXXuMRhj1cYGR7350yC+J/KjxQXn9577uq
	Hy9WqjYCzUZrUU/10qEwNo2IOABEz5pn4yr+Q4luMF41+6VYjnFoUT3BqvzOhhid
	pjo84/D5XCsKbk8njSzXuhFRIBQ0/fVJEd846vIVXPJjPqO2m9uv/7kZdORcK5Nq
	iVZ1ipBew0/q7olxZR6JwGKY4Mls4MsbLnGqjBOCKbNmD2pqTUaRsbsrsJQvqtFq
	UhPtLwzVnyeUO702yHtx7vUDl+EsaIZEDDmUoUByttfjd/rkLhgLSo/U08seDNm/
	oAwfJA==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbuga8p2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 09:59:17 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5d5f0e191so381727c88.0
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 01:59:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797933557; x=1798538357; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QeWdJ+umtoVe9MnglHnSIu/xXOQ/cL994X4kPbHMKzQ=;
        b=YauNXTbdznApa+zyF+SNzucD4fTQ96qV63VTfZD10/WRqokF3sGS6zoOZrGnUIZ4hi
         2WvEXDddqpluJrcV13kaZwf2vEHkqSTD0s0wuU9NkEX/WgEadwTpqiP2hOa8XnXi7PVS
         CqyHGs/905Lcw0DK+BZZCoB5+o1uWlIZjSMRnRf0W8NU8WTxxOwylY0bYVDDRCFgEfth
         +JaBf9Hrz1fKgNUeEVBZSThXflO8mGXaqELGsqPJmfpCDX8kSC7HFSjB0Hz6dh82ax43
         IKloK4/mXJowpXfdYSA4BrdwJCSymlJj2KrVfBZAJXRyUfcQPaymVSPQIRRscfnS1Mck
         /c+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797933557; x=1798538357;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QeWdJ+umtoVe9MnglHnSIu/xXOQ/cL994X4kPbHMKzQ=;
        b=GUNmAeq7DLk/bAxuA6NHsGzRgKxSQAVIVa2BNqsRGdGsG+QrzSm+vglo7kIel10IxR
         624aOdzKHnLMHIeBKqI4ynKV76IsReJvvrhPxAn4mxK+pcVKwLh1lifp65rz2tgf9ANs
         NayBKP98U0KpvcSCf3lEKk2roPAT6o9vucciKSA1R5RCakFWIx/xOfptsOjfNuLVXShX
         fWRgXrf8bEV9j76zkGO53+KkLJaWSR2MvlWEmOMhAX0vH1ZKoqqmtCiKKuM+wpvrmOxN
         EoJ/KQ6FQEcDenclPsYD/0w0CC87t3JB37gFdGJD8EYnDh042FOZH007NmDO/809Rgqs
         ckZg==
X-Forwarded-Encrypted: i=1; AL+hErEDdV4KqyvHm0M8r/HjN4CXrDXzwC/yk5alKQ80etqU6RpWiivY0b/MGDfHtwQC9bk52uQZEDw=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3irxLjxs4jYDSBYBfc09igQP4YR6g2zSUT5QJNoYGpvB4dHZG
	UExnihQDEDHkiWm1wUqMlVUIa4o5V3KgAS+iRFcg5YiWvmqAxQdxC+7x4M609Ye+vNiOfoYrsYb
	shCLvu6qo2yT2pk8TmL7QQxs23PJHX7O4UuzSA0TjG3hryoFR57lFJ2c+3w==
X-Gm-Gg: AZFdTZd32v7AnJbtdA1o9mfpdyNWMEsEUSXYZ36WrRBZ9KAiPXTf7ydZDTIRBTyBRgz
	xADrTlnFDzDu+K0/xdBQlhzmW8/NI1UhNutOPkgimrYKwA3f3kG350MrcsvLffBb1jCT1RZqasT
	0a75Zt1ZFim8hg1wfdf4q70a7B4RNgW7K7BvNPgsnvT3JLBWyFldsGoSdygjxY1pGvmAmjuGXNp
	meIkkCV39eWQAB4WYPDeRD9r6PCOAw4Scg0BAUfmyZ8rvM+lAvORgDuSC2wL0UbMgRdHtJm7VV3
	uDBQAN8pgmoLVXM9ZF6fMmutH+WKFv5XilJJvmk0cpDdgiwolUTHGpJcDVu2A/zKsgeNDhujX1e
	HHTEs4BKUFbNl6FUVFsVqrRaqBcCgaYfZ0ZWhYYoZ0sDkDINv6l+Cvtr9KwTGZQHpWt/oT7y37+
	GhvP+gkTHCKsQB
X-Received: by 2002:a05:7023:e53:20b0:1c4:6b9b:82fc with SMTP id a92af1059eb24-1c9b96cd61fmr1394866c88.32.1797933556774;
        Tue, 22 Dec 2026 01:59:16 -0800 (PST)
X-Received: by 2002:a05:7023:e53:20b0:1c4:6b9b:82fc with SMTP id a92af1059eb24-1c9b96cd61fmr1394833c88.32.1797933556155;
        Tue, 22 Dec 2026 01:59:16 -0800 (PST)
Received: from [192.168.1.9] ([183.83.141.68])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm31537634c88.14.2026.12.22.01.59.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 01:59:15 -0800 (PST)
Message-ID: <52a31537-4625-4f75-bf7a-676873dee95e@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 15:29:08 +0530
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
From: Faruque Ansari <faruque.ansari@oss.qualcomm.com>
Subject: Re: [PATCH v3 2/3] arm64: dts: qcom: add Monaco Draco AC SoM
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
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
        Ajinkya Inchure <ainchure@qti.qualcomm.com>,
        Kishor Buchi <kbuchi@qti.qualcomm.com>
References: <20261126-monaco-draco-v3-0-0b603afa1328@oss.qualcomm.com>
 <20261126-monaco-draco-v3-2-0b603afa1328@oss.qualcomm.com>
 <48b1e361-abb5-467a-a9d9-1bd70d923c3d@oss.qualcomm.com>
 <3e69ddec-b96f-4c3d-b299-c92bfc1bb645@oss.qualcomm.com>
 <a813a0f9-080b-44f7-b9c6-7d4b5474db76@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <a813a0f9-080b-44f7-b9c6-7d4b5474db76@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: wGofMq7RA5t6mhnlxSxLGj41TzaSvI0g
X-Proofpoint-ORIG-GUID: wGofMq7RA5t6mhnlxSxLGj41TzaSvI0g
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMyBTYWx0ZWRfX6t+KOsb81/I5
 rNS3H1HM7NaD7LuQIAHSv1jDCApqKmsH8c2w7MSW2hq1JM/1Prn495js9sOXOJkaqA7kSlvn9b4
 3DWIdkI2UIoZQ3O1ymG5nO9lkHg2meg=
X-Authority-Analysis: v=2.4 cv=R4KWitRX c=1 sm=1 tr=0 ts=6b2a49f5 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=hswsA6fJItMrYz/mdkBbDQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=wyrbVMBTnxhzxqbEHcAA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMyBTYWx0ZWRfXxCgMJ/G9eSvG
 oVjDWkaLRcYirH3p5n0NfgX/PKvhJ1xT73LCCTQFBnPc7E5OMSr9gjN+FOVM7ymNZJossJkHdUo
 hfVENCr68911TpiiS1QXbDEVXmEQC3QzYDD/3xCT/vvsMKpXZgEgCj7OH6oI76ipGwXgj3E9FU6
 qPjmUhI1OCpsWKa36bwCeHBWDppVYQKl/Krbj+Y3aweuzUlPwvTq1wVN69zWBCBGbKyQsTw3iud
 7lkiYTrZAigoblZGXa1Ng8xlVcxrlUNVOdKbk304Yx40LqfzJok4XJtfwHc+v91S+S16aHrdI+n
 xEykZ+Sf1glXTY+CQI5f2tYltBMmStp0uO7zjORBTpBIioe+4o6F1SIszUfjW8bXrCRp2L7xBgV
 efo3R6MmXusC1EwzzjdSSa+VLitYP6AJWFKEZFczekFqGaMmb0WDxLApC9ErVUI6yRUyATwrShh
 Y93UZomz06uR7VToXzg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 phishscore=0
 adultscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220023


Hi Konrad,
On 16-12-2026 05:22 pm, Konrad Dybcio wrote:
> 12/10/26 7:53 AM, Faruque Ansari wrote:
>> Hi Konrad,
>>
>> On 03-12-2026 05:55 pm, Konrad Dybcio wrote:
>>> On 11/26/26 11:34 AM, Faruque Ansari wrote:
>>>> Introduce the device tree for the QCS8300-based Monaco Draco AC
>>>> SoM. The Monaco Draco AC SoM is a compact compute module integrating
>>>> the QCS8300 SoC, two PMM8654AU PMICs, eMMC, UFS storage, an Adreno
>>>> 623 GPU, USB and UART interfaces, designed to mount on carrier
>>>> boards.
>>>>
>>>> The initial SoM device tree includes basic support for:
>>>>
>>>>    - RPMH regulators for two PMM8654AU PMICs
>>>>    - QUP firmware paths (qupv3_id_0/1)
>>>>    - Remoteproc instances (ADSP, CDSP, GPDSP) with firmware paths
>>>>    - Console UART (uart7, serial0) and secondary UART (uart6, serial2)
>>>>    - eMMC storage
>>>>    - UFS storage
>>>>    - USB1 in peripheral mode with HS PHY and QMP SuperSpeed PHY, and USB2
>>>>      with HS PHY
>>> Why does the SoM DTSI limit the mode to peripheral? And what happened
>>> to USB0?
>> Thanks for the review.
>>
>> There's no usb_0 on this SoC. QCS8300 instantiates only two DWC3
>> controllers — usb_1 (usb@a600000, SuperSpeed-capable) and usb_2
>> (usb@a400000, high-speed only) — both defined in the SoC dtsi
>> (monaco.dtsi), with the numbering starting at 1 as on the existing
>> qcs8300 SoC DTSI. "USB1 and USB2" therefore covers both
>> controllers the SoC exposes, nothing was dropped.
> Got it.
> 
> What about the other question?
> 

Port's mode is determined by usb-role-switch (and, on the EVK, the 
CYPD6229 Type-C PD controller).

Thanks,
Faruque Ansari

