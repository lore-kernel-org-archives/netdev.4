Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806654;
	b=oceB/I5PIhhAUwaISFSwH0YMZNyRVapAipirdHpgp5oRJRr67dDfFZqR8hOE2tm+EPfC
	 ejVlnJkyeQXLAp9grpCi1zPLMCSO6B/clwMFR1rACGdfA3P6S8FGRewG1w830WnsNhDRo
	 0fbZWS2PSGknRD2NqsY2wlCv2FM8ulEjoA2zQWGoIVS1MQffyhECOEFBfwJ+MEjlG/49o
	 aJiP85GY/Vuf66ldUa/10kspNvxydlAFS1Tvaax7VE+Fg3jB4qunarAk8CLiTeBAXH9/y
	 oaBsUXzKmsutOAC7/oXVlLv5pkxQ1XbqSM8Gdy7Trf749HiR3IIFEwPr8NcRXsZYxGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806654;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Dq2yCYfQaq4XiJ2dLNYnMgGM4wjznDx8Lo2P8c+68h0=;
	b=T6V68zQvC+gB+7QQErrzS41A4W1AgTU7Qp1jluu1xC3wHlUekFS+3zXh9lxshX7Y9fMh
	 J8i4hpqqw6cR5sdDNAtRYaPtRwZOXecBq4jwREFy5/MqKlwBV9iD8jxncHiyO2yajdAGv
	 bUbLr7RzQ/XeF/X15IfNE1AwLXM2SAZMkFe7jgBeopFJuyKh2fONFKdzXJyYg/ZxGVeVY
	 06y0qqs8vZA753XO/z3CuU4URa897h2wLhR/eOtyNnlWMDLOOmlvst4fpxYaCbHyFlZJH
	 w0qydrn5CbIN8SWkT56EPeT/QILEjivjXhS6jTx4/sHbQ4fz12j8YR5sUloCbjHHeeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K6u7g2pC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W6X8yYuy;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A8E8606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 08:57:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A8E8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K6u7g2pC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W6X8yYuy
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97a4Ze030928
	for <netdev@vger.kernel.org>; Wed, 9 Dec 2026 08:57:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Dq2yCYfQaq4XiJ2dLNYnMgGM
	4wjznDx8Lo2P8c+68h0=; b=K6u7g2pCWKawdDPFbYta4Phacl5DvJAmmIVEtZHu
	wdGOasGFa0yLM/K1FeymzK0h7B72KZP01x7DXkljkX8BeZLZ7hhkQdlAO6ItFap7
	M4a15T0GASK5FZmGC/5sXdAMoD6B8SnR3x9/Vkcbo4HV8tf23CiiS7iFxt2bjSDK
	xD3tfwHQEgNPMXASNl8/XeLhRro1s/dV4jf059pjKcqlnyKONXG2k33f9pifm6Cz
	OIu6+KF3+Ze0YaSlnTl5zOCpHblZyTc858I78nov6ierk9MEiGMAy6F07Zl10rU7
	4ttHaIeezP4lq+LSE5sWauF5Qggp0vomVaTn8S7RRh3IPw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqbv2ssp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 08:57:33 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e02c0a2a78so125076b3a.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 00:57:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796806653; x=1797411453; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Dq2yCYfQaq4XiJ2dLNYnMgGM4wjznDx8Lo2P8c+68h0=;
        b=W6X8yYuyFt/8e8KX6/NG0dUGHfTYeybz6KE5XeRnPQbYLPq+c8YuzJ1t2IEI0yTUN6
         Plj9Y5Mm5uXl/vOyhdo0948xEJomxthgDz8zR24+RyfmonF8rCvy6Xzxfob+ta+wdCwh
         QgML6uLrkbDyd9jNFKZ/6tEn9bm2LCDapwHeDe/rFV8wvRhK1Z7elH9WKmERPBBia51s
         G65C9RYnmgBxHcHXmm5KFmzO4AuAdWEzZo1+4giRLQhWDSQ2bavuNa6O3bqBg3tr5NuE
         e8q1efq1WQaWvk9QcCthHWIt20e6cHLbukOiwXoViBm7kK18is4q+Xn6RK2nu85/egiX
         uprw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796806653; x=1797411453;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dq2yCYfQaq4XiJ2dLNYnMgGM4wjznDx8Lo2P8c+68h0=;
        b=PbrUfwhtxUF73Z+chII5oRiOSD0PqqC6dgZ7sbnr/v+BKGIir1cbkM0Kyc5jR949FR
         EG5M2BQvJ+Hk096Zi6bIb95uZ9s7tFVujprzvS6tGV8RMvZuT6iZCofOwQRrIDne7IjZ
         heOrGAr1n8zyQ6W0+DX9XyHQ0xvtLXO49ooqKAJ4DgZ+B/nMfEJXgGey91pZS4tIaLPs
         kbbDdmPCJsZSmoW2P00SFX7rJwkrcIYzYss2Db8OIS4nR4R8nLKd3PbPqVurMdGdaMsF
         fP/GPFG93P/jquFDjFwZqfCsSkD+A5s3LxD5ASWaDdbxhdd1q+Ib/uiIrXvuRWTaMZau
         TOpA==
