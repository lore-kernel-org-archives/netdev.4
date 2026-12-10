Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912242;
	b=K0rroHRu46K1kxX7MTs4Lql5EcRahU6hbuX3vaZCPp/vLTjLdvrfBV9kQOCysut0vHWb
	 dXl5YFXpN4YmRtAN97baCA+752NmiJqxYJrWXeDdr1gzTPYfJlWnMCYUGwf7XQVU/pqM3
	 SadQUoFU/yo9T791TYqmPjQL3vvOhyUdB/qzlc3tTFz0a/pu6yMI5Z6Fzw+5HoELAm7dc
	 BehFxjhZdS5Gq+231ougMk5/W1rbE3tSSYklRS7piK4IABDuZP12TKlW+lnVz4bKXNJ3z
	 9mgiCbXLN5lVQqiEVIEUGFbfmP21BQoY8SdKRZKIt8MNyTec8cCpUIYZgdrNCNTyvcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912242;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=eDgdbDJRkYV1VwKWeVCnW0IxXvAnpLZFMr+8eE+PLZ0=;
	b=J4yQplFP+CM2uWehmdDsf8MKL4QsWxNvN/YR6gMBlk6g+rsEgcrUsILHcJXKDdcO01qr
	 qG071tQEvzeonm6y6kL8H23rDibrjuTyLBk1FqgtfPI/dwCuOU3j2WiMcK/32DXr5B93N
	 n3ogOLIzWgMeqa/xAR5MEaLkxslLy2mTEUXq9HPmUhRTjsOWOj3DVQz1899S0DmTIL8Ny
	 2ylsLJrvD/+tHX2eGJku1ZYkEoBaF9MbgEnC4Au+bUzuhVOhCa/+g8N0LUmxY0wufho/p
	 aiBDrjBU+jIy+hFTzD8BBuiBrMRSZyxbSzCf2z8Qov1NsBEMLoSDyzGTjtuTNaPq7Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FwrVfUBj;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=cCYlSIJH;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBB96606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 14:17:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBB96606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FwrVfUBj;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=cCYlSIJH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796912240;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=eDgdbDJRkYV1VwKWeVCnW0IxXvAnpLZFMr+8eE+PLZ0=;
	b=FwrVfUBjo8fis0An+Y750Mp4DOOxznc2O3+jT5TtU7ZOGBtg+HxIwRKioP7p8WLdCs87/D
	O/sc/q1TLkec1iB6la+0IAW3He35ssexfW5I4ytZz5T6kJvhuM0zffpiDvbB79O8KEJYUC
	rY0S2Zq1snDK3WuZgB9FAmoJIpa7M1A=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-690-OXxN-UMGNVqtXWkS5TRmZw-1; Thu, 10 Dec 2026 14:17:18 +0000
X-MC-Unique: OXxN-UMGNVqtXWkS5TRmZw-1
X-Mimecast-MFC-AGG-ID: OXxN-UMGNVqtXWkS5TRmZw_1796912238
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-48df02b91f9so644069f8f.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 06:17:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796912237; x=1797517037; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eDgdbDJRkYV1VwKWeVCnW0IxXvAnpLZFMr+8eE+PLZ0=;
        b=cCYlSIJHBlzad1ofeqOhxfJ/aA7lbeycZdRqGw4cLKNOuVfNG3pHgV6btw3Abxgc2q
         1Jf2Y/r5oJfCbEmKK97JWwvHrV3dMD/S+O4tj5YG4z+sQQKLYUcg/CzcGYwy7CaXD6cT
         xtGkvpcGsqDkem/ImPfWwa/+AfLKmUV7pPrrNVhS64gppXxsSALvL7KTbO0gw4kS+1Bj
         ax8hirdk4c946fNNoIRP076aMA702BqzTz+HI8X/ED6uLAGP9hhIVEbeGYonUJnWUZfM
         TF/Zh1BaO9qNAzQwqolaJveVeJihFt39nCDgyxZMsW1yhJQSCNF+6qEKF3SU066bW7eG
         TZ9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912237; x=1797517037;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eDgdbDJRkYV1VwKWeVCnW0IxXvAnpLZFMr+8eE+PLZ0=;
        b=1iEQ4JSBmQnMSwhvR976illWkFU6o1kkHiHHyxYhKGqDA7H0k6kOuuY9TRQxnS0/ux
         dbo+l5T233ywnCDpy7d2ccza9r9YhROYZQXpuksU4yqbvkxyHT84KWz1PZdyGR3K+pQv
         W909+PRcOZMDbQoWmg2Qra63j70VunloPwG/BfHHIbpMNW0T/KCyJskSiCagC+b+0oW3
         0BiUAVl17e1KJFPTTR0ZUEKz6UVWGo0CZiAINNI9UdwzuvvMwZmQW8EZWR/Jtb02MVoy
         5H6Z7ihlEs6er0+zC++MIRdVFUSzpnUx1mIp6Do+hEK+5hflANeLJfo17S4jX82RCFZH
         41jw==
