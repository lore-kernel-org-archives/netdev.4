Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023901;
	b=ylEcyi9iCB4+tdE+5Y6dy5CZopIF5WBJ5o29eXMqTM29O0XfEh+62JXKyoi9ezgOxhT3
	 JTAUKrulsgMfp5s+s0cXCROHX09zROFubhs00Jlwg9nONlTgvg/L3lAAJmLA5EGksLHYU
	 1HtjeGYlN4/7uCoYbFSk39u7fftfpuP2Npnj+xJ9OSx7JVTEyl4uRy1tBkYs7NNJPRUDP
	 mR0umHpjjryqbFQWWP/wsmhjahTaRXWapCUyl4PnzYpheqJRGUk+SRpb4BGl5ws9W4YA1
	 r0eS9aPQEWPi4na4fOepfpnFSLEmaVV3HsLV9lq7WfQQnCzy90qBem/ammPEX0rL2bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=phPLCVDrZ3Zb3rXOgcLtraO3VdzTMgVfT/EChHriNK0=;
	b=vTWUSqnuNvFGFumd7IZXgVOM2z9CS3RcAV/v3Xk/L351/+evB7FrzQR1jTHSBIvescJL
	 lxWMaLpR4EfEI8ukjimgK70NGiAUz7470ZD4uGcCNsskCio96hD/YTV6aLBeW2Rn47IsS
	 7es4nZWJeD8t373F0rtKRXyku2s3NpBeP96xJlPxknvh2ihdzlxSwymKQmRxNfawXYG/w
	 buhQwPun2wZkQGCbvI4K2JiePRNTuDcEtTqJSczJUR1c6gmFARM4P469RlwFO/ZMGL588
	 o6wwujrCVl9vsr1wAGUiT3XtgALWncmRTYhJEETSks1uWpAyTm59ZGwzHj+mZHW7I1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yCYz821p;
	arc=none smtp.remote-ip=209.85.222.47
