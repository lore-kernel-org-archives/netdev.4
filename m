Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300726;
	b=z3crwBnU65iHuxBENRMbFRvl5rQC/8fPFKuDOsJZnkuilccJs8zffvgX1onxOxzZLFef
	 VNGdurTjIl7K2T4WKhwyn2EOw0LFxNoWMS4fVqwoXZltV1k31dCiALz7ZoeLAUCJlRfkC
	 GTpUHoVrRYSwDvGqnvdF+vg2vShdx109X473e8sa+MmWGx8eO3CmN54N2kdqwV18bZsrl
	 iJwO2QLXHOKseSi+9ACkeRNw94xyyaQw3XDHQWkkvPvPVoPRqgVmyrPNImUnyguDufY7g
	 oOP7LXQF4ROCcUw/umsn/PCXg+T2/2qtl66xc0hLD1Tx8jr6v+Ol1SjxY5JRgoSbEdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300726;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/oLTqnC8Z641p9ExjLt6Hc/fKKVkK2XTy1eosL8um58=;
	b=zSx+KK7jMICLmL0jj17hjCzJ8KctliN6PoIM592X+lNBm4zZ3FpOmYPahRm/+N75C0Hp
	 rJvo1pzr2ZXGicJmnyDSNas4dgcYJPbX/eg5D+Q413lcKGZwMfccxgyuCO8fn90oxBsou
	 TAKrudOqCkKgHymRYYVdA0Rt1QezxDWK6HpWclWj9ovgnH9laJh3xQD7Tf31BLg6yshBA
	 anOgRFTkCHvbKWooOovsAHox4SOKSau8fqxcjE6pgs43sVcdD00cVrpQ7fBUtVm4pxblU
	 fbtrskz2hWn0tEFnSHfQWX0+NSHVgivTJEbFxDs1C8L6FXxMGyH9Zs91dXaFN9CIcbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cAuNPv41;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hxL1KPHa;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8CD9606A330
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 12:25:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8CD9606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cAuNPv41;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hxL1KPHa
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGS9F2692246
	for <netdev@vger.kernel.org>; Thu, 3 Dec 2026 12:25:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/oLTqnC8Z641p9ExjLt6Hc/fKKVkK2XTy1eosL8um58=; b=cAuNPv41xA2zI27S
	2H0BvUa/xCSZ3nSY1J/e0873ocJRRUWPt0yxPpxAbstbaIG4IIxFDiqkZp5B/oJq
	pwOv3g6YzzL2AvZ+GiXDofpipUR6iEEL5YtRLPhNLu223eJP4LSE+sLMwM2q1Psb
	VnLWHn3NXLCS8upB59B4YQUQwIijlwZsQuvhUN1mOMPQxzHIEmYglzVz0OiTi+ba
	g+75o6ZDuFqStrXFh6DtYQ2IOx0rgwc0lLXUC9RXleK43teq9tptGV8bQKqjkAJH
	UF1tO1xkm6B+IcrDS6A37xA7XX3LvQr/CaWS/A9FVtFfRcWrMwOMNOHZJK0bo61K
	IyhwVw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb28g9s8u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 12:25:25 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53657d237ddso22801601cf.2
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 04:25:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796300724; x=1796905524; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/oLTqnC8Z641p9ExjLt6Hc/fKKVkK2XTy1eosL8um58=;
        b=hxL1KPHaQYo/xCoucboZbimO1lYl2B2N62BSATDT9AV01hLhClntjyHXo96OqeJsF9
         t69WbMeDUs6EmntJjz0ua29IvEy8C4a/sVOcdvXdX0LyfOFRn8dNYR0o7OcJxVJf5wvW
         m8sze4XiLVHpaBvXoKYIXvp1HP6ocA2f/YKYVPw1EfKuwYCDqIWI5fvqjETx6gMCdy1j
         TDwME5R07k8+3GZZJtXRs2gJ+J+eKt/JK4xjBrDeGdaIQQiD7sx20txUP2pWaQUElJXD
         ASrgF0OzxEK+OWuLfCsQ5qBxe2ZhIlHR4vOXUaXR6L3x8YqsubTFrC1IAqrrBvUdmCZG
         klNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300724; x=1796905524;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/oLTqnC8Z641p9ExjLt6Hc/fKKVkK2XTy1eosL8um58=;
        b=c774lzGMD0cACLmcFb9JNo8Tb8yqtSU9rbkqRxMwmlORvqTwtH1xA93WHLaO/BK/fh
         1cGtMCmh1KCr/0nSOZWZGOB0RbsgRbb8nt55M5poSoLoFsJyh2Zcp2AGnb+VQYHcLIeT
         d4xdhQtgmZ7S9lzYX5oKXIWOr38KyvURAC0wkcrqFFmJUljQEqsrJA3dEWHy4MIu3QcA
         Hb260M4cJyZXgiv29hJSY9sckluEvbLlP25DkhvzmfqZkogvZRjDhzivBrVFk1p96GXQ
         QyccZphEilZTjbRgSYB/dXoAPqbZcwfJdeOzuIT1TnLo8vLcNaq5q0NRcb++QWjqQZrc
         k0mA==
