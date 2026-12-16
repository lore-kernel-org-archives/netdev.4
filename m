Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403046;
	b=YHpwC1/LZAQRLcOfKZU8VyHWHWWsYcXA/wnB88yrn/luUG/3df7efp0NLHYU/nI3kqv5
	 JX07df53akCF/FxBmaRwmxlwnLFJ125GMsFjdDQeuGZigySYyNXQvzHyw/bx420T9qYRD
	 CIBIqFTsmmwvc6s5S0hfHEDneLR9AhctD2gV2QyEvxn4/tU4YN7rmmkXGH7I6M+31Zn2E
	 Fbn0+WCFptqtRN1EpKNmUNF6hGs/A67xucvRyE5Gr8CPfMwaLObuXBWWncNu1jlmS80g1
	 MZi6GbheKgWGgGRQhtw2HNIfwwan9JVlDcb+u1vHI6c6agTrNtNEvbkmbQgEY5z0g7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403046;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=hHQ0ysgPtZz3ADiatLCv73rWSyrxgeF5lXxZqUNdYLU=;
	b=hjc1u3Kd6V7/l7euduEb2MQmpgZjQHkUKMTLsuUtmi9d/cxTXNkStm1FJZe1qt3LCTKU
	 Z5d01/RSlVLQL8szfiRZ84mU8WhEmxcebqO8jp4XwzZJsRUzpSS+iGUZlRWHXIsEE4QXH
	 reTDXrehSNRmAJzWJE6Ca1pum4in6+N+gv3DsZkBC2LQw47Co5gQE4gpiKnniVNwCrgdA
	 a9V2bsgNYYw4F/bPM4EjmSIOw/EB/2SlRvDq9sxsXUoNKWxUPXyVCwn40rUKwQBr/Cw4x
	 KetICXatuVNT69t1SSKJC+KlBvSKmtPX3pp0HQH+LSNJLQkG3WgQe4wABEMj9xO3m9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HCLRDm1J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F067606A339
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 06:37:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HCLRDm1J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 963EB1F01567;
	Wed, 16 Dec 2026 06:37:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797403046;
	bh=hHQ0ysgPtZz3ADiatLCv73rWSyrxgeF5lXxZqUNdYLU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=HCLRDm1JoKou61DNfGzryZUovQ/XJfB6BHn7DhvApyYfcQO6fa4lfxPllELf6w0L5
	 V4XynC87IXEv0hAqE4rvL7QaVM69fBksSURhK9bDgCox+Um6fCNnS7m0QWgHg2PRZb
	 DuwJt06yD6fOzVm1BZ+mpmBtRYQoaIpow248bgyCBo4j7g/cnZ0EXXZSM0A8+dV5ig
	 FTG4zkuszbxm/h6K9O9rQDOAEXF5+2eTkJwQ66JlSBO9FRdLeuOCQNAeV1D5ISt4Z2
	 YyHPH7EZSPHZ1NIqDpugKXrTcYEG2ykXrn88VPERyPOCno5Njah41uJNwv+i+DTLUy
	 CofX+BoXkwmXA==
Subject: Re: [PATCH net-next v11 06/14] net: ethernet: cortina: Index free
 queue fragments with XArray
From: netdev-bot+sashiko@kernel.org
To: linusw@kernel.org
Cc: ulli.kroll@googlemail.com, willemb@google.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 mirq-linux@rere.qmqm.pl, mhun512@gmail.com, edumazet@kernel.org,
 netdev@vger.kernel.org
Date: Wed, 16 Dec 2026 06:37:25 +0000
Message-ID: <179740304512.3136.3863006709530142527@kernel.org>
In-Reply-To: <20261213-gemini-ethernet-fixes-3-v11-6-ecc01681f695@kernel.org>
References: <20261213-gemini-ethernet-fixes-3-v11-6-ecc01681f695@kernel.org>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] Undisclosed trade-off in the XArray index.

Pre-existing issues:
- [Medium] Lookup miss for in-flight fragments after page replacement
  (pre-existing).
- [Medium] DMA mapping leak on page replacement (pre-existing).

--

net: ethernet: cortina: Index free queue fragments with XArray

This patch replaces the linear scan in geth_freeq_lookup() with an
XArray. The XArray is keyed by the fragment DMA address in fragment
units. Each fragment of a free queue page is inserted under freeq_lock
when the page is mapped, and the old page's entries are erased when the
page is replaced.

