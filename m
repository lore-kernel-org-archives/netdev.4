Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658900;
	b=vD4PEr8/YSvNWkBlgK5bNTmNRE7vwo4eonCGdxWDiZGySt9+dYuZaMtmqNv3ZLBZ+4C1
	 FfokSB91+zOASG7STKEB3qT5Zi6U/QWAQqnFBSBotppEiMFGhIV36mvvti9UXyNxNGxyC
	 513YwNSO7fI4xzQ7MZGENAz5RLbEJBxTvbGNEuTGSj+TNYSkkYolJM7XUcXpznoXAzUqE
	 sswwd7NTnVvAGlX0eAedBqQnvv6kuNyAQ7BjSBpa4WrmG5gHQTPejTbQabqfNfD4tjjom
	 Q6yF/Jqbxz1sxd+aR3Zz/uu5WPxkAmJTXR319DKddKrEm6NaOFRqx9jQQpJVuGBQXaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658900;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=s1FpUbA3sx9T0P3e/IRpntHlwUJJGjHdTTt669DyWok=;
	b=IrdXhQPjDye9bsUEOuyT1aDetgAd6ewGM9mL8HH0ZSwnC32yzztvShlZvPrqdpLkftgp
	 +pXTee57bldIunsunLHA1BuL65/yGDra+CdkArMWdr8bAY3PJsvTqoDeT9zRF3uZQcbjE
	 S7pkD1Dl6a3qyhX/gpctUdUVCfvkK8LLSODMCLZ1HK5upcPaBhKz28BIjojvUZeIDhN3v
	 UnP5Y92Y4gNtblTFNy/6KdfqeabQLJxr8kZVHUAyXJpq8iDg2UOwqL0JdtTrUgXW001MC
	 lZuXXGJb8OrhIEsqf2Ycc3WKykn7bkm52DvzQFysUt1FlzTO6dP5HkVObbQrwcYiMFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WeGWE85N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE137606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 15:55:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WeGWE85N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D1711F00936;
	Mon,  7 Dec 2026 15:54:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796658900;
	bh=s1FpUbA3sx9T0P3e/IRpntHlwUJJGjHdTTt669DyWok=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WeGWE85NbLYj8urwRN9XY1ehlWJcyiS5m5EC2r+mgGX115giP9vErgxWata1QaxIJ
	 aVseSLpd2pn/VIpn/a0/YgtZTZIfQMtFCnJ/ks6X4+KBOVMmdA9/VE2l/bbSsbX8U4
	 V3ZNil1zp+EmXk6aMnx/QOJVjgZx6t34JeSUANcXIsQ+BTA51rrbOsACXEaGV4kzD3
	 uU+qmzTip7FR6iXaxeO3c5SLsrIDv1yGQK0FBTyAiJh9qete4OmmzjkTb5xVg+p0mt
	 2KwWJ94aXG3RwAN/FNxD7WilLP7lLEdA/CaD7ir/8MSL4QMeM4bE51iqTOC1EOHbYJ
	 1vNM3eYmJiizg==
Date: Mon, 7 Dec 2026 17:54:53 +0200
From: Mike Rapoport <rppt@kernel.org>
To: me@amir.fyi
Cc: Eric Dumazet <edumazet@kernel.org>,
	Neal Cardwell <ncardwell@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Muchun Song <muchun.song@linux.dev>, netdev@vger.kernel.org,
	linux-mm@kvack.org
Subject: Re: [PATCH net v2] tcp: avoid table_perturb overflow on single node
 hosts
Message-ID: <axbWzZjsZR54UR8F@kernel.org>
References: <20261202-tcp-perturb-kvmalloc-v2-1-03af5be7b237@amir.fyi>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202-tcp-perturb-kvmalloc-v2-1-03af5be7b237@amir.fyi>

On Wed, Dec 02, 2026 at 07:35:03PM +0000, Amir Hosseini via B4 Relay wrote:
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

Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>


-- 
Sincerely yours,
Mike.
