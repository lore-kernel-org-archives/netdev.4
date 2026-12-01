Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796151357;
	b=2dYRihZRDDTm7GjLuz58bA1btUvPi3T6lyBm2xIGydDr+RyTo33ZDDqpQBMpLGgTtxoz
	 HVMawQbSxMS54izBV7tduqdF42XzQjHPf2RPYaMQ3UHR1tVvh7pBEINPj9UPEVQOVaae5
	 wEPSKBTvRYv1BubUi9NDuihhtT+4cBhUWBijsCzCyVviaSekdsdI7D5KJUoasFPOemU03
	 9+hjKRIq5WPQglM7UceWdIsc9bIU+VXaHC5X6+ULyZ/x9hTspwZdr89maa7EgYSEBUIzn
	 LxKDF9/dxj1vr/d6BDZ+GKohEaKIWDQda5gkjansnhqufrrithgsRirK1wBb23AD/Kg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796151357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=pA6ztgqIo8rs19oURrpuJ4j4LecFZWeWFtehP6FpwW4=;
	b=sJXX1HMMJ8xkYg3eqWgcALFd9i+X+J8dYeGvfZd98wY9d1Xb01e6uMoUcfO3JY50m1Ci
	 Qi8bm+Cqjml9A6f3oCwZDJVZskjSEgmHLnIXa5yQ0TX3qvxO85pWoF8jjdWL6rHfdNk9n
	 BExsU7YFEdn7CgB5Tiw3vV/A/rY9Dh8KzhG7UBYKmT3wo84W9JxbigxzbPysPqcwcBGKs
	 VZBB3ubqbZRyCaK99WytXTmvhYAHlzpo0lROMDbdllbGf5O5pXdALMJ3CJtiAS/LSqvjc
	 4yt2K32xPYNr5+09aEbLi5d7e21k8AYxay9FIWQnGnK9z07y8z2+3xevSlbU1RFguvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T7hAqk3W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24345606A327
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 18:55:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24345606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T7hAqk3W
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-6b199e4ba99so749950eaf.1
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 10:55:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796151356; cv=none;
        d=google.com; s=arc-20260327;
        b=i5MhtBGq5Axttx2K66+nUnZ7HtlgjaLUraMTCNozrctzBLwKXhcCLrq5g8EP4v/ack
         0Xx8Ku22tg5ohMqyG8jLq/RIqa3dvDoNqmbjMIkRXlKi1qMbqKq66huxIScf2/tErE0c
         /2ii/Jtwmb6uUk0SMMnKH1rY1h6B9T6fmo0Nc4J9m88xIPu92hdc2v0C0iEgynqB+WsF
         piMku1CUloM7/i2fNEFHbI5lzEKEVv8L2HQxpZcsebNx3ym055I+Rog7ZDPzH2CGioR5
         VOaUdFO38sM21jNNc3P7KOLKiHwc+4M+Oz97o8aDjIcU8Hb+ZO/q+h+jyC8EG3AjC8CF
         WHdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=pA6ztgqIo8rs19oURrpuJ4j4LecFZWeWFtehP6FpwW4=;
        fh=JVNiVqocyEFIQ9N3geT1tcVqDL0yZ/9DyI1ySsRM8QQ=;
        b=X0eGZoLxN3CB6pD47ERCoe7/PsToUWQSsZtEIxoQjux127P6XFRymCXqKjh6n+pynn
         vrcipPb4/CIftQD9Y7jtL08WEipeExqTG1JJiywHrACPZ/iGeJQ61nmLhC6fStteU1Mq
         4HRpxXmXiBfVUZ/Q1DgONw8E7yQH/Ozlwt2FYmC1qn58NrjdGy5u6e2bgf8Wv3haiMni
         3cp17knF7IJaW2P0h/qZ8TBwjhrR/6rgD3lzKYrHHQgayruTYDHK2P5MbacFFz6FUXQY
         YVVSmFx0eHid0lhtmVfAT/tBEyQEzbPHHu8qjcrxMbhfjh5FSVczChNmEU+SWgZ6+xpt
         X+Jg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796151356; x=1796756156; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pA6ztgqIo8rs19oURrpuJ4j4LecFZWeWFtehP6FpwW4=;
        b=T7hAqk3W7e8zQVM10weiOwgHnsmJWCv0rNtvMAhE3ql9Md5BjgAEXca0+xkcGZippr
         oRR1GeV7mSvWK7tm8Q0r14ROyYptK500PAw8qNRB0TUoC6x9oJKIkJfu92VRqobnJee+
         /9f8aodJw/IwA7cbOf2O+fpybX+5QuI1J1gRhcOADQxT2BNO/sREYqS4Y/J54IlrEjnM
         drt2YwcKxrkKUuT+CLAki+O8Faz9NSsUoXsJikUyWbd6Nt0dp6gEDuU4jeGngUvmknLc
         0S3xjJJufAPTCaT+82S0GImrr12jU6KE238PEVfyZyfKFndSQQ2U97Mw9CFYp+iwJSI5
         e15g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796151356; x=1796756156;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pA6ztgqIo8rs19oURrpuJ4j4LecFZWeWFtehP6FpwW4=;
        b=BXA/Xn635aKjy2rCY5++Fv6PhSUh78VQkQI0GRK4SRahJBUb1Lsgko9ysveX/GYQD5
         WmS6SX09pOOFNLo02v9KcehXVWVO0e1czifu0LeOdh/jgNvBFhPCbr9GG2tShb4g5XDG
         3DRxdKycB1OeeJ5pxwObcwE2RhUhyxFGpvrm72X7kuTeadXzxeJAG+Ku3OKGdr8sLC/0
         xMphezvgk2tHnV35dWXVM1c1YnYJe5KrOuTEJXiyfmynPWDGnxJk8oR8WmJ+VXPv+TUs
         TK3ojx7LuPmxd0HsYCzYAidLPD72kV5hvg1yioTTF+PuTb43B6WN9To7ZHh+eEnQ1hHD
         2X0A==
