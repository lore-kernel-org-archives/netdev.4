Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.120
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309745;
	b=SVpnwZhdGPCZUPlzIRlW2zsYYrxnwRERq5qVUmGaNbYwTmUUqtaEsmrOy0IEVYjMmUtR
	 +kWlN1Dz1+AOhOluxbQsxm5M4csHQqa1tp/sVUrNWfUTTuotz+y4+TYFbnsJ+3J5ShMu7
	 hFXG/27laC5iscp7skoxPOo3nG57pxToTntH/bz1AzHxhWwn4H7xip1Nwv0jNxLLBMJdn
	 Rv7G+sqMurOkBX1TwRAGlI4bXDn0z0hXQ4y2ct+gX00tiUFViHTonoubDfjC+TO5TdR70
	 fqGf/p70TUwfyBSzl2GydHXBtMidPA0qpEP1MIFuJOzRFVywTkj0RVUOYdqZx5mDFug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309745;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=V7SCrIhwujnY2HkOncONxs7M7ohZk3fLlk6xY4QxqXs=;
	b=WspNr9qcz/QRnvjjglS3vwFKsL5Db0x0QVSy4SdUebsmRlWaG+514IzlnW61cejI93KZ
	 hvSerzvoSCaxa/xzUzsmvjXJrLWwy76gC2fUg6gSLbSxQ9zkaUJVQwilUjNcOFdWaiLyi
	 qiYRuyLVuyQ7eoL2HLruGrmEqmEQ8ROdUMh/PYwWf9hMvBRIzrT4TdL71tDy518bSIvZT
	 Sab1GGj6cP6Uuxtdx8dQ9NxUG1x9k7FQqZzdOZiKfsbokhgzDUG0P1NG/Ft8+6v9iS8bX
	 dSUw4jqeWmxcjKUZqPfmB4YW+kl+iwk5Y5NvXbuzFL9N7EBaNkUSURX7e+1F/y0+rlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oiO4Wpa6;
	arc=none smtp.remote-ip=95.215.58.120
Received: from mta1.migadu.com (out-120.mta1.migadu.com [95.215.58.120])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40FB0606A32D
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 14:55:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40FB0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oiO4Wpa6
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=dBh6ss7iklwS2EJhIWOEtKnA5Hkr2R2LiT8MgTp818I=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796309743; v=1; x=1796914543;
 b=oiO4Wpa6cR2EHv2Xuh7kL26eRoiKqxwn0w0dGYn5DD32J6nLweyNtNpeEruIseL5VL3SSBVV
 E8zL2mYMo/TA+PHJf/tVo70YsS52ch6BkSNAhz80SiNmvBtVuqNfFYy1iTL19vQCT1y24rlnHeQ
 XXmStE9Xm5mQgr5H9j5WrVGI=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d411ee7e151e7e23;
	Thu, 03 Dec 2026 14:55:42 +0000
X-Mizu-Trace-ID: d411ee7e151e7e23
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 14:55:06 +0000
From: Hao Li <hao.li@linux.dev>
To: "Harry Yoo (Meta)" <harry@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Suren Baghdasaryan <surenb@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>, 
	Muchun Song <muchun.song@linux.dev>, Hao Ge <hao.ge@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, kernel-team@meta.com, 
	"Liam R. Howlett" <liam@infradead.org>, Alice Ryhl <aliceryhl@google.com>, 
	Andrew Ballance <andrewjballance@gmail.com>, Matthew Wilcox <willy@infradead.org>, 
	linux-fsdevel@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, "David S. Miller" <davem@davemloft.net>, 
	Jakub Kicinski <kuba@kernel.org>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, netdev@vger.kernel.org, Kees Cook <kees@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
	Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
	Amir Goldstein <amir73il@gmail.com>, Casey Schaufler <casey@schaufler-ca.com>, 
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
	"Serge E. Hallyn" <serge@hallyn.com>, linux-security-module@vger.kernel.org, 
	Richard Weinberger <richard@nod.at>, Anton Ivanov <anton.ivanov@cambridgegreys.com>, 
	Johannes Berg <johannes@sipsolutions.net>, Eric Dumazet <edumazet@kernel.org>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH slab/for-next v2 08/14] powerpc/mm: specify
 SLAB_MAY_ACCOUNT for pgtable caches
Message-ID: <axGCrkl53C9R6qxj@fedora>
References: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-0-7c680f02a734@kernel.org>
 <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-8-7c680f02a734@kernel.org>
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
In-Reply-To: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-8-7c680f02a734@kernel.org>

On Wed, Nov 25, 2026 at 09:37:09PM +0000, Harry Yoo (Meta) wrote:
> User page tables are allocated from PGT_CACHE() with
> pgtable_gfp_flags(), which adds __GFP_ACCOUNT for non-kernel mms.
> Specify SLAB_MAY_ACCOUNT when the object may be charged to a memcg.
> __GFP_ACCOUNT without SLAB_MAY_ACCOUNT will not be allowed.
> 
> Path: copy_process() -> mm_init() -> pgd_alloc()
>   -> kmem_cache_alloc(PGT_CACHE(PGD_INDEX_SIZE),
>                       pgtable_gfp_flags(mm, GFP_KERNEL))
> 
> Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
> Cc: Michael Ellerman <mpe@ellerman.id.au>
> Cc: Nicholas Piggin <npiggin@gmail.com>
> Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
> Cc: linuxppc-dev@lists.ozlabs.org
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> ---
>  arch/powerpc/mm/init-common.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)

Looks good to me.
Reviewed-by: Hao Li <hao.li@linux.dev>

-- 
Thanks,
Hao
