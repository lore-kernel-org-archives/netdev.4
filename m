Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038620;
	b=wtNaRDOlYlq4pdShQzjlNx+tP9VFG6IW6lr89wRROm9VRVFcgOQhwIXIWhy6/H8kJIxz
	 7UaJbHkbG3zCKDKcpYR7sOFW3o6bJIS0F/lb8EWVPX26X4bz9hUuIXzMldq9wqOrMX2Pg
	 0Q38ZcEJ0nPkchf+1J1dTgphhKbwkqqh8Q1SRz5BpsXsqQMx5cBlqlAWMhQTlOdQmBX5q
	 gBb9My04gVRk2uLaAbeNojZBxK9h5WqDtVVF0xAuxATXDNCrEsfuNIzAqTCbbJGotGnIE
	 ZQ2OrfXc3qk5sXSuE2eHiiO34yGPHFG3nj26anc0ovgnLy4CMMCagHB3fv5OJVeBasQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038620;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VDdMKWdOVMvbxWXpvGR+CB8QB4zxEcrDU4P2NfVaTwU=;
	b=YVcGtIE/9MCuzy9tE6AgHfQzGe2xn0yeJRCGxgeBvdbP1r8oGurge6oG6HTKckBA+YfG
	 CLlYqMFvJ1uodE8cUx6oH0Etr6S+2db98nbQsNCd2aSlK6jejIdtsEoKATvaRT35v7H+p
	 IPYEYc6peXyQvhv3l94icBpCjvp4oHQrKyCtQZ1QjH2bpeOCG35P4k/M/AdYTFM0GZeuB
	 tLM3I0DOZijxD7Gx3JsGotBGEn7IYsJgsvetG7HCPizfn6PPkGFDnusjri1ecaffgcEFd
	 nMXLPh+40KeH8zwLodJ/h42685Ysmzgzftpuubj1tSK+05O/ZikRiJ5GHNX25WXZzaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YKIKjD3M;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gl0GpRb8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5062A606A335
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 11:37:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5062A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YKIKjD3M;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gl0GpRb8
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9XfWu3935114
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 11:36:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VDdMKWdOVMvbxWXpvGR+CB8QB4zxEcrDU4P2NfVaTwU=; b=YKIKjD3MkjLu4pDT
	CoQ8fNMDIBP/bVwhmLaYKdkiJp7kRjx7hznXpR5tH/+zlfFch1q8W3PvNaoiX/6b
	DwMHnufemkbLrpzBz35iDKIS+SwnZf2bgyWtA8LFq6dxBec9058pmEuNQwAYl+4D
	LI2zkz6L2enGs1rfTeidqyYHTLl3P5KqR7iGbYnDr4Usw9B5fnRAg+6vWp/lwHq2
	AUC79EIYJFCw6OPz1Rht955nbHP8tkND7Lk7HIo2M1LrF4DuP0lYyEYh7fENPTe5
	S2MPBZzEPeA7EDgqhCHbD9n/twTPOuW2h9+GePMeeoKgLPWBvdwW4PNs0NJt7HFf
	rswjqg==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j8skyjkgp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 11:36:58 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-9212f132d16so12118236d6.0
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 03:36:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796038618; x=1796643418; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VDdMKWdOVMvbxWXpvGR+CB8QB4zxEcrDU4P2NfVaTwU=;
        b=gl0GpRb85oFDcgRFWRAFkQs16JByksuGWfnEIe0NiC31Y/y+ML/qHx4/KVIKAdWUMY
         CMJpVb5lyF6QtzigubEDjFlMgWfV0j018qF2Zi/QsUWfp33nc2ebX1F0/jBzj7p5fu/6
         LX6vQRFHBJ1Mqci8Ckfn4uxy8tZRrbA3XJT+k8PMYdD4yBxvzlths32gc2uxSHciYVN+
         bcGlTakVu6R8ZQ2y5DxXy6/0Ps9VFB3KjleA76+iJB2yKA7B/8Wgw8VlWnETEjLX+UEg
         mH8EQgiSZgiCSkSZJaZziLMqB8QUmzzlTIQDvp1oK7U1hKmSHvYXUiCbuYfclz7CxQIp
         NmVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796038618; x=1796643418;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VDdMKWdOVMvbxWXpvGR+CB8QB4zxEcrDU4P2NfVaTwU=;
        b=0XsdYi1vxcAypt4aamPh86dTnUkP0RCCoV8ULftrqMoSz0KHYm9iX/tB1D/B7M6Tkl
         odsjFRjrWTUsn9WZIPLgmNjA+QVLVKFI7Ev0+/krtYa28NdErpo3MZd+14k+1147jvtm
         cxkwJNyemXEEthxcDUHgpGY7b4iWKqiJQT07bWKZ+ZZNW4UhqPVOiAft1l+NXPr/lvMf
         78p4TdNnY5Es6PUUQpuLs89f1QtdnTxWmxIpBldMVdJ0hVzls2A7Hj8d16gbxvZc7I58
         RwpAUVs5KPt1wj4TEFdNR3DwEdarVW48OyZMKYzL+px1vpyXJgWY7DW+lB4Fyw63gf76
         d8Ag==
