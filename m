Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798642934;
	b=ISbGMt9N1qthzRAdAaI7BsvjfOC2vPK7d1Ucl+ry2TjkJequ96qwN1sp72G4AkWVnEwR
	 /Xx5x0yNBlXpiqikR+Vpvzswe0OLRX0yMBf2ZMO9GXNYEwFNm38W3PoaS/j3NeaoPqxS8
	 ZRRLxUoZ2gxJQ7kOk5RM0ZOKDR9sbp2zCM6sbBSEvCh/eXVqsYGY0pRvZ81HaY4JennCF
	 K9Sb9a3Dw1ypRnFAGpoXeuQpytSTEXHRe9hI200m3kMqY/153MKM8pToednIBhxyZ4DsT
	 0hDvB5Z6rgIwtWoxEWDwrsq9p6SSH21BmZQOITT5jqadBoNs90FmhuBIw+o64ucMBIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798642934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=6IlJzQmao8EkDBJDZQak4kTz5T6LecA4+EAFRVu7Nmw=;
	b=JKzrHhyUuKYIk3TgwLpXBzqHPQOgxQYTiE9JfiVlbklr1Pnekou8GoCIy5yeI6IZyVFM
	 4tfp2lL85ffix3BtgYyK6BzzDMuiEzFUHIYqYzaz8jppkuEsOe9kPPsS8JAyZhAwP0rk3
	 ltZNpjEyQ5yEvIjdDfiWXfKWnEgomCs+0acojV1bABQPljGn/jezNoZQ4yU99pxNQRrpm
	 6srLK5VrHNjcB2EVvhGrmxLR331P77uMRkflgLYKEU2KIAKAmd7p4zIo/nVGDTAOUgoja
	 dwsOfeXTClmMBTzGf0QKmqRaFawgEoKodgDGPIUREhqmS6KDntZEwgJlaaR9E3FkSFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="jyay/zgK";
	arc=none smtp.remote-ip=209.85.222.69
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AD86606A687
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 15:02:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AD86606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jyay/zgK
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9a370e77cebso2166742241.0
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 07:02:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798642933; x=1799247733; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6IlJzQmao8EkDBJDZQak4kTz5T6LecA4+EAFRVu7Nmw=;
        b=jyay/zgK3WL14d9XPSlB3VazdV1CgxRk/mWW0oEV0isqg9NvEngvM9eoljj6NqpNDC
         0YC8ZLoNnIRzA4zXHoKgvbeMzc4GTeAcokVup1q//b1DCEpEPznZpS0BDVPMmF/u29Iy
         uM4Z+bmxLqGsClq9P3Wy/a5Yq0cX0CFqRKMix7BI1IsZNSvsiIYDWxjykt285w/tD8w0
         4Yaa+QtyK2wIKFqFwv7RxbDvt+uWTSun8mRY1RXXYtxR3Od8ct2jUaeuvlXn1qo91so4
         kNFYgYFV/06iGaESMlmSmof5v4hP+6KYoCkIfBHWG+yRB6+TNVrrAeTqebkfgSZ+hEI9
         zVUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798642933; x=1799247733;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6IlJzQmao8EkDBJDZQak4kTz5T6LecA4+EAFRVu7Nmw=;
        b=a+/Qr+v+3KTDtTiHJTAohlWtLiZWgEm3K1/BQ5XebVgJKJqbAQ8azwJ403t9sSNrCm
         oFEatASYh5V7g7cl4H/X9gfnG2pQ/KbKQsFqHrIg4TqqwMPP2BI+DIMtRShPCXuNiUhP
         rzPNv0pbTOMNbAwAQZ9x+SURDmyb1twnEx7bHKQ81NHNDqu2t+MGmQCsY9H7E4L22/mo
         7oz9QY7Foi5KPM+vlUTVTfF9N9V8c4aaK4UyuB9F4uMjmyirp6+VhbMzMbbm9sLaVhQh
         pL366zv+xvWlyk0eBsT4zRk2VX87pW//p/kyf7eTtwDWZxaTiArUYQyQwzEkqpDc3VZG
         b/TQ==
