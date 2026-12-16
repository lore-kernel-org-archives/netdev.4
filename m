Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421969;
	b=DzVUaMElKWopt222baU2UkkvBmQRNj3CBdVUtyetklHBZ3ILpYvA932qAaZjdMdtzXTO
	 PJCMxDzs4zWb9b1CWIHHmAvNCfpLWUVABkOuMbROJ+22oJaL9pSVDFVdUc+8haT58Z0sZ
	 mLD3uSVV+9Gwwn2onW+9NLxC4dcRvkcN11OnR4KwviI1eCqA+50IWZU9FY7pFPzmoJf95
	 zTQFmX7/BNp0uaKZtPbneTYX6RkqvRA+/91Ou59hqAssOHmGfFMFuuQ0y30SvrcZ8Hj4+
	 cl31NoU3JIO46FdKkzJ+eVRVlFAW8oy6grou6V5vHYjYkzMnV185R7H2vHIFTpy1tdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421969;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iaKYoBOC+onYjjRnz7Rrx9I1ElDWaUiZTcISb5L6dDU=;
	b=HdOrHV99axsb8sHj5QVnGdgc2GT7zrhuQDxp8bxGoiQJkqDjYX2hH/bo/R/yZYZNYdX4
	 jm+kN8tI28YnjccmqWvC+WpBV+CvG6CAwr3kjNPPLD+NVGgC+4zcVgLfTCjxYDxlXY9f8
	 C8nVEA9ttEX8VbhkXGl+rCFE/t5fHSe8NmHc9ZpS7yo9Ylj2CjMpYk0oD5AkXL+ReByWi
	 yIAo08zA8EUcbsswv/233WAC5kO3E6Csf4DQ8seuGOE5HMrUsU98G6obpoUy6xG40bZx3
	 ZVmUpb1Vv6zM9EyXLQ9NPQVWOi9g5kZdZMV9YsDEWeMjeA0CR6JALYLF2Zrk63sMJNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I+TKAmKF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g7I36opH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46C57606A321
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 11:52:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46C57606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I+TKAmKF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g7I36opH
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbDkA088768
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 11:52:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iaKYoBOC+onYjjRnz7Rrx9I1ElDWaUiZTcISb5L6dDU=; b=I+TKAmKFyGBLSqz+
	PCeZ2Hyk/ovYVyCXo3G9+5F3ngcgeJMoFcUvzZP+3IzSX3XnMNnjhesmEB7Yv+nA
	quXY6K3buWJ9ex+/xZOyCjFa53FwFOF+jco8wqHv2YW8jS/Mg61CTQzj+aoIhCB1
	V6UKmj/45hfa05aXcN+pWvzkyjVnLxgvuHk43/on8xc9oUzS4g57ViSeT7gIizc5
	A/kGHuIIQAPIj82Ym46ozTOyNsHlTxs17GA9WSbvLNgTui0y57dXu5badKlEnxbB
	R+3AVF0qHqgJUuHQrnUVR7UsN195FlgA3V4+QF33tUK07s/iyamBSZILcRPSd49A
	N5cDyA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs2g3q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 11:52:48 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-56033a7dc23so2310181cf.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 03:52:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797421967; x=1798026767; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iaKYoBOC+onYjjRnz7Rrx9I1ElDWaUiZTcISb5L6dDU=;
        b=g7I36opHX/d1GQZLvW/Danjs0dC0wnlyKcGsDaEg6UuIbSYCfzzIKczohrzIyvueO5
         BYJ+f8SCnVnlJGD9I2u6nuxuuYbXQ8ueg5zhbn2hp7/s3Ut94XDC+488Jz4QMCmkSiNH
         gXQYaatPyB80IfAU3bk0AcVvjaXk1WB+1V9OlxnqobfVD4eXGoCYsdAjUq7H0oVDdbX8
         Q7FYuPs082Yx5x3OOFvAtAUqNuIbC1q52EFabzbstPIzo+a3e5GdwZhdPT3y1mhKSR3o
         xRcE/QEjEZ8hTD2Wh2XUSxoKoryyGPxiA+QEFlSSCQJeLheyIAhlmVbAiZu3DrFNAblb
         /PTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797421967; x=1798026767;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iaKYoBOC+onYjjRnz7Rrx9I1ElDWaUiZTcISb5L6dDU=;
        b=IWyaAn6TtW3cd+lx1B7XaJu57jDT4yitRNZd8LTh1fGHmdvXSdN/4PMIPkAdxfEuv9
         KhgZF5/+zXpRFXNlk+gZeGFSNrrktSA6CoYnU5FN515X3rIAMnspQnwwdJU8UhNNiHqV
         rhKS2MJh+PcPlOMvynoZVCYKmjy+tM+BhAmTlfa4CAMepkDXu6axr320/8Uu1y8OLF1Z
         xj7WAncGokwniEPBHnaMwCfkxzDtDVJTGGrrw7gGln6T2sSrXHRLyH2mSJm0cg6rwrEZ
         TRh2epQGhUNF9NrDNTQHWnQ0QRHtnf71FB+nH4G5SBmx0n74Tf+2ioCQzYJhSqfTlHgK
         /olg==
X-Forwarded-Encrypted: i=1; AL+hErFirf3BWMEBfvJt+jRuOYiugJJkMXQw7YF5OKNpgRiQnBvOzP9y+qejCeVID/12nR9GEZclfwM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3RDJHRRlsO4O1dKiGoyuQexsR0uXWUXjO5SdhB40wcrJDpoY1
	a+WsGzjz27JbtyKuinTMP5ciGNtrVGoafwXu6hIB0WqF4sMPKkM2EgmXjuKGa1uc1Up+VDJ2x08
	ydD0KqiXm8VgxfcGlGemsOlvFfMGkxV/HAhRawNFKMeyMWI7qbmqUaGXvcKk=
