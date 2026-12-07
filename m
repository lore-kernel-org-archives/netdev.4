Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632339;
	b=Rrex7TAQzVTWtlK3tFOv82dktdWzh8iN6kTUt/mhnfIFOZkSVLZ5nkOtHd1jNm4xk+FR
	 F067Xntw5WnW/k43ygEla3Qh1fPrgvHseQ7FcyWlBx6sLGnBlUIECOuz+mrvdlyTT/D9A
	 6lCv7yIZe5v8WbmF9jfPhgkoUxMmVM3ESIH3rybQP0kmB+vAyTW9o3fQlqUYlW+nEkfLW
	 Hj/DBRxuhEmQo93ZS8+FPxkxN/7FkiXCHr1/tSKn+XFagLrVicdQkQjNccWArEyU4BXag
	 f7CV1sTccj41wqoaqrEdhdeIl5e/nC44T3QKFgyK6fALlOat1Hbaj7t3us5IFhH7BPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632339;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=H1uhKXbPHQvb607e9nL3WqGUTgpQvmhWxPVNaKkjUHg=;
	b=DsuBPFynXJ/shAA+yLtgzJBNUMfqCMckIwJ3OY2DXKAuCeD9kV1W+eNd9qs2BP/IsPXl
	 VvU7nmd/RKqvQeoyw3ei3ZioVz5FU9pvAhBWduuZf/D+HjQsgpio2BgQUtSORATeA3LaC
	 k/goQsCtVzZxhEmfhc/gjSKwortnnZpHd/+ZOdNlAC6Adp2AtCNg2QkBZfWJdWh3LK2y9
	 sP4aGoNNUvSbfciaS1pgDB0zqM2/Cgg3r6CCRKhByYUafD6uoUVWIuBHibUOalsXC9zCV
	 C1UQ8Ctb0QaCVuHtLkCMF+5mnaFxYi8FXYaF05sBsZrHKvFI3XmWIB/14XhtzJlMlfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gW8Gb3Bc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dJfDQ4Gh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9245B606A321
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 08:32:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9245B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gW8Gb3Bc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dJfDQ4Gh
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76juG41026176
	for <netdev@vger.kernel.org>; Mon, 7 Dec 2026 08:32:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	H1uhKXbPHQvb607e9nL3WqGUTgpQvmhWxPVNaKkjUHg=; b=gW8Gb3Bc9G8N1qmS
	b919OJwpOc9rguDtkt7QhvrQ/I6X0QqW9xT3A9x1Pzxodpsf5QWiVNabUHkLUL7w
	DvaDF5+oeIX0CjracRmzpBb+2JB4g/L5cYWbY9M5EuxdWmhSMCNCDK4GJjTQ0FB2
	X4QawT0koRtkM/+uPsh25HQ+SB8ofwYXf4CBMC59JrcxgOn7c/a60zM3Y/Hkgxuq
	RRZmwoAejuC2ubGRE2JPpsHXRiuAPxy2KblkBqoeMs4J8EG8SzuaKKwgiXPI/qLm
	P/3C4QiTV/2nJOss9oH/Ukmd6605SkCy2lt2iZ6truHi4k+PdBa1sGebLYt5+gS1
	Mb3uew==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbshpej4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 08:32:17 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b574438300so3749798a91.3
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 00:32:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796632337; x=1797237137; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H1uhKXbPHQvb607e9nL3WqGUTgpQvmhWxPVNaKkjUHg=;
        b=dJfDQ4GhE2ROQM8+bbq50IfbiXORnQmsRKiFBH8RYP76JnoX9R76ocSXt638iHPMYo
         zlgHdaQ3/K6ZRW+wmw4D/7VkRvO59GNSmXXtY5qwO2hibUqtBXjFGL6q1a4bpIlMMhWu
         M4QPEhNd4RwmtAOooLzC2FFQPJ9QuqmBtLXzGF53S2Mf/mfwL1Q0WYJwJKSWEJAxSySE
         +CkZqoqFss+7gDiT5WfLVjaWUP+jFfY8WjNwjiIEE6ETkfrI/FziAUDmTSrTC/JPQ4Sp
         gWF+HjVdJE6/kXvDw1OyjK48ZyGcBvWqnYfdaWSqNBfiMI8ndpzIQEDJHh6vfgQObVQO
         byLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796632337; x=1797237137;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H1uhKXbPHQvb607e9nL3WqGUTgpQvmhWxPVNaKkjUHg=;
        b=zsPNMx479th3vfxkII8ceUNOyEkURENwEQNGnPqx8aYLXblBETD1CEQNg048gX1yFg
         TC3s+YF32JrJrhIwDV0BjDqMGGU56pJW2lJ3l8y9/lxJuBzPUYFpLFCzp22FrSTi3jNQ
         d0F/nUZvdeR7M8duunPo6dmvPjOh2hOK0wXb2SA8gV9SfCNEHs7diHprH1V35g5e6aJM
         bP7sRC4E62o7dVlxa48W5gW9+ZgsxBum9VTUo2kBSm5/9ZohW0vTjOo+xOGg7Xlcv28e
         r9uD0kbq5yUwpNI/hcengSrIDxz1mSv6Rbf2m45EiRRbwgbY+uBs9LlAYrlrHirXiP95
         +qHA==
