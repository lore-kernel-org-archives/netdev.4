Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797274578;
	b=frRpyN7rP45g7AthuKtHTIy8qzghhJlca+StrodM4bKfaglP3X5iXHkzh7/wV5oBeHPd
	 YBj4e3Cou318HC4S10gToGy6AW4VHqnZBcT37LP0tyWw+Mgcza+DXtqgWjMa41ITj11u0
	 ++8EiGw3Y9Rejn3UGjBsb3IywLyFKqo1yTsieeyIjBHWFQ0tsQFTp6QlfkTiY0ZgFePeM
	 LLIm+qlhnVxA8lz+sfr6gm8QTeEQq+5naj8WCEJm7LWJ95l6B+FeMpix6jUWf8R0g+xoG
	 dS93EPV8iJcTvpRqrYOMbhlzhNrFbOkDTzb/ouCb7zlY6l0iM2MhHbOsdXnpBbk7FfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=00DVMcBfCdgEqvJ73h4cr8yRuGLk08Fx5twNKXhdyWM=;
	b=iOVU1vLL+cPbAv115HDfz7DlOHKMc4zRAsat7wjBW6u7ywem6EQFwry6GNAT4TzeXfNY
	 yLTLCU8frQHLS6L71qbXi5BBoewnv/rev/YvxK8dh6x637LidOIcObK/pbf4OH/5mfk8q
	 5u4Ptya+uanGINiPqXZ7eUGoPbl9MBt3s8XU7jFZ+sWkCf3xlyV8mEJeSzMAkqFmTKCXO
	 9l/wYFSSUb1sbUpnZOSvBrD8ex/2EO5UQXA5l2MiDzXvUjP4Ttrb7vZvAbkuaXcFSHBBQ
	 0G+4buuZQIIb+asCYEOgmdLtaVMqw5zaGOS3BxM3rTcFj5qu4H7BqIZo5bjowAoRbRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0PkXEbNt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B368606A680
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 18:56:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B368606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0PkXEbNt
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b4fb36a88fso1627597b3.3
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 10:56:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797274576; cv=none;
        d=google.com; s=arc-20260327;
        b=BIwTWp35ptiMSCJIZQur89CPp3IDlRLt4tYVJZtQxQ5NDKT8FBh5puzdm2Qr53cz+U
         xJWdzY06zXpsmb/+4CBkqBe+wMZ8i2V/iYsyBSwVrTS7PZyrVg1k9f0iVYrULFEi4lvA
         zaDGJKgN0gAGq6muLx7MRP6Efq+9RErWUSDHg4Iomo0Uzo4qbXIrzjcFSLG2Wp20vBJ+
         PFacyN231fLBd5s9X/iqgbvJfDg31Qjq5bIYkRfig+nwl7nGoKaPzB75zOcSolcPWdHG
         x1e4bAOj8sUglr5zv/ouDsFGNwtwuQD/2+XojbEH+3zSRGpfHXrRUX4sFJJOJAfw26LA
         WLZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=00DVMcBfCdgEqvJ73h4cr8yRuGLk08Fx5twNKXhdyWM=;
        fh=gwKVM7tVNb/q24SDfzcDin33KqqRlW9EIM38GJ9sxA4=;
        b=HWTj0tEJ/j0JmYdCQ7rsPs7yFA45zfv5hAK/7vkkH7vhOfiAGUMH1Mx+5+2KrkaKvP
         toRmfcGX/mS+LKklXkMY8rbk2+eIpRFV1pAVhRgdaUuXcMJxa/+sZvDgAgxmUMgebKpe
         4bklHOR2VVKSHNqLnFSHvG//OyhKkD2xbRB0k0601Hvbt6YXqzDYlNiIOcBJqgPT5sTW
         YULphYBX3jp5kIUsrSA1w7TIgKNTAQIruFRh7RBfaMthFVa28WaBMRQqHVdVgZCkokkZ
         Itlyj/iAEYfJ5HK77e3olfyzj2CeRDGw1BosAO7JtU5t2OQH5/6H2yDC1z1anDbN8sse
         K3zg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797274576; x=1797879376; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=00DVMcBfCdgEqvJ73h4cr8yRuGLk08Fx5twNKXhdyWM=;
        b=0PkXEbNtxnKpCYi2d5tPCF+J0D6KlQkE1wB727U94EoDUn4evhKMVbeERAv7TGF+WN
         2RI+6haUoFxWi2VaAlgQzxwZnNWgyiCvicBJvi4oQBWrKsR+cmSNcGHNZ+NJ5NwvMZsI
         RY++3j3zK+1LriwIPTF+QlTO4bdpyPQmCuEP/L4oNpTOZoLHO9b1olQ5MXnmxGGlKi/J
         W7l9CPHnLNrCYGjl4wLXwoQNkV2N2PbLo+NteosfaHIF97XA0e7RHH23Y4r+9x0VMKcR
         Ii61NNIdZ2FtrPvxkyKVVRE+RrUoYOLseQ99ZsSlwEgXKBcIog6fedmVP6vTM3FGlFag
         ucfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797274576; x=1797879376;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=00DVMcBfCdgEqvJ73h4cr8yRuGLk08Fx5twNKXhdyWM=;
        b=sLnGN+0KPv9yClz3ogfjHJCUrdnCbGm/3WCISYFZSThFtC68X1aoOA7oO3q8BSFFLE
         u0CdxNCXlR174vbnxaZmjUy5sjn/KgnpCXCS8Sw3+9wOT3Tc9UPSTg/1BqHrjuykg7o7
         AS3Mehw/sMyyuU2lGLGEsf4wENX3ZdtWsUFz1eDD9GU/crUfwWx+LWLcVSVhU2yxp7u3
         12PHjVuFoW6g/D6sQE+mz/FYrsAijUoPHARfej1zE3Vdb3xI7c37xa7Xv6LK0aVvdBkj
         Umy6Ms5dvE6qsRfZvpKZnwo/97QFZ/+K93ma2YBy3Y0128n6ZqE1gmEVOBx/QHon6XBS
         b76Q==