X-Forwarded-Encrypted: i=1; AL+hErGrHNbM+UefjWfoJvnO9lS0qfAHnR9DW2SP9Bf0O/oP3RJ2y25bfmOEjeiKjzmM8tJsKRYdMOo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+N+Xhk3T1ufrgxH4DlD/Urp6jYTV9l/Hk59PYqRA3Nr+WVk4/y
	tobPBIwTyuLx6TIcX/KcbMYp8HCj9V+E1SID/dd7t1cNM1BqtBC9tMEw0zSaSxS/pCukejrnS2E
	Vrg42zuykHbin6yXlrUg+3XrA32MrNQEtUCrwe2AArZJetYFGZuaApnb+xg==
X-Gm-Gg: AZFdTZewv5rAoKvPMSYktwUxQEx9XxRUFhl9isUuTW/WtQqRehJGH5rU09sGXoDzqMz
	vdjAsz7jmJ4lsFI5OvimrV4hWU3+W3CM8pJvRpHk3B1xlG72RmCEJeEG1KDTuDYlXqIkwKohVs/
	QsBZlV+R73DIDmRptrNrYsc6RUSWIsuwEdh2N7N2dyXJX8hX8nyNBnZZF0kvrcAtJz+goB71LBk
	/6PkVo4l5KERRb1UcnY/flhZaAoxZbGqFUXYLTVUXi3cr5d96s6ZGgTLC+DYMAQISMWKsn+dJe/
	oI2mwZnEJjWrGr7zUFBVlxWZ9Bl1jyPBWm5G81fA0XHK3DNCWygeX5SplRFnv3p+ZYjW0wFhEue
	denhDlGDYgfkI8wU/sFWvhdK9ZDHVwzikG3ZIyOm0E3NxaT+Jz4HYxXnUSjuIytaRXucqmOk+xE
	JecX+y+PLpRQnJyUCnaEKE2SxK3j4znhH/SatPLNaUIPkX
X-Received: by 2002:a05:600c:1988:b0:4bb:b796:66f5 with SMTP id 5b1f17b1804b1-4bc19d60831mr54252495e9.6.1796912237422;
        Thu, 10 Dec 2026 06:17:17 -0800 (PST)
X-Received: by 2002:a05:600c:1988:b0:4bb:b796:66f5 with SMTP id 5b1f17b1804b1-4bc19d60831mr54252085e9.6.1796912237003;
        Thu, 10 Dec 2026 06:17:17 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1ad3975asm45998325e9.3.2026.12.10.06.17.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 06:17:16 -0800 (PST)
Message-ID: <90b29929-496b-4dde-9a7a-434a882dbabc@redhat.com>
Date: Thu, 10 Dec 2026 15:17:14 +0100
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
Subject: Re: [PATCH net 2/6] tg3: gate reset work across device teardown
To: Magnus Lindholm <linmag7@gmail.com>, netdev@vger.kernel.org
Cc: pavan.chebbi@broadcom.com, michael.chan@broadcom.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, Matt Carlson <mcarlson@broadcom.com>
References: <20261204185640.2332668-1-linmag7@gmail.com>
 <20261204185640.2332668-3-linmag7@gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261204185640.2332668-3-linmag7@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 19:54, Magnus Lindholm wrote:
