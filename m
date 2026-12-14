Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242258;
	b=OOM45aCFBNhR1K5fSEy8BlODUwiCsSu9bg2IpLbmS4+go99mNXyPwtQFbYj2DxIDSbal
	 0v1NxB+KgqZ3Oj7z3lstCndoLtSnTB3GBjYaMldyhpoJ2WatJrFiV7Z6XEGTgSbKrWSO4
	 hH0TUMKexMrKcXD9c7aXAMOmo7WtadHLd4cG18yKKNB96NAPLjzL8kvETF1pfAW9lByJC
	 0ECrzblr5Y6xfPKgQfpRt0jNZ1wm9T3+oKN/E8tdJCx42QA/zOhY4UNVK8iY/UtqpLp+2
	 kIeGqFgPQxa1Why638/89g09Y0aILPZfShyX9yxMLfUwppKRWGo967yO2SYMncjlScQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242258;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Mo/8gpMHuGskLqDVTMhLdatonfSbzjm0sOGJmLak5v8=;
	b=bsPyY6x7iigYhvJBkRP26YDv1Y3Jw3NE4Nn+iL+ygOheHI5V3guwM5gTcSo5AcPYnIMQ
	 T+rmvf6MfJaUgzbzTocCCeB9BRb8UcLcJA0ur7k9nH4vt9jThEQpA2xWGY6H6TwKM810h
	 DJ4lfmyhOUy0KVUIuqLWzRMKAB9xYTTImCNWU9NBTmYZxg5TkVGOJlz62ZwG+0zNghgAE
	 nceKA5xOEVXitPSQR35Uzh8YEE0FrqkCJhd7h2kCS99P4Lk3tMBfmFkjDan1Tzv6xRt0L
	 yYztFWLVqD6L8iGPN8WlhUqtoAYeXVZ/ibr/qzWj7K/ymI1nuO2s5Nd/t2UBVDNON2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SYrBq2ad;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SLsy4h4R;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A692D606A331
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 09:57:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A692D606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SYrBq2ad;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SLsy4h4R
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE8Bnno1569492
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 09:57:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Mo/8gpMHuGskLqDVTMhLdatonfSbzjm0sOGJmLak5v8=; b=SYrBq2adN/iEFdMM
	fhrZBamulwMqZ9rF4Nq/cdIFZyqJu3VNqyq7m60L/EbR3AUcI3LfTcL595jNmxmC
	0hZMXapJgXOzWzasrCY0U+rJipcGL1uYBkj/wt7ymSk8GaEPqdx5kjipwlesQE/O
	ZK5T/QfGEQVNJeQ4iskaOOzMe6IP4Tj3e1cNB2kV29HxItR9cuVQIMO5+6iLezTE
	6MOXpYJeDvf1tyJzCyes9AwKqRTVCE5MBs3UW8SijBHWy5iyCPHbUhpziSFN9rcg
	Rje/2JBQ9jvNUS9Rz6qZbIfm3IfSMX0+8FFWn17s9fR3sosL86LpbZwh/4FUM2/x
	T9tnHQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw0du9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 09:57:36 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f17b9759d2so18385975ad.3
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 01:57:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797242256; x=1797847056; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mo/8gpMHuGskLqDVTMhLdatonfSbzjm0sOGJmLak5v8=;
        b=SLsy4h4R456NPAZSg2+LUU8mvbuG0OO35tmwA8ngReBR+9SYjcsL169X2NhTLuM0AL
         G0Vsv7Ykg7AvhMvt5I1CD6afpI0T9RfNGG+Is9OqzJDt4fcwGHDCBcBLgqC7kufnwpQ6
         k27Usl3Wccz+w/OtI3ThNqAUJYGFFrYomqqNigbTupwAH30WkBIoSBiNQ3a9Rnn/hB/G
         5tatHzzVznqB0E8VVf5cEqntXZHP4k4BrSXuRLl230/smk5xPvosvwOBfNdzWsgT2MOj
         WZ/YtM9WYnHV67il/mRsNHr+q/Cp4qbzTMBRMM6H9sI/iJ5XQb+MJRXV6Bw7fJCJ5k89
         XdOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797242256; x=1797847056;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mo/8gpMHuGskLqDVTMhLdatonfSbzjm0sOGJmLak5v8=;
        b=e1YasFP2t8VcMi/I/ie3QhHo5AFIzWqwlFcKqrzDh9V4V+c1fy7laYAPWTGVi8vvAc
         t6AUCIvHE/knj6U2ShQ4eruCg5ADfNmHb/JqE3XORNvNduxjvCyuYsdc6NknKyYQHLho
         BSosd6SCX6YmMKmyHGyXnOmQKaXDwMiXhd3CfoGg6Wv0y8upilrvgm/coPzUq+60AH3/
         EzWhuPv4Z4ahACi3S9e1a/Rjsum1SOznaLtzHBdoTi7QXsqB2Uk8u14YIVcgukA73dgD
         WgtYyGrjWezfwJxo2KCfUbDwHRDF4ffP1rQfF0RVAcBLWZwXEFRDBz5KFC7mlMagr+74
         xqjQ==
