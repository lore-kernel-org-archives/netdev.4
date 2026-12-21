Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797891907;
	b=bb8ra8N/lvZt2StHb5ggC87CQcy9PgObI5LEfgIsqSuwhPiAHF2JlDVZhzZdjFGoidGV
	 PKoBL8Hv1+r9sV/kv3uK9m5iamrFDkb1rl8Tqw5S7IB6kvm1Ubfa59G+3h59B+AAAVwyo
	 PkUaXAKcuZcU22BWvgwMFyxlESz/m7HrE2EzeOrDSRc9wdYc4FMK9y0lc4+pNekr2cQFJ
	 lbcys/tdld65uEovGFsEd749HiT5IHpPw/KG5oD1imglCo5y6mG5n2pRRzgZG6GNIr2O3
	 aangMtxZ49D+NCvWwquiWPPNejTaE4+BfdoSJQOjC5QiUtgVZppRJlV6yXvJ5UM6Uvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797891907;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ioyD3QSYS4JII91Mg3UUlzsEQ40tES8IRGYnYi+fFgE=;
	b=1AvHXgLZ8lAFYUJ0Fk6t2OZ+uiJQd6XoqXbPPuVafOv09ddVlRS7tLjNcgm1ZSnZ2bwa
	 uIcF+HlgQiKjQURKpt5fsMet/UTk1VsDOCYIR2ldunO+Y1jznCRCpooQySaswLRIAv1ou
	 Vym6vsem78JEDz7YSgIIzwoR2WZQpFhqhAVOsclINhbqFkx7yP0BICK3ejeovgkSVqksO
	 tcnh6wZURyeLf2qLSPJy5Eifvc1crdt/vW8LLU0q4HwJIqM7ITMx9zLvBwSYdCDt4iQBe
	 jlOCbda8WRaOgH6ayWPxOvS3F6aJsvxqzQcwGxDN1dCFdheKK/Ky+vPXEfyUZe9TRmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="K/jats8q";
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C7B7606A330
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 22:25:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C7B7606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K/jats8q
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so1552955e9.0
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 14:25:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797891905; x=1798496705; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ioyD3QSYS4JII91Mg3UUlzsEQ40tES8IRGYnYi+fFgE=;
        b=K/jats8qabZ0/A4CkwKQBtuL50r699KAgd0jfzhBlO/N+pSFIN+VdcPW3CJ9V0NsVR
         63S4Sb0T2ddlO4Xh1Y29myuOZ5n4FCfE9Klon54tLFqk1npOpuxBUEuiA5S6yyeOjCpo
         +51UpTr5m57zhaQW0y//Ss50aqupVMWsU8k6BRO4QZn3EEPGEmOm6OoxsDQnpvcycHJY
         dxmCXxs7d7zxyFgdtcIZ0S7avCdGOw9UyUeQ9Z6lBeNzKUHc/o9aKpJpl0DNi2vE8txy
         Av86ms9csMqJoGVKYuP1NeHCxlAg/aL1of3H9iMrm0xMHYKxXsiaydPoyTSyg+rRbGxZ
         qh7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797891905; x=1798496705;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ioyD3QSYS4JII91Mg3UUlzsEQ40tES8IRGYnYi+fFgE=;
        b=Vc/FR3U03jX/tt5cDJRLHbf6xd38sv3WVeM8KoCf5toYOYTsN6ABZkmF67eTvZG1CW
         czpHFPk5DMyufZxhnxh29yRg/xgYGmyflhCGH2C1W7MGsHbvYcDZc5q+b7wLtN7tNdhc
         UJYIgrTM/uJr/c8tqXwn95dsL/yVv8G92AyghtS9gR+At8JbDJ4924lS9WPzbJ7YxH5p
         VuyFE3lsMkswLzMSyKo0DO7u8TI1myYPZyMXdkRNwnktOVFFtU23SL7JiOz5RmuKoKvj
         UeGAvPSrempl+XsnGZeX67lTY7wOgnrfrGOrSJqBmVXwYG+9bj30QxoQ7ojZfCbILyZ+
         uFSw==
X-Forwarded-Encrypted: i=1; AL+hErH1tHOpY0SF2/gGBtz8Qpi/i3fYwyE+5qxXkvU5XBo0vxdR1c5bLFoR4UAHRNs5HPk1C/fOsyo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSexEsm9Yw3jFMU1xc+RlEV3nw4QgIenG5sg8QIppeVZiZ0L36
	3vyT2mkhBt/iMnz3uCnPguq2u/mPvBfbqnkIfHoUudcwumdBXRHYBFFlqmK5jg==