> Reset producers can queue work after teardown has canceled it. The
> worker can then access suspended hardware or run after free_netdev().
> 
> Close the scheduling gate before draining the work. Reopen it after a
> successful start or resume, and disable it permanently on removal and
> shutdown. A boolean accommodates repeated stops and failed starts. Skip
> self-cancellation on reset failure.
> 
> A driver audit with Codex found the race. A modified BCM5718 kernel
> delayed watchdog work for three seconds. Close and PCI unbind each
> canceled a pending reset. An earlier diagnostic injected -EIO during
> reinitialization and exercised the worker's own close. The suspend and
> post-free outcomes are inferred.
> 
> With all six patches on a BCM5718, ring_reconfig.py passed channels and
> skipped reconfig_tx_stall (no combined channels). Changing ring sizes
> resets the PHY on this 5717-class ASIC. The ringparam traffic check
> timed out at 1 RX / 31 TX with a nominal five-second startup window.
> Peer reachability took 8.7 seconds at that depth in a separate run. TCP
> then passed in both directions.
> 
> Fixes: db2199737990 ("tg3: Schedule at most one tg3_reset_task run")
> Cc: Matt Carlson <mcarlson@broadcom.com>
> Signed-off-by: Magnus Lindholm <linmag7@gmail.com>
> ---
>   drivers/net/ethernet/broadcom/tg3.c | 70 ++++++++++++++++++++++-------
>   drivers/net/ethernet/broadcom/tg3.h |  3 ++
>   2 files changed, 57 insertions(+), 16 deletions(-)
> 
> diff --git a/drivers/net/ethernet/broadcom/tg3.c b/drivers/net/ethernet/broadcom/tg3.c
> index 86ef8e438988..1cd7fc92aa96 100644
> --- a/drivers/net/ethernet/broadcom/tg3.c
> +++ b/drivers/net/ethernet/broadcom/tg3.c
> @@ -7237,17 +7237,52 @@ static int tg3_poll_work(struct tg3_napi *tnapi, int work_done, int budget)
>   
>   static inline void tg3_reset_task_schedule(struct tg3 *tp)
>   {
> -	if (!test_and_set_bit(TG3_FLAG_RESET_TASK_PENDING, tp->tg3_flags))
> +	guard(spinlock_irqsave)(&tp->reset_lock);
> +	if (tp->reset_enabled &&
> +	    !test_and_set_bit(TG3_FLAG_RESET_TASK_PENDING, tp->tg3_flags))
>   		schedule_delayed_work(&tp->reset_task, 0);

This will add a contended spinlock acquisition on each tg3_poll(),
that will cause visible performance regression.

>   }
>   
> -static inline void tg3_reset_task_cancel(struct tg3 *tp)
> +static void tg3_reset_task_retry(struct tg3 *tp)
>   {
> -	if (test_and_clear_bit(TG3_FLAG_RESET_TASK_PENDING, tp->tg3_flags))
> +	guard(spinlock_irqsave)(&tp->reset_lock);
> +	if (tp->reset_enabled)
> +		schedule_delayed_work(&tp->reset_task, 1);
> +}
> +
> +static void tg3_reset_task_cancel(struct tg3 *tp)
> +{
> +	ASSERT_RTNL();
> +	scoped_guard(spinlock_irqsave, &tp->reset_lock)
> +		tp->reset_enabled = false;
> +
> +	/* A failed reset closes the device from its own callback. */
> +	if (current_work() == &tp->reset_task.work)
> +		cancel_delayed_work(&tp->reset_task);
> +	else
>   		cancel_delayed_work_sync(&tp->reset_task);
> +
> +	guard(spinlock_irqsave)(&tp->reset_lock);
> +	tg3_flag_clear(tp, RESET_TASK_PENDING);
>   	tg3_flag_clear(tp, TX_RECOVERY_PENDING);

Guard() usage id discouraged in networking code:

https://elixir.bootlin.com/linux/v7.4-rc2/source/Documentation/process/maintainer-netdev.rst#L463

and the above mixed usage is is IMHO quite ugly

/P
