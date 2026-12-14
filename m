Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797274591;
	b=SnovIH+K0/WDQTBh2mBUa0AePd/Vexpvs3OpvyRmRVaL4nn7fmqDtsTixIgJKk/lUkQU
	 nYo1oMVq7JWcuqP1fD5QO3zvafLNEd57xVaG1N7PnE5EJQ4DizMQa2uBrLj2cLr8K5wYS
	 6CnXrbJeKiv2R+kHXowEgKTb0PzvCd1c9BX6OhaFyxCua5WvQ4fbRqcr38n9mzhJA2oCt
	 4z+nTQJBnhfnQqjahMj58YQSlDIfuIBqRh2T1I31hKaCj6tc0MI+aDoepkG+/9bXNQJ66
	 xOqe9YGjf9UkmzwGOUX84nrssRZgeWAlwc49t00lcIipa+xY4z8S+dhl3UiI1B9ELVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274591;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=AWcunZgChqP/+SyckaAS0t1T5WnSWxhgXTzdrtmh8dY=;
	b=ls502Wa0VJLKGkcP/RM+cHb47Rk+KJ5+RVcp739VJHTZohS3FeNpL2EPocruYhcq4cW/
	 PDPcjUqdcKV+dqbA3bbZW5MpFsIsonK5lU9QAoTb0ZCFUxobKEOm+d7BnI3FPbwvcWM4L
	 IZ69MYevnnNYhvpr3+kSkNDBOeLKnsj7ifaNunUyrLfIAZ17ccK1alaiKQrNkcRVO5YPI
	 Gz5pk11AxVbzbcck7xT4stDVBtGghJ9XbCR27SQCsiF+3yxTBjP+PIMKa0m5cuE8VkblB
	 tfau5C78DfGqniJhcHxo+ozcaMDBjERyouNAeXlwJpVnJfcQLSs7Azy4E6hNqwCJFYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QW4F8EHp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B5F1606A68B
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 18:56:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B5F1606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QW4F8EHp
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-67e722a6200so201d50.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 10:56:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797274589; cv=none;
        d=google.com; s=arc-20260327;
        b=CTm8Tb7v2rQao4Sgc1FHajzt/p/jZpOHGajY2OwewXlkZfYFxisBPeSqNOTuSGS3BX
         EA6Sef2QFTPW8mBZvrZeBKaj0uIkX2TIsbQbTQ/6/wEPSK5hQs7fjZRoUCZlJMLTB6p3
         b5mve9vv+UlhLplRx+WNU0Wz6PNzcHZNnL6t2uY/st9BXNY2Ku/zEXDHZsxAI1a4ZkF6
         KX1UEiaO3pKlBHmPJwG1bxQoTYUN7SGDHlO7D89wSATzk6z/7FgHn8nC0eEuzh8J6piB
         pKiwGEVtlVlfchN6ycNtbCfQcCG/8aw6lcyGYTGBvz9sua5i+OacfsTr5x9mg0DI5Af0
         iJTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=AWcunZgChqP/+SyckaAS0t1T5WnSWxhgXTzdrtmh8dY=;
        fh=9nzhcKLrQQTqJEDDHmMTIz1iXuIresfP/7C3G3HIrRk=;
        b=bIeRqqyW35IXvsCsQFZiLiXcfXc9lZhNbVSLypaWfAsiiG3b/CBW7+UCjv9Ej1sMpy
         PoYXxIMlQsd7vTiJVnZPpdUJUcGmWqEu0HW3wbf7+eyiasLHrXeMopjP7BV91ULPLRFP
         Z3OODDjVxx26Hc38m5InKy/LPGYC33oNiME2JXeuyu/aMUjRXpRgxY4coEfi2Op8kd0B
         f/iRZf43jJHZcr/vCiRY0im6CfRcm5xbw9DOXI65ZexShOPf3EIL7ykvXeU1F8Cx/nZU
         XZOWAxH+UovAyUjrwsqVIuwh1WL+2sUSX09uBjtlsueN742pTvn+z0xqjBuws3X7t9FZ
         nhBQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797274589; x=1797879389; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AWcunZgChqP/+SyckaAS0t1T5WnSWxhgXTzdrtmh8dY=;
        b=QW4F8EHprh6uyWJcKORGorxEUKm/GG5UuuHPqVEZSJZach8BqY2sVKT8BKm73IyYPC
         4bB64DPnyb/oQHO0cwu26lr0CE6UX38G0i9XsY321IFbyMsHbPAiJTnuFIvxxfv7qj4+
         SiVe75OjyyZU7CMwbdzgCx4+gNs2ddkMaxASg6YIXXyFx6evpPnolJn/goB8kVClcvxM
         UFGf+eZN5Dxel+jcpXhhgwHo7xrRBN1JtFeYozfeZiH391YCkiiUDG9hqvCXQ4O9qbTr
         yJIymutat1uCGbQgoxecLL27m2boZD05M4j3iyQWYq8w000AkGxAOQKEpKeqUkipvk31
         VGaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797274589; x=1797879389;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AWcunZgChqP/+SyckaAS0t1T5WnSWxhgXTzdrtmh8dY=;
        b=ANnvpEor2qRrKUo8AQGD1P70AEqJvCNYD1Nra4ucAsIn63U/tZIp0WCf3JEoDcXOwS
         Ik0CCwa+WpQRZejct2AWosY9qo3DPEl+TEziPSSCRbYrydOb09aIllIfVzjs0ki3ywck
         tkHW3edVJBsbkvl24h1JAV+CheGI5i+/rxQZDDZCXSp0126IfwVYdK0vpxj/xKKQX3+N
         AK1m7JeKjnMi4I7fNlX0yucAYV4oXH+4wjDv9eHbh4ySLTQxjQlILj/yxQ27aJhW3fvY
         XBd31sKcqu3JDV2y7ZPoK2921GFk95KLgZmNKlXzdGj03DGP0dVL/7O8sPbsXQY8a+6e
         mIXQ==
