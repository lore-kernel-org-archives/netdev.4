Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833035;
	b=KnPfaaH8HcqDLd4oC81qK8zTTLrlPVtZ/RZHc5ACNK4oPRq3qJ4jDFcc8LyPQx/6gBW2
	 Uzb5eWFqowvuad6cXEqxvy5up35F/QXT46qg4L+Y1tjaJ0aBi1zU2ZdNXowUVpuvpZ90n
	 WEXHh01bCdBcCXOdlSkOKZNmY7dMW0QuEe1ZTo++kWJ6Qc5lxtwIP/bD5sTOUQScoS9Qy
	 cQO5bbjk2MeSkKLrs2rAQ48MNiKP3IvHVTo/1zhugLpdqb1CzyYLFidHSha+JgHqbE5yd
	 6nijiiTm4Ds7VEDg/15HJ3MFJF0o8U9Cegb+wfNfU9UJfqnwZ2BwxSpzvN2qkkxDzEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833035;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xwtHkhfi10f+lchYon2g6OJqinBgprmdKa/W+WENjYU=;
	b=tP0g+s/uByb1BbTJUKKL83zDxgFR+UQY6zAnDbga8XpnrnPv2tu6kZFOOoCqHWyPKsGM
	 +1QsS3MXqrS5WSQZNb8NoVK05q05qbcqDJWIqs/KxuJcVzOqYKJO7sGGNjkMWtf3icAoY
	 sOQsEMxLfqTsr7XzxEqRkf4Se5h6XnXPKgAm1mm5C7XOrZKbuzqvUjJkrlZ+elLasWhwT
	 8BJFvSWrIgIu9K0jtiMv/yRPY6Nv58URJTL3qnq6M/k1a/Zgl4ayES5jYUwe0FV0/oySZ
	 nRueNAdFddT1RQMSotmYY0OQbLnXFV12wIYLnDvN6QhRrR5sgrNP0SkARusEvsDIR3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dnQ087wm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="S60V/ey7";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8143606A335
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 06:03:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8143606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dnQ087wm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S60V/ey7
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4amOs2355574
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 06:03:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xwtHkhfi10f+lchYon2g6OJqinBgprmdKa/W+WENjYU=; b=dnQ087wmpKpBi4oX
	bEmvnb2PbaWYJ8sxps7qKGRW294naqbrUOa6+niJXN6HvbPINoJFoYwov9PB/Yrx
	X1z18mJSbgIA1CbGp0TVJuG99VZCXsdAC7t7Gg8GcW1JLwyEooing6H3Pku6Vxo5
	eQjgfTX1wDLPNIJB9lYJTMxh164spW8kYdFeCH+aNiuWerUP8VTmZmmBy6SlZkeX
	sXIFmyuXl+m9up/DEGCatdLQGMcqvWD7scwAbK7lfZO1Uci5LLewrXPg7qpDmZbo
	jMkcUzZYVKvXIcg/Yd/OTBeGzemE9UFOHZHGd539tVgtUO68itzwWExyLH9BptlO
	NREEow==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngx6myrk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 06:03:53 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8f238eedbceso2313257b3a.2
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 22:03:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833032; x=1798437832; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xwtHkhfi10f+lchYon2g6OJqinBgprmdKa/W+WENjYU=;
        b=S60V/ey7NoaPe7lrFzIQe5rgN6E+izzg+Q9JRgR+DGoLYzrpsn72FscGmzMj617fGI
         mDVysY/hRN8C+8s6V3jLFVmcQdeI3VSsYQd2tp/aqk/y/q19asC4iHAM34sYEvRmD5pp
         MKjOdF9rnt2uCLsmwPW3gQDZ2Z7u2QIfyTO8eZxlOqGrOalDfq938Nrxh8LuEA9gMde7
         NrdHaBNBHwsTwJ8uQZluNOpfsKdypWqN0Xr0Mkov1fvM3Uq34GbtdLpaxXptUI9FCBho
         GlFvcohOIa0wHsgy5F4jIByHfmU2dNhCCEOFX5a0uzTADUkxuU3KoNi2G3r9kJOxso3a
         vYpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833032; x=1798437832;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xwtHkhfi10f+lchYon2g6OJqinBgprmdKa/W+WENjYU=;
        b=md/fnwMWMNJpZSbo90pixU9SIgV5gZ1/KaVxGywD/9JaRzpBpWc0fRPK9XukEFjjMD
         0k6OYttSVov1wbRTjNlCp8qZnOoAiPA9WVwanC/N1Asq/rVB3oTvBebamPuSclRdA+n1
         8KxD8SWvdt/ZTisQU5exCq7nhg4Xv/BC8lt8vaiFps7nH3lngQ/i0vs43rSiGfMTgIGi
         8Ii/WuIKZTVO4iSNJZKztkZxeXZBQ7RCfvU13gfZUGTwfgMcSW9YRdV8dkHDv01J9tdK
         j3UeoJ+n2zUloMXeyKa4FUR5BqUHzQmKyPrFX3I/F/PzcKMNRMsod2rH41RRrEoP4Uq0
         N/3g==
