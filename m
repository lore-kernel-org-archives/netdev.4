Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797675217;
	b=a/iC6mjlWh41cWuTOWgh1fT0Unr2NuMTTJvmsuHNQiipv+AZhPVkO2EVjac4Yxy3EcLl
	 7qmPTP0cpVV0+MS6z8OT1HKQNvK7VKQIUzM1eQ2C2ebcDa2jKD8Awt19oUcvcQDffxiRv
	 PXcNt7tmjM6zg42DFRqBI/Em4O6f85oOTO2QxIRxf0tw3XvHsCyRMhFBIE8czvi1HkHOM
	 q49aEjr2zDGCqxpKfiSJpJamm9iNCurBeoCucVXSJgud1XVdbtcr6vs0XhBqtrw6zACUA
	 yz1WnVtiZR3eeucRR74HhwTNZw8e5LAcV6khApXuCodBM0LWouSEsdbsCn8qayPeXkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797675217;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=PSdY0wlplGIrH7z2nVnfj1ZvGgZqwEUz54e3VhIdqOU=;
	b=HctNCFiWarfrlPfTqsz9Tnr0WbRqD8ms0n1qROv9vGn2WqmR7Re5PbCQLlvRUJA2AwRy
	 1Mll7lu0moU2U1LcJl4GHro/zU5ERUEr7JFRuu1HwvqHlqPE/ez/y51twQamjlKsl4aa1
	 NrVQW3AKUyP9FfP/fRoi9cZTxlmcrRFneu9lKEOHzCfcbDPZfI1D7sZ5kYV8X9QQ8l7PC
	 kGsbFlPy+EcpeY5BhZWjdJM8g+kueS2Pd68U0lcgLR7g6ECOMMdWH3v/bcvU8U0sChHAf
	 VUuUyH5bqlWMyDtKtUj4Bv8H1dB278bsjlxvFl9OTw/DDDZroLz4571O3vVpJruESuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TZ1B3pNL;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Dw80SDj4;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4F71606A331
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 10:13:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4F71606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TZ1B3pNL;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Dw80SDj4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797675215;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=PSdY0wlplGIrH7z2nVnfj1ZvGgZqwEUz54e3VhIdqOU=;
	b=TZ1B3pNLAbRwD5oeZ0Y64iftgC/vKk7judxFzhA6JT8CM8D7RPD7KvImZfr/Ks2FRJi/nK
	h1aGkJgPdHHcPWcery4EPUaP9TeGsshgLZXmoS+M5RmOjhqpR5yBF5W6WMeKblCwCLzDyd
	Z/IjFdAzRKOw5RISiE9Y6FfpcmoyKGU=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-326-fgEoT6VzNxSvdfMAScgn8w-1; Sat, 19 Dec 2026 10:13:33 +0000
X-MC-Unique: fgEoT6VzNxSvdfMAScgn8w-1
X-Mimecast-MFC-AGG-ID: fgEoT6VzNxSvdfMAScgn8w_1797675212
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bc3706863dso20615925e9.2
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 02:13:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797675212; x=1798280012; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PSdY0wlplGIrH7z2nVnfj1ZvGgZqwEUz54e3VhIdqOU=;
        b=Dw80SDj44jSLur3i70QBcW0RWQKHTPOXpBl/QjzeXjgOIzoUhj/EbC2zPQb5WzPERP
         ES8BCrwB+yLW4aVnFJxWR201HaAALV2DlwRrJGg2YRutFeSDN+MFY7VwsV/FgJLN6cMS
         aR88+IHgR5hXrrTi3bk5/+a3RLIDVEwEQgGFUbSuDZpNR/WQ2MNz6VqDZq0twVx+G20w
         OizElOEKFRSVWlDa6PZai+98wmuxmHxBEFaFjg1Jjitpi52UYhwBG46YbopeadnbreW0
         ilAWfZEGe87Sv5tnUWikJn9Gfc285RC2t6JZp8h19yLpC7Th4767JpS0h1T36MKokggM
         KMRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797675212; x=1798280012;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PSdY0wlplGIrH7z2nVnfj1ZvGgZqwEUz54e3VhIdqOU=;
        b=Qd2FHscpLuFbQTFiiRy+eDUJi1y+kQA0tQ5cTFK8Dx+XVz7cN5CbtA3E21urkukBfs
         kwXQt1kzJ/rdMXDK6W2ZYAoSGUPWDsUk8I4Iqaayj2rLhaGxPOrG0rfxaGthOk0ZZBQO
         L9I67cLZ2KdPBXnIFUl/Icbg45P3G5QgPItu35DXavShH9hQX41QGuY/tNP96iZxwePz
         rANr0vJpdMhGGlTkuqseCFl+XgitlWePkZlgVSJ/ohr7Ji0G+kwmFMfcY+wI+D6JyR7J
         syPfwEOzxCMoUe+g+ulS/e2XzoiMfDr+3QaxJ5dVb92sN2YtjHwSzlFZjuNDNid1ymiQ
         1tHg==
