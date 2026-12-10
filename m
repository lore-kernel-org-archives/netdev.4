Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796939095;
	b=iUM5pU7mVHbhhHkOwFpijDUwEq8+UvM2gfGoquQYEjZJAQBxinthh56TRYtQIrgMDYyh
	 BcgrdZohCalLwjmtIUYBS23TajoZYVzHYfz3R1zILya5rIAMQoP8EA78EYU9BnbUSrCdF
	 1N9sZ8vQBVNmnzHrQCBdr4i/mGrmg7U5QW9RHy8d9j7DyD3yecl2mGLgF08p/XgjMAuQX
	 8r2nThuPxyVWCs/4K2aCduVobCMQfS2AE4xiiS1LeJLuZDhHIRhXa69CMhEu5QhQIP0GA
	 3HgaHuu8c7AbD2K3TQ4ur5f6Yq6a3RN3lDloufUeQjaflkHYywRi8IxzmRCVWx7ZxlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796939095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=0+JcSgHACO0K5rHX4Lvqbox3wzpMvD73lngN/xPHxdo=;
	b=dCztQ7fadL8IEcgTlZ8ESJnQwdNyBEzUbEm84el8x+T4KK68Rj4dgDNPnzz0k1N2xa5x
	 D64iMBdXsnRifHIWoPyuXdQZPAmsPgmsBfQvbpSLscsDF1r+e0h7dPzb6hFsyhPslcB95
	 zvJVgu4ybLIgRguVa/p/jZtfZDKqdEeLoCVOdrrdCS4LUj7UtPQfvX5UyvTWsWedapxrK
	 nWfF+4cZlftjaoR41l6irTFXDrihuXc8YKsfYajvw2GNJetmgrZRfNPvh3rXcmOK5r7MX
	 2YdjteCpKFIMNQSInmr75iJfInBPNeGh9hzUjtBmet2Qou1HoeOwUfs1jc1VR0HkGCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fHVzlsKz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33403606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 21:44:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33403606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fHVzlsKz
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b869ea8224so3732a12.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 13:44:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796939093; cv=none;
        d=google.com; s=arc-20260327;
        b=CDw6hWhxTocFytc1JstS61wsSyhir1o79JVtqa5QmsL8O0eBACUYqB9xQ0czTcbhh8
         RK3StRBZmsko7x7c+yGLfiRwv62lkyERXjTy6fZpz8e8QUgT7TlMtiO/0JFfgSJiW5Y3
         +M5HgKeXStAJFo7jDXR32zzAsdM2EYFzpm5tUI0vwJlaZMBnDuMG0jxQUetp4TorHy3r
         qDjxsxMDqAfI6lYBeax+yVg8Ly4jrwRTIoLj0sB1avZu+w2bXTnUcN7MSg1IhS3qhUHw
         HDL30qPdZK+LefVZcDYQ3EHX0OckkAQ2SLhuMgLABylZ5fIbYuYuGSy7i+DmOr282l1D
         d8AA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=0+JcSgHACO0K5rHX4Lvqbox3wzpMvD73lngN/xPHxdo=;
        fh=Aa4+W1yS/S7KpdymsYHnwnV7LOI2a8gRKfepx5NZqOU=;
        b=f1AM/0WzDlVA2yBMbCY7QlI2KZ7XAS+QjmmAKVoAG9hUzXiac6Gzax26vwKlXQ3x0l
         Dp0gamlDp6ZgCe5UOAUc9ohDXHrt5LI2gCVJxmLjFqvoqhowKzPs/X+mUQhmd7MtbVG3
         itTQFs0wBIP7vodw4oQmtySYvJk0EdAIieZhgKcWCyLJQE4uWdRChHVZQIjEI01G6AFI
         m0zzpMQ1jbYvdwxdhdXS42TOFxbL6gxlArlVEdV/YjQ2sJYpfof5Dj+NM+Zn+LefGCc1
         uzJiX6PJWcDo1lKXOyAFMNUx3i6APzGWMXPQqvqJ7ybQNeu91wbtBHll8b2iOL7Fka32
         HpYQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796939093; x=1797543893; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0+JcSgHACO0K5rHX4Lvqbox3wzpMvD73lngN/xPHxdo=;
        b=fHVzlsKzdZ+jlHBKZa8n5VpUrdLmr8By0O9plE2CucPmFIAryGf2nA9LYHWcfWePqw
         QyZVKlleDzVHbNQ5qHoPSQvIk1NT0mmnqTNwIq85gK7EOrC5RlsVR+WTQ5o3jbXwECI9
         b1A+irXIgyfKUFSZH4zpLY4OgEvN/YGe9A87bv1sTn7mrJkSaA0ft4jEyEgYkXYPA7+h
         CWTrB50jvaLBnytGyavynvjPemnVnOKvsofC/O7yCphvkVbzAzGURUuLa/LtNVs97Ra2
         x8R/NZryEyeA9uBpnU9s9eVjfKEScP1JZgMMOwHjAYGsa41TlhPxbC6oQ5pizDAUYPfB
         xVhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796939093; x=1797543893;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0+JcSgHACO0K5rHX4Lvqbox3wzpMvD73lngN/xPHxdo=;
        b=hP/v3ymh3ZX6HFslTgQVFs0DpP8tC5/N5+SOpRc3mvP2hZQo6dYluWjox5PP//rKev
         xltz5Vzc7FZE8KAgNA1zz3TTSBWNKEk6NjxOu7fYrX7IEmGYOrVsQAnskqIfbIhSvMYi
         dcSR5+Hs17DK+HusUNxoV61Xh6+ELAjxBL3QQ8dyNHEo2XK3NoQCWlxTI6ueAcRiugH9
         sZwh4RX3F0W2JnVo0uff9YIlyCsBPhTmgvj66wjSVHW01gH2eYc1i061lo3YBm8OqxdI
         715vYLg4QpnGIX5ms7RjPgmd+q/V8H3uIUMTWiWtgYz+eCAP4ltgdfSYf10MeFh4ZZc5
         rwHw==
