Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679708;
	b=OJOWWhqBqW74wowfF1w9AyB8TFXAEhMeiNe5uUSsJAe+EsUBvQYupTRMTZRKClfZn2AM
	 lxPi9MEHWyZepSGVMfHCUM80ptK0HEyGWgslg/32/vHRzZW0sdxtG4gAVJCfxvTlKw+2U
	 ztYh+LAHz8iPZXGDmjRw2iYKGdWvv0x84fjKoKgG4wViYbpOuhKKJCAUfnAami80vSerc
	 tBrORefghoJA34ubcrNGXUVPhxkxIQ8sG1bz0dxaEGZCcJhH9mLFx/oLqnZ0PVB6NuqXw
	 Bewmx9s8HqSdpOdfFxheVJYtGZMo1YruHUfwqEC7FDtMA/3D0FVU401WN0DC9G7AMCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679708;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eHuH4YBgbYHtZtx5o6H1t2R+4egENlPcJ0dGjFfPGm4=;
	b=AwWhg8CfnizXrvD7XqgIDqh46+ffhOneQY7q/wuucR2nb49bCIzbkngGN1MAU9iFBm5J
	 ugcY01ntB5zXifFNXhUny/rUpbHf8DSYh9kZW8sdnPqR+t0NVoknr4oNAnzQGtF7V5Iqs
	 wooEMvINYvqEkHVsIwDQb62Vl2J/EXUPPt7/P5B9XEyrH/8JBR8boKJMPq5/w9CGPutGF
	 m6xse6q6YrHh89CLsNxSB+hYSuiYqKFagziWRIl5JEj1XsORLDy1tkNDerItb2OWzjrmA
	 J2SGm4XxMFhpvwJcAktyf42FdDjeXrDDxtPtK90s8rrbNr4V/Z7VQCPAXHdQQAx4Z3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Ma92/27V";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cUuKUpmG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAE9A606A33F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 11:28:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAE9A606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ma92/27V;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cUuKUpmG
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6u2YZ2071729
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 11:28:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eHuH4YBgbYHtZtx5o6H1t2R+4egENlPcJ0dGjFfPGm4=; b=Ma92/27V3T47MIwB
	qR3gZAU2jCBjbg1HrglRpCKpQUG+7lZJ9BqAhRlD4JOIn/2sQjn/f3ti1UU2frnX
	it5BsxqJZLZCR5e+PurZdat+r7u5xIa3bS19/8uZUCcazCI3VK4g2sghrsTQktPZ
	rqA28FCn3MYz1j0oaU+raKjFv7ttETJTQbnakgqxFWy0fAv7y0huDr55Q7b1eENX
	M9Vzyf4dZtQHyA/u54kvrWXI5VJk4g6bEBt0vHck11ez7/HXBOy7fLpDKbKqgfdI
	nQq/7RU6C/u1wAOb+yG42hgtufsICrvVh7nbNEnC27NtKZaeYII6zIW4Ls3C3jfw
	iUz/hQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk3k0n73-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 11:28:27 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-560625bfc31so1679401cf.3
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 03:28:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797679706; x=1798284506; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eHuH4YBgbYHtZtx5o6H1t2R+4egENlPcJ0dGjFfPGm4=;
        b=cUuKUpmGRld+gx+hYGklGJHgj4apiBYBQfz4gpOM0ySORjJ/nCgr5JRDD53Y/zzox0
         yNSuxnCRmRY69xXrCqoquthfjgWGDh4/9Jsm0L0dXLegQrMymC/6GZrGXpbV9Tq3jqjN
         carwmbNsf7yhqhfRww98Dj2fCuQL+3k+H2uqJhpXRMy8p3ShpljrMlRbufAo9VlRlW6F
         tptdG1us/4zgqTfExSEBXuDNB6DRbPj5evUfY8GmmKivBAlpS5JL1hkaRYVnExbZ0EnD
         YI6bvyx6W+NSEjZBaWK5KPjr+V4nPS4dHGLkRWALrsmkI+tkRv/k2bAVccyRXLnVT6mp
         JwYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679706; x=1798284506;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eHuH4YBgbYHtZtx5o6H1t2R+4egENlPcJ0dGjFfPGm4=;
        b=RpYpEd084sc8htK3ctMK7co2Af1iNXpVkiXIbr3GeonEPOKdLMMMUZX6u6REsWvU+5
         EjWJQp61Hlm1MEK4oC1l0N5/mFjK7t9PBXN031fOOpmHY2CquaF/PdTfjIH2KgOlTTY0
         9itScJUkNPVD4KhAfkt5Yemniv3Gz5fcS7V1rsHoLwhoigllW8YfHsPyCI7wDkLPmgJr
         U2sBKAocWpfL9SK/tivR9n2CS61D0glPvV/9qbi4zE+CZH0exbMov/3V5YQoSlIzNSkQ
         Nf5P09/nBI8CPxh334XPGRkJXQk4MkR61FWx8xYJjHNh/OeHfuR1cKuOfRfo+17yKLg5
         P+Hg==
