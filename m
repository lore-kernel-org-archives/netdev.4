Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001984;
	b=3v/DqavBmjvHSn80y5fqvDUlW29/vjxu1HAlmM7OqRKBL7jRH4XpUis9sdBY8hJ8STt5
	 gLbtHAB7zMKoS5D/GeCiyZ82T6mUF2ms0ic3R6G5HPXv9vU2E8XQpCtvCnOjOnviKdbWK
	 rhtSQAEprjYwSP0iBru4OyIbtUuj2eWd8j24vpLctyQ4XO1a7+9mfmmREZp6PuEQ4Dt/H
	 hs2LRVc5GNFJABsg6g9aEhtGyyQu1BfoKyDGx1UdG6RZpSKh4bSh+PtHJt8DnyeVhfvsK
	 aFavJvSzVJo4kv82DtZ7UYujTpVUn3iN89bBqVKr5G3r8zy05JDzzAnGVQ5nUd+huCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=+ZCeU3K1KII3xNJ4YUgUvHTY7hfeBvkdWUEZuynSz3U=;
	b=h5ATSoq+Phj9BFV5j4Twa9VE1YXav9Eij3+HkM4gsazEsKeBCBl8FJUE0Tnt4hNzUAc1
	 or8XhfSVu7KMAREbtL1hH539lvahlolvvCi5JoyUSXyMFGSiEy6XQ9RviMvyR7HKea/jM
	 TiL0N5DqpuXGVbIUtJWAPbkSbfdozNmVzKu1nPnxbn3nAhYFB6PR5syYUpjl5sySieZ8X
	 juPsa2LWXv9vgfCaRBZuXM9rX3qjBntTS92HubKgTgG+vjI26+B5o7+PDHV3YGLkuQfLj
	 gXE0PDrHVHII04Pp/pB6qDq4wpwNoBNt6HpVapYB+PeHAMq5ilhInEIOHRgDUN0NVyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="uhLiVK/f";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3ED8606A327
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 15:13:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3ED8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uhLiVK/f
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so9757895e9.3
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 07:13:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797001982; x=1797606782; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+ZCeU3K1KII3xNJ4YUgUvHTY7hfeBvkdWUEZuynSz3U=;
        b=uhLiVK/fnvQh/2U8epK6DNf4uIW2j6lYszUHPA+ZE3EMmy+hlhCtsdWjFNf5zLEjgz
         N2D+or8niZpcBKHIiCF6AkJkYmV0LHEumds19RkDCKVMAYpWnFKv1iQ2vGANrikr6vyM
         r5PiLCUZ37t1V0ynC+7vDvKZ+/Ikvdda/oNvQByeiRtOtHz55KzGrdWGC3v+NFLrCCKA
         mOAw2QQriYS8k5cdNhlxoYthJrjxzK9P/QCNSsrQz7GZ1jSKf2zC5KfwgEnGS/Fsi8gR
         Yt9FR6kOlVCNa9/+nDohDzSYYGpv3xiNmWWzBrRzPsTd9NzTep42SFJEyiAezRCSI6SZ
         N2Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001982; x=1797606782;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+ZCeU3K1KII3xNJ4YUgUvHTY7hfeBvkdWUEZuynSz3U=;
        b=dD9WDyzU6r2dk+zvOmP7YOptuDJtPip8upCJl5exPdhTiz1/Mi06xLAB+DK1mekQPu
         71gB1G72v38GMtx0Pz4b/t7CKVp3TshTiv1dca1tKVzYV13qikSAsOvcn+gnKFTXfGyd
         XZcpFr58qUZymSBC3PFedQkzb5iwYr66MCrQNXL3DgmNvG1Yxsi0+BEZFBhlizq2bxGn
         XmJk31lDHhfwOEl/XN6O/FDU0ksdWlgOuBhXkTbKbWOGQW4rYPuRRYzFxGEuFad2RX/N
         mWc5/JPuoa3s9FYn3krP1YSxiJbyKChB//zGTjNgFtBwSgjG5MOKBbYTKfHfdfHNoEUR
         jj5g==
X-Gm-Message-State: APuU4Z/aVDLkzdye//QG+EWWrMirVppNc8GzEWKVBs/owMvfnMdzDqfF
	1XsMND6ged2IE3nRJY+mwkK8/sFN+KasK0fdMkESkN986BH8BkiZZd+rOkhfnVTC
X-Gm-Gg: AZFdTZdpKOGzQKMdx6x08C5iyn7+ygSRCrrsCxBcDd66b62KlFgyY66tfKlrwOzNRS3
	rmomPCrRMo61FCKtkJE3hs2OKi7XinBrVQSEIDBza95CMmAp66bBfCEkkIMQqxH8Z0l0zlgKift
	2Bz3TgBsAz3Jy9ce9gkC3pv/XSqigDxHFydXDoiPFSVv45LAEbHpUB5H0CZQlG/epn6bSh2ywCD
	qcSKJbKCRdBKTLVBcQXnsmI3St1UA6kdzBiGLfm18mkuEct6iA9FZ5j9ZO/Hspxs+UEHlbc3oMd
	aGJ7FH98qfvZC95SmuDWrwhtMtOJ+g3UNMg95k8EIePtnW0gsOPlT5gZmDODoiTrkdAUdaV9qGA
	V+lz+h5L4LCfv9O5dC2AaW9wQYBbLLcC02PLnZZHIT00h4ZyBbjWBIJHvgqn7vwHjbc7pyVNXXA
	LYgl8eqrjNGe4I9DByaGYgyK4oB8GuvUx6/+KcCGAUi9tiuFX3MCnnbHIwmK+guD9F9VISw41cL
	gf/RLWYkH96Pu7ucImoSI4Ignzd2QjF2WSKEC4C/Sm/HKcCFRWR/FeT0N7bPtG6rwcdfH3CUGDT
	AJzoFAAvFjAlZH9u2wkdUuy7cZZ6m9AZrG9Jf4AQZRTQlNRiHqv/Q9mJDGo1H5pToW/uYs3w8lS
	5+Amh5mVQN14=
X-Received: by 2002:a05:600d:82e1:b0:4bc:2ebe:a29c with SMTP id 5b1f17b1804b1-4bc2ebea73bmr35729235e9.2.1797001981870;
        Fri, 11 Dec 2026 07:13:01 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a774a88sm63600875e9.5.2026.12.11.07.13.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:13:00 -0800 (PST)
Date: Fri, 11 Dec 2026 15:12:59 +0000
From: David Laight <david.laight.linux@gmail.com>
To: netdev@vger.kernel.org
Cc: martin.nvme.dev@gmail.com
Subject: Re: [PATCH RFC net-next 1/4] tls: move the key install out of
 do_tls_setsockopt_conf()
Message-ID: <20261211151259.0f86d8da@pumpkin>
In-Reply-To: <20261210-keyupdate-handshake-rfc-v1-1-42c927f5b26c@gmail.com>
References: <20261210-keyupdate-handshake-rfc-v1-0-42c927f5b26c@gmail.com>
	<20261210-keyupdate-handshake-rfc-v1-1-42c927f5b26c@gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 10 Dec 2026 14:11:28 -0500
Martin Belanger via B4 Relay <devnull+martin.nvme.dev.gmail.com@kernel.org> wrote:

Can you loop at this? (a bit higher up the same function)
It seems to be an unbounded copy into kernel memory.

	rc = copy_from_sockptr_offset((u8 *)crypto_ctx + sizeof(*crypto_info),
				      optval, sizeof(*crypto_info),
				      optlen - sizeof(*crypto_info));

David
