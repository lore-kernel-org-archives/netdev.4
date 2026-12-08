Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796771906;
	b=TqZVxUx+x91E+Y+qiM79YEroMabdXk02z7ivbfailw9Rb51IjQFry55ouQLba1Kc5d7z
	 kIKLq6AYKXzhPjR09qtZOnTLfvfxacFWK2ZimPeSNvqqQVeP2Tj/vLwMxl3w2NEJpF0Uc
	 oje2UwzlNfSCmeY297bv7Gz2IH4Trl1O5uXW53iBEoUmYFQLTmDQ9E140jClMDirYxxwE
	 r6VcNxCVh4gQXOx7V6YMelCtSKJfEqYLrlal6jUW50xf5gkdUoA8uSySJTG2jhsKFexqY
	 ngzwKPp7BI9qFif5akgHvOMC44hH0mP2R8J3FKq/lljIGTOARDZHpgu0L1PM1AUtXug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796771906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=0h+Zez4NzbdhfZC5aaYAdXwbANk7YA7FyIaVnUzh32U=;
	b=4usySeqZ3r/ErgNb9cdTuNu4FPa4RIFh6v7n2j8ymRLKmVW8FaU7zjC1ibtboduNFURl
	 lonBuIsqwAdZB1V/fAavVvFKKsRbj0re1ok7A3tqRLqQyjjnYwucvSdhWMZ7FulBYrtjK
	 OAXBO+WJYT727p/zKHEltuAd19ibh9jiEk5XJKj/WmEaECeiDS+1xmZzoG0mqd0QRHWl9
	 Avj/8T1qojZj6cGfPpUnA1+S5HYO7AcZzZ07sn0g5goy5M65ZFPdnLi7W3ftBM+A80bcV
	 4AMuFZjP77WwkAIEfVh79wRQeclwXiP+0tDtGHxfq1qdm9stzJ2gdqnHsYQSHBkECgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bOQJSXXP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E96FF606A32F
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 23:18:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E96FF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bOQJSXXP
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-67da2dd63ebso54932d50.2
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 15:18:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796771905; cv=none;
        d=google.com; s=arc-20260327;
        b=LzRnQqVuFVAFMCr/NUlvNjSbI6M6LYWtG6FjVx6zCjE+szjKIfImIc9M/ueWJHFT8a
         dP+rJnZXCMvUNwAbKKA0gU/5ykP+m/c9yVW2TJEuTjlif91gqHJYnsJjiQK2gtlgi3u4
         pG4dlbk0QvwnNgBZJ2+i+8Ec8vV4q36vjdIijXYw6DLnFWkINdw4LJF4PBjQ7aaWSeN+
         icr7pheoYdgedRqdQf3QiM8eM3/m2adDBY1cmquccPvsTsdbC92+0j7gabkMasmz8CSe
         rEE3wQZ+VQwRKwd0tOVp9Vjx8PnVPXIPNH6NanSEL2MZX4EnUR2+qn/vAs2fCHqXKEfA
         Ujog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=0h+Zez4NzbdhfZC5aaYAdXwbANk7YA7FyIaVnUzh32U=;
        fh=u0hmfzkbtW3iKJVUHhqE4tVKa0y5xZz/U0BQOLczkkY=;
        b=g9dzH6Picq4NMV2VIil2vN847q9A2gDC4xkbHda8sgM88t45XvxBFkdcPokZm3khOg
         nNReiAL+3s5O6k15jzn21mkNcni1kb/gizBvFhHQOeKsTIjPoXYkJaMcRJ4Er0SdtY2x
         n8sItisv4guZ7BpUhTI70nB5lKydTMWcU0KE9VZ0zeEXjAz+sbBcYNS/eVt639zpTFtP
         yb5aA4YK7Pn/zcgGeP/Qj3zVNI+9b5B4U9XcVXFjplHNvTErYqJjccbAq+QJgnMuJbd0
         K8IigLaj8JixnpfGszix1Lu7sdC5DsB8txzmZ6mKb2wGg1NJrxVvCc9uSeUhynjGfl2d
         D+fQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796771905; x=1797376705; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0h+Zez4NzbdhfZC5aaYAdXwbANk7YA7FyIaVnUzh32U=;
        b=bOQJSXXPumQANtXyBB2VUPsE4sCnISkFr4bZdqpvCC3ekKfrM1grShGrA1EhQB9/P7
         oaM9yDvMaQyDHRUrLfCCPbqvNfVnhzb0Oy3ixseHk0/VyPpBQEeGggqYctszKQhoVclr
         qL4AFmmlz6YhB7ryi+DSAPd7H/uJ3B5Ss2w2nxYpCbpgEtfWA/U3+dSlH+hy5liLbkzW
         Ryf5JQmNYQzrT5xfE6GX60mwV7IrZAGL2LTQntVqpvTAExLaDkapiWCD+uEJEicSP0w6
         KGIV/OYd+KY07u1Jj9n/E6WQODGLMXbZtgNnXwBUPyolXSAMdLCPlDDaCZRuzPWK3YFK
         OMBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796771905; x=1797376705;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0h+Zez4NzbdhfZC5aaYAdXwbANk7YA7FyIaVnUzh32U=;
        b=C5J01O+dIsOMLL9DrfiSN6MANEvuV2MA+c6bxepthoOy6+JqVbXqbAX1yN+/xTL+cm
         pdDSNHjKTForJOHfoeG/MeRwYgysvVqT5hlyiMirPjbgY+FoykA33sti9rArKzTcAbCm
         Tiq3dpepXdwZfvPjlINLXukkpFEPNbFDDi62qj7OtecShnYnOFMsZgmnZfagYCHH0t0X
         YqXkgS70kxVoaepsHHPSZy/LlBzSRhFY6BigAfT1BUYldyEK+LHZe4ABrYorknDd6sOM
         nW4dN6tKWDUU4BmfCWK08AZ8hMBY611honZtoKiV4g7TFwn5a92dSAprU5QMpc1TWnWT
         QhHw==