X-Forwarded-Encrypted: i=1; AL+hErEiknmrC8SpE1PwL2gf4gqDfScAHW69DwFeX0DB+DCHdunGq5kZ9HOtw3l7mXyaZ+VdixvgcgQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDPYbGTEaaNmF5w0+m/fnRZnX3d14hNkPaP78SLkV7lcDLS0og
	V2clhUi4k6SndEYkpgSE6XaDMdDroCBX32eEqX7W5mKZ7TEqERlExx/BN6IRUSHpN4Cnr3vqvKA
	KB0ON1WC3aG7oyOBS0kTXcwxxYTty+6FGjjtj0qIpbsFb9sIrGhX+Ce1LV12VBzFA4hA=
X-Gm-Gg: AZFdTZfOfGkYadpiQWeMX2owNRl7Bz+n238I1MWUngcMTVtwfh+E5EFP/+MzkMo6jET
	oX9vNI8NtH5ZP2rVQScY3RGNk8PMH/dz7QFXD2s0/eIuwi0+KfV8yXRHJaS6urOXNngn+TScKJq
	6905H1IoB0hpccuf0oFVqQEO0+mec0fTZFpm4GWMwinaRsNUUdQKrEm1s/IiT92ZcStupWSoaPl
	r/nNgwHSwZYlr5d1G8ec1ebppbWYB1b2HakPHHnIpVyd8NALyT+d86AJNJpjKKbS/1EaE8a/gIR
	vSdDsZ3LsrbHP1U16v1qDG4vl0x+pPUG2uHO6yEo85+EL26e7KACFFsiBCOq+IuFgmeMkqp8eyC
	d3e/v2sTO7R403VK8FHdWGKV0wPJDmG7cNbKifGLmtHcfa+fO9kDPY4pDRO4sl/sHC3WIAQBVR0
	fLBczb2g==
X-Received: by 2002:a05:622a:a290:b0:560:370d:1426 with SMTP id d75a77b69052e-56072e3d0d0mr465341cf.3.1797679706031;
        Sat, 19 Dec 2026 03:28:26 -0800 (PST)
X-Received: by 2002:a05:622a:a290:b0:560:370d:1426 with SMTP id d75a77b69052e-56072e3d0d0mr465041cf.3.1797679705537;
        Sat, 19 Dec 2026 03:28:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm33612566b.81.2026.12.19.03.28.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 03:28:23 -0800 (PST)
Message-ID: <e16b5512-6016-4d13-8f60-a76539cd5423@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 12:28:21 +0100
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
Subject: Re: [PATCH v6 2/3] arm64: dts: qcom: qcs615-ride: enable ethernet
 node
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
 <20261218-qcs615_eth-v6-2-540d2af629e1@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-qcs615_eth-v6-2-540d2af629e1@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfX1RZGhZPFYapR
 Q4x/ENG1wntG30/HiwyBRfeAxnx0k/p0ECd3QoOPubkdaB56gu9D3jYdNJVF5lCXBhSX+CD6/x1
 xopG/zIqoNvMJ9P3w0gD4M7RgTIOvNY=
X-Authority-Analysis: v=2.4 cv=c7Q+0h9l c=1 sm=1 tr=0 ts=6b266a5b cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=huH24_qh7wdzIttrZqgA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-ORIG-GUID: ou7X3_PUm035coOkBKqEENtN5OfcMtVA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfX2JUTH+CbXMc5
 Er9HXePej++/dy6Iw0MQZGcGoyrTKJXWF9ncRl8GtaHyBXBG9xEcmrlJiASZxTjlLQPoboA/7OL
 2SV35d8usgVDQ2W7MrfqfL/d7fRLUiiFT7ibUQOD19ysNyhR+s+OEatAivLqPTjZtc9Og2eFV7g
 8VySlWVh783yKsQyZYNURr4+2g5lTBgeiLivgGLll4Buu+GxmdJNHzZ9sv1LGjPXeV0Pn2bMiPs
 fId9na4NPjl2a2uymUfXONrlxZUhmxCIfeolqEkp8E/qV67YoWtqLU8RU4P37z649QgdzUyMf+0
 epl9Ra2Yi7BWrc05ih3EJ560EnExTdwNkfKVod0SH/ShQAxr8fwy3yNF2jyYwc8pMXHhFE4mxNY
 pun8az1hBo8ryXHBRZw5aR/JFV3cUs4cej7i3qXBKaec/7ixPmjNF3cU+bb01XzQJ3QTpVrxKQu
 72v6q7Og3+NcgQFbAQw==
X-Proofpoint-GUID: ou7X3_PUm035coOkBKqEENtN5OfcMtVA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190045

On 12/18/26 5:52 PM, Mohd Ayaan Anwar wrote:
> From: Yijie Yang <quic_yijiyang@quicinc.com>
> 
> Enable the Ethernet node on the QCS615 Ride board.
> Configure the RGMII PHY and the board-specific interrupt, reset and PPS
> pins.
> 
> Signed-off-by: Yijie Yang <quic_yijiyang@quicinc.com>
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
> ---

[...]

> +&ethernet {
> +	pinctrl-0 = <&ethernet_default>, <&ethernet_pps>;
> +	pinctrl-names = "default";

This can (and should) now live in the SoC DTSI - the PPS pin is
fixed-function and there's only a single correct assignment for when
ethernet is enabled, so no board should diverge in my understanding,
whereas the PHY setup may differ (but it's now contained in the per-
device PHY subnode)

with that:

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

