Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796690607;
	b=MQUZD/moj3zM5mBmLpewxwOIAWGnbs6XoGuJdaFjdDg2Mwq487chpdlB0h9sYQjF7p5j
	 /axvI3R9Iu9FB4aIpAJUcdFPb7t4vDS30cFVue7Pph47PWnTOafn42ppk9X3pvaLYKSdO
	 Kii5HOykSEX+nQCkjPMpHeeyJtjq0lKNiX7KGm542tIUjy0y3WBDLKIDKhopSwL3iJNfa
	 mq2yBezjRSzJpQ075mdkDvsd98R/BioDJbadAVze15xJg1/2F7TJc4MMbmGwQ9GePLIlg
	 hNpXBZLBasQ45Yquhotdg4AJkoRk6UfH/eQCUSIQYK9YTKXCF/AZ0oRWlle04QJhnQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690607;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=P6Nu60cPmran3/WI1nrmoxEQkkCEjf/nu03TiXgtbxU=;
	b=YcmE8ZtVYVu7hWGxfUrKybhI47lj++zCsX7VneXW5w0FRcYLHOB9FkJRGOJVoMYSvojM
	 j0POcE8tls/u8/f5RN/sw8LcKa4gNFI8b3EWP9jherl/lqXKAHhqNj5YkqX795dDUDKjC
	 JxRUMxuTO22OgrUOc9DKTu61CWyGCqTg28hJAzJmiO5eJWtYOR4WLCDHBPW6c0HwgoFKA
	 RAmiqINLkMyu5iOD7Q+YOCHAETg6hmGZVf6v4+x+S2k9y84wrbqGAhLREhVoEggB6zDZZ
	 R6fXAFiNcgZqxW/C+WF3YTj285tt4Zse1e+V7vHjI1QwGpX2qirpmI5sQxwAjL+zShg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J3h+YRVe;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 645FF606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 00:43:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 645FF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J3h+YRVe
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so2632813b3a.3
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 16:43:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796690607; x=1797295407; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P6Nu60cPmran3/WI1nrmoxEQkkCEjf/nu03TiXgtbxU=;
        b=J3h+YRVeFqdQr69C2IxxWRx+SAF/7LFE88wOGFqkZDPVP9kW5/Koz2sGb1sxBuafiv
         OBrT0t4SzIorJKFBA51/xFehbrBx7+UlioExBMzM5oV5ZmgoE2rjPIAaDk93ZiyrR3wx
         29AYyYQ5O2fb+Lahh8VDEjDeybdNl+HrCFCHKShfherz9rIiJRt2t2OiCVASsuUbwhWZ
         crKR71fMsyDOtc7amtrkGThHtug32e2Ghbof6fvu4jrEMnzm4CutxLFO7V6IRxbihVVG
         r+VKIawlLtwC1jnyGoaytKWEOSvNP5InSuIDHcrkImGBo0MUifDEwr18uvsSuc8uhEzz
         Tvyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796690607; x=1797295407;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P6Nu60cPmran3/WI1nrmoxEQkkCEjf/nu03TiXgtbxU=;
        b=IiYQU5HsWtyZ3gqG13Ctkc4UyZpdGJF6LmUMhigZj5FvT137ZrxzHiQ5GtauM9Po8l
         WTLiFrsrbnVhYn+8a0F/nW2TmM1WFscbfXkad6qcDguSNF6qgpx5rEBO1/LxvXtnhDrQ
         9fOGfpAzIKgY4YkbpMs/lCt0iUEZeTPtuSWpElWXq4NZcPNxKElGrzpB0Rro49Y4NCrh
         iR/OWi8uz72hHAIy8BfPM/XUGzBwJ2f+FgsC3/tABpuDp9t4bObFV1K2aHN5ooySj6dg
         THA9bON71mgGF54jyi2JieLf0fX9+ERbGcdHl2VmgBJ9FQGp7fQVl/7gSoHjB8GULYJ1
         z/7g==
