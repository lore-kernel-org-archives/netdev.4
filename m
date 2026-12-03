Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302941;
	b=m/tLUF5JVfDnaincaEEakdRBC+r0ALwMRtld/09EysnIbtv1x8aUc8D3Jey+/6lFgJgz
	 psHxcDqmtgtEDxhnl7hNE98RmOOWsAW0m7lkGdd1jqskEziJXuEL8Eisfid6X831rsmLE
	 N+Mo6DIJNu82UmQDkrQqVwgs/POlABYqT4zguoiJDEmjT7RzQ+DnjyLZ5Qj2pESbd14/L
	 wFNsErTNzGVpWSXNJ1yxxCMryVeyxm6VvGc89TPr1a+79aJpDB12nqR+9uscCFbz72pYw
	 cTx+NdqRyLVR73zLvyt1QZV7E7AixqPHVm1EFw//RZMyt5fQYnehju4f19UxEQKEsxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=t8I1CCtq1rKgHsgQgOXyX5pWBdJjNWU8nyWYQ4bIFxY=;
	b=5NNsTX7UVMBkkGeh4DowLog18GuKnjI0tFpwlag1YaLM2+0BrjEgq+SBm3ucfait286D
	 BaIMOa/ae5NouZWuIQ5HZs2mNYCpAOh2sPo+9KBT+Tb/tjVUPkFw44CpbtnkgH/q3WqZH
	 ABf/iLBbM0UKrAWFUPGFXYFVgrA8k7h21keYTJTwfZT8Q3LTnzHL1H88bqw0rf3Y2WmEF
	 ukzOpX+lbNehgpLQEubax/d4dhvsEBmMhgQ5VtnW878HF97HNSZLVdOoFXLd66ACgRuKU
	 /Y5dCGqwjFzpVbVt6IKqZzmauiCbAjZVgJSjMaqXT0H+2+AZJv0liduQknHI5RabP2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=maMTEhUg;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0E4C606A680
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 13:02:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0E4C606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=maMTEhUg
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c51c294cef6so839502266b.3
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 05:02:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796302939; x=1796907739; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=t8I1CCtq1rKgHsgQgOXyX5pWBdJjNWU8nyWYQ4bIFxY=;
        b=maMTEhUgVZCDTTcV4H7yGUS0CVa3VRhSLkHNTaRyjWfiCaYBNoxDAhzrqifKGkW0/8
         D1I7zjrB2FV2DeSPlrvoUjCA+z6qNKM2vsDQM11wqw4lFiTJ2c5w7s2jZgRwxCMR/xDY
         U8RFgvPnIQhm6t9RvPx3ODxxdHSGwpbvYSBFIuB5clc++Mpogfk+xzI9WV2VuPsXN6aO
         5tHXgGor3zh2mrkywUgFn/Jo7j/Z/WKdNzhM1LzToeg4+YZiT5Pzrq0kwVF2dURndQAC
         hH4I43WgWLBJWGaIDeYUKVOADEDIl47hrO0dvx7GVxypRQZ37JPGScA2IXDYnO+w5Ys6
         Wbzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302939; x=1796907739;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t8I1CCtq1rKgHsgQgOXyX5pWBdJjNWU8nyWYQ4bIFxY=;
        b=iWI16UgF7/L6l/ue2+SBXnaL2+fA8ZIQ0JcVUsTt9hPR2+JQhmUP0kRalVJXO+hiRG
         iAqPwQJJib8iHf7bN9AksLSuQEwyB6wg6OEl3jgqEY+KxsR+9R9kGokK3bOaQz7zDBvi
         yLWShFcMuoUrpuPpj9+48jNjeHE1U3Z7Hki10bEdvhgWwRj54/LmuXx0JZYvTeCg/fOg
         5vmqXVlYBSDoJCg+CXObr9ec1YarLdiB4hhk5nGiXO+6kD8uw9Gdh0rh4B9JvTgO/cyf
         ajeIw+WTMK8swxQ4rahzUuiwKDpXL/ntXu+kWIBe0KjWpX2g789Q1K99QYnf/qDkaN6A
         BfUQ==
X-Forwarded-Encrypted: i=1; AL+hErGZ+etQxMgFmiQHJzKMaqFItPoM3XFabzgv2084EO9pQSZtmnnwofGsS0BeoEZqlw6McGmSCVc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/TKS9dWL6IHQWGtkJcVqzKD5L6+BwOiJ7IJmATYe3oIPtJ+lL+
	QfVkelKLJTaCzFQMMMZJde65pMqJp3Pu0NQZprdokNdf0dtn7CpmXv9p
X-Gm-Gg: AZFdTZctGgo037gzbY6nfWFzDC/IjRV2PRlAumLA/RM1G9oii31r2KhDVVs8xvxZ/08
	YfaCaIMXt2frxbB1+Ga39Ow6QkNAm/6I35Qoa/SVoP17rcTvbwV5Rtb/YpfQt0FOiEVM9XQ4P9b
	maCkZQcnbaSAmc/f1psXNc/caZonhU1rn37HQNluLOrbMp/wZVGf8vJJRQ/2Xw2EQgY5T5qRrKi
	rl5baybYykcA78E3w5PETbsltU6KDy+nv/18hJxCO2ejXK9/pYsq2mNASvEcGxgl8izIN5hZ/ED
	56AU7+0vCsRmNVV3nDL0ATJskkoeW5t9yTzS4CkwDBuW3GTjf7ixSRiTIgRcHF+nPWyESR+Qa8+
	M5Bd2qJWbJnzr6csxabg/iiaJ7zJmsvxtp6FW8AZtyRd4Xie9ed/mXpQEV/N/bUmnjcYWN44ZT9
	pItz/AWRKuMDuX4yDeMJiM+XeQMpLToLN8NrAmnIajkmFsnpTblpIl0r9GjwBczsZnGK9n3a7lY
	iI3Satf9/8wiHQQdSR6I8YzgibhWtnobQvKNK9pdqMbWPYp6cIwTtaVRe78iP8OmDXFvpr6J3Uq
	xHT4qz3Qc8AWkSNm0Md6i+R7xVnFw/glzYjQkhgGLtVAyHUmIwFWa5NyEJnDF8OE0JHjyRU3cq7
	+qBhmqlp7Wu5Z8KRRbHynt72OatgsWK3ssXWGwCSwExhlHHI7y39Tajda/kQPSuI6fV/27q2/ad
	EZQXE=
