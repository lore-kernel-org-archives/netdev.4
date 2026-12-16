Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416563;
	b=vX8Li2PFdnnrPd+BjymUWNBrEK2Aqc+z2cudWIZmfiXep0lAGfDMoec8HRdjOxShtP9c
	 FkacFu/Qi5lR0L/+AyqBhyDHiC4uSjK1zzTvhsFsEuWRVAqPtOS9MkOmz1+ju2fX+CxBE
	 YXYG8NrqNhMXuhy/l2ESVHOXOd6wXF+U+WNuppYDyucSmmzgbzyaLruaOyFeZ4ZZqfUCD
	 aFaRlIGVB63ZmHGc98rlRRTgCPoYUOMWddupo3x3cVpuB/uPxnStlw3jI3S0rnh02tb7Z
	 wFDsR2kz3MsKKUD7sjesfoowOV0VF5LvoJimisCr7j58mZhQkDvHybk2RfN3PMAYIvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416563;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tG48gaBxUhnnuzaOnb3s8QLQw7yCbKkVBbuD9mljFSc=;
	b=rUD9wHsb1R96XTcrS7G4p+puK6VjlrwDKKZ4RYzHQCwSYSZ8E/uOCnqrnEKZYzi9T3GR
	 t8G+eOU40zl2wp0ovNMwspcyIBgJbXerva7jQu3h9gBSSPd8DDkwQ9pXNJaRLOfBSyWJT
	 GtdjQMukr7YYg5S3dszlzrS62Dwz5/A1PZy6DE7y0QYYT9G8nC01X1wSG7184bDK6cQeJ
	 Kh7B7lX5R9/W/Z9QKQqkHrFRy34x22v47XR2BA1QKw6JJQw9Nm9fO0HJ/mue/tUTRO3f5
	 Om+zxCkUEJGC++IelecjJGt2Q50h740I3f2MEl/GoIcS7RYzB5rfsJTB6oBPa6Qow5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nRRaVz4S;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WuoyEMJs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1958606A691
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 10:22:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1958606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nRRaVz4S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WuoyEMJs
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG9qJcO009374
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 10:22:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tG48gaBxUhnnuzaOnb3s8QLQw7yCbKkVBbuD9mljFSc=; b=nRRaVz4SYdQq519n
	obuc32avrjscL5B9Tny3vBA/8s6GaIYCgG12gguZqbx9mlOjAOoydPxYCLrNs9Sm
	EhLw+lHNywv8j6dgRRaWxYLqgT9eR3Dl3ETmsG1/kp2PkKs2eyof7y+a2gxqkAxe
	pzgK/f2fYOuRAy/opmghRzJXqhEjvM52NPASaEPx4g+2zDb/wnB3uFfZu/QNFrM5
	fykbhcfX2+VHbWUMxJJYo/q6LsB8eoaJkoVoCjQx30JURG28Sb+0Tviof6fsBT0i
	0mZhnABO+rpCC2p1v1GS5NoZcWoN6/eTpkB9GxWDr54CciobFp9AHqhARF3yOZ6r
	Vi5fRQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0g4p2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 10:22:41 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55ece5baa1eso2404641cf.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 02:22:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797416561; x=1798021361; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tG48gaBxUhnnuzaOnb3s8QLQw7yCbKkVBbuD9mljFSc=;
        b=WuoyEMJsvfAAa/TAbebVF7ZVtllW3MGlBqf+YS6xWJedNvaaDC3qVg92Xu8vP2L3qy
         ZuqsBYzJP124/A4O6Sf/q4JykqqUXaz3/s5E6jkZQVmCuCko2FFIuQdpVDtLmusSHq6P
         LoICywvdIfXySZMzL4E1n5Ljj+3Ymb8Twp4LuxqF/sazuOISe0WaRV1FuL+nsaQbsDSC
         0bA8KTdxoTq/PYyFbXebtX/OVxf0KONwT/nFpXonpUJXfb1h4+5rB83fHOtS+gZtnhW3
         nwxptlezbQ4NMdabX7WN6hFpLjdSeiOMQoLAqFfaNzp6ocGvWqqwkGmKDwI5xnBMLPkE
         oong==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416561; x=1798021361;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tG48gaBxUhnnuzaOnb3s8QLQw7yCbKkVBbuD9mljFSc=;
        b=th2sPjhAlHOJFcW4tydmwWtFpMqX3b4RCM3A+puR8IflBceJ44bq+oVqCejtjSwbjH
         4T3+/9GEHz/AixBrAcP1ZS/XR3oDf5cihVgmjSKu9inILhUNfuktIxAFoRLsu4YSYc9q
         eEBXEUof2eoTg74nZtGcnforPvM4M7eWMjFWmjEDOu4HKq4CneGKeh84b+y64JGxFfSH
         W+N8FE6Kf9p0rBkQCi0y4HHQTPbl6HZq1QYkravv6IAyo5/gURnvBCbv3OURotLrjVN6
         WPFgK6Hqrd/pBLqi2D2MoRe2ROUs11Hx870reVIMQUq7wojPgRTmcn+6IotQ9i9eauEv
         JmWw==