X-Forwarded-Encrypted: i=1; AL+hErFxLRhvrJuTdGftYqgTwMVNW91BBYyL0rHBxQUn68iu3twxcDU8tyPhgDpvke/9JyXUNVNeFSE=@vger.kernel.org
X-Gm-Message-State: AB4q+uExMwVKTDcrhhzFpkHSDhwt7dk0u7O/wLG+22Pq51k9XWyh8JCV
	MNaa4NFg9yGe8mwx1T+zmABKtxOjvx1w+k7T3gL6bHFMbMqToB42z06L2HzlWAxUFCg6RhGnxs2
	ivS55e4ZyUNGclbuOmfGeDkN6cytUj38/wE4Pnr9h9zRVlrW+Q1VAXsOrZ68=
X-Gm-Gg: AZFdTZeui1REiYxGufoHR2qrbg9pS8hOgwcDCcvt5HF+11sFAO28cWUUQqqw74rWdkS
	WUyxXR4lkhDooT/hqKM8MambEERPk9rhbsB9tkMl3bPWv6nOyyq35LcR+znM3dvaGd8zSkktmbB
	nshvKMHgOHXfPDxEYfItxYSbdufjUplpBS3GIi0WEYFIrFszZEV7zfkEwLW8NZ/c/5CuDowXiQL
	EFly2+eCq2Odn4QL5EpgXYoWa5pdDzSc8SzprdC1Jso8Pnj6i8AyifYLZNNgJtQWKgAQ1mZoTpB
	LHgaP/4EX3+yD1a9LtH7FT0LyHXR/WvqpYHzYVQOL/9rUaQ+0MORkDWbAtDShuqnxr63AbmCHm1
	vyoKb4oMDbCK8/9tFItXemvYvNA5v7LQASrW7TDHZBHlpQy4v0yQ8tYfzBwE3d4rYPYaGUsrbOM
	tkh6WOfw==
X-Received: by 2002:a17:902:e84a:b0:2d9:4358:73ab with SMTP id d9443c01a7336-2f49f52981bmr55520545ad.19.1797242256075;
        Mon, 14 Dec 2026 01:57:36 -0800 (PST)
X-Received: by 2002:a17:902:e84a:b0:2d9:4358:73ab with SMTP id d9443c01a7336-2f49f52981bmr55520325ad.19.1797242255592;
        Mon, 14 Dec 2026 01:57:35 -0800 (PST)
Received: from [10.218.31.237] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b9c75esm37924225ad.61.2026.12.14.01.57.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:57:35 -0800 (PST)
Message-ID: <ebb5dda3-2101-49fc-bd6e-7eec8d97d5e3@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 15:27:28 +0530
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
To: netdev-bot+sashiko@kernel.org
Cc: vkoul@kernel.org, Frank.Li@kernel.org, stephan@gerhold.net,
        loic.poulain@oss.qualcomm.com, ryazanov.s.a@gmail.com,
        johannes@sipsolutions.net, andrew+netdev@lunn.ch, davem@davemloft.net,
        edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
        linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org,
        netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        deepak.singh@oss.qualcomm.com
