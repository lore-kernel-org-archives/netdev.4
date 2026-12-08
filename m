Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796694937;
	b=UE69rTFU+EYti1sfprB9IX4hxODkFJ4BanCz0aafeqJhjC7pwIY8tNIixUJMFW8bNShI
	 Bwt1l96LnzUXZf6H4bSmrrbAz9Fth5OBQnw4k/1wsr2BACSujv2rHQN0AXv74pMmsL0ZO
	 KIhzOkmRxK19EQbS6k0Q8gyQICod+Nlrk4mtb36/mS+8ezb5zWO5mw9MwSSa7yROVolgh
	 /HzPWn4fm+LQJHFfAavZhxwDWGwl+L/VC+fxHJOA4YWVoP1hvS6cUR+zTNhv08PXyilZ1
	 zy0p0gk+Yb1gmVwjG60i68pp8RfsBs4tFkNONTpOYfOfmSpoB2ba7HTXjfXNyN8+Vnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796694937;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=GD5bPw1hpWJ0mMJFrtInislvHn5RUDjA2Qlwmoo7p1w=;
	b=IxZzmk7ku4YTeO2dBJkrk0v9iOYUZagDj6eD7OQsKHmJlwtMWMuyBm8PtZ4KSk70Wykf
	 P8IBpTXd+ukm5N01YKc4s+LBGsxRncbJuFiIyw6wR1TPg39t+O2BcIX9AztLmT0T69EAT
	 OR54oOOXUlatGIAEA3B0vbIG/107QG/0cCNqiflQ8LvISXGDjAK5lrB3n4Okj8DvJ/w6i
	 Ij/+muZb3zbxn62yeeq2mGnG3oOw78o8/YKSwAneVea9uFAzCMfilX+L6ZfBhlDNidkJD
	 WCw6eg7vq2MHGiPOXV6AigWs8JWtQsC34H+5dR/q7IlBBYiKaHtR1hGIwfDfbhyyFAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qXEFIiRm;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BABC606A32F
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 01:55:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BABC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qXEFIiRm
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b3fb193c03so1987426a91.2
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 17:55:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796694937; x=1797299737; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GD5bPw1hpWJ0mMJFrtInislvHn5RUDjA2Qlwmoo7p1w=;
        b=qXEFIiRmOJ/GFTok2YdoFmaNAxZBXYiIAFVlxXUuPj+85Rb/RpkszPaulIe8o1CKNf
         1CoWEg9kh1gK36/sCkQ4OKxMM1nEyPpFSYygDx8LEu0zKTugUry3Ouaz5kgNiqZhz2rS
         bMYSOhkVEty67TRqjeW/QI9H8+LdSWp3TSIiZ9rilOTlQnjiQwsfFH5Y4RkNoTgsMhPf
         IMVlMP4IEUiA11nRjSkcaGPJN5Etoiz+YWHcff2Buk/4Nx0f/FXKLYvVebCe21Qsz6WM
         5t4G6r94CVRU+wxCXBQ7upljQTLZjyeWEJUQyIHHwzUQRLqe8MXm4ZaNatEAUA3Rq8c8
         Xj+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796694937; x=1797299737;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GD5bPw1hpWJ0mMJFrtInislvHn5RUDjA2Qlwmoo7p1w=;
        b=N9gKr3wrtq9cc0vSWCb9auw6oYRo2C0rpjxNjfmZfNCSQVTUK1jpWyIdOt6nQwKBGZ
         VOYfDbwrLKoRAnFqCzQQr9+dK/Hkg1f0M5/k5UeLufM2svfxBrubZnCA/OCgcub9qQu/
         jBRhkOPetcMrmMJCkW71lmypPghqxqF6sPtnvW4sjzvT2NR83ufb3CYcOZ9CJPoTifGJ
         z2OdkouywwAiXz4+pdsCO7QdYjES9L3ap/BSZSTXlm2uiBXw4QiBhCY40g/wJSpnpHR/
         teAVwyCgKuaXTSx5lewymcjLPRW7LdsfsKq6FgbNVg26bdPsY+YDkc5CBRglliwCvGyG
         ZZzA==