X-Received: by 2002:a17:907:a890:b0:c51:24a3:fdcd with SMTP id a640c23a62f3a-c513aace71fmr3610385466b.17.1796302938912;
        Thu, 03 Dec 2026 05:02:18 -0800 (PST)
Received: from ?IPV6:2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c? ([2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab5ffcad11sm81551927f8f.0.2026.12.03.05.02.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:02:18 -0800 (PST)
Message-ID: <a21f2b4b-ae97-478a-81da-3f21161e0790@gmail.com>
Date: Thu, 3 Dec 2026 13:02:13 +0000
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
Subject: Re: [PATCH] eth: bnxt: fix the agg page pool ring size on 64K-page
 kernels
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>,
 Usama Arif <usama.arif@linux.dev>, michael.chan@broadcom.com,
 pavan.chebbi@broadcom.com, kuba@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org
References: <20261125162916.1743123-1-usama.arif@linux.dev>
 <87zeuvkgv6.fsf@all.your.base.are.belong.to.us>
Content-Language: en-US
From: Pavel Begunkov <asml.silence@gmail.com>
In-Reply-To: <87zeuvkgv6.fsf@all.your.base.are.belong.to.us>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 11/26/26 10:49, Björn Töpel wrote:
> Usama Arif <usama.arif@linux.dev> writes:
> 
>> Commit f7dbedba6312 ("eth: bnxt: take page size into account for page
>> pool recycling rings") sized the recycle ring of the agg page pool in
>> pages, dividing the agg ring size by PAGE_SIZE / BNXT_RX_PAGE_SIZE.
>> Commit c55bf90a2112 ("eth: bnxt: adjust the fill level of agg queues
>> with larger buffers") replaced PAGE_SIZE in that divisor with
>> rx_page_size.
>>
>> On 64K-page kernels rx_page_size can only be 32K, so the divisor is now
>> always 1. Each 64K page still holds two agg buffers and the page pool
>> recycles whole pages, so the recycle ring can cache twice as many pages
>> as the agg ring uses. With 1024 RX descriptors, the agg ring posts 2048
>> buffers in 1024 pages while the recycle ring holds up to 2048 pages, or
>> 128 MiB per RX queue.
>>
>> Divide by the larger of PAGE_SIZE and rx_page_size to restore the
>> original size. x86 with 4K base PAGE_SIZE and arm64 with 4K and 16K
>> PAGE_SIZE are unaffected, as rx_page_size is never smaller than PAGE_SIZE
>> there.
>>
>> The ring only fills up when the stack releases agg pages faster than
>> the driver reuses them. On a 64K arm64 host with a BCM57508 (32 queues,
>> 1024 RX descriptors), a TCP receiver that drained its sockets every
>> 1.5 s left about 1.8 GiB less memory cached after the fix, 64 MiB per
>> busy queue.
>>
>> Fixes: c55bf90a2112 ("eth: bnxt: adjust the fill level of agg queues with larger buffers")
>> Signed-off-by: Usama Arif <usama.arif@linux.dev>
>> ---
>>   drivers/net/ethernet/broadcom/bnxt/bnxt.c | 3 ++-
>>   1 file changed, 2 insertions(+), 1 deletion(-)
>>
>> diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
>> index 52606db3f7b4a8..ecc4848499c307 100644
>> --- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
>> +++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
>> @@ -3948,7 +3948,8 @@ static int bnxt_alloc_rx_page_pool(struct bnxt *bp,
>>   				   struct bnxt_rx_ring_info *rxr,
>>   				   int numa_node)
>>   {
>> -	unsigned int agg_size_fac = rxr->rx_page_size / BNXT_RX_PAGE_SIZE;
>> +	unsigned int agg_size_fac = max(PAGE_SIZE, rxr->rx_page_size) /
>> +				    BNXT_RX_PAGE_SIZE;
> 
> Hmm, shouldn't the denominator be rxr->rx_page_size rather than
> BNXT_RX_PAGE_SIZE?
> 
> bnxt_rx_agg_ring_fill_level() already accounts for larger RX buffers, so
> using the default buffer size here seems to account for the override
> twice.

Oh yes, and I have a suspicion I messed it up while rebasing.

> IIUC, the purpose of agg_size_fac is to convert the number of posted RX
> buffers into the number of recyclable backing allocations.
> 
> E.g. an iouring 16K override would result in a smaller (too small?)
> pool.

Fwiw, the normal zcrx buffer circulation doesn't use ring_ptr, so
we can even shrink it to save memory.

> This patch had me thinking; The default agg pool buffer size is 32K on
> 64K systems. That's quite a step up from the default 4K on 4K systems.
> 8x more RX buffer memory as an effect of using a system with larger
> pages... maybe there's a need for a system knob? That's pretty wasteful,
> unless the workload is really HWGRO friendly.
-- 
Pavel Begunkov

