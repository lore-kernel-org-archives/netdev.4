Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632583;
	b=Kg1jFgjii9JwOrZ6GQ4UPwTzGkAnrEcDl5V/vhnmmgnesF/mVYXQ0jeaykyOoX0BO/el
	 FYwME0lA8qaVDv4s0tFcS1giZz5zxNzVFGmvLW23hhHjYV/4I+jptlflr+yP2kLxW28el
	 eA41xi10QJNIgch5Ek3p6HMQliWx7C82I71ANrheZ4UVc8ToHEUlgGTAbMzi6gsLncGtw
	 hs1pup8GHdJuQioyMb9+8lxgjIwR6lECPreGkhYM0o6LY6udcvLPwX0/N7HYieQ6BM9l+
	 kAJSYLqs6coJodPjJxQQKD0WLYNwJytQ7SMpYBtewzE/nwzEeF3KutekvqsYv1FVlYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632583;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2qXjHc0uo2jyCe6k/K0+qsGh6/Gy342hLZIPyGEJFdw=;
	b=lPRpBnleElfG+ZVXBAEqJ5FRld+9c9RtocY3c1Tcre82BjKvEUtbb/7W/JlKcSpLQJHT
	 /oKk0r/Ou3Rvat0/fpodA5GiYSLyLQHjp7fcQDS86y4ZaerX7g1a69RNSsZBeBo1xPnRF
	 D8OgfI3zVZl+rGSzMTuXxkxrrhL+oXYpxBMnIDtLCbgUlMRmrD9c5hxhKXrLK6mjbvre7
	 d16u8CiCeyObK4ZMZkaOOoaGJv8eG1p5oZ0u2W0cviUMs9kL4dxr/9emIBUIrxFckO2Fh
	 oXTfLD96fDFZd226ChccGI4R7hcbVlVSeOlUlun8M3aGwkipvnAKIH5mNi/UG5ez+KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ErHIuM9e;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QAh5dGZt;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43355606A330
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 08:36:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43355606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ErHIuM9e;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QAh5dGZt
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76juaw2321785
	for <netdev@vger.kernel.org>; Mon, 7 Dec 2026 08:36:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2qXjHc0uo2jyCe6k/K0+qsGh6/Gy342hLZIPyGEJFdw=; b=ErHIuM9eNhPSVTlV
	vy2SSjaWajEyDXcSKMPF40/aaRrzg/H8BRvIZg7ISUL1p2QDKlvPUmC9OpQZZNXL
	NWqhLBxPUvkxedqJksNwNinDEiQ7wUKHf9i5kENPGluD/RyudlzwsccB09Qc7+5J
	nm3TmerMOd3hSstVibutAW8V+wY7ElQCIcUUnF4/i6O1MmMbGCKdF8WBAM5/MepT
	KbJbrCucmsvW+jQhIckOD2qvdYsKCVO5PZkPxgeRUIkb0XlQZogRC1pYnJjtTdHv
	zCc2N5uL5yvAivczvuOSVTgK4q9/vZAAMzBqp4uHyZJMCUA99MQveFOqqXidz8wS
	7Pf7Pw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjs6hkj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 08:36:21 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4b76a2b95so3890476a91.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 00:36:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796632581; x=1797237381; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2qXjHc0uo2jyCe6k/K0+qsGh6/Gy342hLZIPyGEJFdw=;
        b=QAh5dGZthj7WMedNwmMIdnQ8maSAfljfLgSYDXl26tv6M6PZrBd4DXtYX5ulD9/e82
         CkODx6K4NrZhb1cWsNGD687KO3MuB9YicxXJWhDuRh3hTjxWBsLDAIlSD715UHDo5GPS
         jH3HUs/TIAYiYG5R0XsU2IBcbKs+5xpHbfB+waJAg3ICJD98Xnm8+LKPUGJ+DwcZnKBH
         sjKXWo89xBW5TcFbYTd3m5tZAWFuInJC3oJTngakwTn0hJ9+10mOxEp01XXqjRVh/Sk2
         4TNxpMnlxj+YdZsMQHaC4eLgPYXJFsvI1k65S/BJKApS3zBA3JoPxyp7lMIzvmvL1LCM
         Ab9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796632581; x=1797237381;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2qXjHc0uo2jyCe6k/K0+qsGh6/Gy342hLZIPyGEJFdw=;
        b=fEsLyO3Pgpu/GTsLr5igudK7C81qTJDrHVBE2RmZFRKZeXLc7ghEfTUJwFsb7EPRsz
         ctf3c+EWu/K+hNnrk7pFCZuefc04VusfcXfzmomos4XuwxYMo5Zpy8qUY5raJBeBXA8M
         QJzntNfEKFM11U6fp2ZHsHNqTyFJfJ0U5qcE9zmTchAeZblpz4YjqtCmHSTSsdNRn0q0
         CL4Lcgxqh8HukELYhHfPOxCzzxVlho8AbFsXvRGUTNj40gdnv89cZpp5k4gDMabcGyKZ
         feKkigfVkgwT7+Div9TqpAh+QAdixOFgYlexDCi+ON6Kdc5SSOFV6eZRxnynwxfsqcPq
         50dQ==