Received: from mail-ua1-f47.google.com (mail-ua1-f47.google.com [209.85.222.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D49EF606A325
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 21:18:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D49EF606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yCYz821p
Received: by mail-ua1-f47.google.com with SMTP id a1e0cc1a2514c-98301b325c4so450040241.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 13:18:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797023900; x=1797628700; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=phPLCVDrZ3Zb3rXOgcLtraO3VdzTMgVfT/EChHriNK0=;
        b=yCYz821pCCde8Rtyjmt3K/g8I+JNeT3SEVQ3WMbEdHOLr72Sssq6CT4SvnVUpaPOfo
         Jvxwjm9BX6JC0lCHiy//qZHGvxEUklpQA/iH6xbOYU+fvxyG+c2mAdX1Bia7OYyEGKdj
         t1c04VK6EoX5qgOcYMoGmjTmNyBgHIMDNh1jAxKARX9HUB9psCaxpqmBhrocFIPfu0Zd
         AwduQoN3u79UWpHZAWlWRcJvbNPYl691uxlCdBCmcz1w9lWhINwepdMyoGDQckSglerV
         PyHYrKf3Yft5K0sA536+033uHAETpjrArZMZSRI3qkqEuLZY6qoKg/3g/SdMuP5HFQgp
         52FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797023900; x=1797628700;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=phPLCVDrZ3Zb3rXOgcLtraO3VdzTMgVfT/EChHriNK0=;
        b=SzWiY98oCJ4KVj/5zd3lmG/K/CwSwqF8KYsLzYBZ5JqpBerbYfIiZaVZDwlSyTlc6Q
         iN87EiQLpSbfoT1XXPV+f4HVO5t85hZVWpnWAJywqZ8WkYtgUnU/HqiWcLDJwCsq3McT
         odN6pu1C/kRQguY9v9D5/tpfHVxuvRpdkEFfNaKhEMzX7tK3fW6680lFYLCTNUqyIu5O
         i2l7KAH7sVkBChMk1uiMwkmG4NMEhvRUY4U+2R0IwjD+Z0cbEQ/KWWirlGxqXZTaAeWQ
         PDx58i1qAgjrxlQd4nao7WVqgpF3qRHOuDY+XLfucnL782ZgrcwEdkhegMc4aZBertz7
         dWIQ==
X-Forwarded-Encrypted: i=1; AL+hErHuXxZ/wl479VRvSI9WQfEb25Yqi+DeIPdu6n/TgwGtlvW61URjxYvbwQqXOEGqPFED6WteWUg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjDvNcYwL96ry1pHt2ydyxPo5OPNi3qOeonxQXblFNAf7gEbrZ
	d82A63OH9YQBwmUTqhc1tm0TyOs4ObaeoWSAhUhFMvBYys6ai8bh2XXs
X-Gm-Gg: AZFdTZfzDk0zwhbXwghVv/UxgKWfKYQVLgseAVeUDJpuc3YVVjW6rfwfuSzS/ZKuyW2
	FKjnYFxkPkpxC0x78X4/Jd+8xB7w7c7Rq3keoOz5uUDCG3zXOXsI8zpKUCf5l43E2jr7DQLzLmf
	2mSwHa7Dx6yIxEDn/HDAVfiGh3mhtZKrW7wqSdCQ5wdvtSAXtP70JZY8ORxYjal15HsXOiAbBFO
	FJo+8X66y/FkOxqt03jxUMLItZU7iN8AigCgs5hQq8KpvYrYs7+HhZhwLIjZWGdlWI9+v4e9h/9
	6O23OEjJAd6lvgD6Y0wodvfqUIQuf7nEELRQI157JzTgbmogRIabWk0HthxBh721VxNw4W+9osP
	gqZ3aFRpl2GXrhd5Z08ksghEm34IFU7Vz2RcE89ON6cXW1bbR4ApKDKniXlH9ogqeBKwCDOf2oQ
	OlWRCfu735R6Q4/NOpIe7CH2+UdzSAgYXnRykAYQMQRPgzCX5c/6HHnQn95VqMf0qPHWEElVmkB
	rblfM6uAiwmZ4+rSGMTVzat5ev3FWVh9PYLlTt05QjV2uDvFTPRmkU+y99Fbok9TbgYpCkYS1bm
	zEKnoMSoz0ft67ABBBKvz+THDZ1/bMjl9tNUVrXpuVBCDHOuNYC2YrGLgx0lodE1LIHUJo3Wqz8
	ZDWQV7FYT+HNhZH7nNFe+mBj4wFJaTl5B2jQ=
X-Received: by 2002:a05:6102:41ab:b0:7db:1b35:5dee with SMTP id ada2fe7eead31-7db73254c36mr3463619137.20.1797023899684;
        Fri, 11 Dec 2026 13:18:19 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db72f12879sm1582184137.10.2026.12.11.13.18.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 13:18:19 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 13:17:27 -0800
Message-Id: <DNI7SEZFDT74.3PEQE9A49QXXM@gmail.com>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "Jakub Kicinski"
 <kuba@kernel.org>, "Jesper Dangaard Brouer" <hawk@kernel.org>, "Stanislav
 Fomichev" <sdf@fomichev.me>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>,
 "Mykola Lysenko" <mykolal@meta.com>, "Willem de Bruijn"
 <willemb@google.com>, "Paolo Abeni" <pabeni@redhat.com>,
 <netdev@vger.kernel.org>
Subject: Re: [PATCH bpf-next 08/15] net: run the legacy XDP program after
 multi links
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Nikolay Aleksandrov" <razor@blackwall.org>, <bpf@vger.kernel.org>
In-Reply-To: <20261211123044.4037985-9-razor@blackwall.org>
References: <20261211123044.4037985-1-razor@blackwall.org> <20261211123044.4037985-9-razor@blackwall.org>
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, Dec 11, 2026 at 04:30 AM Nikolay Aleksandrov <razor@blackwall.org> wrote:
> -	empty = !bpf_mprog_total(entry);
> +	legacy = dev_xdp_prog(dev, mode);
> +	empty = !bpf_mprog_total(entry) && !legacy;

The cover says that a device with only a legacy prog has no wrapper.
Not quite. Say another app attaches a link and exits.
legacy != NULL makes empty == false, so the wrapper stays:

  legacy prog                       before the link  after it is gone
  --------------------------------  ---------------  ----------------
  cost per packet (your numbers)    3.3 ns           9.6 ns
  prog_id in xdp tracepoints        its ID           0
  native: replace xdp by xdp.frags  ok               EINVAL
  generic xdp.frags: jumbo skb      page_pool copy   linearized

Only a detach of the legacy prog undoes that.
Pls give the legacy prog back to the driver when the last link is gone.