X-Forwarded-Encrypted: i=1; AL+hErHlnEj3kX2Hl2CUl2pSL2HpMn7LVDKnvDv/1Gd7QGD5762GMWOPckCFPnFyuqShkN+d/2xNU9k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHi16DJZuzNIe5QasRMxJzRbUrdm84SUujsm2jbPaGdXz72iRSk
	PtXnF7xjsdgYgRp7NXg3uWoy6KD+siJdi/54rFo8SSWG1A88yeur74vSVAPqYogV5Xz7MVI9jkT
	1CuayHz2BY4y3bPpyBIkRhOPrRj7Qfls=
X-Gm-Gg: AZFdTZf6mJjlRF2LUYlRr3Eyv/+DzSL31wXrP8Q2wzX80eShg7XdG5yTTHle/zM7a4g
	Ay8eFh+p2UMLosQLT5N00a+4t2yrAXgBvrm56j3QO9Kl3H+hNQeDejJh2STjGN60ksYfWgjTrBS
	aJqActM5eiBeg7rRCLmZIX/CARhwm5BIwiLOSnQbd+P7kcFKZF372pEsQcJJgsUbzUjDZ3x6s+j
	Ko7LBQMlOP1YER1DdXyg0opHZKLvJggNMcVxaBeehyZeuoJHvD3swaVpGPdRcPsOV7EyNfrBl4p
	phFYSgJvN7jnhJDajZOhDtSd7A6yyOxOo1sPu6WGpSqlPSFRAXLVMMibuLapIvKdEgkA6FKcAgG
	lEyl5VEkdwnAw3QpS961SLn2wrfn0uwUQrRJh8f2IpRmBGZkOEVixIgqhOQ==
X-Received: by 2002:a05:690e:bc2:b0:67e:47eb:8f80 with SMTP id
 956f58d0204a3-6805e9607c9mr7487332d50.5.1797274589346; Mon, 14 Dec 2026
 10:56:29 -0800 (PST)
Received: from 95991385052 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 10:56:28 -0800
From: Andrey Ryabinin <ryabinin.a.a@gmail.com>
In-Reply-To: <20261211002027.1385448-3-jeffxu@chromium.org>
References: <20261211002027.1385448-1-jeffxu@chromium.org> <20261211002027.1385448-3-jeffxu@chromium.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 10:56:28 -0800
X-Gm-Features: Aa3M54ottWS4ln7uNnKfaxbNYfScjK14xgZzL7w5X2EacduPwBbG7hHt0cdHwTg
Message-ID: <CAPAsAGxRY=DWhN4aNE_WVrO0N583VMd8QNFuNXgTkvZ9WQCbTw@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] mm/kasan/kunit: add page_alloc_skip_kasan test
To: Jeff Xu <jeffxu@chromium.org>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>, "Liam R . Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Alexander Potapenko <glider@google.com>, Andrey Konovalov <andreyknvl@gmail.com>, 
	Dmitry Vyukov <dvyukov@google.com>, Vincenzo Frascino <vincenzo.frascino@arm.com>, 
	Marco Elver <elver@google.com>, Boris Brezillon <boris.brezillon@collabora.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Chia-I Wu <olvaffe@gmail.com>, Dev Jain <dev.jain@arm.com>, 
	Ian Rickards <ian.rickards@arm.com>, Jann Horn <jannh@google.com>, 
	Jeff Vander Stoep <jeffv@google.com>, Jeff Xu <jeffxu@google.com>, Kees Cook <kees@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Collingbourne <peter@pcc.me.uk>, 
	=?UTF-8?Q?Pierre=2DCl=C3=A9ment_Tosi?= <ptosi@google.com>, 
	Ryan Roberts <ryan.roberts@arm.com>, Tomasz Figa <tfiga@chromium.org>, Will Deacon <will@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
	Miklos Szeredi <miklos@szeredi.hu>, Baoquan He <baoquan.he@linux.dev>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Allison Henderson <achender@kernel.org>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, linux-mm@kvack.org, kasan-dev@googlegroups.com, 
	linux-arm-kernel@lists.infradead.org, linux-fsdevel@vger.kernel.org, 
	fuse-devel@lists.linux.dev, kexec@lists.infradead.org, netdev@vger.kernel.org, 
	linux-rdma@vger.kernel.org, rds-devel@oss.oracle.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Jeff Xu <jeffxu@chromium.org> writes:

> Add a KUnit test (page_alloc_skip_kasan) to verify that multi-page
> allocations using __GFP_SKIP_KASAN (GFP_KERNEL | __GFP_SKIP_KASAN,
> GFP_HIGHUSER, and GFP_HIGHUSER_MOVABLE) under CONFIG_KASAN_HW_TAGS:
>
> 1. Reset page_kasan_tag() to KASAN_TAG_KERNEL (0xff) across all sub-pages,
>    and
> 2. Return a match-all (0xff) linear-map pointer from page_address().
>
> Tested on arm64 with CONFIG_KASAN_HW_TAGS under QEMU (virt,mte=on) with
> kasan.mode=sync, async and asymm.
>
> Signed-off-by: Jeff Xu <jeffxu@chromium.org>

Reviewed-by: Andrey Ryabinin <ryabinin.a.a@gmail.com>
