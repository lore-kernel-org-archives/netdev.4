Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307989;
	b=1QSeTXwWv2It01kP8FP5o8G+GKXtqz1Hdk33i5mk+T/9lqmOM/E2d9IEn9iaedXeJiEZ
	 lk60xvPdWNuKfKZn6kV++lNx+74M9MoLtHH1mehGCY8IBm/3KPnZuEyfyBadvcvI0HolP
	 VjBsosWsDnyrtOHpFQNrAekecTAsRjdMI4GcWFnlSvyhmibxkbA7yO/c4JPJkk86U/Dw9
	 SqXe2sX7XE1wZPlNZd4aaZky8NS2PGk64LE3KD5Hjfhh6PvKEyUhZkrzBCc8ne1l4zOr8
	 /CVpEDt6LEUrWY7z03JvQJ9puMCTvGLaE2Fbb1jF2n6WWtoZQgrf0hQadmrC6zZfKUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307989;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=96nMNz4eBPVfhJs76UQC0+J7jgYW1EUN8RqkSBfXYuU=;
	b=jD58BRu1DDTmfrQ24SXm6fG5tx3REE2nop48+TbmBVCZu1k4MOCBPJexPMeU+p+FG1uw
	 zLNjar1jjt1HPhFpw4mvu+p1Y/yzQWV14/aW3DQAUcsKEjWTZtBQekMCkVasVnjam3A/S
	 pFxvJcFhSgP/nkG16h2Xh7byvjJfOUyb+ReI8v6l2/SmAgIVEHlerpzB48W5R7FSJzmlP
	 Cq+W7vpV72C8h4Z2F4vfpGBEPgvx5YTo3Qe7LtrMRh56rsX0RqvhGmgTSHkWiwXwxzunv
	 ISr4MMsbz8fIXf9AdOmFFzEFgvh6fbWz5CkpaN9VGFA322upCEOw+j3ZcWFWHoMr1VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UrcUM9t7;
	arc=none smtp.remote-ip=91.218.175.45
Received: from mta0.migadu.com (out-45.mta0.migadu.com [91.218.175.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65E7E606A32F
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 14:26:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65E7E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UrcUM9t7
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=fPq2xnPdH0E7yQqlP8WOy11TG6TE8WLMLPP0+q6c4Ck=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796307986; v=1; x=1796912786;
 b=UrcUM9t7FnuSXIT+S8NOf1WX3rVDGuCtBuqospQhLdBEaDcqhQ1rLuFvXcVX3gTDssyqM9fC
 7pFQKBRhFQbrDy1PHhxsTjZUdo9CxAeLSdaYAGh+GVTDQyqtPyTUHXo4izcMk7b4/Y491wgqu3M
 95aVqET/rUg9izV5ietzRRoo=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 0d80a69b2cc2e80c;
	Thu, 03 Dec 2026 14:26:26 +0000
X-Mizu-Trace-ID: 0d80a69b2cc2e80c
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 14:25:43 +0000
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
	maple-tree@lists.infradead.org
Subject: Re: [PATCH slab/for-next v2 02/14] lib/maple_tree: specify
 SLAB_MAY_ACCOUNT for maple_node cache
Message-ID: <axF70-_7sA3e-82n@fedora>
References: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-0-7c680f02a734@kernel.org>
 <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-2-7c680f02a734@kernel.org>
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
In-Reply-To: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-2-7c680f02a734@kernel.org>

On Wed, Nov 25, 2026 at 09:37:03PM +0000, Harry Yoo (Meta) wrote:
> Maple tree users can pass accounted gfp flags down to node allocations
> (e.g. arm64 KVM's smccc_filter uses GFP_KERNEL_ACCOUNT). Specify
> SLAB_MAY_ACCOUNT when the object may be charged to a memcg.
> __GFP_ACCOUNT without SLAB_MAY_ACCOUNT will not be allowed.
> 
> Path: mtree_insert_range(GFP_KERNEL_ACCOUNT) -> mas_nomem()
>   -> mas_alloc_nodes() -> kmem_cache_alloc(maple_node_cache)
> 
> Cc: "Liam R. Howlett" <liam@infradead.org>
> Cc: Alice Ryhl <aliceryhl@google.com>
> Cc: Andrew Ballance <andrewjballance@gmail.com>
> Cc: maple-tree@lists.infradead.org
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> ---
>  lib/maple_tree.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

Looks good to me.
Reviewed-by: Hao Li <hao.li@linux.dev>

-- 
Thanks,
Hao