X-Forwarded-Encrypted: i=1; AL+hErEyJp6O0cYPSmHrapvGAWG5YDGe1ReWGoBS4YXBNvCBqwKZcS3PWRKyb/m3dc4LvQIZN6Ce2js=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmVwal5WmjshMp7RwWgcejrVh5gF5GdOW0ncyTppOHXyvVLryp
	kkXVPcD1ebNd4iKlVwyjXpxQ1opXRNQixzibNbKcES83RCpMW8lyWyhHUtCt8l4lt/g7G5RebrC
	hhlddHMmi4Dn/vb4aKFvBUfweEQ+v0HvvuI8Iu6F293St7MOKqd7+XgYcfRU=
X-Gm-Gg: AZFdTZf3JYAVNyDf8+Arka0PpcaWS+n0We12kkzU4BKZ1VQN65mzTSRu1GQmhkbhW9F
	R9iiiNQzZxBlTKvybw2JSKGYya+rVTCpKT5nUZHyj9TX5EwMrysAIJz8+oe1FYDMNdIostR6DoQ
	wgresohidZZnGpEx2/PQT3+HjJXRM6+KaDgYBePsfnw1bd7yyQ2Nw+rqzMVmsjkrV9VWodet51/
	tJZVOmJ4xgmLEA5uQGToIhqzWHdiPFmRtZERKh4jHsnzcMS3/zjIgZeNG8zA1PZlOIrPFRk+7Bx
	pdn9xCL/rCdhlaTiLX/rhs8jZ9zO06HsUN9V1wig8K3RKXfnHZMMs01wfbSH0oetP0/e4oAY9Sm
	/tIM1sgs8vTBT1s9T/4UOzlyGkIr1Ke0AP0o6WN6drfvd7FrPUFJmBoKpJAifwyB2CixoxUqLpy
	yGXnLCviy85gm3r9zpvOyyP1tMo0cOmKuQSbItYdwCZTNLt5ijw8fIbFbQ19XCkXBte21bQLHt/
	yD5h+cpZgRzgWWPCOjggh7OCI8=
X-Received: by 2002:a17:90b:5405:b0:3b7:e56f:2e0d with SMTP id 98e67ed59e1d1-3b87f5fc590mr1486898a91.1.1796806652582;
        Wed, 09 Dec 2026 00:57:32 -0800 (PST)
X-Received: by 2002:a17:90b:5405:b0:3b7:e56f:2e0d with SMTP id 98e67ed59e1d1-3b87f5fc590mr1486859a91.1.1796806652122;
        Wed, 09 Dec 2026 00:57:32 -0800 (PST)
Received: from hu-vishsain-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b882891d32sm1255848a91.1.2026.12.09.00.57.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:57:31 -0800 (PST)
Date: Wed, 9 Dec 2026 14:27:24 +0530
From: Vishnu Saini <vishnu.saini@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Gopikishan Thawre <gopikishan.thawre@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Khalid Faisal Ansari <khalid.ansari@oss.qualcomm.com>,
        Ajinkya Inchure <ainchure@qti.qualcomm.com>,
        Anuj Tripathi <anuj.tripathi@oss.qualcomm.com>,
        Sushrut Shree Trivedi <sushrut.trivedi@oss.qualcomm.com>,
        Wei Deng <wei.deng@oss.qualcomm.com>,
        Karthik S <karthik.s@oss.qualcomm.com>
Subject: Re: [PATCH v4 3/3] arm64: dts: qcom: lemans: Add LeMans Draco EVK
 board
Message-ID: <axkX9BGO93WYlIag@hu-vishsain-blr.qualcomm.com>
References: <20261123-lemans-draco-final-changes-bringup-v4-0-dbfc15cd0883@oss.qualcomm.com>
 <20261123-lemans-draco-final-changes-bringup-v4-3-dbfc15cd0883@oss.qualcomm.com>
 <0741693b-10fb-48b5-ae0f-8df45b66019b@oss.qualcomm.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <0741693b-10fb-48b5-ae0f-8df45b66019b@oss.qualcomm.com>
