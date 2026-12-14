Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256048;
	b=ouzfwVW1nXDxPdZZqH87MDL42emTBfpEaeTDTLar7xGX17T+BGqfqvzQLgKLb/arJ9Ug
	 g0bR7gZ8wmY8x+Mr+YiFkcotSyCjKuDQ3CBJfJgCwe7bSKx32c4pOojLgOV5k0B8OUR08
	 qKprmx21uzKSqG/BXGHbtxss+MuL78JpSZ6gaDQ3Ge39FunYeTRkjmUc56dRruG2BLans
	 mK9IIAPsEI9hbv+Ahlou6syCSju2SYMx7gAaUd3CabFQqo3ofE4Fko5NAru9mC59juJCf
	 +JhPOOZWca5ZhFZEOcaW/yHBuegoC2zJ26MPZqxJbLuNB4idh+F8pRW60R0sPT4hJwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256048;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=3VxeXEYyoe97c9pASr9CWHMsArulbGclC6fHXtUbYeg=;
	b=NQGdMRudy6ahZ+MSw+gAMriFXwM5fzI4cO0HZaASUJkzf4uKkPraN1bXPj3oaELDgFx0
	 y/fAUJ/fJyMoJSuGAbGlmmmXejYbwynTZulMAqXtpuhZ/6FQx2D6c6wDE7UtD3Q9K86D8
	 9TnGdGCP+W4kZqE1YSMMVpWGJMVly4P6w57VUs+KM4QLzm8c6yXeCPRBte+qZ/3PvqsG4
	 hLtiWn0yFzsAarWRALESZzfIS+9G95W3M3dBEoDi4JttYBBdSimLtrL3IeCNH4h7poTZP
	 O7t4F3IMbzpGHYlPsaYA7IIJi3bA/RxCcubMuwGn6qb0LTFOb+54nUWWU1VH1wOc0hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=d6iGk3Fh;
	arc=none smtp.remote-ip=95.215.58.7
Received: from mta1.migadu.com (out-7.mta1.migadu.com [95.215.58.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAC4E606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 13:47:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAC4E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=d6iGk3Fh
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=NVtsXP3arPAvN/0DLh3pQPuofbRcCRocpsDrQflgNZg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797256046; v=1; x=1797860846;
 b=d6iGk3Fh8N55b3sucCUHUydaiNZ/MVydEGOcwIXqk2FBYGvjJEnQVRgpJk6uRg1jVTsDD+Og
 VIwG6EoJViCmCBMzYRmHqN71Owuogp+kSeBtGZne0veYwbsRpwOO5Uy2uK2CcwGm1Ppip//3zUB
 ZSNTrjB4Q9tS1AYduQAamRX0=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id cba00ec908116ffa;
	Mon, 14 Dec 2026 13:47:25 +0000
X-Mizu-Trace-ID: cba00ec908116ffa
X-Migadu-Flow: FLOW_OUT
Message-ID: <17a3987e-a3df-4de8-ae60-e063ee286147@linux.dev>
Date: Mon, 14 Dec 2026 13:47:24 +0000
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
Subject: Re: [PATCH net] ptp: ocp: fix an uninitialized timer in
 ptp_ocp_detach()
To: Andrey Misiurov <andrey.misyrov@gmail.com>,
 Richard Cochran <richardcochran@gmail.com>
Cc: Duoming Zhou <duoming@zju.edu.cn>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261213173056.3774835-1-andrey.misyrov@gmail.com>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <20261213173056.3774835-1-andrey.misyrov@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 13/12/2026 17:30, Andrey Misiurov wrote:
> Since commit 8bf935cf7898 ("ptp: ocp: fix use-after-free bugs causing
> by ptp_ocp_watchdog") ptp_ocp_detach() deletes the watchdog timer
> unconditionally. But the timer is set up only in ptp_ocp_init_clock(),
> and only if the board has a pps_to_clk resource.
> 
> So detach deletes a timer that was never set up if the board has no
> pps_to_clk (the ART card), or if probe fails before
> ptp_ocp_init_clock(). The timer is zeroed memory then.
> 
> A debug kernel reports it and turns lockdep off:
> 
>    INFO: trying to register non-static key.
>    The code is fine but needs lockdep annotation, or maybe
>    you didn't initialize this object before use?
>    turning off the locking correctness validator.
>    ...
>    Call Trace:
>     <TASK>
>     dump_stack_lvl+0x110/0x1a0
>     register_lock_class+0xe4a/0x1330
>     __lock_acquire+0x822/0x43f0
>     lock_acquire+0x1e0/0x660
>     __timer_delete_sync+0x185/0x1e0
>     timer_delete_sync+0x18/0x30
>     ptp_ocp_detach+...
>    ...
>    ODEBUG: assert_init not available (active state 0) object: 00000000205e608d object type: timer_list hint: 0x0
>    WARNING: CPU: 1 PID: 7171 at lib/debugobjects.c:514 debug_print_object+0x1b9/0x300
>    ...
>    Call Trace:
>     <TASK>
>     debug_object_assert_init+...
>     __try_to_del_timer_sync+0x77/0x180
>     __timer_delete_sync+0x102/0x1e0
>     timer_delete_sync+0x18/0x30
>     ptp_ocp_detach+...
> 
> Set up the timer in ptp_ocp_probe(), before the first error path that
> calls ptp_ocp_detach(), and only arm it in ptp_ocp_init_clock().
> 
> Fixes: 8bf935cf7898 ("ptp: ocp: fix use-after-free bugs causing by ptp_ocp_watchdog")
> Signed-off-by: Andrey Misiurov <andrey.misyrov@gmail.com>
> ---
> Found while reviewing a 6.12.y backport of 8bf935cf7898.
> 
> I do not have a Time Card, so I tested it with a small test module
> that calls ptp_ocp_detach() of the loaded ptp_ocp on a zeroed
> struct ptp_ocp, set up the way probe leaves it when
> pci_alloc_irq_vectors() fails (the traces above are cut below
> ptp_ocp_detach()). Tested on a 6.12.88 debug kernel with lockdep and
> debugobjects. Without 8bf935cf7898 nothing is reported; with it both
> reports appear; with the timer set up first, as this patch does,
> there are none.

Reviewed-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