X-Forwarded-Encrypted: i=1; AL+hErEAEfADL+Vjj1kEFyDi4BD63sPm06qLVYjOsl/uSUFHG/nkKTPXBTW4lr79QdsMbWoTOldCbHI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Dpud9JXlpyl2qmp1Xd8eSdtZJUcqxmnGEE9wQaNeRvls9bykG
	5kq/pjpv4hOvGTNyo2yOIjoYi521bsv3aSzaoSqDxAE0oO/Npsr2G7YkcUw+/mPvw79x+J9i5gT
	uak+OhBAuTym74CXdawqS7vJzx52NsOQ=
X-Gm-Gg: AZFdTZezZQs9eDLH22bx1+DPuArR08C88mnk3xDq9SiBA45eHLR2stnLzL9Xil98K2Z
	0BLYUKPnvPZfR1P4p90A8znfqj74cXDT6nwJH+8vY+yr7jriN988JZ0Rcq/7m9cgBCiM7nJ8tz7
	6PlzjDSg7rRkFxil35TM1+38X3vgwtAp4qpC5JZe+voFLcKR8UayL6dNZMBbK099QEk2I94q0Gc
	mX6rFW8ugY+SPMOxWi0A6bdmdk5PcLzgjViueUtwgN60q/5AR1CuG252i3mNlotMgYdGhA43sa+
	eQm+Tw1A/zXsx2vkloV81IPkpOZyPTUoCOpnhITaah915FeFB0M0q1dF3Q5ETIixbmhWcDWqm/2
	hiMLXN+fiQo91ytin5KbEWhYhMWqZqoglVa8=
X-Received: by 2002:a05:6870:390c:b0:4ad:2118:4adb with SMTP id
 586e51a60fabf-4bc82489bbdmr54971669fac.4.1796151355939; Tue, 01 Dec 2026
 10:55:55 -0800 (PST)
Received: from 95991385052 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 12:55:54 -0600
From: Andrey Ryabinin <ryabinin.a.a@gmail.com>
In-Reply-To: <20261124195455.164425-1-jeffxu@chromium.org>
References: <20261123033111.2349160-1-jeffxu@chromium.org> <20261123033111.2349160-2-jeffxu@chromium.org>
 <7ed1f755-5759-4b5b-ae00-a814f16b7903@kernel.org> <20261124195455.164425-1-jeffxu@chromium.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 1 Dec 2026 12:55:53 -0600
X-Gm-Features: Aa3M54q9-3Xh4QgXuX7ZJImq0amEEH8cY-yf3T-XQ_XORccaZ2OgjpCL5nxaaO4
Message-ID: <CAPAsAGwQ7n1jDjtpfwNsphmBGs349XuQKbu+WQ2V4VUcM7ae5A@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] mm: kasan: skip KASAN for GFP_HIGHUSER
To: Jeff Xu <jeffxu@chromium.org>, David Hildenbrand <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Lorenzo Stoakes <ljs@kernel.org>, 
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

> On Tue, Nov 24, 2026 at 09:10:53AM +0100, David Hildenbrand (Arm) wrote:
>> On 11/23/26 04:31, Jeff Xu wrote:
>> > -#define GFP_HIGHUSER	(GFP_USER | __GFP_HIGHMEM)
>> > -#define GFP_HIGHUSER_MOVABLE	(GFP_HIGHUSER | __GFP_MOVABLE | __GFP_SKIP_KASAN)
>> > +#define GFP_HIGHUSER	(GFP_USER | __GFP_HIGHMEM | __GFP_SKIP_KASAN)
>> > +#define GFP_HIGHUSER_MOVABLE	(GFP_HIGHUSER | __GFP_MOVABLE)
>>
>> Can we please add a big fat comment above GFP_HIGHUSER, explaining why we use
>> __GFP_SKIP_KASAN and which security impact this has?
>
> Sure, I'll add a comment above GFP_HIGHUSER in v3:
>
> /*
>  * GFP_HIGHUSER (and GFP_HIGHUSER_MOVABLE derived from it) sets
>  * __GFP_SKIP_KASAN to skip HW_TAGS tagging on allocation and poisoning on
>  * free. These pages are meant for userspace data (e.g. anonymous and page
>  * cache pages, DMA-BUF, GPU/DRM buffers) rather than kernel data structures,
>  * and tagging every granule on allocation and free is expensive.

I think the comment should say that pages which user space
can map with PROT_MTE must not have a KASAN tag, and that __GFP_SKIP_KASAN
is what guarantees it for these allocations.

>  *
>  * Security impact: under CONFIG_KASAN_HW_TAGS, these pages carry the
>  * match-all tag (0xff), so kernel accesses via page_address() or
>  * kmap_local_page() lose HW_TAGS out-of-bounds and use-after-free
>  * detection. Callers that store kernel data structures in these pages
>  * should not use GFP_HIGHUSER. Generic and SW_TAGS KASAN are unaffected.
>  */
>
> Thanks,
> Jeff
