Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337017;
	b=TR40aZ/b7LF5KY9Pra4Tw8c3bdpR1zxoFR8VwCHAtMEJBze1tEtY1aoO8vni9qvM8j0e
	 5LELzGdIEhGIWmOYZuU8w8ykJ5TDJZrPjofFSBxhkI/kbtKkab1oFjcmyFokIHFgWC8IO
	 kM3NnZAenHZLbo1xrEGFty1rLWsbxb2+BrCGyMefLw/YV4gXqIOS6DKYUjS8WW937MHjE
	 qmk/Nio9Ocopg2AzqdfcujPGilJt9/lxw82Xbw1oc9nsJPGtmCwY3lPCuKQtGUBV+NX87
	 2cDMZcxbMm4V1jWs1tLKAaCzJnGMsjtrSkV5IirirMqYrxU0TYybsRBhG0wvOD9MReg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:Subject:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=2pyowJ+pM0/uVtXZahP9Ly4X2DUhuhuDhjYsQGTub04=;
	b=dVtR2H6h3EYO1nHfdJH3wvYKIjhRiRFo4mE1E1wxp1QhJc0JaWaTx8kP5FiaKGZZZ5T0
	 tPASNh3Z3X83/be46Bz+kDssR5w530Nx62D/uGi83ChMxQtus7On+ncaoXLFESIUDmMDf
	 0K+ZFQqu/X0ziEmQHtK6/1Ynt9zHNrO9amNwDQ+thPgtdMFvqVaYQRObqbTEXGoZ60tsP
	 aIjbM0+sXRP9cq8EmloL3pZSEEonI/aNulG98FXGXmo4gq7Zprhuz/b8NR6ONTdlHmFhN
	 XbelJoPi5xleUBFlMqAnFDLcrboYOmNRn0CelNO0yFcKNPX6zogbRvddwfxVH5OO3BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=MFil6jrh;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05686606A31F
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 12:16:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05686606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=MFil6jrh
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b4a93d0814so292671a91.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 04:16:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797337016; x=1797941816; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2pyowJ+pM0/uVtXZahP9Ly4X2DUhuhuDhjYsQGTub04=;
        b=MFil6jrhSiomZof8bVqFSOSymbXwswY/XMmE1QDuOkW0cBZUpeRZje/r2E69SCnOLH
         guubFpxG0xtLsERXjEXLY2gFNpNmVmc6hc9kw9cza97IDqKU4UOgMspYEUN/LU/RoKef
         etY1bOQ5WI0LAAsfbwXi/O50klmH0euoFktBKrrp2RP1e+G+ZzrFUByuE+DHxTCBCXG/
         mVTxVVmBC0eEel9crWi9D0itNLGBpJciI9s7Bo3UhRlc3Ic57kSbgc6ZgoOvaylH9oEO
         TSV3M5kCMgWebqd1O+iiXXbOL3MfIjTQ1QsLqkYTmSnRAK1DelCkW8ux4NpIj83pCC3Y
         zMGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337016; x=1797941816;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2pyowJ+pM0/uVtXZahP9Ly4X2DUhuhuDhjYsQGTub04=;
        b=zP84Hrn/xNdn/M8QVg4F5m5F+fD9JxyQHl3XIdZhaWMaF6w0In/2otqTCeEwRTAeSu
         htvYS8V/U/I+X69POivCrfXtrwLwY+JFMYfdsR7vVXO6CK/7xWfM609xS2nBIfblo6Xp
         pJ76AOQiOGja9z2vI6N+z1qZ5YI3gQkoogY6aYlBnEiVN09y0hbuLMMT1LYbS6d+KrBa
         VAtYSjf1e6V4f6JQmuuvlqgpF1FAUqEEaX267C2ElxRfqyMS1rb4fdBibBefU/o9yQmq
         q1VyxifvhH/4Fhrn4Nv/NUUnIrAr8OzxYqT7sAkhr2qgZ84KcV9RZ70NwJmuzSzCKSH4
         9xwA==
X-Forwarded-Encrypted: i=1; AL+hErF1ZTo/7yqXyOdUkP4ohxApBreHERmsqIkz0/5t6ctHJ3muIF1cPFRxKSG9U85YJkCEDgxGWTY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfe+OO2M9mXETSjXMI9JmBjf5W3eKAgMv+y4iz0vjrLf1VBHpJ
	1RVJuGL2WhLLxV8wyRaoS5f5MKbHy+vXxf9LZmnwT2SahodUDIKeyph5MUu9buRVj0vwSS58JUs
	kWIV9eLE=
