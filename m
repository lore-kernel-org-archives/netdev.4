Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009388;
	b=R1QhBOhrMx5gXvmbcx+wH2Egu/Qw7mTdgkHDtizpfLrlaTi9eRuoOhi8HaiXr77QgvO1
	 vWzY1t3jaqncLrTxpXDwrTwF4VyECWzovl5BnWYHh6nZsxdTO4TAYP/PFNyQL+dzk+JyR
	 Am/eZU4fs4bipYeAl/rYIn1p/jGSvoAi2tSpA/ANZMfY3g/jZWemTcEiyYFpTXTTBR8OQ
	 ufKtVN6aiuvu7S6Qa29Rx5s6MClLsiIBPZkF69A8w4T8l//IyH5p3S7BYaocC0pVz4A35
	 mbKIkXj9mnP18RtYE0IuEX2LI9XRGznOaQYqFnhztc8+5aBNLBEuj2moYRBwdKmzxmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009388;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=DZHtRBGwqO/O7vIQP3f3r9JxDlA4IiKUbyz6bKktUW0=;
	b=Lzv1JmuYgRw9LMDo/Sgx1kM7emootPzykhZ/lx6kPNKPSKv3sgpO1RKNSRYSCs6omSQy
	 1wyG8N16AfgMsB9f/mt4NjtTXmfc0Ct58VrJCpLEt+0FU8yUxe6dHSJivi28f37YJpC9D
	 MHRANhS0RQowdJIr38UGFw/HztFp1pee3Viuj+v3dVRJS5taJbzXS/Nt0lktb5BL+XHif
	 Nu7B+HdCLwe6r0WwTFZEwVhjlIr3gdZi91fwzSV5U7PRkmNzHMlkSo4GRXLFklnJAqViD
	 1jIcWRKk/HltRTQQbpFi41AOGgd9yi/W4F+8R7aWc29XeLN3XPel75M5hpjrDsrliCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=e8QNGGwW;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=PXnHY6Mb;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F7E7606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 17:16:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F7E7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=e8QNGGwW;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=PXnHY6Mb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797009386;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=DZHtRBGwqO/O7vIQP3f3r9JxDlA4IiKUbyz6bKktUW0=;
	b=e8QNGGwWgW8SHdl2cjrMHncKGGBpQGTdXmjAwuIKbhaDKfUHvVvgDKTI3UotCP2W/vEwKc
	GsOsqNSYq9HzsWZ4iuZf6z3ORCT8WqAge8oCtkqhyc0A1d7KO30bqyd3x7tW40GPrF8vTH
	IVvzijS4mWjVTDYuP+54lFfNPl2n8e8=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-688-F3VDmqiGPwKVlqNkKXZKog-1; Fri, 11 Dec 2026 17:16:25 +0000
X-MC-Unique: F3VDmqiGPwKVlqNkKXZKog-1
X-Mimecast-MFC-AGG-ID: F3VDmqiGPwKVlqNkKXZKog_1797009384
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4e1fecfe012so825398f8f.3
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 09:16:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797009384; x=1797614184; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DZHtRBGwqO/O7vIQP3f3r9JxDlA4IiKUbyz6bKktUW0=;
        b=PXnHY6MbiESmJxM3DIqTCNMsWulexnGcwzJEZu2H/L6JpsnQn7BeFtqiE+tkdOOHtT
         bMaI232p4caGfWG6vXSdliOIUpxDG2QDNmTxUVeAwiC53DJvrlPDBdJKwFAa/AdmESGz
         jahQyQttNYbDymbmKZOx340QxSWPDzqMUo8UbhKCCc4qIbFYMRAsQEDJ5kfvgYnTCBRU
         TFSPVporrp960p9sKP/pDv8EgYQLWKjf1Q8cPAr5cKMlRrS1g1H+SZwqFHU1008T5IPB
         UmBIaqrx2Ze+ZtcKs7N081+zcL38QYAJCKKhX5b78pQjzuHAQGL0jbOwhtS6kDVLe8es
         KWYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797009384; x=1797614184;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DZHtRBGwqO/O7vIQP3f3r9JxDlA4IiKUbyz6bKktUW0=;
        b=gu/Z2buxZj3XQJlJIYY5iRkQhZts+WRbR+12RiFplzDiHL0XmQG5yVMBR2yzGSiCFG
         ZpFbqMd0/lsi0B+FafLF8MPUhUNb0jCh0XBEoVQ2woPo6OBI1pnZ9arLaee9yXvC6ozv
         6ZyR4u0jWXE0GHQcDqPE3ZgGuEA+fM/N05hxyEDOPpNwT0vm1dWrvWrFEUUiY0JKfxd6
         WOmnUNIQAKTjhen6p/efMTp6vwpW6PaFI5BXwxtIoiqufVpxSdsDez4MdkCirk1ulOhM
         pUYgPYiq6yHt4wXs6OrrPwO6v9nJq8rRqq4LiSEy0fzaTnNr3iER+o+XLuVw/xLUQLaR
         OB9A==
