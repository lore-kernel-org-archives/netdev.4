Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744993;
	b=DaXZak+s1ZVQKTJvMqAiTES8aRrKgcH0aKI3ea2kvcbNXVOj4mLopYQai1kedVU5cawZ
	 wp5tspm/nTUryZYUG+oHOGdFvLuZK7PcOhjczkrD64Y13EOmztIxxGrqMYQQXGFEaggOU
	 2i8W/qzrhy2uaG3g8QC8LxIqLJ1RbQ+x2NWnPqy+hqBIZSBPMLNdwhbVWIU9LBIqoefe9
	 G+gHdCpMUbHIhgwO6wfiSXVQC30pDyHuumHUIRdYCw77c4Q38GaOnIAiSYloz2pW+zLCT
	 ZWnUrqOeCvHmjibSgKTww1UVQb0iSSBPrDSAg2qAVYQPrtf68AfMJMhB2L85BvMBvug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=UsCiwNitViQp3d0vwplxlVvOs29qOwTyvdlLWNOZWZI=;
	b=JBNz6regos1nbG5B+WVRWo2/SAAn/oYKDOsmr4BuDV/b6Tjm4Fo1tvvb+3GcqArfB3v1
	 JlyvolMK/n5oNgLycrGuoW2l17q3tkdGNvAGRrWHpwevW+Hk5ItLgkAI3eePKovf97Hws
	 asgWppG0V3vV4dJK3IYh945gVfiwHHeql6E8d+sSQIwaDfIAS5pA0HzoYJsiOjxpdqwmI
	 6QL8qqsXWMRkMgh9k2N69jvZM5Y2vlChQQ5roN6l0gn6sGOOgr4AEyQG+rkhjEWZF/FQh
	 3k9mis9t8c8IG4DBqp6WWZPIUsTJOj8verUNlLCokcJg24jpC17AAnx6CK7Y8Vt8AMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Q98rror/";
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA8AB606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 15:49:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA8AB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q98rror/
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b41e8c1ac0so7072427a91.2
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 07:49:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796744992; x=1797349792; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UsCiwNitViQp3d0vwplxlVvOs29qOwTyvdlLWNOZWZI=;
        b=Q98rror/R3dQA4pbM85UP3iyzTzSz4I6Y9guVYSlgSCMwo07H5dVulhHxBZQp8DR/Q
         pniA1LaAEZwlgbDk/Ci/LiZc63H90W4+ejlfGFojEzBvb7Q2cDQidYnU2+LnbcocbUMY
         Btz/hIbhBoIwbMHm/dSTHVwhQ1arHnGhhchYtmSdEYewtlyoUgZgEXX61CU/JCJrQA6B
         qLtvPBJdQmHvxDiJ/SUjOZxoiI1xjSM8jvDTZfIxaslwMS0kAp2a6cJhjFcSc4NVdr/I
         Xiv56vyuTpLf62hoWpRDI70eUI8PKIMNzTM5HyeIc+xJYdy4dstmVuM5WNlBN/2d4309
         TSaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796744992; x=1797349792;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UsCiwNitViQp3d0vwplxlVvOs29qOwTyvdlLWNOZWZI=;
        b=iCRlHs6I9qDW2lKrCG5Y1mJ95buurfyGEhZ8pSN22pGG3uChrj3wXH1KB4B96F0Ig4
         JEGS46vltHxKVxcrYGMobMjCJ7Ua9KxkTpwJNTtN7FOVO14Ok4zbm6l2wnhhiys1Ai8y
         zrPOiIV1ZSB/y6wrGacdRI+r0VsOgVWulWDFIP9hXjrIqhCBsD582FIDTeJg1BE+nCK2
         yJPTG3qss7OV9ogU/lPMBzDcyJYeCGqNUhUCHle77vFWJ570mWDDm8yYdxcFco/6N86W
         RaL42BHcvgB0LtEnV5vwPRg2HEDhDDfHfs1S+YbZcGF27wDyhn0hBIYgk86K45/9JhD4
         dNmg==