> diff --git a/drivers/net/ethernet/cortina/gemini.c b/drivers/net/ethernet/cortina/gemini.c
> index 88de619372529..9bc9784bbbca0 100644
> --- a/drivers/net/ethernet/cortina/gemini.c
> +++ b/drivers/net/ethernet/cortina/gemini.c

[ ... ]

> @@ -888,9 +898,26 @@ static struct page *geth_freeq_alloc_map_page(struct gemini_ethernet *geth,
>  	 */
>  	frag_len = 1 << geth->freeq_frag_order; /* Usually 2048 */
>  	fpp_order = PAGE_SHIFT - geth->freeq_frag_order;
> +	fragments = 1 << fpp_order;
> +
>  	gpage = &geth->freeq_pages[pn];
> -	if (gpage->page)
> +	for (i = 0; i < fragments; i++) {
> +		mapping = page_mapping + i * frag_len;
> +		ret = xa_insert(&geth->freeq_mappings,
> +				geth_freeq_mapping_index(geth, mapping),
> +				gpage, GFP_ATOMIC);
> +		if (ret)
> +			goto err_mappings;
> +	}

[Severity: Low]
This isn't a bug, but should the commit message also describe the cost
of this change?

Every page replacement from geth_fill_freeq() now calls
xa_insert(..., GFP_ATOMIC) once per fragment, with freeq_lock held and
IRQs disabled. That adds slab allocations and a new -ENOMEM failure
point to the refill path. geth_fill_freeq() stops refilling when this
returns NULL:

geth_fill_freeq()
    page = geth_freeq_alloc_map_page(geth, pn);
    if (!page)
        break;

The keys are also sparse physical address indices:

    return (unsigned long)(mapping >> geth->freeq_frag_order);

With 2 KiB fragments, each 64-slot xa_node covers only 128 KiB of DMA
space. Scattered pages could need up to one xa_node per free queue page.
The previous lookup used only the flat freeq_pages array.

The err_mappings unwind looks correct. The later "Preserve in-flight
free queue pages" commit does say the XArray insertion under the lock
stays GFP_ATOMIC. This commit message, though, presents the change only
as a lookup efficiency gain.

> +
> +	if (gpage->page) {
> +		for (i = 0; i < fragments; i++) {
> +			mapping = gpage->mapping + i * frag_len;
> +			xa_erase(&geth->freeq_mappings,
> +				 geth_freeq_mapping_index(geth, mapping));
> +		}

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch. What
happens to a fragment of the old page if the hardware has already copied
it into a port RX descriptor?

geth_fill_freeq() replaces any page with page_ref_count() > 1. The erase
here removes the old page's indices even when one of its fragments is
still in flight. When gmac_rx() later processes that descriptor,
xa_load() in geth_freeq_lookup() returns NULL:

gmac_rx()
    page = geth_freeq_lookup(geth, mapping, &page_offs);
    if (!page) {
        dev_err_ratelimited(geth->dev,
                            "could not find mapping\n");
        goto err_drop;
    }

err_drop runs with page == NULL. The frame is dropped, and the page
reference that page_ref_add() took for that fragment is never released.
gmac_cleanup_rxq() misses the same way: it logs "could not find page"
and continues.

The old linear scan compared only against the current gpage->mapping,
so it missed in the same case. The later "Preserve in-flight free queue
pages" commit in this series appears to fix this, since
geth_freeq_claim() erases a fragment's index only when its descriptor is
claimed.

>  		put_page(gpage->page);
> +	}
>  
>  	/* Then put our new mapping into the page table */
>  	gpage->mapping = page_mapping;

[Severity: Medium]
This is also pre-existing and was not introduced by this patch. Does
this leak the streaming DMA mapping of the old page?

The old page is released with put_page(), and gpage->mapping is then
overwritten with the new handle. There is no dma_unmap_single() of the
old gpage->mapping first.

geth_cleanup_freeq() and the geth_setup_freeq() error path unmap only
the current gpage->mapping. The mapping of every replaced page is
therefore never released.

The earlier "Correct free queue DMA mappings" commit removed the
replacement unmap on purpose and left the release to later lifetime
handling. Later in the series, geth_freeq_recycle_page() calls
dma_unmap_single_attrs() before dropping a page the stack still holds,
and geth_freeq_release_pages() unmaps every tracked page.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213-gemini-ethernet-fixes-3-v11-0-ecc01681f695%40kernel.org