X-Gm-Message-State: AB4q+uH8+LpQzLJVY6yl3W3vDCOyURaVtLvkIS0XsCCVsMbfennqCT5K
	S7iqERVpqhY+J/blk4kby8KpmddkCYmyXob8kghKWt59s8oOukUlwk/pxQN3QdYhtzC0LlP1Y4A
	9nmjBjcVZg2ewqSBLlX5Gv2aldK1kDBIkFTrV9xmBPxC0TNU9N4wjR2dYBw==
X-Gm-Gg: AZFdTZdRkBJ9ybRB6nT5fltBgqPwABnzkveOGGF8KCMz2QwiEljBkeu5OvMMhedoykM
	93u1eLbQhptYS4CAeuJqY+BbJGeZro2sQwuaeVjJzhEV1M6fie+PefkW6FWURQrsXcqqUclvaJI
	QDGW/UXTbdQYHM3yQhiky/v0AbR8OhgIzvkShzI/7YoSckya2y0HwCfuVKUVE50bz8Nm2q6pFYd
	qLZHtA8ZoUPS1wijUYj4HP651NIl5LvambYEJ6QQMdjGLwVEX18+a7Z4UzqRQqwahVsI+uP2xRt
	9LvOnc4gyjUuAkl3TGlXdnPoZJHWEtA/8qyH4DEIVEyc5SnrRDZOIeOCTk4idWoa4+KZ74csODs
	kQ4qgxkWRGilU+hVYKx2Fq8J9TWsuUZYVsEKDMiWz8xolPwS2A0BQOCGFFeorF8jwPvJ0COAaLG
	8kW8ElgoCouYgB7XPQZu4smSpH448O1uz0K03GW8YaAzSr
X-Received: by 2002:adf:e010:0:10b0:4a7:5873:c65b with SMTP id ffacd0b85a97d-4e33f40c946mr4593162f8f.47.1797009384033;
        Fri, 11 Dec 2026 09:16:24 -0800 (PST)
X-Received: by 2002:adf:e010:0:10b0:4a7:5873:c65b with SMTP id ffacd0b85a97d-4e33f40c946mr4593090f8f.47.1797009383592;
        Fri, 11 Dec 2026 09:16:23 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34253313bsm6033726f8f.40.2026.12.11.09.16.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 09:16:23 -0800 (PST)
Message-ID: <f841ff10-27cf-4e61-bd3d-24e66f40e8f4@redhat.com>
Date: Fri, 11 Dec 2026 18:16:21 +0100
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
Subject: Re: [PATCH net-next v3] net/mlx5e: Prefetch the packet a few strides
 ahead in the linear MPWQE path
To: patchwork-bot+netdevbpf@kernel.org,
 Antonio Quartulli <antonio@mandelbit.com>
Cc: netdev@vger.kernel.org, saeedm@nvidia.com, tariqt@nvidia.com,
 mbloch@nvidia.com, leon@kernel.org, dtatulea@nvidia.com, cratiu@nvidia.com,
 joe@dama.to, acassen@corp.free.fr, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 sdf@fomichev.me, linux-rdma@vger.kernel.org, bpf@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261211103028.119482-1-antonio@mandelbit.com>
 <179700900466.821363.5041826887526800463.git-patchwork-notify@kernel.org>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <179700900466.821363.5041826887526800463.git-patchwork-notify@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 18:10, patchwork-bot+netdevbpf@kernel.org wrote:
> This patch was applied to netdev/net-next.git (main)
> by Paolo Abeni <pabeni@redhat.com>:
> 
> On Fri, 11 Dec 2026 11:30:28 +0100 you wrote:
>> Without cache injection (DDIO/SDCI), the first accesses to a received
>> packet's headers and skb_shared_info are DRAM misses, and the
>> net_prefetch() in mlx5e_skb_from_cqe_mpwrq_linear() is too late to hide
>> them. This caps the packet rate of a queue.
>>
>> In the linear striding RQ path a packet takes one stride and the device
>> fills the strides in order, so the packet MLX5E_RX_PREFETCH_DIST (4)
>> strides ahead is known without its CQE: prefetch its headers and page,
>> and the line its skb_shared_info will use if it has the length of the
>> current packet, as in bulk flows. That line matters when every packet
>> becomes its own skb: TCP inside an ovpn UDP tunnel gains 34% with it and
>> 4% without.
>>
>> [...]
> 
> Here is the summary with links:
>    - [net-next,v3] net/mlx5e: Prefetch the packet a few strides ahead in the linear MPWQE path
>      https://git.kernel.org/netdev/net-next/c/c8324f589658
> 
> You are awesome, thank you!

FTR, what really happened here is that I applied the v2, posted long ago
before noticing (the identical) v3 on the ML.

The bot got confused and assumed v3 has been applied (way too early).

Hopefully not a big issue in the end.

/P
