Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796055259;
	b=HXxCqUvHpXhoSdAcvJZNFhDf69fgG933pivIg+1yWtWdyMy4+w2R6TM0hEUMr7T/0Vyq
	 1HSXTPEkPShfwJSlOJLfdYxp4b9bMdQ2YCjC0o51NvhwQ6Zb9Fj7JnaR2+gEGy6o3kq7h
	 ZTZWA67bPC1NyfppXbsEwJo2dmCoDJuLUdhQSmQ6RFQnQ/64Ez+SztdgofgGT5hI7zf/N
	 jfCzvphbK9jckBm5zEqgwGdVGSRvvlEeLlONC2bQTv8d662P/UU1g5iiD9plmOhROBtne
	 +JMIeqYE/LURGmIcYAdMMUlqVSUMiiu0l1q5EMXYGrSJxlDYj/6LRwroYBudRd7DJKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055259;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=n3yPeXd+yzKvrZQwxUiV+J1BaKn0evyxllHIREv/7P0=;
	b=A0NCYHgdD0xu0UOhLnCYso7P+oNDD8ePywWZf09FiWR3KtAXIRLix4t/GvaQmrILUTAv
	 oA8ZU19fAReUsI83SLTX/O8KOmSXswFwFZSoFPbWkogdTDpwGbD7zieP0lCSozbwCuZh7
	 udxUACT1t5cAqEQwSiPnhM4zDkF6U62mdBcTtdldDJGRNn5GGHDx8i39LGptx1+xtqJTr
	 Gc615QBADO2ObOV9iYuCzwuZJnebklZhWs0GLXBUnJJ61Re1gM8fgX+jlaBdK2WPG6I6k
	 MROwYl/9kT/09JAKw5sZC+ceGcZBl2po1emwQDSLrTZBKOFx6p7QRtTeSwjusr+tzVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Z/6sA+EQ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E1A2606A32E
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 16:14:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z/6sA+EQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C42C41F00926;
	Mon, 30 Nov 2026 16:14:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796055258;
	bh=n3yPeXd+yzKvrZQwxUiV+J1BaKn0evyxllHIREv/7P0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Z/6sA+EQ76u3aVIgAg8efdEsZIkwZ9jB8Cq63QcGNlgceIc/xZhGveWvD5Ogk79AG
	 X/g9TNjL8V1f3IEyWzRVidKVRhIfmCfGgEPND0KusQ9zTWRBNbVTqh5MHcoTnylrIm
	 P+UxbvzJeI9yNfqPxtRaGS/eOoVn7KoyPrh1/aqcZFi5KIAbJjscZdV4bWnfeYvvbs
	 vG3EFOxHFXk/Xo2B86K+3GoCMV7+NNwsgsTMFw/zO6j/aEFAj9p/MXINSYcxuGNZ26
	 YxwBluVkF7zbYcBk7kSS0FjlMuO9Rlr+kgM2PYhB6pz6ir3G5GJ8uGxGhVAK1K6gH5
	 ilsJ+BTuiGMzg==
Date: Mon, 30 Nov 2026 17:14:14 +0100
From: Christian Brauner <brauner@kernel.org>
To: Mike Rapoport <rppt@kernel.org>
Cc: me@amir.fyi, Andrew Morton <akpm@linux-foundation.org>, 
	Eric Dumazet <edumazet@kernel.org>, "David S. Miller" <davem@davemloft.net>, linux-mm@kvack.org, 
	Muchun Song <muchun.song@linux.dev>, netdev@vger.kernel.org
Subject: Re: [PATCH] mm/mm_init: don't shrink large system hash tables below
 low_limit
Message-ID: <20261130-parklandschaft-barhocker-riefen-42cadc405795@brauner>
References: <20261123-mm-hash-low-limit-v1-1-8a803aa8ac70@amir.fyi>
 <awgtymEawotNXV8f@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <awgtymEawotNXV8f@kernel.org>

On Thu, Nov 26, 2026 at 03:02:02PM +0200, Mike Rapoport wrote:
> (added Christian)
> 
> On Mon, Nov 23, 2026 at 08:15:49PM +0000, Amir Hosseini via B4 Relay wrote:
> > From: Amir Hosseini <me@amir.fyi>
> > 
> > When an allocation fails, alloc_large_system_hash() halves the table and
> > retries until it is down to a single page.  It does not stop at
> > low_limit, although commit 31fe62b95866 ("mm: add a low limit to
> > alloc_large_system_hash") added low_limit precisely so that callers need
> > not check the size they get back.
> > 
> > The TCP source port perturbation table depends on that.  It passes
> > low_limit == high_limit == INET_TABLE_PERTURB_SIZE and neither
> > _hash_shift nor _hash_mask, so it cannot learn the real size, and
> > __inet_hash_connect() fills and indexes INET_TABLE_PERTURB_SIZE entries.
> > On a single node system hashdist is off and the table needs one order-6
> > GFP_ATOMIC allocation.  If that fails, e.g. because most memory was
> > reserved for HugeTLB at boot, the situation commit e67b72b90b7e ("tcp:
> > use alloc_large_system_hash() to allocate table_perturb") was meant to
> > handle, the table is silently halved and the first connect() writes up
> > to 240 KiB of random bytes past its end, typically into the TCP
> > established hash table:
> 
> This is hard to read :/
>  
> >   Table-perturb hash table entries: 32768 (order: 5, 131072 bytes, linear)
> >   ...
> >   Oops: general protection fault, probably for non-canonical address 0xe480dbf6b420b3d9: 0000 [#1] SMP KASAN
> >   RIP: 0010:__inet_lookup_established+0x168/0x5d0
> >   Call Trace:
> >    <IRQ>
> >    tcp_v4_rcv
> >    ip_protocol_deliver_rcu
> >    ip_local_deliver
> > 
> > Stop halving at low_limit.  If the linear allocation still fails, retry
> > the same size with vmalloc_huge(), which this function already uses for
> > tables that are too large for the page allocator or when hashdist is
> > set, and which does not need physically contiguous memory.  If that
> > fails too, panic as before.
> 
> So, AFAIU the gist is here is that page allocator fails, let's fallback to
> vmalloc_huge().
> 
> The large hashes are normally allocated at boot time when memory is not yet
> fragmented, so it's very unlikely that page allocator would fail.
> 
> But there is another question: do we really need physically contiguous
> memory for the hashes we get from alloc_large_system_hash()?
> 
> AFAIU, we can just drop the alloc_pages_exact() case and keep memblock for
> HASH_EARLY and vmalloc_huge() for the rest.
> 
> Eric, Christian, what do you think?

I think the dentry and inode cache are unchanged by what you suggest.
Tables under 2 mb would get mapped with 4 k pages instead of direct-map
huge pages. That would affect mnt_init() and move it to vmalloc_huge().
Would probably mean a few tlb misses in lookup_mnt()? That needs to be
really really fast on mount crossings. So if this doesn't degrade lookup
performance I don't care that much.