X-Forwarded-Encrypted: i=1; AL+hErHW7xpynONrMTXL6krxwarCIX4pUha/8COxrnnn4qPE/4kQvMgfiK1UXQXdbyS8lP3L21f3pcA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfxpRFmh6nNY6zbqe3ZxyfRzjytMVxmn50QUL8UaDFenP10EMX
	DR1EyIESp9sDUgJQ58+SKsXaNWnaVJJICPY9k8krzTzTpmZg2PDsesxaPSkq/Mkp0AcZiexCiJI
	0kMKffWKgmb8E+RUkx75m9+FGIxib1ynUx0chCfmwrstvZxiJfqnwLJAs+hg=
X-Gm-Gg: AZFdTZcVNyfbifc/OB1ixyfNL/SUsnzSXV+VWSNryzEnDQNQtF/qLS5ROh4qhiB5Hya
	t1VOiso9Ef4gKJpurRmaUEBufwkK6lvzVEp/ycVHe7A/tMjCJfiVwm99qyyI/692J3cgQZS20V9
	/59h06Uoi2/O/ctd4vKXQueOTrG/ZUq/XZeqZ4VkTQiB/Zc4tVITmXYmLF8b9FXrEdj1OcGRRdV
	KAt7vO3nZ+bKE4VZBZ/MjeFbrRzco3au7pbduwq23QiDZAUUG7p6xj8HoHs8Cq9XeHcX5mg3nEi
	ozRg/VmaLuhq9E1S3p9c3qcLc0MZKX+hTyD07SCALCKwnOZkZpOvAFB+wDdodi28gerCDGaUXHZ
	ygu+XpOjpTPerd/EmTAez2UaMrfpnLLhdqahisZzoa4hh4EBTbqacGdRF+X1wivv2SHxBAcJEYi
	AMWXMq
X-Received: by 2002:a17:90a:d646:b0:3aa:fdad:7d6e with SMTP id 98e67ed59e1d1-3b5e0649444mr9257335a91.10.1796632336897;
        Mon, 07 Dec 2026 00:32:16 -0800 (PST)
X-Received: by 2002:a17:90a:d646:b0:3aa:fdad:7d6e with SMTP id 98e67ed59e1d1-3b5e0649444mr9257315a91.10.1796632336392;
        Mon, 07 Dec 2026 00:32:16 -0800 (PST)
Received: from [10.218.31.237] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6166c7c72sm7082008a91.3.2026.12.07.00.32.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 00:32:15 -0800 (PST)
Message-ID: <8ad0a412-125b-4079-a46e-b5fafd107cfe@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 14:02:09 +0530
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
To: Frank Li <Frank.li@oss.nxp.com>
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
 <axGWdAF-wBmvywQW@SMW015318>
Content-Language: en-US
From: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
In-Reply-To: <axGWdAF-wBmvywQW@SMW015318>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMyBTYWx0ZWRfXzqOg+1wXuNIt
 jBroRBDCZVshwiN0rvxGMJ0zRliBTLNC1yyBwjQB/MNOYJcmdvNtBi7W+vge42XAXzNzSWPHyMO
 n3LUcl1fGQvB1vbf+R5ZHkrfhrfOIHs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMyBTYWx0ZWRfX53DoT8HSyRKd
 IRG74ovGrMJnu0HKsfxsE6FU9auxCFTWRiaF+HVrWAiVYPdYUd2zLsitYdADikDNwjBaDk017DQ
 bcNKd6eTIx/FcbSmRJiaswDIDAJEMPQu9a7eOPQCWH6lyecNZgHcdycTtEqQGfTfZWKsPWLgFd1
 9IpVg9Ebaa3n981KZH+D06Z0iVmm1hEIC/FsObPh5gaXSCOQrmXS4Z8plmo9r9kWLZDH6lrlRd8
 MlNcwCnFL4taEiBMUZXQU1XBUc/bwayVP5X5nnzdruQuWgQlpMQBuNRnBqCxg2ESw5EmGUPrBVo
 t5D/0ErpsFtY2axOmUNcyLT6O+V6cPxAX2dazsi+8/Isc7Rfstxzf0MCwVGwFMk7VRRw2rdLO2k
 1QFzSWd+RdGXEeSfjaX11SuJCYEhXAnE2XWV7Rwvst4lBy03sJI1FrfYyH+QpbCX5BIaxXfobLs
 A37hTPtLhsexLG78EVQ==
X-Authority-Analysis: v=2.4 cv=ONiyTiaB c=1 sm=1 tr=0 ts=6b166f11 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=Ufkd7TeN4SElXZdTO5sA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: Q6ml7BeNANCf3c_Vv03NVh5odEQdH9PM
X-Proofpoint-GUID: Q6ml7BeNANCf3c_Vv03NVh5odEQdH9PM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 impostorscore=0 adultscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070023