X-Forwarded-Encrypted: i=1; AL+hErH4SOQXww3zGPAZLDfGPclqrFaYIbLFxtMexfnvk1lLKluembNLjyTLspaPheIoyvuylwM357E=@vger.kernel.org
X-Gm-Message-State: APuU4Z9P2Xo9UAr8aW9QYQZgXKiHLncAmyEuta0cWatvWQDr3sRdwEA0
	mu5N8uB0+owuYG5HbKxDTzbnJD/o73MnQMOVh5sDNQA/lOqwmIuCz85m
X-Gm-Gg: AZFdTZeGE1Ox6ZVCCtf4fzgfDuEFjcQfHvrOL6zmyl/CGW2GiGqgENhZhMy1K2iEOsX
	arQEMJP36hk5bMfoFcB2kmb7F1p/7LTiNl2QqciyRbCEioyJtC05MyxCbp9+ugubkzafhLXFwgt
	HM1inPeR2JRK8tfiAdEAWTlFghNJMH4EpS+IDzKGaAWYLcauI+gK0XYLYIDF3jRRXHxTYY44Wwp
	O7TedVVFAmjC5n+6yTfejhBHPnwiUwgdi/xXnGiFpf/dBYkyXaL88/qm2wrfrNpOwpm0S9VJsI/
	ZRkj0CJlUNTB8zdLSTrXCnhASSPQ/Kvc5NcpLnmZVvAvi9hpfypPd/L3tSjrjaQh05JBxR8hX1e
	WHUn+D7wbj/H9smExey7hehkxKsAH0CbVcGQjkgxBTh/2HpJ/gEVkTt4tTPBYOnolg2tDZX6awp
	S6JX2KuVoZnMrsaLlZy2WpnClYu7rjfAXtsa0LjVJ0ReIRmyLriSD/qwaq5uudYBx6F5HfcpjG9
	BmeFD/61/Dk4MeUkIewNtDHjCiZ9hgj1snLxhPu+y917XzCdfzCyLZPC+JboeVxLKSBvt1em7LF
	/3wktLHiN9JmMztKd42FLd3/LfXkJbN6Cj4liiUqBjVWSuiH1KHO6uM=
X-Received: by 2002:a05:6a00:9e:b0:8e1:e0f2:4f71 with SMTP id d2e1a72fcca58-8e1e0f25252mr3165532b3a.44.1796690606619;
        Mon, 07 Dec 2026 16:43:26 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de1348d14bsm6608650b3a.45.2026.12.07.16.43.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 16:43:26 -0800 (PST)
Message-ID: <9952e3b6-a12f-42bf-9835-93a44ba9f283@gmail.com>
Date: Mon, 7 Dec 2026 16:43:24 -0800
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
Subject: Re: [PATCH net v5 05/10] net: au1000: serialize TX completion with
 packet submission
To: Jijie Shao <shaojijie@huawei.com>, netdev@vger.kernel.org
Cc: Simon Horman <horms@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Heiner Kallweit <hkallweit1@gmail.com>, Russell King
 <linux@armlinux.org.uk>, Runyu Xiao <runyu.xiao@seu.edu.cn>,
 David Yang <mmyangfl@gmail.com>, Herbert Valerio Riedel <hvr@gnu.org>,
 Danny Kukawka <danny.kukawka@bisect.de>, Mugunthan V N
 <mugunthanvnm@ti.com>,
 Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
 open list <linux-kernel@vger.kernel.org>,
 Manuel Lauss <manuel.lauss@gmail.com>
References: <20261202224957.3043478-1-f.fainelli@gmail.com>
 <20261202224957.3043478-6-f.fainelli@gmail.com>
 <2aa791fd-ceaa-4c66-bfe3-8f240b2501df@huawei.com>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <2aa791fd-ceaa-4c66-bfe3-8f240b2501df@huawei.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/2/26 23:26, Jijie Shao wrote:
