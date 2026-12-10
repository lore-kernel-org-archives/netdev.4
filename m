Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885614;
	b=nL556d262JnWVX/AHG5Mn2hiiWW1ZnVRB9tMp6IlZ1IGUvIVpyWj/h38C83pJr2dCmkX
	 ouQfWPEppPl3WD62GEMOn57QsqnDBNTPioxGI20tNisA0b2PG11Q8hYhwDuA25QjxcL1U
	 dtzSuNko531oGTRT7qz45KA6xnXIBxbvGykvdhHo4wckTPVC5r5ipZ+z8yEqlaIqb2F0b
	 Sb7fA8hjyKhwzeLrV7sQ8yZk803DoduiCeIcdZgTGjUmMvysAe7kWDyLW6zyTaiRuolqR
	 lE2Xm5bn6OT3o+1nHXOdzhVq4ugCUXEoKaNXsQ6HH3yHtzbDqJeNeRJMBMFIkXiH9uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885614;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=x5tEgqtalrKqK4gFZTJ3ICPGVrX8DHsfmTIKk5IkPYI=;
	b=qn9Z6UxnG16rXYFBsxaLwvgWgTR4hhjhjo/vwSkBSIq8aUUmWDC09bY4kO3wzG3BgdDl
	 ITeIAM/qNot2hSxV8PLcw37yI10Qzj/QkQEvOXnDu3K4Mhh2MMxmGoLuuxy/s3kNxEX6h
	 FkFOc63mIttTg1RFGj763Py0ovnjdUs7sQoOiqAIGngwdQHxUJ6TGGqb1zSdIgby2MiPO
	 lWLavNxTJrPAA/NQdpuzOkA2jGQ2B6oJW2C0b4eEC3McGcHdCy8rkQNItfvvg+PHTjeZ/
	 WZktURMwu7OmOA2oBFL/JHFG3dFS+kD95JAcyLbLbHoUK6nTdV84UodOZaQ1P3bxFHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LLoJUViU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GrID3Dw1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3A6F606A31D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 06:53:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3A6F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LLoJUViU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GrID3Dw1
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA0HASj3135513
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 06:53:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	x5tEgqtalrKqK4gFZTJ3ICPGVrX8DHsfmTIKk5IkPYI=; b=LLoJUViUsdeTADAX
	vUrFB2B+HPQCIVWsdPtyYRw4AARBRlo/KLInvNau3Q6jH0Z9f82VHWXaDRS0DxjO
	UZl2hx0TFSN+Ukp3qzCtdG3iWYhGoTRIjjo69ZOXtD9wzqIwhd9Z/ur1Gstdydtt
	auNhaNQXF4QiYaPW3f7iRwvjdPSq7IZYX8XY5poQX2KjO9NDeEepIEYELef/3EAd
	mjI8cUHrR+OIEwV+fquh3wapAHaLWU7QHgwdlCX3KoyGRGmhzblp7oP5pvrgIcMr
	K97kn8ts+8PNLburs5JtUyKZ59dKLBQjgfVw8UdKrqcLjQconOu1jfKD3pI2n7oY
	5U5V9w==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb522v1f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 06:53:32 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0578f1d51so23993845ad.3
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 22:53:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796885611; x=1797490411; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x5tEgqtalrKqK4gFZTJ3ICPGVrX8DHsfmTIKk5IkPYI=;
        b=GrID3Dw1FU3Bl6v28IjDpHm+UjpIfaSPVWyi3Z22IVm6ShCvGVK90krjnQBu+eRcmk
         yziU54chB+z/K0c72PNZ4jFyGds1s4DpPKWiOGQaUIHz6uFJUwp0wI+iCxIk2pPuVdgD
         AjFhexQ+sO4xFpxh/etsgUypUlusmGQGiGTSbaTWOYKq/sADqBG2mUh21oxyusHDFAAT
         fTiXWCajmm2g70DY4jg7ekLXwymgGnFXO9pVnOvmWPgihHJRJxLobGCVbj9JkzFSODmP
         I142Fm4KFOGpXDYMyOlidxBZXGzDFI6OlW+oOwLsQ43iiVl09pR6UfDeJOhCnqAsL2vh
         PBog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796885611; x=1797490411;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x5tEgqtalrKqK4gFZTJ3ICPGVrX8DHsfmTIKk5IkPYI=;
        b=aCuc5lgYAKpnhU2asil8oM9ph4TB2nYa6AB23DksDYMjyBngxd3GdzX2tRHoO54Dji
         U1QRuYXZIoSUZPR/cKTtYQiOKWEqS4dq9cCO0mbjKlXbm6iMgPew0DJJSqDjsyLliL23
         SovUDqyFXLxdV+XFU8/x0yg2I+QwOhBUSD0Bs0t16uYPqoQOqRmjncTYKR3USHl8C9mc
         1s4MVhNAmOsEZy0PXBzbrbxIcCivwxAi2S8s8XrMkXcHpBLKVnCeWAQbC19cnJRiL00W
         QSYkoZTxWv9Fi9H/QJ3FyqtLqweZoNJAD0jaNya6Fq4zAVfxg8zSnUVMVCnydcxUvjOr
         Eu7g==
X-Forwarded-Encrypted: i=1; AL+hErFljdFRGeAREJg5vB69ZmOi/0vosxLcbWLCKd4xxPPJVholqCfYfX69TqM4rVsnUsIXsxWj4KQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFj2yuWfxZGi4o/fRKa2913KiraCDfNePVfokRb84H/bDBDqz5S
	7kbBDilqvGL/mp4QEdGdrd2hKzIf0JCvewDfSVPdh/BX5EltZ5d0fe1vgerRwKGckt5x/URKF+p
	XP2Hl5AMp9Y+5Zo6R5x+W/Fg5v2xDUgkD8GrHWCykTUsCtIo7CRCY6MD5uw==