X-Gm-Message-State: AB4q+uEPDT671pfV/i7wHQIk+/TSSBrQB+ieCu3V/WQwbWoyD0vUcxSi
	WgczqVtwYca/tjvti5T31u22Vg65WZlUadJjYTdWUmrg2WyWehtsPw26jYpNuYW1rbG4cRHQWaw
	XUYJ9Cc9pNZBd7llPK/CQpnIVDmPIO8EKxH3PHIG6/5owXb3/zQVA6Rihqe0=
X-Gm-Gg: AZFdTZeBbs+kSs7UEvGCYled8sEhtwDGfd/oZzOUPftzhYfih+3myaWjeJCt7dVc2vr
	1makCgYiTqUCRt4shaWRdcqhEVCY7wus4iF0h8XZcIV7P5yOn6O5HZhbcP4EWlQMRaDW3UEVrRH
	R9u0C7fwQYAK5JTFhV9chZAuNECb2UT/z4kAgfB/7Q05KgMbQpJVx5nJXPcFzfqC7pploel/02o
	WvMjyWZxbKFZplt8VpeSPgvqy/oYpW4COHSDrbKhiK5HLtGbFmWqnggJSnt8tuWHZJreOYw2Rb6
	rpgB3LA8mCFO5jdd9Xy65o5297KULNyPgAiM0nuq9cqjOWZYFeaAu9ubVrNit92GZ2NMUmbh5u1
	JMLsLC3WzFAAfRJMNW8IEh5N+zYB9EcbbUE+njhAWQ1KWTP0ZKJjrePQpwGdBIWweeXq4JbLSjJ
	k6LZqk8g==
X-Received: by 2002:a05:622a:4d8a:b0:55f:142a:f097 with SMTP id d75a77b69052e-5603dd0d5efmr52675051cf.2.1797416560586;
        Wed, 16 Dec 2026 02:22:40 -0800 (PST)
X-Received: by 2002:a05:622a:4d8a:b0:55f:142a:f097 with SMTP id d75a77b69052e-5603dd0d5efmr52674691cf.2.1797416560117;
        Wed, 16 Dec 2026 02:22:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecf3ccsm65043966b.56.2026.12.16.02.22.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:22:39 -0800 (PST)
Message-ID: <645751ed-7104-439f-8e01-5d7fc382a829@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 11:22:35 +0100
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
Subject: Re: [PATCH v3 16/16] arm64: dts: qcom: sdm630: add IPA node
To: Nickolay Goppen <setotau@mainlining.org>, Alex Elder <elder@kernel.org>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andy Gross <agross@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org,
        devicetree@vger.kernel.org, linux-rt-devel@lists.linux.dev