> 
> on 2026/12/3 6:49, Florian Fainelli wrote:
>> TX completion runs in hard IRQ context while ndo_start_xmit updates the
>> same descriptors and ring state without locking. An interrupt between
>> netif_stop_queue() and setting tx_full can miss the wakeup and leave the
>> queue stopped until the watchdog runs. Use the existing IRQ-safe device
>> lock in both paths to serialize reclamation and queue state changes.
>> Keep the packet copy and padding outside this lock so uncached DMA
>> buffer writes do not extend the IRQ-disabled critical section.
>>
>> When submission reclaims a completed descriptor at tx_head, advance
>> tx_tail and clear TX_T_DONE before dropping the lock so the interrupt
>> handler cannot reclaim it twice. The TX queue lock reserves the idle
>> descriptor while its buffer is filled; completion stops at a descriptor
>> without TX_T_DONE and never accesses its payload. Reacquire the device
>> lock to publish the length, DMA ownership and tx_head together. Consume
>> the copied skb after releasing the lock with dev_consume_skb_any(),
>> which also handles netpoll entry with hardware interrupts disabled.
>>
>> Sashiko AI review identified the IRQ-off copy window; OpenAI Codex
>> assisted the lock-scope change and validation. An extracted-function
>> harness exercised 432 ring, copy, padding, IRQ-state and completion
>> interleavings under ASan/UBSan, plus busy and oversized-packet paths.
>> The baseline failed the unlocked-copy assertion, and omitting the
>> TX_T_DONE clear reproduced double reclamation in the harness.
>>
>> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
>> Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
>> Reviewed-by: Simon Horman <horms@kernel.org>
>> ---
>>   drivers/net/ethernet/amd/au1000_eth.c | 22 ++++++++++++++++++----
>>   1 file changed, 18 insertions(+), 4 deletions(-)
>>
>> diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ 
>> ethernet/amd/au1000_eth.c
>> index 1935b1d4b173..60631f0dce18 100644
>> --- a/drivers/net/ethernet/amd/au1000_eth.c
>> +++ b/drivers/net/ethernet/amd/au1000_eth.c
>> @@ -872,7 +872,9 @@ static void au1000_tx_ack(struct net_device *dev)
>>   {
>>       struct au1000_private *aup = netdev_priv(dev);
>>       struct tx_dma *ptxd;
>> +    unsigned long flags;
>> +    spin_lock_irqsave(&aup->lock, flags);
>>       ptxd = aup->tx_dma_ring[aup->tx_tail];
>>       while (ptxd->buff_stat & TX_T_DONE) {
>> @@ -889,6 +891,8 @@ static void au1000_tx_ack(struct net_device *dev)
>>               netif_wake_queue(dev);
>>           }
>>       }
>> +
>> +    spin_unlock_irqrestore(&aup->lock, flags);
>>   }
>>   /*
>> @@ -972,21 +976,27 @@ static netdev_tx_t au1000_tx(struct sk_buff 
>> *skb, struct net_device *dev)
>>       u32 buff_stat;
>>       struct db_dest *pDB;
>>       int i;
>> +    unsigned long flags;
>>       netif_dbg(aup, tx_queued, dev, "tx: aup %x len=%d, data=%p, head 
>> %d\n",
>>                   (unsigned)aup, skb->len,
>>                   skb->data, aup->tx_head);
>> +    spin_lock_irqsave(&aup->lock, flags);
>>       ptxd = aup->tx_dma_ring[aup->tx_head];
>>       buff_stat = ptxd->buff_stat;
>>       if (buff_stat & TX_DMA_ENABLE) {
>>           /* We've wrapped around and the transmitter is still busy */
>>           netif_stop_queue(dev);
>>           aup->tx_full = 1;
>> +        spin_unlock_irqrestore(&aup->lock, flags);
>>           return NETDEV_TX_BUSY;
>>       } else if (buff_stat & TX_T_DONE) {
>>           au1000_update_tx_stats(dev, ptxd->status);
>> +        ptxd->buff_stat = buff_stat & ~TX_T_DONE;
>>           ptxd->len = 0;
>> +        wmb(); /* drain writebuffer */
>> +        aup->tx_tail = (aup->tx_tail + 1) & (NUM_TX_DMA - 1);
>>       }
>>       if (aup->tx_full) {
>> @@ -995,22 +1005,26 @@ static netdev_tx_t au1000_tx(struct sk_buff 
>> *skb, struct net_device *dev)
>>       }
>>       pDB = aup->tx_db_inuse[aup->tx_head];
>> +    /* The TX queue lock reserves this idle descriptor until 
>> submission. */
>> +    spin_unlock_irqrestore(&aup->lock, flags);
>> +
>>       skb_copy_from_linear_data(skb, (void *)pDB->vaddr, skb->len);
>>       if (skb->len < ETH_ZLEN) {
>>           for (i = skb->len; i < ETH_ZLEN; i++)
>>               ((char *)pDB->vaddr)[i] = 0;
>> +    }
>> -        ptxd->len = ETH_ZLEN;
>> -    } else
>> -        ptxd->len = skb->len;
>> +    spin_lock_irqsave(&aup->lock, flags);
>> +    ptxd->len = max_t(unsigned int, skb->len, ETH_ZLEN);
>>       ps->tx_packets++;
>>       ps->tx_bytes += ptxd->len;
>>       ptxd->buff_stat = lower_32_bits(pDB->dma_addr) | TX_DMA_ENABLE;
>>       wmb(); /* drain writebuffer */
>> -    dev_kfree_skb(skb);
>>       aup->tx_head = (aup->tx_head + 1) & (NUM_TX_DMA - 1);
>> +    spin_unlock_irqrestore(&aup->lock, flags);
>> +    dev_consume_skb_any(skb);
>>       return NETDEV_TX_OK;
>>   }
> 
> Hi Florian,
> 
> The lock is correct for the current code — it closes the missed-wakeup
> window. One structural point, not a blocker.
> 
> au1000_tx() is both producer and consumer: the `else if (buff_stat &
> TX_T_DONE)` branch reclaims a descriptor and, with this patch, advances
> tx_tail. au1000_tx_ack() also reclaims from tx_tail. So tx_tail now has
> two writers and both paths RMW the same descriptor fields — that is why
> the lock has to span submission and completion. Before this series
> tx_tail was written only by au1000_tx_ack().
> 
> A cleaner split keeps au1000_tx() as pure producer and au1000_tx_ack()
> as the only consumer:
> 
>    - tx_head written only by au1000_tx()
>    - tx_tail written only by au1000_tx_ack()
> 
> A head descriptor that is not free is either still DMA-owned
> (TX_DMA_ENABLE) or completed but not yet reclaimed (TX_T_DONE); both mean
> "no room", so the inline branch can go away entirely:
> 
>      if (buff_stat & (TX_DMA_ENABLE | TX_T_DONE)) {
>          netif_stop_queue(dev);
>          aup->tx_full = 1;
>          return NETDEV_TX_BUSY;
>      }
> 
> au1000_tx_ack() already wakes the queue on tx_full, so the reclaimed
> descriptor is what unblocks the producer. This does change wrap-around
> behavior (wait for the completion IRQ instead of reusing an unacked
> descriptor), so it belongs in net-next, not this fixes series.
> 
> With single-writer indices the stop/wake side could later use
> netif_txq_maybe_stop()/__netif_txq_completed_wake() instead of the lock.
> 
> None of this blocks the series.

Agreed. Making au1000_tx_ack() the sole writer of tx_tail would simplify 
descriptor ownership. Since that would change the wrap-around behavior 
to wait for IRQ reclamation, I’ll keep the current locking fix in this 
series and take up the producer/consumer split separately in net-next.

Thanks for taking a look!
-- 
Florian