X-Forwarded-Encrypted: i=1; AL+hErEICqvtcGWORcJ4/iOKELb7Ia4KmUGXeqAViopuwWyj48iGR2LBavRzh+URMBs1zae0NEMPlqs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8yMwD0b1+p9YUEd1ZG4CqZclvgYkKuwJTjGJ8XWi+3yWY5/uPy
	H0hLwL3SdXnkICDEVRWnvtfWVxY1z3Es5o6JwodBB9zEVx7M8esX7h3fP2bGurLb6ZfM2nhdlN4
	P/+b6Ac+ecCaLEsHVSVqKK5Ao0Vqtub36yOPw4tqLjzqk/1NMCJy1+YkiiU2JbS2MkJA=
X-Gm-Gg: AZFdTZceLLdYeW2f1uKO4FZeGDPkdtzsim+Ohu5L7REfAmmUVrNPituBgUUaMB916O7
	UVYTaBAFAogZ3x6jo6V89vmvvKjUUx2rVjM0nM5Ksy7w8t3a/w0V3Cg2R/LO+76Czzv4ccAGdh5
	Uzn43yZ21AD0dMKZUu6vqoYxQVeBP8QFTKXGfqIdOU7FPEiMxcPTG+HOpgPgnEV6aAha9nOdiGW
	xD4+vZeqgm33ByFcmmoXBHcGzd7aOnA3IV2wiDC7HdeF2xjVQm8FFd5ZqwCds4f48gcNKB5lmKu
	Uw1I3nuHV469vZ1XNJPz5jUn/XPIq635gpGoHJbQeVWrki7z/Q+QmoRsfJ0CLNQ9EadOhCwueBv
	iTnkXxmreMpxh8gIPNkXcPJfuH/ir1/mBlF4Kk5f5tUlDBRWM9nAKIN0vonZN0wfIopklkg==
X-Received: by 2002:a05:622a:e9cb:10b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55e2a7cd52fmr18955031cf.1.1796300724063;
        Thu, 03 Dec 2026 04:25:24 -0800 (PST)
X-Received: by 2002:a05:622a:e9cb:10b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55e2a7cd52fmr18954501cf.1.1796300723626;
        Thu, 03 Dec 2026 04:25:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae6872asm1420695566b.13.2026.12.03.04.25.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 04:25:22 -0800 (PST)
Message-ID: <48b1e361-abb5-467a-a9d9-1bd70d923c3d@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:25:19 +0100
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
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126-monaco-draco-v3-2-0b603afa1328@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: baCZMCEfhpk1vGn-aUwcNJrDup_tV3Zs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfX+7VsYPFmo58S
 OA0k5fTO5k5Y1yVdA3Dmxv7fRUakSoEP23kICHaD+8vXuVnr3tKpzZhn5X14aY/tmF8mddKo3Ue
 gfKCXHNLluAQ98wSKw8GyLXwwmSQPe8TPRSR+hjWs0d2GCkZwUefRVX0dV2pArOYPyUreMu6epp
 MMsCJoAmZezIx79U8CrcA3VW2RfFzF3kgdDwz6MMyvtvl9fu2MnFu7yjyA+2AvmCx8Q2dHT8UwK
 f2xQyaXMAuHUlPQmqQVCWRsgIXjRTd8dERgD4qJE2TB0rNlsgGtrP0wV9he6ChL2QKEzfddz/Ax
 UvbN8YW30J4cQ2lYo7541eurhWbYC2kUdXSQJiIHJEnzXKexMqRHzCINe7O48cEO9COKrETVOCq
 VQvlvfauTsTHH+GDx4UEwM26PHTlzh1DwveWp/urrWyvMJOIaDq1waMXwCJCHNgx+LNbeR3qCRK
 JThBZ6U0ePz4tg2MpTw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfX30+BrCr9617P
 2AkXG6bIrDiLKn2W0crY1h5DnKE6mzKy1lXmvi+ClJu5vgMz9Y4PLJFvgls2uNKzST7xwKIrNFi
 z/ECvY6JUZhGzunS830IYD1+TagKDfc=
X-Proofpoint-GUID: baCZMCEfhpk1vGn-aUwcNJrDup_tV3Zs
X-Authority-Analysis: v=2.4 cv=Za+IpcVA c=1 sm=1 tr=0 ts=6b115fb5 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=5QQVrCH12brKHxtpdQMA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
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
> Introduce the device tree for the QCS8300-based Monaco Draco AC
> SoM. The Monaco Draco AC SoM is a compact compute module integrating
> the QCS8300 SoC, two PMM8654AU PMICs, eMMC, UFS storage, an Adreno
> 623 GPU, USB and UART interfaces, designed to mount on carrier
> boards.
> 
> The initial SoM device tree includes basic support for:
> 
>  - RPMH regulators for two PMM8654AU PMICs
>  - QUP firmware paths (qupv3_id_0/1)
>  - Remoteproc instances (ADSP, CDSP, GPDSP) with firmware paths
>  - Console UART (uart7, serial0) and secondary UART (uart6, serial2)
>  - eMMC storage
>  - UFS storage
>  - USB1 in peripheral mode with HS PHY and QMP SuperSpeed PHY, and USB2
>    with HS PHY

Why does the SoM DTSI limit the mode to peripheral? And what happened
to USB0?

Konrad