X-Forwarded-Encrypted: i=1; AL+hErHIeHSm9lAIYABClmpDgD0/tRHIquub9p8IiW9GJiFXNg5wQFR3cWv9dgoF39lXxRaaOla8TyE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPo1/5bvoN7lg4QeGrjI7RpIPReBCKlmfFkxNo0LjDRxAoSbKj
	qXYqbqMIMcJcqBxSqQmH0DqdE4HrT4a2m/NB1uDKIL3IkK90SLWllBC1lvHIixBQuO1pL6ugO6N
	ESU0Z2DXeM2JxMJOE/gNzzoOXrk+2v1UI9E3Fs9/Yqqrr+7EtvJvdpjyrXH0=
X-Gm-Gg: AZFdTZe6LIOY4TGuqfh0QdMtzTvg+WgGJaud+XrDerc9drEAY4yl85O0TzyYXtjmQWR
	uBdPtKHvH9q2d3fJRyaTQeVMtwIWSG4AS9ThazqoUCi0XPJGU+aYBhrak3ftlArGe75CQ055yc/
	q9FPXdvxdvMGc0xkB9lOPQv+RUMQ++ZtwsQZxNF/Sp6EYguxc8vxsNQeck84TKtXm3n2w0hDKh1
	xPYtIDwpdxG37PrQW4d+Ov5bJSm6AxhirpqxUNJQ+8/v/TsyujMjoR21BJvSj07SGCobtY8YMR0
	DcJ5AC+JFt3z15W3gxTf1iGszINSGkKysraZKboz9Ub7QMmhz75mk8PgbAx7Vfwhb2r+hXylb1k
	IVuiOy5EmfAd43J9BgNixzoz5jhJtkQJ99mnx7euidEdeXCEIY5e3NJL34j9qvU62FX0It7gA7u
	iqy0VZ
X-Received: by 2002:a17:90b:580b:b0:3b4:1934:721a with SMTP id 98e67ed59e1d1-3b5e069afa9mr9278368a91.60.1796632580616;
        Mon, 07 Dec 2026 00:36:20 -0800 (PST)
X-Received: by 2002:a17:90b:580b:b0:3b4:1934:721a with SMTP id 98e67ed59e1d1-3b5e069afa9mr9278352a91.60.1796632580081;
        Mon, 07 Dec 2026 00:36:20 -0800 (PST)
Received: from [10.218.31.237] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784e065sm45382305ad.7.2026.12.07.00.36.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 00:36:19 -0800 (PST)
Message-ID: <b9dbac95-9d72-4ed6-9fa7-351ecefa998a@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 14:06:13 +0530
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
Subject: Re: [PATCH net-next 1/3] dmaengine: qcom: bam_dma: report residue for
 completed RX transfers
To: Nickolay Goppen <setotau@mainlining.org>,
        Stephan Gerhold <stephan.gerhold@linaro.org>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
        Stephan Gerhold <stephan@gerhold.net>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, linux-arm-msm@vger.kernel.org,
        dmaengine@vger.kernel.org, netdev@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
References: <20261203-qcom-bam-dmux-qmap-v1-0-abc2e80a03af@oss.qualcomm.com>
 <20261203-qcom-bam-dmux-qmap-v1-1-abc2e80a03af@oss.qualcomm.com>
 <axKRmSq4vQwAlrgM@linaro.org>
 <a5cf7ec4-95b9-474d-9000-dbf533f2ec31@mainlining.org>
 <b817687b-c211-455d-bdd6-74b5741b84e1@mainlining.org>