X-Gm-Gg: AZFdTZc2cYSws6RXeGhhLUXpUx4GnOb4I7uSAsdo8EUi2Fsnfwqh69D0t31KAFJswc+
	yCNWJ2wJ4zQP3r6252wjQyhkptcn2T+rwmScdD4Wiuhj70q/TuNHFTOiBXLRhazadyk3UtvXnNv
	Jq4qreuhRBMr0VlHS/uihc8ktuo939r6M7WjqIjkt7i0hyzAoa2fOLPiMjJ0A56pD42D48s/NDm
	jJjtRvUErcvKpe5KZ96Pl4KsMMl7JL/xs+heVMQ6VstKFTlzW/CllzjIBKAjl7NRCutDJkiWKyO
	ESH4k/qFywryqdcPgcAUjL1slccj23d4n3Cqt5ouWRwhqokAvZCnXyAi8eLvEJzhTKpj0VwZDee
	qt50rcYV9veGXa/we/19vWT7yvsBHcteXFmGTBdgkARLsahpULLfbbpY0Y0SOyTPpH6GSG/SWwk
	agA2AKZYiIsc7WwcY3H53kSeEaLOqQMUBIKYPNvWckdkyEKwSr0S902oRmIQb4fcZ0u9tf6Lp7D
	y/oMYk7T/4/EAf5nkfOQS13yMgSOiPULRRip0wmAzxIj2J/3fhhzT6IGGHXCWhXD+0ZRaY9h8tI
	0ovHQpBBWVuLb09VUhnhQRO7QMfd5GOr5zXV6AwQ22r+0uwE0Jmw9vx1s3I6lUonCATlxlx90xO
	2iBv+wxl/yqkY667kbRnrmq5mSN5CKMHPOoLG/K6TiEvGGuBWed3G30qdROwPdbb4nWZAycp4n9
	OCE4xVS8bGNXZ8o5l55NbT9vGMoIzs1LAGmXTIKpk4PyPEAQ==
X-Received: by 2002:a05:600c:4ecd:b0:4bd:c862:b807 with SMTP id 5b1f17b1804b1-4bdcf8ba12emr2774885e9.8.1797891904785;
        Mon, 21 Dec 2026 14:25:04 -0800 (PST)
Received: from ?IPV6:2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c? ([2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm20701124f8f.9.2026.12.21.14.25.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 14:25:03 -0800 (PST)
Message-ID: <e394260c-3b1f-4597-b22e-3a3af7b6f207@gmail.com>
Date: Mon, 21 Dec 2026 22:24:59 +0000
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
Subject: Re: [PATCH io_uring v2 1/1] io_uring/zcrx: don't sync dma-bufs
To: Mina Almasry <almasrymina@google.com>
Cc: io-uring@vger.kernel.org, axboe@kernel.dk, netdev@vger.kernel.org
References: <8e93a756a3b8fea2be7935d34e1b833fd98e40ea.1796301395.git.asml.silence@gmail.com>
 <CAHS8izOsFoXbjZyQ1ypMwOL7Z5fJO8-WLzCdKYG2nq-eYdudxA@mail.gmail.com>
Content-Language: en-US
From: Pavel Begunkov <asml.silence@gmail.com>
In-Reply-To: <CAHS8izOsFoXbjZyQ1ypMwOL7Z5fJO8-WLzCdKYG2nq-eYdudxA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Mina,

On 12/4/26 22:03, Mina Almasry wrote:
> On Thu, 3 Dec 2026 12:38:24 +0000, Pavel Begunkov wrote:
>> dma-bufs follow different synchronisation rules comparing to normal
>> memory, the user accessing it must use proper API like
>> DMA_BUF_IOCTL_SYNC. Don't sync dma-buf backed buffers with the
>> dma_sync_*() family of helpers.
>>
>> Fixes: a5c98e9424573 ("io_uring/zcrx: dmabuf backed zerocopy receive")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Pavel Begunkov <asml.silence@gmail.com>
>> ---
>>   io_uring/zcrx.c | 6 +++++-
>>   1 file changed, 5 insertions(+), 1 deletion(-)
>>
>> diff --git a/io_uring/zcrx.c b/io_uring/zcrx.c
>> index 21e042b3ccb9..ed5e81434bd9 100644
>> --- a/io_uring/zcrx.c
>> +++ b/io_uring/zcrx.c
>> @@ -354,7 +354,7 @@ static void zcrx_sync_for_device(struct page_pool *pp, struct io_zcrx_ifq *zcrx,
>>        unsigned i, niov_size;
>>        dma_addr_t dma_addr;
>>
>> -     if (!dma_dev_need_sync(dev))
>> +     if (!zcrx->kern_readable || !dma_dev_need_sync(dev))
>>                return;
> 
> Nit: checking `!pp->dma_sync` here instead of `!zcrx->kern_readable`
> would tie this directly to the page_pool flag set in io_pp_zc_init()

I thought about it, it didn't make much difference to me so I just
decided to rely on zcrx->kern_readable as the source of truth as
it's a single flag, but there might be multiple page pools. It
doesn't matter by the end of the day.

> (and pp->dma_sync is already in the same cacheline as pp->p.dev). Either
> way works today since io_zcrx_append_area() enforces all areas on an ifq
> match kern_readable, so fine as-is too.
> 
>>        niov_size = 1U << zcrx->niov_shift;
>>
>> @@ -1425,6 +1425,10 @@ static int io_pp_zc_init(struct page_pool *pp)
>>        if (pp->p.dma_dir != DMA_FROM_DEVICE)
>>                return -EOPNOTSUPP;
>>
>> +     if (!ifq->kern_readable) {
>> +             pp->dma_sync_for_cpu = false;
>> +             pp->dma_sync = false;
>> +     }
> 
> Matches mp_dmabuf_devmem_init() and looks good to me.
> 
> Reviewed-by: Mina Almasry <almasrymina@google.com>

Thanks

-- 
Pavel Begunkov

