Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796771464;
	b=z4/o8Z86suI2h4w6r+v9uexqyVE3LkJn4Zvhe9stecy5rFivDd0zAxpWIQOox9OcHlE2
	 HtV2iFu9W3/o9B9wUiojjxj3a35K6BVuLHS8PkgghMmgVhAL4f4ilj/FqyAnHQG3VlM+q
	 1m4j4JHuJsNkjIncuRgfIhPcW3ho2w5GaQm0cKLi6R3LFM+r8xogSgArf0+P++VBS8Tjx
	 rHk7V73usvYZvEBvcL8uus/0oxSr0UQk//o6TOYE3Kkk0rYbRD6wIkV9zBtitwY6VkYYU
	 6Cc9UA7Emfpg3OxNlkwEn9GqvTIJzNPBs0hniI4uMjl5oUHADWf3hLaRh0U/Ii6/F+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796771464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=8mxNkO+ehNvCl7W9ibxX0iFluDU11pP6GoTDdjydIfI=;
	b=lSaIEA/Z32Inub8US2DQ8tYPBWFyoxiqvP/tpOBiOZIaNtJQtko4CRSUaWFkSCzR2e01
	 JP4ZPqtX5oKnZ/exEXh7UR/2dGx9Vo3VEpQD3B9fOlq02citvLD+hPcIb49bYTQW481Q2
	 380fcQr1eLb4yOuIUg/PVqd61ZKet/KXIy00HD50bSsECIc6uQ1FidXgPL+L+TKkSLSow
	 0ivvbEnTEZY1tOmJLmvX6/LR/gS0z2UchdXZeLrqTUnJ2G5HipbNjYP/ys61pBDd4FHbD
	 4wwujY7vTnAEJp1Ssq0iumZgL1v+AEUZSQpn2mQkzcrA9pZxl2q3r+jkC6MjjlgN6KQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bwwn2M86;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED1E3606A330
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 23:11:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED1E3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bwwn2M86
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67be6d265c3so43863d50.3
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 15:11:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796771463; cv=none;
        d=google.com; s=arc-20260327;
        b=ojKQNwtwrR4A5P1D3sMlw6gNdor2H/hCYGipOB1+MVkwUpwPH1yN0nQ7Ncu8xkd47i
         6zA5hE3wk9pG6QC54WWCD8JN72xFmfJR+ndYyb5CP9AF7zt9Q0rlL7JEXlFa5Ba7c0CW
         nTJDYpcZvJty3w7RDiFCe3CWInzVtIHOwKSh27INQQRJSh0j6PUzwgjus/z8hFShSLfq
         Fk9Lsn3K+0XslaS25NTAJs7MWE7M7Scdkakzu8fsAjO0XQrJ1MmWE/7+oqkxY0J4waef
         QytKGHlO2y77MzHa4A9V+8O2cv8X5MkDMOZ5ibML5Zcdmxj428Jh1u/bCLqPBGSnGDMG
         pXFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=8mxNkO+ehNvCl7W9ibxX0iFluDU11pP6GoTDdjydIfI=;
        fh=DHcY3ZtrrGWLL8YKyZJWNuiPMz2OdrLBj1KR3DALDFY=;
        b=LJ1RWds9Y/RTUv5O0pnpweXgYjPPyDeg/WG64v4c4u3zrqv3cIR4WAYuO899sC/e4g
         wl/hr2YbwTTm6TSAFdBPblvRysWBuaO/dkTT4/CkSz0c1+XoFpxqoGgG6qd8Rb6IUXAj
         qLX8KgjVCjRZsq/M3coUvGYnw3YZH5RIyJtU6a8ej0G0dRWDFa+dABrLP+JPjSPbEEgU
         B6CJtJSCrcym1IHNiHl+KYPxaVRBvoj94qPTPB1G42TlgxF+3B3HwNufv1i4msTi6q0z
         NJkrxtqORDpBwz9vm2dSDv9sTSECXIjMVS0ho4YWwUtmNkgJdykLVbfaEekhmdNg7uU7
         MAkA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796771463; x=1797376263; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8mxNkO+ehNvCl7W9ibxX0iFluDU11pP6GoTDdjydIfI=;
        b=bwwn2M86vSDCvQh/3jE/+M7LWr9EEZlolExBtSE+1Xx43mqtdMHhPKcudBx1I3qWEI
         LwzjbGcnkf65MDvmdglil5/Qs5enUXZlq63NrpwxyKNJVlNvj+l5fMfqS8d8YQs7GuGy
         a9JHoV1WeQzn3hAkvSIkyC181S+IMSe+jY8N4iBSEXxR/RhL/vzP5sY3o4hyyLN8aHkC
         qYPeUiuA49Pp675zfKB+sJZVNHoCNtU7of5lydd6C4isQKOcgU0CnYNsP/OvCm9qdRb4
         2UmThBlmlDD16AKOhHMqtjz4XnpslisxS40V5P9d9z24hhm/Imf3W3cdPMusk2IB/7ub
         NJHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796771463; x=1797376263;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8mxNkO+ehNvCl7W9ibxX0iFluDU11pP6GoTDdjydIfI=;
        b=RFkouQJx5Ftevp0yTFebkzEB6bPO0nw/alML0VKvmW97owSmW4FysIXujVU+tdZfBU
         NLF4AXBrNhFCfRn/UcC3V5PzE6sicZVBz1ixAgAFmlUACwge4+v6obO1D1AgxIaRzlxv
         GndfAzefXLR7EAt3tg9ifGIl3YVoeuUgSOmhYWW5kaCYHKO3SVWwUcycuZbCuN7Ixx2y
         wQWRqwbsCRqRRkNh0jEBXFes45ewFicYlSBEZ+vWefKetgjtrS8yDvek44uMetynqFF9
         2DACW/9Rr25DoQjoviPpa5rvwyU87KvsWcUuamInrSP/x1ZxmCbn1PIoeQwJAxDCXAlw
         bPpw==
