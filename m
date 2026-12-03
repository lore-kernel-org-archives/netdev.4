Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300873;
	b=pxIkwZ0DywY2W+b8k/Kh+oxUNsLWXRDFA5Ili6W9WnrJRUZ3Fu29ucZlkIJl98rgq1OW
	 HID/3/cl4XAzl5E/PaGluvY2nXGkIoNeOiyEqWHm0pDLveDUOgKAUhrgedL7MgcySc/CO
	 vcVOkdFayBzC5kwPCDjEI4gvuoeNygISU9+cGd86z9RvL4Ypu4Mcvm2pUXqIuURUzaCJV
	 4Nze68+zigSbFJiOPrankS9gtgPYnfpYBtBhM5wdC8nQTtdMwUXMC9UYYSHN+5iyfrMpn
	 jeJWSZRqzmwmyvN9di3BQ0xPImt/xr4lDxbXoFEj1PgWLbQ7vlLZDFlCB3acFGyUU1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300873;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yQT0v5Bvh/JquWbDt5Wj1e3wd/BhZvAkzpBC+RY7lW0=;
	b=RIT7UgfvxDCEp6IxaT/7DAyOSt9hHOCLNncHvaOurQHpXwcHaSH+v3EdGqN4FbxKx0yR
	 wJcswHyZCufqx+jIEhws60PD70uPPJQg6gZ1JtB7AFTaSW/LhLM9EnEC2YTm3K7vYzYne
	 DXXJc/nv9XPzbg4kvK9SR1BJqUbAGqpGMy0CkxsmChnCrRgn+zb5s7j02hlMuSLzrh/08
	 lEkbmsm66DdFSefcyqKKrnsrFatJv6uwRPbHCiulutgU58qZCHdedHWaj4SOW32MMorV1
	 I0grYHV3XFycmJU0tnhhlOtA4wzdhlN/7t4XNMrLm9ez3u4QAqeG3aUZrVAsWwwj3xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="T/MtCr0l";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RP6Lpt8D;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9955D606A32D
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 12:27:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9955D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T/MtCr0l;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RP6Lpt8D
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGR9c2692212
	for <netdev@vger.kernel.org>; Thu, 3 Dec 2026 12:27:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yQT0v5Bvh/JquWbDt5Wj1e3wd/BhZvAkzpBC+RY7lW0=; b=T/MtCr0lDWZvhP/P
	ELwaAquomcfeWRqaXdebPubhqKS8gN/zB1SFj8zyAjxrlWSCqnO/vHi4ml5oy9Na
	pQjMjDNssdcDQMg348+FLfAgRIW7UUGIKnkF9HkdfDPOa0NPLhogf4DpZkOr+Trb
	6AEVSARAOyMmMbmiwFSE+A9cUSrLk8NStdBR3nLc/8DwZe2c6ZqaC0liBXRjPCXI
	tAjpdaZtdA920fW49YDDopaYAGPeDp0Np/lPz/y0tYrG+5u4E4s3kzROwdZmjeHG
	QIYeqQq5ZU7fv8TpZGTjOn1H41+LGYMxmET8Wq2UHe7yIwyo5LdVtXCq7l22dJLe
	69VEaw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb28g9sja-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 12:27:51 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-53635fe2335so21619101cf.3
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 04:27:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796300871; x=1796905671; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yQT0v5Bvh/JquWbDt5Wj1e3wd/BhZvAkzpBC+RY7lW0=;
        b=RP6Lpt8D+2Z7450hF27YHO2AenBjQ1dXM1mJ1nNHVEtMHePPk7/UAUbpR3cmCH9TZH
         PHYuGtdKPy6OSULsmio9YMbHWP5ezFKsETg3HEo6AmrLf7rl6lih+xnbCvtEzoZpe5Do
         Tyt+hLcW3H+7aqDLOL+BVZ7Md7ww8HuKD2nw/xMVl5mM4odskSjR+hyiX2ieB5wFFINw
         3hl4hrckEbuxokdP3yH11y70+qvMWdE8FVDz+GyHbWHNuN2GCRdLqWKCgXi3RVnxxxwf
         0bBng+a+NVxAAaHxZUuHzt/0negSxakq1fJpdGBrEwu1SMLLUt/TdPDHyOnVtwvcwISp
         LUvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300871; x=1796905671;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yQT0v5Bvh/JquWbDt5Wj1e3wd/BhZvAkzpBC+RY7lW0=;
        b=mhiMLY3WhYtpwULqrC49mKzJudM+rnj47UZU3KqyRqQKxUCoysUeWKUY7jYsLAr0Vy
         Iktnu0mJolFtF7eU/w1OglZcYe/C4m+Apq1Ks010kSTULv7BmctdOUgscHwySu3XMJiG
         Poyh+1zDHwJeh32FmrDYnySgy10rCV1iVy/bNG5Lm8mzVvm3K6w4RyuIEx3lxx8LrCiT
         zcfpgH5nMFsI1oUzw2wNorWC/VwndDIjFZCizwG8G0omYE7I1jlj+ehflBDC3Okk5SVc
         qc/sHB06IK1fq1Vw0pEEraDS/cMrd3ZgcIdiM7N2PLqh8m6Q9RChTRfjqcdOL+8NDEpf
         kBUw==
X-Forwarded-Encrypted: i=1; AL+hErGwI57EMVGcPI2SpARofOLDTntpZqBheDVZq4fi+p57yKAEf02KOfRPpmIv76Stc6Y0m4ND1Xo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/e79dAYrsedYMDgswK4wgJb32McCXSXY2COLgnzeTgEj2ulat6
	RXAnUEZQO2YQnRgWMtLHml7bO9lTaqUZqGeE7Ie28KOzH7nDMQcSOgCrH4HLj8ELdSgvD+WXNKZ
	0uUF1XA3DfvNJ7xD9mKPK5/dMhhz+zWioY+1L5lYz8h7ySTtSOjK8ozVTLYw=