X-Forwarded-Encrypted: i=1; AL+hErFDaVVxsrAsOloGA9IVLHNnZuub5KobRuJqhba4h7v2b0p7iMDlZo7Q3NB9QKVR+qOEeUhDMBY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9AgpN+DokGJiL4jYyCrP/EmFJH05zE3WpoV9p9KsFmq8TmsgY
	5TY+WeSeAsjTVlAbDnDgtl5jZkwNapxE5hv5BoFGCVhlubs2BJ+qb/t/PSvXdSCLqlTJHrAzyGe
	v2KJJPQ/HfrbqMb9q2hdvdECDuPqsiS99XFQAoJdz
X-Gm-Gg: AZFdTZeBtpW+QkRfwrj/SNQUwcVGj0xeLgto/21KWnI7Ztm8tfdXjq607B6W6kypS94
	E22aixdzoG70GZJvV4UyLxfJgJ+zo5wZ8fK7BwWG0TqmKjgKVmOxg4Q/oUVrywS41ySegN1zOYB
	eo0oAEzxQrHkJYbztWi8KeHgBuHX6WbXOu7kUHMS7R3NfHrSVhJa3GtSLMRI9imB6dmYz31cV7C
	9A4tHKg+nwm1qIWut5N4U5XStNwSWf+kC3VPxoOVqBjshyCL6IeMRtM2aZ+KMeWRvuFI1SW0s5S
	EEicAGWTuumvQpMlkOSMrZ8teiv8Bkl9GFSKzUQGSt+b1s/Iw6ckdjCm/MfNRiRHJJH0fynAa/x
	recQ8L9Qdr0zahPzfDWUdhrGSGG9QTkVIKpP+KbtVulWtWljC2EYJJ1P5LUnZ1D8yf2Pel+n5xd
	bwl0CSaacBkSmwQeOKHh8u7J1DEuaRdQgzVqu1mX9RFKo6DMAL66kL4lrVf1ws6nsj9S8xYA==
X-Received: by 2002:a05:6402:a25b:20b0:6bc:c227:a56f with SMTP id
 4fb4d7f45d1cf-6c179d7f654mr14950a12.18.1796939093303; Thu, 10 Dec 2026
 13:44:53 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208205520.309882-1-dimitri.daskalakis1@gmail.com> <20261208205520.309882-5-dimitri.daskalakis1@gmail.com>
In-Reply-To: <20261208205520.309882-5-dimitri.daskalakis1@gmail.com>
From: Mina Almasry <almasrymina@google.com>
Date: Thu, 10 Dec 2026 13:44:41 -0800
X-Gm-Features: Aa3M54pHExeL3j8_1eGMD6wri1pLlBwYnygeN43R6H8aNKv7gz9gSfyoIdLs6Q4
Message-ID: <CAHS8izNdw-EXdDzqxDRnHmO6zy7QdsFmSMhpAXn8GYfQECB23g@mail.gmail.com>
Subject: Re: [PATCH net RESEND 4/4] eth: fbnic: wait for both TWQs of a Tx
 queue to go idle
To: Dimitri Daskalakis <dimitri.daskalakis1@gmail.com>
Cc: "David S. Miller" <davem@davemloft.net>, netdev@vger.kernel.org, 
	Alexander Duyck <alexanderduyck@fb.com>, Jakub Kicinski <kuba@kernel.org>, kernel-team@meta.com, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Eric Dumazet <edumazet@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	=?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>, 
	Bobby Eshleman <bobbyeshleman@meta.com>, Dimitri Daskalakis <daskald@meta.com>
Content-Type: text/plain; charset="UTF-8"

On Tue, 8 Dec 2026 12:55:20 -0800, Dimitri Daskalakis wrote:
>       for (i = 0; i < reg_cnt; i++) {
> -             err = read_poll_timeout_atomic(fbnic_rd32, val, val & mask,
> +             unsigned int bit = idx * regs[i].bits_per_q;
> +
> +             off = bit / 32;
> +             mask = GENMASK(regs[i].bits_per_q - 1, 0) << (bit % 32);
> +
> +             err = read_poll_timeout_atomic(fbnic_rd32, val,
> +                                            (val & mask) == mask,
>                                              2, 500000, false,
> -                                            fbd, regs[i] + off);
> +                                            fbd, regs[i].reg + off);

Reviewed-by: Mina Almasry <almasrymina@google.com>