X-Forwarded-Encrypted: i=1; AL+hErG33x6SSxBrwnLOjVEpqEm4bfwW6LAL3ec9JYpLfwhvwpVcFNTFnly6wVcCDLv3jIfdxM9gWd4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9qoLm5U8IoxH1aTjuzsUKtu1ZueNFRgx/+CDqHj+Gx6Z+KPq/7
	MqIYsExL7drMbBXCmiW+aqAvmPto1mBhvOWUzsz1Ne4jmLlTVdNPwzHSDq7VlXr+iqG6scBY4BO
	vTW6cWQhtYgsRKUkOG8Z1w1Dbl4MUJlQmEiwxjNNk5EDIEAZrVD183hIK7sE=
X-Gm-Gg: AZFdTZfKOR5mydpOKZOjtJ41GBN+g3fEsB+ke7GDVLRtkpHdNMRTjtzAuLagK0Ld2cB
	gt4BDz5b76HI6XirnVSbUemJZMz5H/OWKfedtYcCaWpEetEG8TlAIAeQyCOlkwK2lGUuuRMUjq1
	NpyGA72F1RMdg+CoYT11QfZ5sXslRZIeUFTRKBPQQyMduoYIQ3rvpPRwJXlod8FDwjPUPNl0d1r
	cpujmopXR9diTuYoRuKce68hKpZdF7i2qqEzGC45whEpYQ4Zw3uraSXwriR1cYtsfgLpXw6s58V
	9Ntv2srx6/UMEwMO/gkQxkLt+OuUD8kaSnf0Re7VP5UbicBUs2mT1KC//R9CY0FdfoT4OyX7kJv
	ntqa2fjD25wEwjEAwI55BgTuoSqy9gHUBKzeRblvaHnqd5XZVeYW+AlRwAa/Ai14kkcTjfaw=
X-Received: by 2002:a05:620a:864c:20b0:949:728b:51f with SMTP id af79cd13be357-949bab797a6mr5580342485a.6.1796038618234;
        Mon, 30 Nov 2026 03:36:58 -0800 (PST)
X-Received: by 2002:a05:620a:864c:20b0:949:728b:51f with SMTP id af79cd13be357-949bab797a6mr5580338885a.6.1796038617800;
        Mon, 30 Nov 2026 03:36:57 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afec08asm1151066366b.73.2026.11.30.03.36.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 03:36:57 -0800 (PST)
Message-ID: <0741693b-10fb-48b5-ae0f-8df45b66019b@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:36:54 +0100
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
Subject: Re: [PATCH v4 3/3] arm64: dts: qcom: lemans: Add LeMans Draco EVK
 board
To: Gopikishan Thawre <gopikishan.thawre@oss.qualcomm.com>,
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
        Ajinkya Inchure <ainchure@qti.qualcomm.com>,
        Anuj Tripathi <anuj.tripathi@oss.qualcomm.com>,
        Sushrut Shree Trivedi <sushrut.trivedi@oss.qualcomm.com>,
        Wei Deng <wei.deng@oss.qualcomm.com>,
        Karthik S <karthik.s@oss.qualcomm.com>