X-Forwarded-Encrypted: i=1; AL+hErHSrStQls9mZD8ltGcwkzokHCv9XVwTxf2Z3kGOPx6XPpDbZGt+Z7PGp+szeWYKUVGPFH3CPGg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZBPYrckUhFGg43F/o0Knl3oCkKMwHegC753KajcIo2qpXaTxQ
	yjYgjJvYLI5Lnq0CHOgQArXcJlii8XbUtfm4V9EkmX+8XfePl7IyPJhbFpVURjIjDulb3UUmLxJ
	RhPH5vkxk2FplZudnb8SbkIrqQuP8SZg=
X-Gm-Gg: AZFdTZdVOUdEZC4VlU2kZe7p+jS33BQmupXkzfnDnZknhzyligmJKqFXKsDu984NsG2
	eocjLGY/GVoRuRbXbW5hDPxCMlpDO7VAeb/EHWQXLzKDpSwcujkqAm+Udei5VEavG5Iq2v6Ke7T
	eSKuZuCR2Pj7RXWQPQXQn6PrLu829siaVX9zX6PU/ALBoibHninWwGM5xUG4d7992oE/ZLkrh/1
	YVDEjfUNY7LbM1bLdhYsd0mNrsl4gpvDqQulO61Lf73ZeK6J9nIb99RTvvxIDsg9JpSuNfnafC6
	2PVulVLJcNFIwzf8DCRjeMQG9wWn9TsWGc19sIfBRSxy9c9iRs95zzqROhTWRkIrc/8raDRFGP2
	tbvjy8prrDvlQT+S/rgIVtYOcw42vXJllmBpB6nnHMmcinVFoClTAQSmd
X-Received: by 2002:a05:690e:12cd:b0:67d:a798:40af with SMTP id
 956f58d0204a3-6805e8e2d7bmr7642148d50.4.1797274576460; Mon, 14 Dec 2026
 10:56:16 -0800 (PST)
Received: from 95991385052 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 10:56:15 -0800
From: Andrey Ryabinin <ryabinin.a.a@gmail.com>
In-Reply-To: <20261211002027.1385448-2-jeffxu@chromium.org>
References: <20261211002027.1385448-1-jeffxu@chromium.org> <20261211002027.1385448-2-jeffxu@chromium.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 10:56:15 -0800
X-Gm-Features: Aa3M54pmmB64jaw7QtmlDkni1TNsxGezhpAc15IBuPKS9tP0HRr4SAGS6zLVZco
Message-ID: <CAPAsAGzhyOjUVRqAOCs3tB=+LKY3NVt8jD1KQ5UnKEF4jSY0Cg@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] mm: kasan: skip KASAN for GFP_HIGHUSER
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
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Jeff Xu <jeffxu@chromium.org> writes:

> Move __GFP_SKIP_KASAN from GFP_HIGHUSER_MOVABLE to GFP_HIGHUSER so
> non-movable user pages also skip tagging on allocation and poisoning on
> free under CONFIG_KASAN_HW_TAGS.
>
> Pages that userspace can map with PROT_MTE must not carry an in-kernel
> KASAN tag. Otherwise, tags cleared or written for userspace mismatch
> page->flags and trigger false positives when the kernel accesses the
> page through page_address().
>
> GFP_HIGHUSER_MOVABLE already sets __GFP_SKIP_KASAN, and arm64's PROT_MTE
> paths rely on it. However, since commit 25c17c4b55de ("hugetlb: arm64:
> add mte support"), HugeTLB pages can also be mapped with PROT_MTE while
> htlb_alloc_mask() still uses GFP_HIGHUSER for non-movable hugepages
> (runtime gigantic hugepages by default, or any buddy hugepage when
> CONFIG_MIGRATION=n). Moving __GFP_SKIP_KASAN to GFP_HIGHUSER fixes those
> false positives, as well as the same mismatch on GFP_HIGHUSER shmem
> mappings.
>
> This also speeds up non-movable user buffers such as DMA-BUF and DRM/GPU
> allocations by skipping per-granule tagging and poisoning. On an
> Armv9.2-A device (6.12 kernel, kasan.mode=sync), 32 MB
> /dev/dma_heap/system alloc+free latency drops by ~80% (~59% alloc, ~98%
> close), and an app-loading OpenGL benchmark improves by 15-23%.
>
> Trade-off: callers that access GFP_HIGHUSER pages through
> kmap_local_page() or page_address() (such as ramfs, pipe/FUSE buffers,
> kexec, and RDS) lose HW_TAGS checking on those pages. None store kernel
> structs there, matching the existing trade-off for GFP_HIGHUSER_MOVABLE.
> Generic and SW_TAGS KASAN are unaffected.
>
> Fixes: 25c17c4b55de ("hugetlb: arm64: add mte support")
> Cc: stable@vger.kernel.org
> Reviewed-by: Ryan Roberts <ryan.roberts@arm.com>
> Signed-off-by: Jeff Xu <jeffxu@chromium.org>
> ---

Reviewed-by: Andrey Ryabinin <ryabinin.a.a@gmail.com>