X-Forwarded-Encrypted: i=1; AL+hErF10fY23+H1EQwDfYIczerBLHdPa2If9gEri5EIzMZqEYAet/TwmdX9emdYgjN/u57bD6gxzR8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYcNyRAg1FCQm5Fen6n3coYSCbczBZKvMnnQxOTY0nYseVWU54
	tP/n4PL+I68rhjaTSWf4ti1jbwo3MamC1JW4WYIg8QBjCSRb0gKZZ8Xll4bOMHnYLPtmYpIcZka
	4yXqZE5qSilTDdYJJoltCUvNQ6s1M3nI=
X-Gm-Gg: AZFdTZfSN4TXWVNKIB3MkGg44FeFLrtoPY+bnb1Bd5NXCKxaow3TdcGyh7s2El9EGIH
	hS5GFNVjOLUUdYABTFg7kzDQ4HkS4EBNSjwLA0VqLEYN6sxkJdNpU99ZpoVAkgtASN/mfa28FFK
	GcHRFq+K92d1gwUOsRnmQV2QWk0W6VgBbg1+Jy7S/QsmSecvy1Iwot+Dw2haJKkXz0CdKqLS+ko
	mWLYyAyB/YJb+NTlpkcgedmREOv7J4r5ISbga0+USIiOYR5oIMDaOi4Rkynu16j8ZHqC256gNHS
	PzW3FDLge8XBQKoaY93IJpbXpWzGhXdSoQdts4gPAeW6LhuP4vbAwsDFg8HoNdx7kinVfBWIb4n
	RVpbAwkkIkzzy2Sk2q7TrJMSFwIWtrxd45erK
X-Received: by 2002:a05:690e:1186:b0:67c:f0d:82e1 with SMTP id
 956f58d0204a3-6802d96dd96mr588522d50.2.1796771904935; Tue, 08 Dec 2026
 15:18:24 -0800 (PST)
Received: from 95991385052 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 8 Dec 2026 15:18:23 -0800
From: Andrey Ryabinin <ryabinin.a.a@gmail.com>
In-Reply-To: <20261203191148.331955-1-jeffxu@chromium.org>
References: <20261123033111.2349160-1-jeffxu@chromium.org> <20261123033111.2349160-2-jeffxu@chromium.org>
 <7ed1f755-5759-4b5b-ae00-a814f16b7903@kernel.org> <20261124195455.164425-1-jeffxu@chromium.org>
 <CAPAsAGwQ7n1jDjtpfwNsphmBGs349XuQKbu+WQ2V4VUcM7ae5A@mail.gmail.com> <20261203191148.331955-1-jeffxu@chromium.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 8 Dec 2026 15:18:23 -0800
X-Gm-Features: Aa3M54rgXZqU3r1vnCrzkbIXyTbw1_U3lJQuBL0evADN8uNMTIFPgVuqEJZMkK8
Message-ID: <CAPAsAGym1iLFMyBw=RMvdTOa3qUYrf9spYB=1uvL+LUHa9PT2A@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] mm: kasan: skip KASAN for GFP_HIGHUSER
To: Jeff Xu <jeffxu@chromium.org>
Cc: David Hildenbrand <david@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R . Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>, 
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

> On Tue, Dec 01, 2026 at 12:55:53PM -0600, Andrey Ryabinin wrote:
>> Jeff Xu <jeffxu@chromium.org> writes:
>>
>> > /*
>> >  * GFP_HIGHUSER (and GFP_HIGHUSER_MOVABLE derived from it) sets
>> >  * __GFP_SKIP_KASAN to skip HW_TAGS tagging on allocation and poisoning on
>> >  * free. These pages are meant for userspace data (e.g. anonymous and page
>> >  * cache pages, DMA-BUF, GPU/DRM buffers) rather than kernel data structures,
>> >  * and tagging every granule on allocation and free is expensive.
>>
>> I think the comment should say that pages which user space
>> can map with PROT_MTE must not have a KASAN tag, and that __GFP_SKIP_KASAN
>> is what guarantees it for these allocations.
>
> Makes sense. How does this updated comment look for v3?
>
> /*
>  * GFP_HIGHUSER (and GFP_HIGHUSER_MOVABLE derived from it) sets
>  * __GFP_SKIP_KASAN to skip HW_TAGS tagging on allocation and poisoning on
>  * free. Pages that userspace can map with PROT_MTE (such as anonymous,
>  * shmem, and HugeTLB pages) must not carry an in-kernel KASAN tag,
>  * otherwise userspace tags will mismatch page->flags and cause KASAN false
>  * positives; __GFP_SKIP_KASAN guarantees the match-all tag (0xff) for these
>  * allocations. Skipping tagging also avoids expensive per-granule MTE
>  * tagging on large userspace buffers (e.g. DMA-BUF and GPU/DRM buffers).

I'm not sure that the last sentence here is needed. It's rather obvious that
without KASAN it's faster. Otherwise looks good to me.

>  * Security impact: under CONFIG_KASAN_HW_TAGS, kernel accesses to these
>  * pages via page_address() or kmap_local_page() use the match-all tag
>  * (0xff) and lose HW_TAGS out-of-bounds and use-after-free detection.
>  * Callers that store kernel data structures in these pages should not use
>  * GFP_HIGHUSER. Generic and SW_TAGS KASAN are unaffected.
>  */
>
> Thanks,
> Jeff