On 03-12-2026 09:49 pm, Frank Li wrote:
> On Thu, Dec 03, 2026 at 09:40:52PM +0530, Vishnu Santhosh wrote:
>> For device-to-memory transfers, the BAM writes the number of bytes it
>> transferred back into the size field of each completed descriptor in the
>> FIFO. The driver ignores this and always reports a residue of zero, so
>> clients cannot tell how much data was received.
>>
>> BAM-DMUX needs this, because the modem can send packets whose length is
>> only given by the size of the transfer.
>>
>> Read the written-back sizes when a transfer completes, and report the
>> unused part of the buffers as residue through callback_result. If the
>> BAM reports more bytes than were queued, mark the transfer as
>> DMA_TRANS_WRITE_FAILED. If a descriptor other than the last one is
>> short, the received data is not contiguous and cannot be described by a
>> residue, so mark the transfer as DMA_TRANS_ABORTED.
>>
>> All existing users set the plain callback, which does not receive the
>> result, so they are not affected.
>>
>> Co-developed-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
>> Signed-off-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
>> Signed-off-by: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
>> ---
>>   drivers/dma/qcom/bam_dma.c | 53 ++++++++++++++++++++++++++++++++++++++++++++++
>>   1 file changed, 53 insertions(+)
>>
>> diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
>> index e62e411dc8f8b24ecb9443b0c7eafb73ecfe8f01..b5d661b9af3df05ebd1ef909dea66a98ba938915 100644
>> --- a/drivers/dma/qcom/bam_dma.c
>> +++ b/drivers/dma/qcom/bam_dma.c
>> @@ -834,6 +834,57 @@ static int bam_resume(struct dma_chan *chan)
>>   	return 0;
>>   }
>>
>> +/**
>> + * bam_update_rx_result - account for bytes received by completed descriptors
>> + * @bchan: bam channel
>> + * @async_desc: descriptor whose hardware descriptors have completed
>> + *
>> + * On a producer pipe the BAM writes the number of bytes it transferred back
>> + * into the size field of each completed descriptor in the FIFO. Report the
>> + * unused part of the buffers as residue, so that clients using
>> + * callback_result know how much data was received. Only the last descriptor
>> + * of a transfer may be short, otherwise the transfer is marked as aborted.
>> + * Clients that rely on the residue should therefore use a single buffer of
>> + * at most BAM_FIFO_SIZE bytes per transfer. The residue is undefined if the
>> + * result is not DMA_TRANS_NOERROR.
>> + */
>> +static void bam_update_rx_result(struct bam_chan *bchan,
>> +				 struct bam_async_desc *async_desc)
>> +{
>> +	struct bam_desc_hw *fifo = PTR_ALIGN(bchan->fifo_virt,
>> +					    sizeof(struct bam_desc_hw));
>> +	u32 i;
>> +
>> +	if (async_desc->dir != DMA_DEV_TO_MEM)
>> +		return;
>> +
>> +	/* Read the written back sizes only after reading BAM_P_SW_OFSTS */
>> +	dma_rmb();
>> +
>> +	for (i = 0; i < async_desc->xfer_len; i++) {
>> +		u16 expected = le16_to_cpu(async_desc->curr_desc[i].size);
>> +		u16 received = le16_to_cpu(fifo[(bchan->head + i) %
>> +						 MAX_DESCRIPTORS].size);
>> +
>> +		if (received > expected) {
>> +			async_desc->vd.tx_result.result = DMA_TRANS_WRITE_FAILED;
>> +			async_desc->vd.tx_result.residue += expected;
>> +			continue;
>> +		}
>> +
>> +		/*
>> +		 * The next descriptor writes from its own address, so a short
>> +		 * write before the last one leaves a hole in the buffer that
>> +		 * cannot be described by the residue.
>> +		 */
>> +		if (received < expected && i != async_desc->num_desc - 1 &&
>> +		    async_desc->vd.tx_result.result == DMA_TRANS_NOERROR)
>> +			async_desc->vd.tx_result.result = DMA_TRANS_ABORTED;
> Suppose need break loop here. Need check following desc.
>
> Frank

Agreed. Since the residue is undefined when the transfer fails or is aborted,
I will break out of the loop in both error cases in v2.

Vishnu

>
>> +
>> +		async_desc->vd.tx_result.residue += expected - received;
>> +	}
>> +}
>> +
>>   /**
>>    * process_channel_irqs - processes the channel interrupts
>>    * @bdev: bam controller
>> @@ -881,6 +932,8 @@ static u32 process_channel_irqs(struct bam_device *bdev)
>>   			if (avail < async_desc->xfer_len)
>>   				break;
>>
>> +			bam_update_rx_result(bchan, async_desc);
>> +
>>   			/* manage FIFO */
>>   			bchan->head += async_desc->xfer_len;
>>   			bchan->head %= MAX_DESCRIPTORS;
>>
>> --
>> 2.34.1
>>
