Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906652;
	b=5OJ34bzuJW29LgRKLlXBCsIQND9oBN8Co0hMG8HCFJylXRoJozB5aInabqNWOx+HVbVg
	 G3xYlLcTun1LxEfv3Te8XKB+BUA1YNNcJNvFXFm4PPytD/fEOWLx+Mbiv4zAcHhFA2Ysu
	 ZN+EzLO1ZcKnBbD07ij72U2sBZ8DcZbZHiOwD3B4E8iPR3IolN2ZmvWVMDC9fdnttWvP2
	 aSP283rmDNXU/yAbgFbOkg75IFyGfyDJbeFmF/XbPAZ6Uv0vqjDXFutnWoPFPjqu1zMyY
	 +NCf150LRywJm7f3+MQvH3NF1RULmvXZHjX2FAhwua5QuIl7F/XTngxOhmtWST7rLlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906652;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=/MqKMfpMg2ECd3wxztcwDvL793nuj981GNa4r4Z/BTc=;
	b=jrQraAOPW9qwQWKhg9oI7jUIJitnwdKIw68Le8pj1Xjv74mR43LdAmdUFXuZ242oMc2C
	 Im1S4P434ln4vA4tgAPfpfsknTA0pVJWzphGhiQubMTazrL3In0V9nwNvPMEH17Hp6joz
	 EUZqiDB8Rw04agCQv+0oHWYQFDd25dFiaycJscKIk+ZL0bb/Q6i+Jhkd037+VFAbTg64q
	 Hwc0heTHcvHQaL+ra11hdYwwJTvaqaF9u1KkeTAwpqhsliTpMLBDIW3njhI74COquGP+f
	 k6LilL/O1PHBjOBSGy9cw7lKz3thxwQGC0r5Hk0yQJOLyLRJMQ1aS787RvOi7V3BX0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=f+8DGkaG;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=aAHzaNam;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F7D4606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 12:44:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F7D4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=f+8DGkaG;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=aAHzaNam
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796906651;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/MqKMfpMg2ECd3wxztcwDvL793nuj981GNa4r4Z/BTc=;
	b=f+8DGkaGVCLEatql0lRHVNfO6yx/ISLIlOqOxHT/Rncayd6gRw1lQgi8ItCyW0AvCz9HCh
	h4nEjNKd9fs0DZgFfgqSioQfHSXpyo2zyGIqU1tbgNtOxm1AuaeaeW6sa50F792A5fS04t
	1Y1K/bwg/zl2FZ63uHKb3OKc+5JFXws=