References: <20261213-qcom-ipa2-support-v3-0-1f3397d83fa1@mainlining.org>
 <20261213-qcom-ipa2-support-v3-16-1f3397d83fa1@mainlining.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261213-qcom-ipa2-support-v3-16-1f3397d83fa1@mainlining.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: jLELL34NHibrjYYhzdpjPX4A3AvOEJt3
X-Proofpoint-GUID: jLELL34NHibrjYYhzdpjPX4A3AvOEJt3
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b226671 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=hZJ-lWvpJyOj25JA5RoA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MCBTYWx0ZWRfX3s6yCXAOEeMb
 zIy5ZH86kEISOc2R2HvBq8ZG18DXojKWtsskZETh3au3gv1nfjiQcDs5VGTbdR9KH+oEYlADYkw
 pEfx2lm/BdRlS5kWb4rb1o2nz+rWFt4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MCBTYWx0ZWRfX3OgChoAKUpqO
 qXxNk4oGID/KrWxMR53J0FfcfeXJufoWothdUQhPkzbqlIVRigxuwubEL63rNWzkpXGWyrihOWO
 7oo7HpK72IAE2kzR1kOazlSa+QcMZuCDMZJFdeI5OGEekk49WCYgO+NaOJt7A6+QAwGlFHvXx7c
 Gy1DID6p5U8raZI1vrWmj/APSW5QY/vnAdbqSDTklt6etiVL/qtyjn9o/K3afzmOUKIM6y7AdbW
 RqXseX0UVS9CW9gX2D5DeSJRo4ZNVm0eMexo4wwvx2BDZJyBvrx4KQZOQ5hSq3gsLjk931n+zVO
 AAnErU1AbQGl4rTvkcCsLNJwJndlFhmuHpXdYTqcTpnNlgQEGLKLps93oOMvL0ymgt5sXT3JpMZ
 +o8V1xoRZDkO9qolMPgvveYlrUF+uLlAs4kDTOR0ph/K3feOGoh3g5u4dqeIHSqFe/05WljZgHz
 zyAkL95fgZ76Qrf2itQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160040

On 12/13/26 8:14 PM, Nickolay Goppen wrote:
> Describe the IPA v2.6L node on SDM630, including its register and
> shared-memory regions, IPA interrupt, clocks, interconnects, and the
> four AP BAM pipes, plus the IPA BAM DMA controller node.
> 
> The ipa_bam node shares the IPA core clock (RPM_SMD_IPA_CLK), as the
> vendor DT does for the BAM within the IPA block.  Because bam_dma
> holds the clock prepare across runtime suspend (clk_disable is a
> no-op for SMD RPM clocks), the IPA clock stays voted while the BAM
> driver is probed; this is a power tradeoff of the two-driver split
> and does not affect IPA runtime-suspend correctness.
> 
> Both nodes default to status = "disabled", as other Qualcomm SoC dtsi
> files do; boards that use IPA enable them.
> 
> The IPA node declares a memory-region pointing at a reserved-memory
> node with an iommu-addresses property.  This reserves the IOVA range
> of the IPA v2.x system table window (0xfd900000, 1 MiB) in the IOMMU
> DMA allocator: the driver maps the window directly at that IOVA, and
> without the reservation the allocator could hand out an overlapping
> IOVA and the mapping would fail.

What's the reason for this?

Overall, the patch still has the general 'midway through LLM
development' smell, please keep all of the notes and comments in
your fork


[...]

> +			interconnects = <&a2noc MASTER_IPA &bimc SLAVE_EBI>,
> +					<&a2noc MASTER_IPA &snoc SLAVE_IMEM>,
> +					<&gnoc MASTER_APSS_PROC &snoc SLAVE_IPA>;
> +			interconnect-names = "memory", "imem", "config";

In general, one item a line please

Konrad