X-Gm-Gg: AZFdTZdTN7KlLBwpfRuitqCiXiprK2JG9R7YmZgxmCp+f8pslJeFBBpMomxfyWUW6Bl
	ZSBzxT9iJY9Gr4oDYb6jGKMgDE3cimlHCOn0S5o7gFjBT383KVBGnSlWgC651JHK9BwVuM/eBAj
	oRZxlLGZgn4RTwDXAZ++2oT+IkmB0++NYVLxjBzOiykl8WcoQ+kSYVhGNsOT3s/8wnaNub3qgp9
	0FnCHc9NdxKgcbW3rJwJW1zs9PyVPgUFLnHeGJTaUR2dNlX3SJSIi6s7FdAo3I/I4cr0g6p+i4L
	Mz8BM9xOauu3neZyOGiKqij2NRKXYxI5b+Pt2tmxvGNeCpbSMN1a6VmuTg1rFB3IKtecx1+dCxT
	ZexYleSbozfCXj9CTJronkSc4R6fUDMqLd1LD9PaRUEC/PjW/kuyD2lzTKPTe/ax99WXSNNG/kB
	QUAyw=
X-Received: by 2002:a17:902:f642:b0:2ef:ee1b:8e50 with SMTP id d9443c01a7336-2f42c3ebba4mr49159295ad.18.1796885611538;
        Wed, 09 Dec 2026 22:53:31 -0800 (PST)
X-Received: by 2002:a17:902:f642:b0:2ef:ee1b:8e50 with SMTP id d9443c01a7336-2f42c3ebba4mr49159075ad.18.1796885611054;
        Wed, 09 Dec 2026 22:53:31 -0800 (PST)
Received: from [10.218.24.172] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c33199esm32610165ad.7.2026.12.09.22.53.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 22:53:30 -0800 (PST)
Message-ID: <3e69ddec-b96f-4c3d-b299-c92bfc1bb645@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 12:23:23 +0530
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
Content-Language: en-US
From: Faruque Ansari <faruque.ansari@oss.qualcomm.com>
In-Reply-To: <48b1e361-abb5-467a-a9d9-1bd70d923c3d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: Iqixe9c7kbTUi92TnQgu45rNin2uv_PS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyNyBTYWx0ZWRfX7pS5O1RWE1gH
 EYXYpTo4ZHQ6VPu/UqgTdiLoaC8XHy/tQ+R1X9ktgqB4dYK9f6nqIIXHTm7rKJfqTLhjr46GTK/
 IzUZe4keNq5jGeKyFFKaSwp4MuZAOeWE1YGJmAbtgZv8GocHvmbIfRsR43NgIKweI5thYRhyU5a
 MNbSAn8CE16+H5oBoCB4oJR1W1ai/ttwnYWPj4HvbZAGdRV+L4UqOlqI25uGW+oSfJx4nayrAfs
 R5T0tXP4WLRdGxF8Wm16jaKxWjgjKw2GLHosidmWUcnoYxmxmG11a7sK+bYEVMdQ/mSjx/mUOq4
 PnuLe5VHMcSy7Nsi2NDEkAGkDLNZmHv4489yb49TIsBZ2ZBfLV0w6FxX7InrvHTlWYkFPfbVMA5
 3TU04us6Pv7Sh+YLCH+M5Gg2te6h9u5hdV5hdbw68UVJQlBi572Oz05FARxW1RIi5TdraZ9Jo/i
 ZvQwSGzR9ftwaL2kgHg==
X-Proofpoint-ORIG-GUID: Iqixe9c7kbTUi92TnQgu45rNin2uv_PS
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b1a4c6c cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=u3qdr05LTWe_eKFuegAA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyNyBTYWx0ZWRfX4O+N60YSjL9N
 5EltiK3uRwCfBn8LPh50cng0zYxhS+G2blNXp/qGeF8eTb1gmq2UTxsLS1X7Ov5IY59sozgXp44
 NlYD9a4x1U1HxZjNNA/iVcVyBcdrJfw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0 spamscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100027

Hi Konrad,

On 03-12-2026 05:55 pm, Konrad Dybcio wrote:
> On 11/26/26 11:34 AM, Faruque Ansari wrote:
>> Introduce the device tree for the QCS8300-based Monaco Draco AC
>> SoM. The Monaco Draco AC SoM is a compact compute module integrating
>> the QCS8300 SoC, two PMM8654AU PMICs, eMMC, UFS storage, an Adreno
>> 623 GPU, USB and UART interfaces, designed to mount on carrier
>> boards.
>>
>> The initial SoM device tree includes basic support for:
>>
>>   - RPMH regulators for two PMM8654AU PMICs
>>   - QUP firmware paths (qupv3_id_0/1)
>>   - Remoteproc instances (ADSP, CDSP, GPDSP) with firmware paths
>>   - Console UART (uart7, serial0) and secondary UART (uart6, serial2)
>>   - eMMC storage
>>   - UFS storage
>>   - USB1 in peripheral mode with HS PHY and QMP SuperSpeed PHY, and USB2
>>     with HS PHY
> 
> Why does the SoM DTSI limit the mode to peripheral? And what happened
> to USB0?

Thanks for the review.

There's no usb_0 on this SoC. QCS8300 instantiates only two DWC3
controllers — usb_1 (usb@a600000, SuperSpeed-capable) and usb_2
(usb@a400000, high-speed only) — both defined in the SoC dtsi
(monaco.dtsi), with the numbering starting at 1 as on the existing
qcs8300 SoC DTSI. "USB1 and USB2" therefore covers both
controllers the SoC exposes, nothing was dropped.


Thanks
Faruque Asnari