X-Forwarded-Encrypted: i=1; AL+hErF7unEYOPdRghkE/h02365f6AjTD3GBnFsDWlpf7ox6yfQFOOlHHh9ZnYW10ins462B7QFeBw0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcyK7oe3XQAabKVH2bUxbN/hPNfGuijEdr4mR3vvS/21i/KHDc
	Xu/TXJHS+lR4mk8fopTYTZOMU0TOhpkUylUOi8F/4gig8UbusoRle01W
X-Gm-Gg: AZFdTZeCzqhTrDMz8YCXk8n25F9/NW9vmM1M0dyPS6ztzzYffhLOasYZNzxnT8Rwf6K
	HjFGZ3jjVr4Rqeanf/uIjoZr1ybPqjhh/fg/Hvdcr/YA1UtOtBAKGdEzYKKl9ryc6nT2INty3di
	xWLHVbqaYDctbInWy1YONTZVdgdvxbT5CHhBiLzU2/w7R+Qeu9UZT1aPiDmBfst7WDBqnOYDAef
	3+ae5fjxmrTq1T8hhEeuphC9yEC77fQyjCQBNpS33bosg/ADQnkkgZuCI9aG+K3HcOHosPJHHCq
	R6jfK5aTojoNUAb/8KPtDdewrTKx+vj/jNwviUhQkrHSAg1tHAAS6rS+AN4jfBLY5v3UxGfzfM+
	oGj2aVakZ0BqlcO18w2s/z+RnGIynp7BZID3eigK8aDKPP3Dqtc8CDOmxTqwGY0fvRQ/SHQ6l/m
	Z2IEQeGvxfjtRZJGp+hGbhB2tHoP/pB0zPqSpmzpV4/SjVz4+vumjBkGP+tOzEkI2FxkSGVmuuH
	LCI6zmaGSNdlyIVyjdrqZbK6QPsHVqn5eGwMG7AVDqPVg5t9o1YZ/LISvE2p52GjSCl8W8prJ+d
	owwSoYZ7ib5cDcFtruFk1Kfnp/Q9sNZWfyOG5u5zXBNs
X-Received: by 2002:a17:90b:274b:b0:3b4:d22:85fa with SMTP id 98e67ed59e1d1-3b5e0600e4dmr10017866a91.14.1796694936804;
        Mon, 07 Dec 2026 17:55:36 -0800 (PST)
Received: from 1.0.0.127.in-addr.arpa ([2001:df6:11c0:e720::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd1d740sm1573387a91.6.2026.12.07.17.55.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 17:55:36 -0800 (PST)
From: Qican Ma <goonsomeway@gmail.com>
To: sashiko-bot@kernel.org
Cc: alibuda@linux.alibaba.com, dust.li@linux.alibaba.com,
 sidraya@linux.ibm.com, mjambigi@linux.ibm.com, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, willemb@google.com,
 linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org,
 netdev@vger.kernel.org
Subject: Re: [PATCH net v5] net/smc: serialize clcsock release against CDC
 receive path
Date: Tue, 08 Dec 2026 09:55:27 +0800
Message-ID: <179669492767.12253.11078795235027202189@gmail.com>
In-Reply-To: <sashiko-outbox-254375@kernel.org>
References: <179657019280.87140.86612621177254460@gmail.com>
 <sashiko-outbox-254375@kernel.org>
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

Hi,

Correct, and thank you - this was a v5 regression. abort_work is
initialized only in smc_conn_create(), so closing a socket that never
connected (socket(AF_SMC, ...) + close(), which reaches SMC_CLOSED with
use_fallback false) would run cancel_work_sync() on a zeroed
work_struct and hit WARN_ON(!work->func).

I have sent v6 moving the initialization to smc_sk_init() alongside
conn.tx_work and the other per-socket work items, so the work is always
initialized regardless of whether a connection is ever created. This
also matches the file's existing convention. conn_create() no longer
re-initializes it; the work cannot be pending before a connection
exists, so the move is behavior-preserving for connected sockets.

pw-bot: cr