X-Forwarded-Encrypted: i=1; AL+hErFFdahNY3bjocXg6uafVgCnNJi3Qv7mSC1tU9yyJuK0P05qP2dL9UHQH8JP/gBa1Nzqli/YzLQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFHjf3swdILrdVWzLAuWC62C+d7PApm+Z/EW3U5TZbeXVb58gf
	HWchcqp76R42Ad4JjV9DXcMNWiQwrUmnAa05q2gBQ71RPr/D6vBJo342eoWDMPgjlyqKfLRujUD
	NlueuTsfSnVC+/BzTknWgGWMeob/MQidf1Gkh+ATd0KixqReZLEs1sa/Nwjb+HqE1GE8=
X-Gm-Gg: AZFdTZciqFlmwrLCpBTZSBEAtsW1NEHnwN1OBToDk3+r8h45jG6GUXBxJDy3OIqFVI0
	ZskrheccviZUsdPMRkjV0W70GdmZKZB3jwmRZbZrb44DfRdPsu3lEUkrUetPpX5TFNpPxdyxWip
	0DDN2fbS1FHQ2GaKG4WC1tEVPnNpMPiWGQhH7HH6fbQpOPcaOt+UhuiRdmhiYFexD74seXPEcBK
	n5mx5Tw+l2TsncexPGGqmnzic1PhHbvMO20EzMk2k50njgNWCLNR/cy9lZtdj7xDY66ABs/iLgY
	zzcZ6cCYx7LcuXySAojB8UrPNCpdtRChl46vMrrlotOeSCkpBa1dryEO7tQpkiSFcnLGg0rY50Q
	sHBhwbVlETVoDxXovK88zNeO7XFEYhrOTvgRIWtGwB6BshSrwOwEnOyqW/X0g5k0VbuKMKZX2Ts
	KMp+QKYpyKHeI=
X-Received: by 2002:a05:6a00:9090:b0:8b4:b88a:c2d4 with SMTP id d2e1a72fcca58-8f246df9002mr4233669b3a.59.1797833032491;
        Sun, 20 Dec 2026 22:03:52 -0800 (PST)
X-Received: by 2002:a05:6a00:9090:b0:8b4:b88a:c2d4 with SMTP id d2e1a72fcca58-8f246df9002mr4233647b3a.59.1797833032089;
        Sun, 20 Dec 2026 22:03:52 -0800 (PST)