X-Forwarded-Encrypted: i=1; AL+hErHodA/ZH/tvYK+ZHG3PeIyP08M+TQb23miqdiP3zBj8tuQGZA8IEhXEFf+rW8W9R8EXvbgSxMg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFd7+MDc16zAN62yDZsgzDxGP1YZV/9UBn0YxLm8c5pNNorEaCj
	XWXkAec/61LVuksGOzamSJj5xxNQJhZHFYbiS7XHj0f6uEDEyHaCVohGwtKhCJk0l90wdYy/Xzd
	S9rYLOGw5NPdwJjRi6WP3LodAVlApRpY=
X-Gm-Gg: AZFdTZcMiRMO7WGtSVnOLIz4und1C1jU1VXdeqLhPDME4tOsTCwrWLRy7WYkU+fozCa
	cU9a4qYsKm4OYne1IGhGH6D+CvbTrKacQUiOw2mUYGQAPgDjYbD7ph/SNPTtNTFyGwHo5lfpAsa
	JPFov6GhEIQjPjNqVzpDamJ/2u/11i5AGcv3SbVc08SIiU8qLDXaYK8N1LUKACuuGwGnPgLgwzL
	/oDdB3Odz4v04IzksrTHkRiGDQK2Isr4nsJ5NOW7/xsN2FRY3cX05iKrJ/iSXo+egNIpWpViMoI
	XEolr5XNBdW6Of8JpmEA+ctuXRHqEpBo988FSsuO+wU23xKVeMy3C91Ow1QfvfEDynwjvzZxbRe
	6PxpoUkO1eOmvApfuWkZQB7k/ksSMSX761a2h
X-Received: by 2002:a05:690e:1389:b0:67d:b1bf:c41a with SMTP id
 956f58d0204a3-6802da88a6fmr652754d50.3.1796771462871; Tue, 08 Dec 2026
 15:11:02 -0800 (PST)
Received: from 95991385052 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 8 Dec 2026 15:11:01 -0800
From: Andrey Ryabinin <ryabinin.a.a@gmail.com>
In-Reply-To: <20261203191131.329097-1-jeffxu@chromium.org>
References: <20261123033111.2349160-1-jeffxu@chromium.org> <20261123033111.2349160-2-jeffxu@chromium.org>
 <CAPAsAGyQ8K3vkx+zPewKguYFwFcYc=iqri9ehtHowfGiKPoyqw@mail.gmail.com> <20261203191131.329097-1-jeffxu@chromium.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 8 Dec 2026 15:11:01 -0800
X-Gm-Features: Aa3M54rfVO0mWUrlSnRprW3KC0qCsK2Vg0fBzCWBJxV3znL3p5bdPwnKkgTBaho
Message-ID: <CAPAsAGy_yvpv2+qZw6ezV4f95b-JdrcbW51=hHRe17+UBTOq5g@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] mm: kasan: skip KASAN for GFP_HIGHUSER
To: Jeff Xu <jeffxu@chromium.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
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

> On Tue, Dec 01, 2026 at 12:33:56PM -0600, Andrey Ryabinin wrote:
>> Jeff Xu <jeffxu@chromium.org> writes:
>>
>> > On an Armv9.2-A device (6.12 kernel, kasan.mode=sync), this reduces
>> > 32 MB /dev/dma_heap/system alloc+free latency by ~80% (~59% alloc, ~98%
>> > close) and improves an app-loading OpenGL benchmark by 15-23%.
>> >
>>
>> The changelog describes this as a performance change, however for at least the
>> HugeTLB allocated with GFP_HIGHUSER case this looks like a fix for a
>> false positive.
>>
>> Since the 25c17c4b55de ("hugetlb: arm64: add mte support") can be
>> mapped with PROT_MTE.
>> Anything that can be mapped with userspace tags shouldn't have
>> in-kernel KASAN tags,
>> otherwise it would lead to false positive.
>
> Good catch, I agree with you. I'll update the commit message in v3 to
> describe this PROT_MTE false positive fix (referencing 25c17c4b55de)
> alongside the DMA-BUF/GPU performance numbers.
>
> Should I also add Fixes: 25c17c4b55de ("hugetlb: arm64: add mte support")
> for stable backporting?
>

Yes please, add CC stable and add Fixes tag.

>> > Callers that access GFP_HIGHUSER pages through kmap_local_page() or
>> > page_address() (such as ramfs, pipe/FUSE buffers, kexec, and RDS) lose
>> > HW_TAGS checking on those pages. None of them store kernel structs
>> > there; this matches the trade-off already made for GFP_HIGHUSER_MOVABLE.
>>
>> I think the main reason GFP_HIGHUSER_MOVABLE skips KASAN tags today is that is
>> because userspace might use tags and has nothing to do with not storing kernel
>> structs there.
>
> Fair point. I'll reword the commit message in v3 so the PROT_MTE
> requirement is stated as the main reason, with the per-granule tagging
> overhead as the additional performance benefit.
>
> Thanks,
> Jeff