Content-Language: en-US
From: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
In-Reply-To: <b817687b-c211-455d-bdd6-74b5741b84e1@mainlining.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNCBTYWx0ZWRfX1MZ/YyjLEkl7
 XRG2fvP4ixyzTryE0Zds2SRzBcO2Y4IyzqiIeCjKGzJzbWrfkj85EmSzaZJ3Y/PAU0j9C2y0A1h
 e4COQrpocFxY61r6FjL0oESf2QkdFVtLl0LgmA0t1Wb7BFWmZZ2Zb3jfZu8Fvdy4KBGje8BCiLr
 g5DEiahzxsPGCUGomKN+b2j16pUbueVpKS+VhT9aEQhYmLn7gK0nK01jEG80qZvdE7uAVDuBCu4
 b2TvAz2XHs88OZuv4Af1w0zPnrx8Aa1oePKs02SJT+0WmDUP0pGHtcRLq3yVWfZth8tonJNQt7T
 8mWFYCqyD28LPwh0t355Tt+L86ocmDftAOMJQvtTInrLILKWbtSWo/reHr038FWaSS0u7xZJYZ2
 ZzgNHn7qMXybn5Pd1+xySVQHIoiRnsboo2TwNvoW1+SS414loGdzsvhBmygTccXnIpeCmRv51Ki
 WayAgVH2OrdEXasLViA==
X-Authority-Analysis: v=2.4 cv=OqzaWC/t c=1 sm=1 tr=0 ts=6b167005 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=OuZLqq7tAAAA:8 a=EUspDBNiAAAA:8 a=4ueA97hp-WJQcxOwlEEA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNCBTYWx0ZWRfXznBq6R2htwjg
 cDNZbDUAXvORenkbf2uE7iezAo3i+ZQrVKEKO2cBvcyzB9CdULg+6hmYz8imQXd1FxFkx9UC8YZ
 3s8kK7slFUAFKmyVzdMI7zlLAKPDstE=
X-Proofpoint-ORIG-GUID: hYb2X3jIu9ljc4okExkz0LKqMzWG7HQe
X-Proofpoint-GUID: hYb2X3jIu9ljc4okExkz0LKqMzWG7HQe
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 spamscore=0 clxscore=1015 bulkscore=0 phishscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070024


On 06-12-2026 07:00 pm, Nickolay Goppen wrote:
>
> 04.12.2026 14:31, Nickolay Goppen пишет:
>>
>> 04.12.2026 13:10, Stephan Gerhold пишет:
>>> On Thu, Dec 03, 2026 at 09:40:52PM +0530, Vishnu Santhosh wrote:
>>>> For device-to-memory transfers, the BAM writes the number of bytes it
>>>> transferred back into the size field of each completed descriptor 
>>>> in the
>>>> FIFO. The driver ignores this and always reports a residue of zero, so
>>>> clients cannot tell how much data was received.
>>>>
>>>> BAM-DMUX needs this, because the modem can send packets whose 
>>>> length is
>>>> only given by the size of the transfer.
>>>>
>>>> Read the written-back sizes when a transfer completes, and report the
>>>> unused part of the buffers as residue through callback_result. If the
>>>> BAM reports more bytes than were queued, mark the transfer as
>>>> DMA_TRANS_WRITE_FAILED. If a descriptor other than the last one is
>>>> short, the received data is not contiguous and cannot be described 
>>>> by a
>>>> residue, so mark the transfer as DMA_TRANS_ABORTED.
>>>>
>>>> All existing users set the plain callback, which does not receive the
>>>> result, so they are not affected.
>>>>
>>>> Co-developed-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
>>>> Signed-off-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
>>>> Signed-off-by: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
>>> I think you should coordinate this patch with Nickolay, there is a
>>> similar patch already on the list. (I haven't checked if any of the
>>> patches is preferable, I suggest you both cross-review/test and pick
>>> your favorite for Vinod to apply). :-)
>> I need to test a patch from here
> Replaced my metadata patch with this residue patch and ipa2 still 
> working, so I'll use this patch
>>> https://lore.kernel.org/r/20261116-qcom-bam-dma-metadata-v2-1-aade3a42fcb4@mainlining.org/ 
>>>
>>>
>>> Thanks,
>>> Stephan
>>
Thanks for testing the residue patch with ipa2, Nickolay.

Vishnu

