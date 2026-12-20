Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797743341;
	b=R6iYxqou8CAybsMFhOHT4Va5R296vwh4aMLK5cQOxwWoPwdavqe9u7+kAxa2DGZRlyZ0
	 IyOs7E6KRHRnU0jIN76musKvBzp0QnFmeoIm+iKHjERjOUOfwyIpRAV05p3pHwMnQEzg4
	 7zzXW4kjSW5c/wyKDg52HjGxPZttlN4IlGNyeYDSx5UnmnjI6bke2raxAmBYs+dnAVbI6
	 UFZichWPSyKwbv+RD+TUegZO7Z4OL+XovhN2fVYMLHvZKxPuLloa0+h5EhCPT/v9xjv+y
	 GyavSpmJKtclwNa+o8oeI6b9SkUTzLWLhfhC0Mtwsj9mIMvA0lCteF5v1KJA5NJ8O4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797743341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=4TxnQmfwgUFGRMCBZWZakCk7WCdnbHuL1/Ly0Tdx5h8=;
	b=zQKaSIGt/WQZlRUoGkniSB33nU7GheNf5ACfiSEiJVgBJyOZ+s+SKWt4spfadPoatjUZ
	 1rnV6oBZJW3Amga5SUTzPOKMBkjkCQkiAmO6Eqww00n0hL/AOndkua6nefT7fnecerRAF
	 fEzA245B/O3IASsvQqV84dRng5f1UrWeHIx9keMAd4FFrP06atQ5n+zU1xidw4nGG/z/Z
	 i736JCxvWbJx2xeW4FXBFpvb6OYpwmCLn3wE0ErHaj6RU6PtP2SV8DUwc2l12heyH4wCY
	 9S293+XfZcEVTTq5ojC9/Ct9B7fwz3HWRgySquHutG56VynCJBglmFv+BGiLm+UZDrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="keM50O6/";
	arc=none smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 858AF606A32F
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 05:09:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 858AF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=keM50O6/
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3afdc36f3abso30924631fa.0
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 21:09:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797743340; x=1798348140; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4TxnQmfwgUFGRMCBZWZakCk7WCdnbHuL1/Ly0Tdx5h8=;
        b=keM50O6/j1tnbi3XDElairq8P9HSfX+YZnD78OXKAr4lXpktBhDMhxkV6+MgUqHm4S
         wItYS/p/7SyKNaVwCpTLpqt1XHwIxAWxPFocRMxlv1mK+zSWP0sllT9w8m4EriSTteMC
         gdSk5jtKAs9vhYJ4ABel6mOT3h07TTLhMFLtWHaQ/0zKT9q3KQgD8CLG4t/SSEBylkGW
         jVVHTyRiqEZ1RKq69xhwW/kEixYIGh6YMMEYBIi+0fFA69SpJcLg7TS0kvnx6+fwlThZ
         M13k/JCyFBvucWUpKpgvk6j6Wz2C6Hqmb0DZdd6M6Ev3XUHQdA0WLeEkYYaz2xXJjosH
         isrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797743340; x=1798348140;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4TxnQmfwgUFGRMCBZWZakCk7WCdnbHuL1/Ly0Tdx5h8=;
        b=z+5eLkkuYoa4zfFgLWlbS2KSJJGihOjBxFPRqZSoX/YjvgnUdQRb3ptBlPltGP96f0
         ChrY1Z4JXUiAzA7wu1VPGV1SYlAz5UQyUSr89Jxk2psQKwmoz/hLKf9Vj5f9qc5t8qAY
         xYLl7SjlCAsJsiSMD+/8g1vMzsLbt+gaGDCMLX28I54YLf8paQgQ+l1pTfvAQyGuJcq3
         3EDc6E/YzgsKSuLgcSMkA8ciXibVf+lUCd5Go2UcbDUiYG3ptJuxwRtGihncQfs6GjVk
         56VCLo4Wji6JrWAi4Z2g12WOsKHm6aePPrO7G0xY7Pav0YmanLQuzQ1pwkkaHH07Sxc5
         Qhyg==
X-Forwarded-Encrypted: i=1; AL+hErFo/YL/xww/sVWc+9Jy3zHghqR01GmHSkbfRs9vSnPpUQL6QvpNlwD89oTcFVUuXoYlZZJOXaI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHZeKurLPgwndBfkk2P2Kd+lg66xUWy6MXZ+rcF/3PhsLhlM66
	YxXJfumfDvrRWYfxLzC2bcmQMX/olLpuqSHdGk185T5fkQsX8285Z8Yv
X-Gm-Gg: AZFdTZc9Ler1kBg0VBu2fg99DbvHiT/vK6CU5vTvEJtwxtBeiToWWy4Ha+JEvNkOXpI
	8Z4pilEnRZ7SwuyAvMHF0hLD3Saum1g4JjztxINsGBVIw71c/+Ld7F6Q85rLwx27xXUuD/OzHHN
	RjVvZY13bIwPb10LzFuD8RUyCBQDYrn8ZTM8fesFwJMuFTw0T99Wzykc1zb/xWfFTi6slzJ9Nii
	oWn65+sq5x8yG48/HbsKsjxpcol/RpbO0musU8cJXhRgIK76kNOQh3pD63Cr07d+fysXARKkzcx
	pGQAb5W87GK5mtidqmjkpShvQlnxXqiwq0zFNxIu4lUiN0ICOS8zkKpcgYT2KOOdwMuC3mZSASo
	4OlTSxS+yv1/7Q6GtqcQPeNrNJ/g88Pi8YncLKtyhsLmtACDEKglBjXKZ0pYe1Db/G5kzMspivd
	fHMP6LFtvp6BW/aoDKTSUPQvmbwJI8f62nf4NhjuhtLNblpkKbeSib6PqNigUef3YVWvGkRgHOM
	OUN+NIdwzmQgfKkMoW2DlyBr1DvUj7iJa8DrIH321pDVGuecGtx/Wwtvpq039TUV6OZFhzrKZWp
	/pxHAbxsXTrPGagi4cVfJ3pX9GVP/WpfME6cGZCYzYYjGwX8gmp1+T0jt+Qas2VeSB+l49Sl5Ru
	/
X-Received: by 2002:a05:651c:982:b0:3b0:29f7:f94a with SMTP id 38308e7fff4ca-3be7d952be9mr6854101fa.16.1797743339581;
        Sat, 19 Dec 2026 21:08:59 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada2e91sm9378011fa.12.2026.12.19.21.08.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 21:08:59 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Jakub Kicinski <kuba@kernel.org>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 linusw@kernel.org, p.zabel@pengutronix.de, ulli.kroll@googlemail.com,
 linux@armlinux.org.uk, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, willemb@google.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v16 0/3] Add Cortina Systems CS7542 network
 engine support
In-Reply-To: <20261219123827.0bca951a@kernel.org>
References: <20261213-b4-cs7542-ethernet-v16-0-0cf059deb94b@gmail.com>
 <20261219123827.0bca951a@kernel.org>
Date: Sun, 20 Dec 2026 08:04:54 +0300
Message-ID: <179774309439.12.16081202466855276168@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Jakub,

> Same story as the MDIO series, plus not sure if the sashiko review
> was already answered in previous iterations?

I missed replying to the v16 reviews on-list. Sorry about that. I'd
been working through the comments locally, so it wasn't clear which
ones I'd addressed and what remained open.

I'll hold both MDIO and Ethernet until after the new year and follow
up on the DT binding reviews. For Ethernet I still need to establish
when the RX DMA writes are visible to the CPU.

Thanks,
Fil