X-Gm-Message-State: AB4q+uGz77CdmOxrhOlCv/+a6/oJxJO2EgzVYQr7g/h0WgTzADdq1W8I
	FWyUAKm2IGEd2gWjFs7WT2Cabb6W6VfnAfz2gVrFidWmDncmU37Wi7UPFBCtLIVTv9m7HK95ZI5
	tBf4qEEJLjw==
X-Received: from qvbbu15.prod.google.com ([2002:ad4:55ef:0:b0:926:4f13:d8e8])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6102:2914:b0:7db:27aa:d702
 with SMTP id ada2fe7eead31-7ddbffe6206mr8684974137.8.1798642932687; Wed, 30
 Dec 2026 07:02:12 -0800 (PST)
Date: Wed, 30 Dec 2026 10:02:12 -0500
In-Reply-To: <CAMr8NgqbkRi==fiVqz2FpvO=uxvcyRhBHNu1k=0fjuYCwztUnA@mail.gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <CAMr8NgqbkRi==fiVqz2FpvO=uxvcyRhBHNu1k=0fjuYCwztUnA@mail.gmail.com>
Message-ID: <willemb.37829786257@google.com>
Subject: Re: [PATCH net v3] net/sched: em_meta: reject out-of-range INT shift values
From: Willem de Bruijn <willemb@google.com>
To: Azan ali <azaalijani06@gmail.com>, jiri@resnulli.us, jhs@mojatatu.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, Willem de Bruijn <willemb@google.com>, horms@kernel.org, 
	stable@vger.kernel.org, syzbot+7721fa414292e0f5af61@syzkaller.appspotmail.com
Content-Type: text/plain; charset="utf-8"

Azan ali wrote:
> The meta ematch stores the shift values from the userspace-supplied
> header without any validation. When a packet is classified,
> meta_int_apply_extras() shifts an unsigned long by that value, so a
> shift of 64 or more is undefined behaviour and triggers a UBSAN
> shift-out-of-bounds splat.
> 
> Reject such configurations in em_meta_change(): if either value is
> of INT type and its shift is >= BITS_PER_LONG, fail with -EINVAL so
> the invalid filter is never created. Reproduced with the syzbot C
> reproducer: UBSAN splat before this change, clean run after.
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Reported-by: syzbot+7721fa414292e0f5af61@syzkaller.appspotmail.com
> Cc: stable@vger.kernel.org
> Signed-off-by: yealux <azaalijani06@gmail.com>
> ---
> Resend in plain text only: the first v3 copy was rejected by the
> netdev and stable lists for containing an HTML part. No code change.
> 
> v3:
> - Rebase onto latest net as requested. No code change.
> 
> v2:
> - Resend with [PATCH net v2] tag so CI runs. No code change.
> 
>  net/sched/em_meta.c | 5 +++++
>  1 file changed, 5 insertions(+)
> 
> diff --git a/net/sched/em_meta.c b/net/sched/em_meta.c
> index 48bdd77df..608b78c9a 100644
> --- a/net/sched/em_meta.c
> +++ b/net/sched/em_meta.c
> @@ -936,6 +936,11 @@ static int em_meta_change(struct net *net, void
> *data, int len,
>   memcpy(&meta->lvalue.hdr, &hdr->left, sizeof(hdr->left));
>   memcpy(&meta->rvalue.hdr, &hdr->right, sizeof(hdr->right));
> 
> + if (meta_type(&meta->lvalue) == TCF_META_TYPE_INT &&
> +    (meta->lvalue.hdr.shift >= BITS_PER_LONG ||
> +     meta->rvalue.hdr.shift >= BITS_PER_LONG))
> + goto errout;
> +
>   if (!meta_is_supported(&meta->lvalue) ||
>      !meta_is_supported(&meta->rvalue)) {
>   err = -EOPNOTSUPP;
> -- 
> 2.56.0

The patch still does not apply:

Applying: net/sched: em_meta: reject out-of-range INT shift values
error: corrupt patch at /usr/local/google/home/willemb/src/kernel/netdev/.git/worktrees/del.11/rebase-apply/patch:21
error: could not build fake ancestor

pw-bot: cr