X-Proofpoint-GUID: 5HB8bT5gLWWgRZbzzzkuJj5TRFykdtfb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX/uM1Zk+gj66d
 Il1TF8JjvrjTnZzgoJbBHCiDI0nlZJKN/5ZuIoFJvXfXunuNVF8+KSyhGz3leq9fYZ0XwtPN4mx
 aHV3oyIugQ/gwN4BTZVpmpCL0ThnXYmu4ek1VDcD/DF2hSF/MajRhkQnLgiPP6NipfyV8QAVAlW
 aE50JQ04TFLrqvEc2jmPFFIvD6+Uy7wD4M8Eym/mGftJlAaCXGYe8BxswByXjl9EmHjgSeLWPJD
 0stla8i8GUjDfaGusyPZh/IrAuhp1FeODvxANNwOAjBRWl4cP1qYE77tEu8Kd/ej8MkvMuSCVWc
 /DIzvbdX0U3vBArt8etyQsWk4GpRznG5eieiC5OcdWuk5TmnJovzSc4d5tn1mSeK+SNUjCfZGQW
 4lsNyg+4KYUdRIwr2A10uDRITwP5+gQxloPKLl9I4Ta7zwMg1RK0YrFO00y+6JncKH3z4ATo+1d
 yeWNM6gQhbgW00ixOHA==
X-Authority-Analysis: v=2.4 cv=G/CJgNk5 c=1 sm=1 tr=0 ts=6b1917fd cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=_V-EUoJA3_w75XqE080A:9 a=CjuIK1q_8ugA:10
 a=OpyuDcXvxspvyRM73sMx:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: 5HB8bT5gLWWgRZbzzzkuJj5TRFykdtfb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX06etl983qoNY
 Wckq/I2BSOpfjfKzWxYPxyIMhzbC+qXm27gdJ6DqtoUntZr1AFjc9AR/Aj3xAZeUJg2WFPnvlDF
 p7J4DCwt1dIrrab5hBottwNKwGbdtNA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 priorityscore=1501 spamscore=0 impostorscore=0
 lowpriorityscore=0 bulkscore=0 phishscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090032

On Mon, Nov 30, 2026 at 12:36:54PM +0100, Konrad Dybcio wrote:
> On 11/23/26 11:53 AM, Gopikishan Thawre wrote:
> > Add the device tree for the LeMans Draco EVK platform which combines
> > the LeMans Draco EVK SoM and Draco carrier board.
> > 
> > This device tree adds board-specific peripheral configuration on top
> > of the SoM, including:
> > 
> > - I2C GPIO expanders (TCA6416/PCA9534) on i2c2 and i2c18
> > - EEPROM with MAC address nvmem layout on i2c18
> > - Native DisplayPort output (DP0-DP3)
> > - Dual Ethernet (ethernet0/ethernet1) with HSGMII PHY over SerDes
> > - ST33HTPM TPM over SPI16
> > - AMC6821 fan controller on i2c4
> > - PCIe0 (connects to NTN3 switch) and PCIe1 (routable to x4 slot
> >   or M.2 M-key depending on dip switch configuration)
> > - M.2 E-key connectivity slot with always-on 3.3V supply, PCIe and
> >   UART graph connections for Wi-Fi/BT via pwrseq-pcie-m2
> > - Audio playback and capture via max98091 codec (Tertiary MI2S) and
> >   VA macro for DMIC capture
> 
> Sashiko has a number of valid concerns
> 
> https://sashiko.dev/#/patchset/20261123-lemans-draco-final-changes-bringup-v4-0-dbfc15cd0883%40oss.qualcomm.com
> 
> On top of  that:
> 
> [...]
> 
> > +&tlmm {
> > +
> > +	dp2_hot_plug_det: dp2-hot-plug-det-state {
> 
> nit: stray line above
stray line after tlmm node will be removed in next revision. 
> > +		pins = "gpio104";
> > +		function = "edp2_hot";
> > +		bias-disable;
> > +	};
> > +
> > +	dp3_hot_plug_det: dp3-hot-plug-det-state {
> > +		pins = "gpio103";
> 
> Please re-sort the TLMM subnodes by their pin index
TLMM subnodes order will be corrected in next revision.
> Konrad
