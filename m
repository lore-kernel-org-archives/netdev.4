Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325114;
	b=aVEEHRtOpamtVmyO5Yktze7VBUgWRoXnSq5UgfbQzUgtbnjydo6fXlRx1BZ+OVlrkk/z
	 rXclWITguLvG5ZCMonWsKMqwSzBvQ9q8VJt6m7QJPUSzGHq5O2K/DBDLY7VOrxNWRv9Uo
	 WiRz/veA9V2dEn8sKMkSA8ueQPcwHC7ygoSUOtAg2CqdTQV0Lc1Rvic/ZTmWMkvtdnCy7
	 SSUcSSrI3GZHCgO4RSmdrUEAZD43D38b7OFwmwjgLYxD18ok4YK8uK11XIy4dcjKE6+CU
	 f8p4VVYHiwTSi5EfIO+J2Fp5qkRYe81hYVKY1S/yKoTqahRUhbQNMzeKe8pVUC+3mgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZD07EgU87As+7tVLAb9lW3MtuxDT2jefkJ3sVMb7YLM=;
	b=F8PaiwjUnX7RaD/8BzDAfkt8emK57XF5o6eLVgqyMBiTjpL+yb5qvC/Kv4d8/gi6phHC
	 +ESVYUgkaQUkYzNByZb60DojojFP+eLhpZrNV8SxNPKWhPx6SPWpSK823VYzCLPX7Xy3l
	 P90cb6zYj0tGxf9EkYUqs24bK6azFDmLXAMcwlSe+caavTyVntwc+6ci8HKPDp36ogehP
	 h+c2ZDKa4xrGqNk4d4RarViUosI7ZmHCHq599wpa1WnS7rr263ajrqi19IfDnXT4DQ8sd
	 hUl3IomCOs/SgyeaOaoMq242ZVWZR0G3QzErINo5DaCMdyK2biTkX2duiwnJcxOXSbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=OJHQi1v9;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEC6860A261D
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 19:11:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEC6860A261D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=OJHQi1v9
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b43d6c3485so17598a91.1
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 11:11:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796325113; x=1796929913; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZD07EgU87As+7tVLAb9lW3MtuxDT2jefkJ3sVMb7YLM=;
        b=OJHQi1v97yujZTcwcQ/6C7KQWQJFyb616QGWH9S8KlTseqv3h/2WM8VkiluXszzrWY
         g83w2uPfCouuiqEY7TDo22ER/z/RxpHg7SZhu2teQcGt288dO0Ar8fvs+iutYz0HYFu6
         V0QNvOdeZ7VrNLlpMtu1LeaimQONuzyMoisyo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796325113; x=1796929913;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZD07EgU87As+7tVLAb9lW3MtuxDT2jefkJ3sVMb7YLM=;
        b=0SF87yBjwj6spL/Ixt7xjhJ/wSDRp3jLs1I048diV48cHxBWYbOQeT2HphYLCKVwlk
         4315Utd5u6V6MX5VBONA6o3kbyhiGN48vk35c5bHZAGt5SNN5RS12etNBFC9swmQlDiZ
         QCtqw9K8H5D5tQzOtJizH2uVBIcjc91bZ92i19iQieUHi9/utAM43y12GOJkMmcz8Psi
         XXe17kk6EstDDCEndX8sLqoOv5ErAWh5IyKz1XcDgdAo7g22gDXoaoZXOl0jLY7ZR/KG
         n3C3pD7XX18ZTVNuqL9QkLVWlCdSbhcWBbzfyjEUptM7WIzjvYdpzr7NbtKMDbJ8Kn3E
         bXDA==
X-Forwarded-Encrypted: i=1; AL+hErHPI4Q+0K0cpOuYIIyzpAvHoiQ0o4UzhnhdVETlvZHx3Jtacn+L6GtR9MfJGMzWnzqK2xTaqKg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/qAPfrcs2EWb74bq5ZVDdC0Uwtlgus1+7ITi+Kglvj3pLuXYzR
	VUXfJI4zq+kHw4nI7vk5t/yCaVFoIgtN+zASXBYH4WRCQCAO23BhFlFHRg2xrCV9pw==
X-Gm-Gg: AZFdTZd1fhQd8IBL7nvD6s4PwR7WHqO1FxqGMwHHjnJ5V/ImA1MoCh8yM9adX15eGxT
	HhKOFVSuBvyRKU/XlrPcvAB9Qa8QlKQ4DWXZTIqJ1gfJ7gxA6TPmVfLScW1f1ggWnTmRX04L+/J
	+bj/LNRr/Cj2bDI/DmRTg/+F8CN0+1cDJSnR98JJ6KbdyeeEr4OaPNm04grJHfYRUh0kzPXznvq
	J5G6zDdaWSPQ7HMPiDAbJ0yFdCWak6EIY9M38pwRp+IdDzPuKnkyIVf7lPklANDKKpybMyZ9hrr
	Sh3fOO3d3KnNQJjOAPlxeaLxbY1t6y5Pm1XsMpSI4wo2mRMuIpQ2jfGmxecFISn+zcjNwJkZj7P
	caacD6LqMowH1UNAKLipFLj2Vx4j/gMxYkVoCj8YlELA71KBz1K4c+s4kb1WCp07hsRexf88UQ9
	LkUExuCEtaGjLZYuVdzVUYI3is4Jk7PfT1LvlV8fGTco6KgkXLlWsEF/sXKH+4lpPXV03dgGEBs
	Pc5LIkrGowuUybZkqA/AJk2VICzJIxyWynDhURvnWMvhMAoVhslsSRNsiMY/jbTit6UVGpsZlxN
	trSe1QkYWGSq1WlFsj6U8gJGnRdcy4AxxIfV+2Me8v7V87hOJIfmet2yWD67LFQ9dvieuQ==