X-Forwarded-Encrypted: i=1; AL+hErEfhwoGdTie6D66zqNE7FLjPdGFTMHwNE4qGNaepD+HCE+1lUf+tvIBKSDcdyCEIMTww3NDB04=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZ2IuHbnTR3VcHbYU3BZ0Z0vZ0Wc3j0x8pINQhZQQnO5Kuits3
	UmllyvuQLOJ/ZfZ6+xVXwnZ5nT2AXGYcVhC5kT27vA+mdxCOoP86ZFSiLzYehbxNsZVzIoSHPNS
	/EU+3pQ==
X-Received: from pjoj16.prod.google.com ([2002:a17:90a:9090:b0:3b3:b733:4d9])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:570c:b0:3ac:ffb8:183b
 with SMTP id 98e67ed59e1d1-3b5e06a2a1fmr12890070a91.51.1796744991680; Tue, 08
 Dec 2026 07:49:51 -0800 (PST)
Date: Wed, 9 Dec 2026 00:49:51 +0900
In-Reply-To: <20261202-tcp-perturb-kvmalloc-v2-1-03af5be7b237@amir.fyi>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202-tcp-perturb-kvmalloc-v2-1-03af5be7b237@amir.fyi>
Message-ID: <axgm1QpGXowaqNaY@google.com>
Subject: Re: [PATCH net v2] tcp: avoid table_perturb overflow on single node hosts
From: Kuniyuki Iwashima <kuniyu@google.com>
To: me@amir.fyi
Cc: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Muchun Song <muchun.song@linux.dev>, Mike Rapoport <rppt@kernel.org>, netdev@vger.kernel.org, 
	linux-mm@kvack.org
Content-Type: text/plain; charset="us-ascii"

On Wed, 02 Dec 2026 19:35:03 +0000, Amir Hosseini via B4 Relay wrote:
> From: Amir Hosseini <me@amir.fyi>
> 
> Since commit e67b72b90b7e ("tcp: use alloc_large_system_hash() to
> allocate table_perturb"), table_perturb comes from
> alloc_large_system_hash(). On 64-bit hosts with more than one node with
> memory, hashdist is set and the table comes from vmalloc_huge().
> Everywhere else it needs one contiguous 256KB block.
> 
> When that block isn't there, for example after many HugeTLB pages were
> reserved at boot, alloc_large_system_hash() retries with smaller sizes
> and ignores low_limit. The caller is never told. __inet_hash_connect()
> still uses all INET_TABLE_PERTURB_SIZE entries, so the first connect()
> writes past the end of the table.
> 
> I hit this on a single node QEMU guest with KASAN, using fail_page_alloc
> to fail just this allocation. The table was halved to 32768 entries and
> the kernel crashed on the first connect().
> 
> Switch to kvmalloc_array(). If a contiguous block is free, the table
> comes from the linear map. If not, kvmalloc_array() falls back to
> vmalloc(). Either way the table keeps its full size.
> 
> kvmalloc_array() was also proposed in 2022, but
> alloc_large_system_hash() was picked because it spread the table across
> NUMA nodes. That changed with commit a06157804399 ("mm/vmalloc: request
> large order pages from buddy allocator"). Now vmalloc() takes the whole
> table as one block from one node when it can, and only spreads the
> pages when there is no such block. That is the same case where
> kvmalloc_array() falls back to vmalloc(), so NUMA hosts lose nothing.
> 
> Fixes: e67b72b90b7e ("tcp: use alloc_large_system_hash() to allocate table_perturb")
> Cc: stable@vger.kernel.org
> Suggested-by: Mike Rapoport <rppt@kernel.org>
> Link: https://lore.kernel.org/all/aw7fxwCeHX5jFYW1@kernel.org/
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Amir Hosseini <me@amir.fyi>

Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