X-Gm-Gg: AZFdTZe6Yd1snfb6rCMWTbIeeuso9teCoRX4+TfH24dYoYKnEzBhLKkbe271sfmFv2S
	RfhQmr+3es7RNgTrtZCei18nb1khrt0BRWqpxsOu+2xV/DaBRtOz9OS6VZsAhbxzXVsCeNI0Prt
	2pGNMZieAilC1Xti1Btxm1SniMAC5OCviBYwcnWC/fzzHMIXdOwFYnBsOcR3XHEYo0e0PBPdys2
	AR+nnOwWPZNWW8Ww9LHRi1WV5/EsOI+KRZGfjnsl3vgyloKCDRjGIQdiG+pi9ximJC8Iffdoewt
	f/2cuux9+hRZ6+hQHj/U1T+2CXHAVMz60T4QQmSfd95Xem0WtU9Zwk6vjG/X3eooaCesSBlgo18
	WTF1wBHU+SddsC0qmZIi+nbgrAtUM0tZ+CNWePnGLKLqMzyIGS/UlGbwTMe+syN+i/xlb1ok31O
	/K4xczJ6KLvoXPqqSA2+T528L9qVvvb/qjXO2kOqy9teFtC0ToEdHMcpZXTd+Ct8QhE/HdpklN4
	mkPlZ2UdkjSRA23o+v4aEah6B6qwfUsyi/HkVqMvd5sLF6lYeaLbdJysDzd08RDlwo0NNup5rgc
	3gt0GLRQNnbVqmr80BC82169Whj4SKgRCnW3UfKAF0HrkmoYFXkDjonE5NyefFLJRbxwo4+XzcG
	omCbKLSfPZFTLRbsYkDU0Fn3RfKbK/kaQ77An7XOgVWK4/GDx
X-Received: by 2002:a17:90b:2b4d:b0:3b4:ab19:ae09 with SMTP id 98e67ed59e1d1-3b931c3bffamr1681702a91.52.1797337016190;
        Tue, 15 Dec 2026 04:16:56 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79be2b51sm1985218b3a.28.2026.12.15.04.16.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 04:16:55 -0800 (PST)
Message-ID: <e95f94b9-6048-4363-83e9-72971e482b07@kernel.dk>
Date: Tue, 15 Dec 2026 05:16:54 -0700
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
To: patchwork-bot+netdevbpf@kernel.org
Cc: mani@kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, willemb@google.com,
 linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org
References: <20261214-nowait-qrtr-v2-0-3f7bc8d87107@kernel.dk>
 <179730121289.3801267.1460219734938079500.git-patchwork-notify@kernel.org>
Subject: Re: [PATCH net-next v2 0/2] net: qrtr: tun: honor IOCB_NOWAIT
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <179730121289.3801267.1460219734938079500.git-patchwork-notify@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On Tue, 15 Dec 2026 02:20:12 +0000, patchwork-bot+netdevbpf@kernel.org wrote:
> Hello:
>
> This series was applied to netdev/net-next.git (main)
> by Willem de Bruijn <willemb@google.com>:
>
> On Mon, 14 Dec 2026 17:00:27 -0700 you wrote:
> > Hi,
> > 
> > This makes the qrtr tun file usable for nonblocking IO that is asked
> > for per call, which is what io_uring and RWF_NOWAIT do, rather than
> > only with O_NONBLOCK set on the file.
> > 
> > Patch 1 is a fix for an existing problem, poll never reports the file
> > as writable even though a write never waits. Patch 2 honors IOCB_NOWAIT
> > for a read, and sets FMODE_NOWAIT.
> > 
> > [...]
>
> Here is the summary with links:
>   - [net-next,v2,1/2] net: qrtr: tun: report the file as writable in poll
>     (no matching commit)
>   - [net-next,v2,2/2] net: qrtr: tun: honor IOCB_NOWAIT
>     https://git.kernel.org/netdev/net-next/c/86fd18c9fcf0

Thanks! Willem, are you queuing 1/2 as well? Without POLLOUT, anyone
using poll to write will be stuck forever.

-- 
Jens Axboe