References: <20261123-lemans-draco-final-changes-bringup-v4-0-dbfc15cd0883@oss.qualcomm.com>
 <20261123-lemans-draco-final-changes-bringup-v4-3-dbfc15cd0883@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261123-lemans-draco-final-changes-bringup-v4-3-dbfc15cd0883@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0NiBTYWx0ZWRfX/Zg2YRzS1VSL
 Prn9rhyd9nT7JMDKG/dm8Gz5Xm9Wn4dbrgu3MVyVG7nnxQ2IcvoYz5LRC8RnvkQMLJcIO1hulUA
 tDigber/HbzRFK3d04kCvEAurog3e2SZ5fDxs4/9iPAOOBd58ijdZEXtSk3ag4ZSlqoawtwh2gr
 rpI+fBXxHyAVM5CSQQig1mpOTHMSDVvquJ5wrot5Ikqs/o8O1gZZhiTfdxOITiUVZTescNzMQcT
 aVUMg0cLIfIRKlftVHvVqyMRzjMalZZsRDOz5FwfYMPXlLUbtNE4CRuGgINtBOvbx4rhQuLpBLr
 rTj5DQdRzWgPSjnGgtLw5xM/r/gbEPEY0Kp3b2PCVAq/K+inDw7uxWGLsgounEcr25vEmQzcoNj
 N+8hMvremMciMYXgLXAlQiRSrxhdDemQS329ELwO8we2yUsLeuhIswwwJnF2Ju4szQLflZhGfU/
 UsYuL3i01x+z4BktUcQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0NiBTYWx0ZWRfX27Qfv7KDhgZX
 daAU/CEY3cAZzhFJtv6Z4Lnai/5+7PIC4xQniKFLcURAbhFbRIwqNYYAuXfsZlZ/5RugafqrwpU
 zWFjPm7Wv9oiEAnRYhMCPSBSyiFWNHc=
X-Proofpoint-ORIG-GUID: y-aHgaJPSMUb5IpszTjc7mRiaGTzLalh
X-Proofpoint-GUID: y-aHgaJPSMUb5IpszTjc7mRiaGTzLalh
X-Authority-Analysis: v=2.4 cv=Ie4Symqa c=1 sm=1 tr=0 ts=6b0d5fda cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=b-ZlFl6x7f7n35tazmcA:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 suspectscore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300046

On 11/23/26 11:53 AM, Gopikishan Thawre wrote:
> Add the device tree for the LeMans Draco EVK platform which combines
> the LeMans Draco EVK SoM and Draco carrier board.
> 
> This device tree adds board-specific peripheral configuration on top
> of the SoM, including:
> 
> - I2C GPIO expanders (TCA6416/PCA9534) on i2c2 and i2c18
> - EEPROM with MAC address nvmem layout on i2c18
> - Native DisplayPort output (DP0-DP3)
> - Dual Ethernet (ethernet0/ethernet1) with HSGMII PHY over SerDes
> - ST33HTPM TPM over SPI16
> - AMC6821 fan controller on i2c4
> - PCIe0 (connects to NTN3 switch) and PCIe1 (routable to x4 slot
>   or M.2 M-key depending on dip switch configuration)
> - M.2 E-key connectivity slot with always-on 3.3V supply, PCIe and
>   UART graph connections for Wi-Fi/BT via pwrseq-pcie-m2
> - Audio playback and capture via max98091 codec (Tertiary MI2S) and
>   VA macro for DMIC capture

Sashiko has a number of valid concerns

https://sashiko.dev/#/patchset/20261123-lemans-draco-final-changes-bringup-v4-0-dbfc15cd0883%40oss.qualcomm.com

On top of  that:

[...]

> +&tlmm {
> +
> +	dp2_hot_plug_det: dp2-hot-plug-det-state {

nit: stray line above

> +		pins = "gpio104";
> +		function = "edp2_hot";
> +		bias-disable;
> +	};
> +
> +	dp3_hot_plug_det: dp3-hot-plug-det-state {
> +		pins = "gpio103";

Please re-sort the TLMM subnodes by their pin index

Konrad