Received: from [10.217.216.99] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fba4sm4479132b3a.55.2026.12.20.22.03.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 22:03:51 -0800 (PST)
Message-ID: <45f09d1c-b9c3-461b-8f6e-695857e256d4@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:33:43 +0530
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
Subject: Re: [PATCH v3 04/10] clk: qcom: gcc: Add configurable PDM XO4 div
 clocks across targets
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Richard Cochran
 <richardcochran@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-gpio@vger.kernel.org, netdev@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261124-b4-pdm_clk_gp_mnd_v2-v3-0-98db26a87500@oss.qualcomm.com>
 <20261124-b4-pdm_clk_gp_mnd_v2-v3-4-98db26a87500@oss.qualcomm.com>
 <a37ac054-112f-49bd-b062-3a0c2b2f50a7@oss.qualcomm.com>
 <8e021606-a95f-40ff-83a0-7d7b348d268a@oss.qualcomm.com>
Content-Language: en-US
From: Taniya Das <taniya.das@oss.qualcomm.com>
In-Reply-To: <8e021606-a95f-40ff-83a0-7d7b348d268a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNiBTYWx0ZWRfX9bb+J/61r/vx
 BVBAqLDE4MizL/ptNMZLnVEO1pbB27Kbe3quhJ+ktUOD0Doixyzd1nQz2U1eJtmoFYWNBsGqPJX
 Tq9WzeIV+ikWzIXFGnRelJvfV208Xt+M8Ev8Enzxd86xms6K7lqTbcQZaFwikvvLbvHZAjwQAiU
 3DxPAJCKO+DTqVzk9bxiFopN7nQvo4QG4v9AODa8jm1LLVe7gQnczE3GFzJfu8yActkFBJo5hWV
 NcbWG/tcqriMPrRUiK1iT5imf3t7Es0rs8zyE77g+ML3c9X6uZfimr5yYQjsKYMPVQnsZ7yb9K5
 0JcRAGlWofL98O9XiN2kBsfAPDY+LNYKxpVAx5ISMN8pq5NpgO61XqmBCxruBQMiuVAfvG7nIht
 /bKgzOD5nWJmzwm0DCGfCv11x3cy4OgT3S3mHZDrUrqVCcwPmtUV2plHMxXJRrBETDQRVIJyegF
 +K0T8vj6UtcpK6bgzNg==
X-Authority-Analysis: v=2.4 cv=Crcq4X4D c=1 sm=1 tr=0 ts=6b28c149 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=tBlJTpjxwcjxoTm78QsA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-GUID: aYVrJRq9aPdVl7lbFTkAyfi85iJKy111
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNiBTYWx0ZWRfX72Bqlr+lHof/
 KtTchmefSbcTTeQHwwvzqRfEDXSwCAH+C/7N/lxrHGUeB9bEglU6bxi0LVZaER8Z2o48Esg1qy2
 No7OkEI3qa44LSXQbS7eQYaLnFuqO9U=
X-Proofpoint-ORIG-GUID: aYVrJRq9aPdVl7lbFTkAyfi85iJKy111
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210016



On 12/2/2026 5:48 PM, Konrad Dybcio wrote:
> On 12/2/26 1:15 PM, Konrad Dybcio wrote:
>> On 11/23/26 8:51 PM, Taniya Das wrote:
>>> Add PDM XO4 divider clocks and make the PDM XO4 branches propagate rate
>>> requests to them on QCS615, QCS8300, SA8775P, SC7280, SM8750, and
>>> Shikra. This lets GP_MND select the supported PDM source clock rates.
>>>
>>> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
>>> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
>>> ---
>>
>> [...]
>>
>>> --- a/drivers/clk/qcom/gcc-shikra.c
>>> +++ b/drivers/clk/qcom/gcc-shikra.c
>>> @@ -3191,6 +3191,20 @@ static struct clk_branch gcc_pdm_ahb_clk = {
>>>  	},
>>>  };
>>>  
>>> +static struct clk_regmap_div gcc_pdm_xo4_div_clk_src = {
>>> +	.reg = 0x20028,
>>> +	.shift = 0,
>>> +	.width = 4,
>>
>> My robot found out that on shikra, the register reference claims the
>> field is only 2 bits wide
> 
> And on talos
Yes, my bad, will fix it on both Talos and Shikra.

-- 
Thanks,
Taniya Das

