Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797026594;
	b=zry0+XZNjjmRocu5J85ojI1zYF9F+nvncg/yAJLcjKdOcaskiFO3qXZ6EkV2pWk4taNT
	 1f3VpWv3mhVwGhAz2lVM0jNirO7VFgNTgwCJyGIiEPmYRhWLoeT5duvQ0SQh+5Zogb9db
	 fSwMymw9KE1xDsZZP/V6MhNIjvLLC3BvI9oPbJzjf3E6dViqG9FwRJ/w3iFLyeR3K1krg
	 AuMGKWHd25Vn/nOqDat3+vCZc9xqLcg0Pp5PT5BjEOYAvJLcbaat8XGp5sn1glppYznuy
	 jP0ZpkDAB/G//Ec8b+X4Bjf8Gs8XaHVBVgbUfcyzodsPnM+sVrtB74SYVPejqYe0nXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797026594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Z0NuiWqth3uIVr962EqgL1nZ7VTxgBcNHgh8VOGUIZQ=;
	b=inrp7X8yu5+v9jFRQ9AQDBFntx2msIbTCdTjGEizH/J7fpLQ5Kd7e8vjG2bLUU5wBXdi
	 CaB8D2EQX7D00zaR6qcfzkajkdXy8UCxvSEevmhXxHd9gHahqIN8ldsDp8zTXX731jNH0
	 7pyg7tzh1P1qUlaAB3R0LZiMRzwnKRNsUpcZZCJBagoIb5sh+GpKpy7/THCtO0ih3kwwo
	 Z9KdoDqUZ9CDK0Sk3MPNKDmpx9xMLVgxrjQiO73I+ERW1cv//ewNyir9fxn2OFWpabrA8
	 FXbgjfJAnuPxlDL6PAPujAEPf1r4ObHtOGiuwDwQ66BdV3UZCrXNgReeISMXaEvXzCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=GXI1VKOg;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82214606A684
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 22:03:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82214606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=GXI1VKOg
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc2d6c2339so8954705e9.3
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 14:03:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797026593; x=1797631393; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z0NuiWqth3uIVr962EqgL1nZ7VTxgBcNHgh8VOGUIZQ=;
        b=GXI1VKOgXYa/cPncogYMlmehgL7pBbGIREFmE9r9RbotaMLBHmz0WG+/g7KHq9P9ux
         OTmLcu9lDOOsvJemZapsoXHEb1hBv2cIHIbYIr/Y6aSeCiG6aj1Xj+ttgeJOrwWdeQVl
         fASLU4QrC0KHkqwnK1pyvrWN1vXLq38v645pLtoEt58IhlALgiwJ5VnF7y6K9c/hNmK2
         GkQfgM/ZAE8+USxyjLQq/zsrhbnKqOQsUlY0a3F2vULQH4yG1n1YCrJI6FZPDQ7rKcg9
         HgoaF0s0EuniaXwmaMaU5dCrWg/n7Zrz3RSRtx/R27PA3jOyL/e2EOVvQ8oLRmHqEgkp
         PGdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797026593; x=1797631393;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z0NuiWqth3uIVr962EqgL1nZ7VTxgBcNHgh8VOGUIZQ=;
        b=1EZer9SA7ubU/M3gvHBEDB/wL0EuMjJ7SQlxjXZTiyY0j7CTioAHyaL/CzdBj5j7fX
         OQ5f3L8U54LCDaYqNwD64TtOpju+3/RGPF/Sll6/esvIm0nhrBSDbPkAZLgiUiA+JncU
         wyp7WG4+SafKrXuys4wtgGuI/5Jypft9EtycTcDsX3ZFaLm4BueeKIpECHQiQRRl9hYB
         WTUV6I6vxPuXa4NbYeKfZVD+3rvYXhcDnDJ74vwFubWFAHTELf4PvZMDpsXWKv/ceRV6
         W7j0UMs8z0vJ+uuVb2RFXDGUmLhPLIN16f6Oq+eNS/+ONczrf0hrylXeMZSwnVduau1t
         3LJw==
X-Forwarded-Encrypted: i=1; AL+hErE3S/Z9Enbyibm/GKhidynLbAyudX3RRUz5dcyLD1c7YkvjqbWB3TfmYER/9zg0quUqnkauHtc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ImKp9ujjqn07U3bTaED5vQQ3wah5gvBuuum8chI45Ws8eKyrI
	PmqZtoY5a8zOF3PocTMym4+iabR/JQmcVZ4uQxzBay6Ue6oRl0UuelwDMgLVm7rSPRP7/KJ0Qno
	q4R9JdcE=