X-Received: by 2002:a17:90b:1b02:b0:3b3:cb03:8740 with SMTP id 98e67ed59e1d1-3b5ce2acb97mr3990474a91.5.1796325112897;
        Thu, 03 Dec 2026 11:11:52 -0800 (PST)
Received: from localhost (221.247.125.34.bc.googleusercontent.com. [34.125.247.221])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b5ddc732b1sm92256a91.16.2026.12.03.11.11.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 11:11:52 -0800 (PST)
From: Jeff Xu <jeffxu@chromium.org>
To: Andrey Ryabinin <ryabinin.a.a@gmail.com>
Cc: Jeff Xu <jeffxu@chromium.org>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	Alexander Potapenko <glider@google.com>,
	Andrey Konovalov <andreyknvl@gmail.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Marco Elver <elver@google.com>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Chia-I Wu <olvaffe@gmail.com>,
	Dev Jain <dev.jain@arm.com>,
	Ian Rickards <ian.rickards@arm.com>,
	Jann Horn <jannh@google.com>,
	Jeff Vander Stoep <jeffv@google.com>,
	Jeff Xu <jeffxu@google.com>,
	Kees Cook <kees@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Peter Collingbourne <peter@pcc.me.uk>,
	=?UTF-8?q?Pierre-Cl=C3=A9ment=20Tosi?= <ptosi@google.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Tomasz Figa <tfiga@chromium.org>,
	Will Deacon <will@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Miklos Szeredi <miklos@szeredi.hu>,
	Baoquan He <baoquan.he@linux.dev>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Allison Henderson <achender@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	linux-mm@kvack.org,
	kasan-dev@googlegroups.com,
	linux-arm-kernel@lists.infradead.org,
	linux-fsdevel@vger.kernel.org,
	fuse-devel@lists.linux.dev,
	kexec@lists.infradead.org,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	rds-devel@oss.oracle.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] mm: kasan: skip KASAN for GFP_HIGHUSER
Date: Thu,  3 Dec 2026 11:11:48 -0800
Message-ID: <20261203191148.331955-1-jeffxu@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <CAPAsAGwQ7n1jDjtpfwNsphmBGs349XuQKbu+WQ2V4VUcM7ae5A@mail.gmail.com>
References: <20261123033111.2349160-1-jeffxu@chromium.org> <20261123033111.2349160-2-jeffxu@chromium.org> <7ed1f755-5759-4b5b-ae00-a814f16b7903@kernel.org> <20261124195455.164425-1-jeffxu@chromium.org> <CAPAsAGwQ7n1jDjtpfwNsphmBGs349XuQKbu+WQ2V4VUcM7ae5A@mail.gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Tue, Dec 01, 2026 at 12:55:53PM -0600, Andrey Ryabinin wrote:
> Jeff Xu <jeffxu@chromium.org> writes:
>
> > /*
> >  * GFP_HIGHUSER (and GFP_HIGHUSER_MOVABLE derived from it) sets
> >  * __GFP_SKIP_KASAN to skip HW_TAGS tagging on allocation and poisoning on
> >  * free. These pages are meant for userspace data (e.g. anonymous and page
> >  * cache pages, DMA-BUF, GPU/DRM buffers) rather than kernel data structures,
> >  * and tagging every granule on allocation and free is expensive.
>
> I think the comment should say that pages which user space
> can map with PROT_MTE must not have a KASAN tag, and that __GFP_SKIP_KASAN
> is what guarantees it for these allocations.

Makes sense. How does this updated comment look for v3?

/*
 * GFP_HIGHUSER (and GFP_HIGHUSER_MOVABLE derived from it) sets
 * __GFP_SKIP_KASAN to skip HW_TAGS tagging on allocation and poisoning on
 * free. Pages that userspace can map with PROT_MTE (such as anonymous,
 * shmem, and HugeTLB pages) must not carry an in-kernel KASAN tag,
 * otherwise userspace tags will mismatch page->flags and cause KASAN false
 * positives; __GFP_SKIP_KASAN guarantees the match-all tag (0xff) for these
 * allocations. Skipping tagging also avoids expensive per-granule MTE
 * tagging on large userspace buffers (e.g. DMA-BUF and GPU/DRM buffers).
 *
 * Security impact: under CONFIG_KASAN_HW_TAGS, kernel accesses to these
 * pages via page_address() or kmap_local_page() use the match-all tag
 * (0xff) and lose HW_TAGS out-of-bounds and use-after-free detection.
 * Callers that store kernel data structures in these pages should not use
 * GFP_HIGHUSER. Generic and SW_TAGS KASAN are unaffected.
 */

Thanks,
Jeff