References: <20261203-qcom-bam-dmux-qmap-v1-1-abc2e80a03af@oss.qualcomm.com>
 <179640396727.3146.6895938404656144166@kernel.org>
Content-Language: en-US
From: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
In-Reply-To: <179640396727.3146.6895938404656144166@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: CSSA4aLy6jPWe4c5gu3c-3e76RO1AaKh
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b1fbd90 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EW3ooy659_MBgHNYVo8A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: CSSA4aLy6jPWe4c5gu3c-3e76RO1AaKh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzOSBTYWx0ZWRfXymKRNBMlnZTN
 J8wRTH5wcmN/3/sOScCK3fdBwqH9k5iXrhmaWstghhAuguXkwW6zJKnaA3drK7UJ0rXC7Ovu1wq
 PiOIpr9iRFHK3v53QXQzUs2V7yc7Shz2B2UFRG9HJYs/tFNbta65nqDazOH5kWAdbfgU4WpyUSm
 8jJBOp/H6PHuQOfN6eFffrLg/YvbkVwR4GOS8ZVC4MH2Icbulo3eqV6pmZ5sZdfj/8FrdFD+P2t
 3So8o6KQUv2i1do2tSCmSVMhQaXfz7TPuFpcxk+PZUbNbhQZaMqYSLmW51Dm//1WxOezZdioLkN
 AqqselbX+Wj4+2OAdboFIc2JGgtBvVLfOFVZQu/HtJOdkV0GKWhI7HHkLUMuNEUZXmndeDwzmGc
 MLvTQgicR1u2Nj0HEJjWH/4Nxj8FVu+JABfmYnfj5sUiHpKPfxIpEab/z5CkR6Z6XOp8Z6xxtFk
 RMs6zJF1aajfbVAs4UA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzOSBTYWx0ZWRfX97F6pdQY0F64
 dZ3PXPt0Bs55mxQYim9ta0olcK8/LgdAKmiG+AQIM8oCIcuCGlnZfoD+JcaNMCCV5xuDc0I9tFv
 MrlmvKNrsmJXdX1WXgrZDuMZ0ymASpA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140039


On 04-12-2026 10:36 pm, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 · High: 0 · Medium: 1 · Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
>
> - [Medium] dmaengine: qcom: bam_dma: dma_rmb() does not order MMIO
>    readl_relaxed()
>
> --
>
>> diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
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
>> +
>> +		async_desc->vd.tx_result.residue += expected - received;
>> +	}
>> +}
>> +
>>   /**
>>    * process_channel_irqs - processes the channel interrupts
>>    * @bdev: bam controller
> [Severity: Medium]
> The comment says the FIFO size fields must be read only after the
> BAM_P_SW_OFSTS read. That read in process_channel_irqs() is a
> readl_relaxed(), and dma_rmb() is not specified to order MMIO accesses
> against normal memory.
>
> Documentation/memory-barriers.txt says the dma_*() barriers give no
> ordering guarantees for MMIO. It also says readX() is what you need
> when a device status read must complete before you look at a buffer
> the device has written.
>
> This matters on the platforms that use bam-dmux. On 32-bit ARMv7
> (msm8974, msm8226 and friends) readl() ends in rmb(), which is a dsb.
> dma_rmb() is only dmb(osh). So nothing guarantees the CPU won't see a
> stale pre-transfer size in fifo_virt. It would then compute a wrong
> residue, which for qcom_bam_dmux means a wrong packet length. arm64
> happens to be fine because its __io_ar() is dma_rmb() anyway.
>
> As a side effect, placing the barrier in bam_update_rx_result() issues
> it once per completed async_desc rather than once per interrupt.
>
> Would it be simpler to switch the BAM_P_SW_OFSTS read in
> process_channel_irqs() to readl() and drop the dma_rmb() here? That
> gives the right ordering on both arm and arm64 and costs only one
> barrier per channel per IRQ. An rmb() right after the readl_relaxed()
> would also work, if you prefer to keep the relaxed accessor.

Agreed. I will switch the BAM_P_SW_OFSTS read in process_channel_irqs()
to readl() and drop dma_rmb() in v2.

Thanks,
Vishnu