X-Gm-Gg: AZFdTZfREQHJixOtCsFTlcnmiJgC0Skv6lUXIgT0KFAEr5O+fUv08rzyh34i1O4RtIr
	wKDrvvHMS0BfS5UIWPZ0B51eBtfgST9uSLOmX0rqx/W0DcqlEtQwl3XSxiA4zPB4fKkROWmHq4a
	XPLN7Oe/o8p5kzVqOOrluPkYNtLHwnavu68DwcFLtn7Y6svPyH3JC62mBs6zKv33wPOOTw7qUAg
	nPO81wIzXc0oeC73qOJV8qR2Qw5CYIqymK+JVvu3XzW3DWHXwpmSgVEL4HWcoz4WmW4k+IIu/8U
	t4zRxjw7m3lzp7QD7Zx0tP9toqUs1UleY4cF1BWNyiq4g3bygHah0U7ujN0+23IzY2F16Srva/T
	CzTPcLw+F4ZgOKu/rSRqgl3EtO1bYtqZBKzQSObbhgi96UQHF7HeBkGdrfaLem75dZgDgP1ycjn
	F7AT3ExkZs271mftFo4Sutn0grffJZ98NZBMl3x27pFE4lSivBlo1SWPaKSRu37cHI/7hRLw++7
	udGC2Rn9VYabckwW/fKIAaHKZ71/4Dv95lWHrXzX9M4ny+mwUt4dDs3+KHi/ZGlgvASjvfrBC+1
	sr4P2VKyvq1aeQVVE688J2wCHsZPwDW7dxl/t2l9Avrn51dOhfuJ/6jhUAZmYWjVTCvdsmFHuX3
	OGgPMmQ==
X-Received: by 2002:a05:600c:4e8c:b0:4bc:2633:65a7 with SMTP id 5b1f17b1804b1-4bc279fdd3amr85076035e9.7.1797026592913;
        Fri, 11 Dec 2026 14:03:12 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b33eesm8138225f8f.9.2026.12.11.14.03.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 14:03:12 -0800 (PST)
Message-ID: <f50e410e-7baf-4c3c-a0fd-4928a4f2f776@blackwall.org>
Date: Sat, 12 Dec 2026 00:03:11 +0200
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
Subject: Re: [PATCH bpf-next 08/15] net: run the legacy XDP program after
 multi links
Content-Language: en-US, bg
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
Cc: Daniel Borkmann <daniel@iogearbox.net>, Jakub Kicinski <kuba@kernel.org>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 Stanislav Fomichev <sdf@fomichev.me>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Mykola Lysenko
 <mykolal@meta.com>, Willem de Bruijn <willemb@google.com>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org
References: <20261211123044.4037985-1-razor@blackwall.org>
 <20261211123044.4037985-9-razor@blackwall.org>
 <DNI7SEZFDT74.3PEQE9A49QXXM@gmail.com>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <DNI7SEZFDT74.3PEQE9A49QXXM@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/12/2026 23:17, Alexei Starovoitov wrote:
> On Fri, Dec 11, 2026 at 04:30 AM Nikolay Aleksandrov <razor@blackwall.org> wrote:
>> -	empty = !bpf_mprog_total(entry);
>> +	legacy = dev_xdp_prog(dev, mode);
>> +	empty = !bpf_mprog_total(entry) && !legacy;
> 
> The cover says that a device with only a legacy prog has no wrapper.
> Not quite. Say another app attaches a link and exits.
> legacy != NULL makes empty == false, so the wrapper stays:
> 
>    legacy prog                       before the link  after it is gone
>    --------------------------------  ---------------  ----------------
>    cost per packet (your numbers)    3.3 ns           9.6 ns
>    prog_id in xdp tracepoints        its ID           0
>    native: replace xdp by xdp.frags  ok               EINVAL
>    generic xdp.frags: jumbo skb      page_pool copy   linearized
> 
> Only a detach of the legacy prog undoes that.
> Pls give the legacy prog back to the driver when the last link is gone.

Yep, earlier Sashiko flagged the same issue and it is already fixed for the next version.

Thanks,
  Nik