X-Gm-Message-State: AB4q+uEAsZRQTP+ZWLwM8I7Nt3AHcSTiY30SJd1gjT+qkshopUiNqj/j
	N5zFwjckHd0aY43ZxHYV7kKgeYhsVm/OoW2wnC1PKJu9zL6HjievdtbIBDZY8EpRp//ib/hW7Wt
	uoltyQkksAl4GNWSfdHJKVh+EjH9BFInWC1rlvffO4w5y4K4/kq7X8MfYnA==
X-Gm-Gg: AZFdTZegx38Fwk8pKvVUjnEwrne+RAFXMC7BpZ5hdCh1QC9FXEhJns7Et6YRjAtYS+W
	ClQalsW0Bb5EgrwSzgeTbxv/8vEjbG9o5zK6Xi9CKgo3kjqTeB5Qx19WQ34mubOALgKz8gApzk0
	TRODQnXvDdZvgc4hASC8IqQNTvdIjAVtSU67pvl3QYTCldqt2PnVGhHHrys7zvjjUX3Ks9ZYL1j
	jLKEsuxq+1fWZPp8X99PYlvfdm2Xuq2eWS8Vs4HYl3H8BxPkJ1GWkpKicwOcIV5Xl6g/RUsCtwn
	OM4T42F10trJguOrsTuppTgdwHDA/hg1LVZq/QNVgDFhprbTgTMiZ0Usg37nwsuiKA0/gQyIvwX
	AwsJFT6RWdusAy3XQxOELHgG5+lNHw6siKpFC5ipuzk07R0uYey3hYWekAFfSi0RLwicQ0b50Tb
	FYA5wHYzQt17fGvbIn2rVmK9QxCvNpJ6vTfaRYPhqRxUkStzx2rpszhlI=
X-Received: by 2002:a05:600c:8b56:b0:4bc:2528:e971 with SMTP id 5b1f17b1804b1-4bdb253d389mr18770365e9.11.1797675212337;
        Sat, 19 Dec 2026 02:13:32 -0800 (PST)
X-Received: by 2002:a05:600c:8b56:b0:4bc:2528:e971 with SMTP id 5b1f17b1804b1-4bdb253d389mr18769875e9.11.1797675211929;
        Sat, 19 Dec 2026 02:13:31 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056841sm33159185e9.13.2026.12.19.02.13.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 02:13:31 -0800 (PST)
Message-ID: <9e7fb58f-8850-416c-9c2b-55173350694e@redhat.com>
Date: Sat, 19 Dec 2026 11:13:30 +0100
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
Subject: Re: [PATCH net v8 0/3] tls: fix device-down socket lifetime and
 offload state
To: patchwork-bot+netdevbpf@kernel.org,
 Rishikesh Jethwani <rjethwani@purestorage.com>
Cc: netdev@vger.kernel.org, kuba@kernel.org, sd@queasysnail.net,
 john.fastabend@gmail.com, davem@davemloft.net, edumazet@kernel.org,
 horms@kernel.org, tariqt@nvidia.com
References: <20261218180001.50146-1-rjethwani@purestorage.com>
 <179767200802.2230173.1578130417650229723.git-patchwork-notify@kernel.org>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <179767200802.2230173.1578130417650229723.git-patchwork-notify@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/19/26 10:20, patchwork-bot+netdevbpf@kernel.org wrote:
> Hello:
> 
> This series was applied to netdev/net.git (main)
> by Paolo Abeni <pabeni@redhat.com>:
> 
> On Fri, 18 Dec 2026 10:59:58 -0700 you wrote:
>> This series fixes a socket use-after-free and incorrect TX/RX driver-state
>> handling in tls_device_down().
>>
>> Patch 1 sets sk_validate_xmit_skb while holding tls_device_lock, before
>> tls_device_queue_ctx_destruction() can drop the socket's context reference
>> and allow __sk_destruct() to free the socket.
>>
>> [...]
> 
> Here is the summary with links:
>    - [net,v8,1/3] tls: fix socket use-after-free during device-down
>      https://git.kernel.org/netdev/net/c/66ab6a36203d
>    - [net,v8,2/3] tls: restrict device-down TX fallback to hardware TX sockets
>      (no matching commit)
>    - [net,v8,3/3] tls: use TLS_RX_DEV_CLOSED to skip RX tls_dev_del in device-down
>      (no matching commit)
The patchwork bot has been confused by the similar series I applied:

https://lore.kernel.org/netdev/20261210122938.75109-1-anantxgarg@gmail.com/

patch 1/3 is AFAICS exactly the same. Please check if 2 and 3 are still
needed on top of the above and ev rebase.

Thanks,

Paolo