Received: from mail-lj1-f198.google.com (mail-lj1-f198.google.com
 [209.85.208.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-261-eCsxUqnLMom-spsY4JuR3w-1; Thu, 10 Dec 2026 12:44:09 +0000
X-MC-Unique: eCsxUqnLMom-spsY4JuR3w-1
X-Mimecast-MFC-AGG-ID: eCsxUqnLMom-spsY4JuR3w_1796906648
Received: by mail-lj1-f198.google.com with SMTP id 38308e7fff4ca-3ae8023da24so3851741fa.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 04:44:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796906647; x=1797511447; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/MqKMfpMg2ECd3wxztcwDvL793nuj981GNa4r4Z/BTc=;
        b=aAHzaNamFKgpo5yw8g3aC33Za3yGqbsMEfr+NMHT6FdAmsZX1W98rRobxjkZu3XF/1
         2762mMTBnzmuzvElnePqZW+e94OOrs86ZGnm7ziqmY65Pq13qW6YT2p7H+HnG1qwMuoS
         4ndBtRiv1P50WLh5gBHiGvD04xF9ECZcIC3MSu+LX2motSd3Uj48yeXBpUdz8LP8CRy6
         dc0O9ZZVPwtbPr2yicNk+Abdknp8JWhDxuuz2H3j380iddSCEUiyVQ7mH2z1gEPTzh0w
         In3Mc6ysQbYol1882s69YNR7RpAwwaJDAcHatFRw+bPUyLvEGFF3sW0DLDloG+QreI/V
         CE4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906647; x=1797511447;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/MqKMfpMg2ECd3wxztcwDvL793nuj981GNa4r4Z/BTc=;
        b=N3waW2Ui3W+Au8a2NQmmyNCf4+qXPtKvG+32QOjE/o1UF9hs1jjpXNdWccrSc3yEdk
         89cXfnNRYmkrYzTPgEcJDHVcQ3wgLAGXcW8FvTHWDb0HZIzA/buCI7zcqZ3yyz/ebbzj
         TdBcnyDN/f6vCaLKCXCqYctpFYGBVPVJV9IaPbmUThbArzOAbL5aE/vahQDlYMbcVEFJ
         MzCO2/WI9XUE1bpgSZH+VxNYLmgXlycovNRBR1UxABNSjbvT5ElNFoJf6IfznusSSqK/
         ixs+LBmIamL/IMVQ9aY+jGFzxscLgvoErh2ro/UT7zb8rzvkuIPwm3MeeK716DwPKNmY
         anIA==
X-Forwarded-Encrypted: i=1; AL+hErG9tA/AZ81N++tUn3q9QmN99YCaMb5JN+BdAEf8QdCxrbYPPGhUf79EZcaPjzczAKll4bPd6Fg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZWc3irHSIhVouZZ4zIfb3HrghnMPXxOhXeCWlvnKMbS/2gITS
	mti6QGFIM7xidqzRTuI/LDl3wwJerIEQXc0Q+cQvLai5b2F3vSDudT+dg9hOak0aSMfvJfiwTTB
	dt1WEiT2x5RWE7L+HTP/0B6nH7kOxdxR1NcNJezbYm4+P2qG4zTfpCH1HTw==
X-Gm-Gg: AZFdTZfYPbcsLUuHC6jclho76oOf10HCtvKCM8eOemNhq96ZIieWr+oKtPpnCyElDqM
	rbbi3XLPxh4in8lQGpsReKGXpUsB2EQ2V/z1rtf2tu0Ih3BZ4tsONAKqXfSarANGykUhUM5zyYh
	H2PnjaQnqnUfodC/hegk7XfgAKaXhBR3LgEQTjwoANX/81l14zIeV9S2mcSPgUapDfhfWg+NZLU
	anWJXBu7Lv3QjiwmP4DamGf0abpwzqwPjmRWsw13n0euEztzwyeLbP6JHPq3LkLmsBYfzXMXnAp
	zfmpa7hZxlwwnkmkXsTDFOuTMgxinl5LNWLgpnguIUviwshTFG1hejJh+Hy9c06RGNE6Kcvlc6+
	qr09He+0kqSQeKRmZuKPgo5/dmKS1jcwuOBg3cp3fggUh0u9N77yZXbfpMLfpOcmpH+RrgV8K1m
	YL5pQGxBGob1WRcEuljKCyO2qVRdVYxB6keuDVASC99rsW
X-Received: by 2002:a05:651c:3127:b0:3b0:22b1:5f5f with SMTP id 38308e7fff4ca-3b19074c2b6mr4572651fa.2.1796906647423;
        Thu, 10 Dec 2026 04:44:07 -0800 (PST)
X-Received: by 2002:a05:651c:3127:b0:3b0:22b1:5f5f with SMTP id 38308e7fff4ca-3b19074c2b6mr4572511fa.2.1796906646906;
        Thu, 10 Dec 2026 04:44:06 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b04583c9a0sm11532801fa.6.2026.12.10.04.44.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 04:44:06 -0800 (PST)
Message-ID: <3dc7cdea-5cf8-44a9-80ab-f3b27d5f0568@redhat.com>
Date: Thu, 10 Dec 2026 13:44:04 +0100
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
Subject: Re: [PATCH net 1/6] tg3: defer reset work when RTNL is busy
To: Magnus Lindholm <linmag7@gmail.com>, netdev@vger.kernel.org
Cc: pavan.chebbi@broadcom.com, michael.chan@broadcom.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, Prashant Sreedharan <prashant@broadcom.com>
References: <20261204185640.2332668-1-linmag7@gmail.com>
 <20261204185640.2332668-2-linmag7@gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261204185640.2332668-2-linmag7@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 19:54, Magnus Lindholm wrote:
> Close and suspend cancel reset work under RTNL. If the worker waits for
> RTNL, the caller cannot finish canceling it. Use delayed work and retry
> one jiffy later when rtnl_trylock() fails.
> 
> A driver audit with Codex identified the lock cycle. The reproducer
> queued the worker under RTNL and canceled it before releasing RTNL. On a
> BCM5718 the worker deferred and cancellation finished in ten trials. In
> a separate trial, releasing RTNL let the worker reset the port. The
> deadlock in the original code was inferred from the locking order.
> 
> With all six patches on a BCM5718, ring_reconfig.py passed channels and
> skipped reconfig_tx_stall (no combined channels). Changing ring sizes
> resets the PHY on this 5717-class ASIC. The ringparam traffic check
> timed out at 1 RX / 31 TX with a nominal five-second startup window.
> Peer reachability took 8.7 seconds at that depth in a separate run. TCP
> then passed in both directions.
> 
> Fixes: db84bf43ef23 ("tg3: tg3_reset_task() needs to use rtnl_lock to synchronize")
> Cc: Prashant Sreedharan <prashant@broadcom.com>
> Signed-off-by: Magnus Lindholm <linmag7@gmail.com>
> ---
>   drivers/net/ethernet/broadcom/tg3.c | 16 ++++++++++------
>   drivers/net/ethernet/broadcom/tg3.h |  2 +-
>   2 files changed, 11 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/net/ethernet/broadcom/tg3.c b/drivers/net/ethernet/broadcom/tg3.c
> index 95827df4cf6a..86ef8e438988 100644
> --- a/drivers/net/ethernet/broadcom/tg3.c
> +++ b/drivers/net/ethernet/broadcom/tg3.c
> @@ -7238,13 +7238,13 @@ static int tg3_poll_work(struct tg3_napi *tnapi, int work_done, int budget)
>   static inline void tg3_reset_task_schedule(struct tg3 *tp)
>   {
>   	if (!test_and_set_bit(TG3_FLAG_RESET_TASK_PENDING, tp->tg3_flags))
> -		schedule_work(&tp->reset_task);
> +		schedule_delayed_work(&tp->reset_task, 0);
>   }
>   
>   static inline void tg3_reset_task_cancel(struct tg3 *tp)
>   {
>   	if (test_and_clear_bit(TG3_FLAG_RESET_TASK_PENDING, tp->tg3_flags))
> -		cancel_work_sync(&tp->reset_task);
> +		cancel_delayed_work_sync(&tp->reset_task);
>   	tg3_flag_clear(tp, TX_RECOVERY_PENDING);
>   }
>   
> @@ -11262,10 +11262,14 @@ static int tg3_restart_hw(struct tg3 *tp, bool reset_phy)
>   
>   static void tg3_reset_task(struct work_struct *work)
>   {
> -	struct tg3 *tp = container_of(work, struct tg3, reset_task);
> +	struct tg3 *tp = container_of(work, struct tg3, reset_task.work);
>   	int err;
>   
> -	rtnl_lock();
> +	/* Close and suspend can cancel this work while holding RTNL. */
> +	if (!rtnl_trylock()) {
> +		schedule_delayed_work(&tp->reset_task, 1);

Trylock on rtnl should be avoid.

I *think* that moving all the device control path under netdev_lock(),
comprising the reset_task(), would allow for safe cancel in tg3_stop()
by releasing and re-acquiring the netdev_lock around the cancel operation.

/P