X-Gm-Gg: AZFdTZf0NLeXDNZFADJQONnYiCcvKMV0iusG+EutANNrkLiMFP9jhL0eBOnnW4Dbfzc
	SPlCEDVMDPFRL+eglEXqqVqolDIYnC/K7+bXRnbbCKFdG0GIVV045V3cUXh4BeBXle3MX1WG/9U
	sPuUaAfgay9eINLU3dk5m4SfjJK1/dga2Zl4hILNZkT8YrP9XwUfMCgtladu3pzil6qk+c3Zuc5
	4lB0fBrlkCk9mYZKZPGi7DUD2+dVskWPfpO3ebwz9Og6FI31A8e3iHyMz+eLHyzSFSlrcWvKc1W
	IBAwBtd3ufIXST6U930LdICZ6dSxO0H1UCn+cajMmy7EtDzvyxW1crdhPXrABCwl0+xRKP9djSU
	D1CNQw33NmlEzu2Eti3XFR9mbKXE0Pq5jr5c3kWdJ4b8m3ItahD6KGEVnRh/eXT81azCZmsGzOS
	7fZ9VHxQ==
X-Received: by 2002:a05:622a:4d8a:b0:55f:142a:f097 with SMTP id d75a77b69052e-5603dd0d5efmr56652011cf.2.1797421967396;
        Wed, 16 Dec 2026 03:52:47 -0800 (PST)
X-Received: by 2002:a05:622a:4d8a:b0:55f:142a:f097 with SMTP id d75a77b69052e-5603dd0d5efmr56651431cf.2.1797421966772;
        Wed, 16 Dec 2026 03:52:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805651f22sm1801650a12.8.2026.12.16.03.52.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:52:45 -0800 (PST)
Message-ID: <a813a0f9-080b-44f7-b9c6-7d4b5474db76@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:52:42 +0100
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
Subject: Re: [PATCH v3 2/3] arm64: dts: qcom: add Monaco Draco AC SoM
To: Faruque Ansari <faruque.ansari@oss.qualcomm.com>,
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
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <3e69ddec-b96f-4c3d-b299-c92bfc1bb645@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b227b90 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=OAvgZSiY35_3xJJdquQA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: HDBNTHGHn44ekhnD6sH_PKJI5s3iIfke
X-Proofpoint-GUID: HDBNTHGHn44ekhnD6sH_PKJI5s3iIfke
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX4wuoMKzT1tMl
 iOVDCksmPYau3CwUfWKJt0aV75yVPek5gLdupyOkOS0FuBAZ5HJEdXLtk4FxMRv9LxNZljtR1R3
 LG2FXiLYKJk0vWaWMIIysN3s5gEhCBI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX0wyWI59zaSMd
 yYpEcDDeiX7IjXb1FJDwZhUtJ/FvJ+T/YktDPOxmpjUssYV0x/76byH0HJoADMadrF8OJFHjfCx
 CeBKrR/jKdcAC8nXxyUoF1WtEKQf1VBnPGbqLD/jwBh9lnrK8RU5GaqueUxlB3LB5At0pQ8wF6H
 DC5dukTSoPQFDc6MVpJ5UhAtqnGbLjlsZSuah2PMSI4L39bR+kokFcv+FpfhHiYqu1yr1kOhxmV
 k6O2Vsau2KuE4CXDqy+9VwVu2BTT5Fa3LXQTBTn3uP/GJpe/2rGnfBdFkeD1a1yha4R5E8j/SAd
 J+F+ssu3hAn6AKDZzoPQKjH+G5aGMZ8UhXva8JFP1qxC3MjC+qLwLyfjI2AylAG75eF4KGq4+h1
 jMo0M+XHKrxpRe2rEkPr57e4xIS0b1Z0Lmg6M/NxlxlwyNqcl0656ej2YS0QWcN1vje0qKH1abi
 s73cDGfYugYAmXJ5/Gg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160047

On 12/10/26 7:53 AM, Faruque Ansari wrote:
> Hi Konrad,
> 
> On 03-12-2026 05:55 pm, Konrad Dybcio wrote:
>> On 11/26/26 11:34 AM, Faruque Ansari wrote:
>>> Introduce the device tree for the QCS8300-based Monaco Draco AC
>>> SoM. The Monaco Draco AC SoM is a compact compute module integrating
>>> the QCS8300 SoC, two PMM8654AU PMICs, eMMC, UFS storage, an Adreno
>>> 623 GPU, USB and UART interfaces, designed to mount on carrier
>>> boards.
>>>
>>> The initial SoM device tree includes basic support for:
>>>
>>>   - RPMH regulators for two PMM8654AU PMICs
>>>   - QUP firmware paths (qupv3_id_0/1)
>>>   - Remoteproc instances (ADSP, CDSP, GPDSP) with firmware paths
>>>   - Console UART (uart7, serial0) and secondary UART (uart6, serial2)
>>>   - eMMC storage
>>>   - UFS storage
>>>   - USB1 in peripheral mode with HS PHY and QMP SuperSpeed PHY, and USB2
>>>     with HS PHY
>>
>> Why does the SoM DTSI limit the mode to peripheral? And what happened
>> to USB0?
> 
> Thanks for the review.
> 
> There's no usb_0 on this SoC. QCS8300 instantiates only two DWC3
> controllers — usb_1 (usb@a600000, SuperSpeed-capable) and usb_2
> (usb@a400000, high-speed only) — both defined in the SoC dtsi
> (monaco.dtsi), with the numbering starting at 1 as on the existing
> qcs8300 SoC DTSI. "USB1 and USB2" therefore covers both
> controllers the SoC exposes, nothing was dropped.

Got it.

What about the other question?

Konrad