X-Gm-Gg: AZFdTZd8o5TKSLHDQzj7+dCTdTNTG5V1K6FeuaKFs+d5t8ju/iqlJTCmgq0bw05D86/
	Sx2rtc50s5lJWZdftUUoau0BuqqIn0zTaSsri9wR7gDL8Z2MCE3pgPyA+cBVOj27oeatt99NpB1
	qvwlXlIRmDxEGSb/1L349JQX5y371sMyRt+QLllZXLmPdgvRgz7JwXW/WkAHnuELJJuHuABlKJb
	VfaZUGbm3a99fepkz0+cyuYydkL91nZShHfTuStSlxDA79edRzfynDZ87wS29a9k1NPo6On63/h
	AqHPBpaXldufuoUQYGJHTMniLdU89nD2TsdhV//cYQ2+pRI6jAEyhpsIS4j86ynxgEAgqm2Q0Oy
	3f7Ckc4AkpJWLHTPb8D2uH5arC0JYEfamFlbDkm8zYNgKv6z0ELwYB8z5tef+061yITDcCQ==
X-Received: by 2002:ac8:664b:0:b0:55d:3211:e2e5 with SMTP id d75a77b69052e-55e2a65ae99mr22663011cf.0.1796300870860;
        Thu, 03 Dec 2026 04:27:50 -0800 (PST)
X-Received: by 2002:ac8:664b:0:b0:55d:3211:e2e5 with SMTP id d75a77b69052e-55e2a65ae99mr22662541cf.0.1796300870413;
        Thu, 03 Dec 2026 04:27:50 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afe85fdsm1481742366b.69.2026.12.03.04.27.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 04:27:49 -0800 (PST)
Message-ID: <5826e50d-d1ce-486f-a3ea-9310ea660b4e@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:27:46 +0100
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
        Karthik S <karthik.s@oss.qualcomm.com>
References: <20261126-monaco-draco-v3-0-0b603afa1328@oss.qualcomm.com>
 <20261126-monaco-draco-v3-3-0b603afa1328@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126-monaco-draco-v3-3-0b603afa1328@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: sMAjLmPMAUy3-grj78bRKE3vdTt6mlC3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfX6ZqYOpUS5rus
 u/TVkWtdnpX9UsJA1MuSto78AZWx6lVEvND4KQTTgJoVyBcOs2iPMjgE+2P6rb0v2/78zWMu/gv
 dDP4cq3u1vq2FgMkkcvBbT/rdXrXJs8yqZlc1nMAx/OAq4NFJDeftOz/XgHh580JrzWHHYimjtD
 25XqdpgfHVOeZ9jYYPeZU9AtdcxLsjaZLzgc/liNBSfEBv/sEbv3BPAc2wxEuFM/2zgDLq16CMO
 ECz0XVoaZzJURr1RZrQhRk1wu3BuRdz+alzor10llrhPdoWHYZCbhx20cKaaQdQtFjRWIFx0jlT
 WYkrxvMhSDe1E464z2rFUAsNoyMgeO2JWu7Iu+CIhfvavEC11K+/ZgXFRXnsZ2gTs0puQV1XUTw
 8Ii3DQQHQgDmg3N3Pn5KgbF+yVMuKwMV2+Z42xjmnQ4xf50SCclfLeoZ3HM71sDWFlz40nxHAY/
 /wYmPXwwvcJqKERZyqA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfX3egDLfEnv9Qr
 W74gLJi55ctjEH8dB/mMPnUCl/vvJF+kd+Ro0XvNuQ5HUtp+4bTo1WP8fo+KdcXtiyhgSif5rG7
 nrdlm8uoEBx1HJdirH8flnLxaHrx658=
X-Proofpoint-GUID: sMAjLmPMAUy3-grj78bRKE3vdTt6mlC3
X-Authority-Analysis: v=2.4 cv=Za+IpcVA c=1 sm=1 tr=0 ts=6b116047 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VZd8OULZ2DkZCbrbEmwA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030049

On 11/26/26 11:34 AM, Faruque Ansari wrote:
> The Monaco Draco EVK pairs the Monaco Draco AC SoM with the Draco
> carrier board. Add its device tree, describing the board-specific
> peripherals layered on top of the SoM:

[...]

> +	sound {
> +		compatible = "qcom,qcs8300-draco-sndcard";
> +		model = "MONACO_DRACO_EVK";
> +		pinctrl-names = "default";
> +		pinctrl-0 = <&mi2s_mclk_a>, <&mi2s2_data0>, <&mi2s2_data1>,
> +			    <&mi2s2_sck>, <&mi2s2_ws>;

property-n
property-names

in this order, file-wide, please

[...]

> +	expander3: gpio@23 {
> +		compatible = "kinetic,kts1622", "ti,tcal6416";
> +		reg = <0x23>;
> +		#gpio-cells = <2>;
> +		gpio-controller;
> +
> +		keye-pwr-en1-hog {
> +			gpio-hog;
> +			gpios = <9 GPIO_ACTIVE_HIGH>;
> +			output-high;
> +			line-name = "keye_pwr_en1";
> +		};

What is happening here?? Why do we need the hogs?

[...]

> +&soc {
> +	lpass_va_macro: codec@33F0000 {
> +		compatible = "qcom,sc7280-lpass-va-macro";
> +		reg = <0 0x33F0000 0 0x1000>;

I am not reviewing this further.

Konrad
