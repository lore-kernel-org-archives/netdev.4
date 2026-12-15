Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797296219;
	b=fvFdOinhhPbdHzas0Ox/X2bmdIBwsIl3q3q3B1tPedk9JUyFlRZMBpuTVkU/TYXM1qMd
	 iqrxbBvubgzoymdC8yYfsHHTYqzc2uwlQCMRguVR9XmBLxdWzwTBBa1YRWKBnUD15B64A
	 2zkywkTBHOuHJikrzdokRV4BvV4GsrFlH3eYG7qT+MY3HeePmuEUMjgOp5P8f7Wn+DpOV
	 mIRK2bm57Fpn/iK7aY2DTlRTwKi37DNowu7Nrgn11C8nLofSaA6Giq5CRPgi7TILZwC6/
	 eczkL2VKDUWBqh6nM4DSjyyT6gIjkrq5IdSFWFVMrmjEwIRjKkIqsVdqx/zjKcJO4bw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797296219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=BUGjV33tBl2X/BSgvPzWGSWbouBdQBImTYdv5pBgMPk=;
	b=ViaQcgn8l7ZD2K39aoVZt8jbbMlQuxUoud50JnMxpFtLf8oNHb1jRj+j3pk6ItdDv2RG
	 KZUNAlRNsvhR1SjlnZrYAMsrxlIEquszUfMW3nABxeDFTXtAFTT3NEdYhplMMyL8E/+MH
	 Jy8Brtdd/frHBMQkCBkmIxUmeSQ+Kl6x2S+5+L47RMAXbysnqQlzII2cTeJEuIIt3Fh2Z
	 fzM3dTfYyqOyVuruW8YXwhym1TjG7rr4RiJ8ebDFAXJ/r+37fb7ukgVfLhFZ+D73NXvIo
	 M56/sQZg1H3upTbQ6io+kCAcgBXlzZyMAzYY/Z75tn52n1nF2uEHZdE7Ttws5amODlg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=k7EGnlsh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60750606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 00:56:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60750606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=k7EGnlsh
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc1e18e2faso21545e9.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 16:56:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797296217; cv=none;
        d=google.com; s=arc-20260327;
        b=WiR74HcmFjwQ7TwOSjXQehdIrkQMpBHsi0yIg1zfLORwSBXTSF+m1/ZflQZgvN8oHS
         USTos7+JE7nWkIZQzlZEbdQ+uYSfpGznfjIT1IoI9PyrJ5Ts09zr3kBOEWUoBwuRcMzl
         02kQ8Ek9DMfL137nn0vo3uvMDIVAOH1EWliqqpudvxPCf61VNIKar4hH5A99acZ5bq/K
         NzaRdO0z83oZ3Bw9FyQzYia4kDfzCZ0gQ9cRxFC6F08Hikr7jhzgitqiA5d2QrAnRqWx
         HZ2p6SzrESfvNl/T+sIfsi5eFpye8/muv/B/wFHTgBJoQ6mR1i49H8+9C2bF+cR68uwh
         b0+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BUGjV33tBl2X/BSgvPzWGSWbouBdQBImTYdv5pBgMPk=;
        fh=q7mXxFt6yjy++93fhicc3bE3eYDfix69DIUE9XbvsWQ=;
        b=JX3bqQl0tkIRa0RLrY3VykDg2SFrHW70fKfr2sz8dDmM+I6SZFU1g+TCkPov2Q6HVH
         Zv0Gci7fSgm7iO9dLDGLlmLQdVpeWKJ4+mv356QkWylW22irz0y9Aks7YaTWBY8nfw9g
         jm7hRj/75DyJo90EZ3baNj65/FANct7J+e3OB9u98kwOux6LZRv0gbvLMmbBSHSoAhjw
         y8xPQxQ372W2o2pnqOQbYTNm+Hkt4oexmXj0DQNO5wxwW2TPhHYyQraSzd0Qi2DIVOps
         /2iPAGKXt9psty9gkC1gJ9gieDTsFyDJm+eAgJIBccLVSQKNXSA0hGQ6ZkhSSwZe0K76
         avWQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797296217; x=1797901017; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BUGjV33tBl2X/BSgvPzWGSWbouBdQBImTYdv5pBgMPk=;
        b=k7EGnlsh24zPtFWraf7VwbxvreXoTG08L5iu6VucHa/t4YxtOPjl/0PknUkNHPLDqK
         eqAUisskrZ4TBhqhd9tGlIzTBJEYJTF+9DAJMxzdaBA/tZid7qcNEPR0bKNGuiMW9Fef
         hLRI4TkSzAyTzZ+HOgU1EIz133wvuwqSrWB8mZEo1Na+yUvdhVyN+tafff5C1CHgtvAn
         vIInsIeMQmDhFfs7vX4zfiBTaoj0epLgpiCQusicJVsLXPhZwkQ2xBVJA0SNlDPQCInJ
         pVL+QuO1WKe8fjAwExvI96BPkjm/sZDgAghLiIYXWTAegqvAsRocxaPF+zSs+4cprcaV
         J8nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797296217; x=1797901017;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BUGjV33tBl2X/BSgvPzWGSWbouBdQBImTYdv5pBgMPk=;
        b=TAqjijwHTk8kJBnUWn7z/H5DuJOgv6lNynHg2gcxuzKq2wNpocOz3oL+axs6ZygMHe
         iE7d1ng96KJCm5vW7upIDsA+qH2kluuig1aAiOgY+dNjE5A2zX4M/XA+JHC4KIfRJTsk
         RBqHJiLWJAASh6eoYZsspU7j62US3ZhoyrbyXGs0PlVhzqxGI+rk8DblKkLtmJMoCjoO
         tCsLKj+e+7A3dBeh6ewKW8SlXzkN+D0xnVlkpI+YfrD+P5Aw0Xw4/NEe7rDw6kUjiic4
         5bTMazIY5Bi9F9w+iRGsnfc8/1VXZuVnRIxh1givzQYeo9H0G7IX9rG3TLz6HysSV9VQ
         NhUA==
X-Gm-Message-State: APuU4Z+NicJ9g3y+hqn8iDwU3KbbSRp0I/354a+FAToCGQnWBhC/8pUO
	J5/T80rCaoZH+CZdiv09Yp7gWnAK8S6Ks1wm4CcivwXQvei6YGzMkKNrlqWq5R/jHTxaMOPQnQV
	O/AxJoHdzl4BeM0s8rATGGmIt5SWg8GBEfJ98b6vUw9Rt9p3tJ0GMQlIScfTWWQ==
X-Gm-Gg: AZFdTZfqGfrog9cNlKSXWgwRE7DdP3FGRea2GgDb6Jmm2++IRmV94RKpMXWXgiskv1s
	XKWxQUMl1YBuAXGOAMDWr8MUs5AW68wkb/eyPDFzrzVdssjGZc7EZ3BmrIweHEKP6FOE5ONBJC5
	flFmkBl0VEeeiZjcZjwNfPKEchjEDkhw6Gru1d/2YdZa3ZC3JvIF0zsJqiF4vN97OJ+Y2/yrjja
	2LRS76Cs9B9CoZwfd+jOtBaqrKmrXVvmpKw2O/zh6+Bev6KsTku2rzgouGD3jsnMoxoOvslIVsE
	A6gd1L+yyEkXHC0rxOxTdqNtOLEIFK5/qzU4wNjD0NXaRBiDnHGcvmMIkAPHpI/vnA7RTIj6vwq
	7vYkDn79AUMCij1jAps0SXYC1tWLlCwiGp+5D45K02aQzlcIw0E7NBOOhEgyPAAkCYU8JcJn22L
	ZdeWI=
X-Received: by 2002:a05:600c:630a:b0:4bb:ead8:fa5b with SMTP id
 5b1f17b1804b1-4bd8aeec096mr169865e9.19.1797296216790; Mon, 14 Dec 2026
 16:56:56 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212010810.3436586-1-namangulati@google.com>
 <20261212010810.3436586-5-namangulati@google.com> <DNIZ4DCVGJ33.3KHOBRO12NLOD@nvidia.com>
In-Reply-To: <DNIZ4DCVGJ33.3KHOBRO12NLOD@nvidia.com>
From: Naman Gulati <namangulati@google.com>
Date: Mon, 14 Dec 2026 16:56:43 -0800
X-Gm-Features: Aa3M54pbx3IQLwhWi9_F2LOja_AjWWUN3aapEEaHBkJZl39hlLdVIEWcCzQ9PyY
Message-ID: <CAMP57yW1Z9y3LaC_XSdCkxKWe1Z2E-8iqXpb080DuiyYg=8-Yw@mail.gmail.com>
Subject: Re: [RFC net-next 4/8] mm: add split_page_compound()
To: Zi Yan <ziy@nvidia.com>
Cc: netdev@vger.kernel.org, linux-mm@kvack.org, 
	Jesper Dangaard Brouer <hawk@kernel.org>, Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R . Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Mina Almasry <almasrymina@google.com>, 
	Willem de Bruijn <willemb@google.com>, Luigi Rizzo <lrizzo@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 10:42=E2=80=AFAM Zi Yan <ziy@nvidia.com> wrote:
>
> On Fri Dec 11, 2026 at 8:08 PM EST, Naman Gulati wrote:
> > From: Luigi Rizzo <lrizzo@google.com>
> >
> > split_page() turns a non-compound high-order page into independent
> > order-0 pages. There is no counterpart that splits such a page into
> > smaller compound pages, which a caller needs when it allocates one larg=
e,
> > naturally aligned block and hands it out in pieces that get_page(),
> > put_page() and friends must treat as independent compound pages.
> >
> > Add split_page_compound(), which splits an order-@old_order page into
> > 1 << (@old_order - @new_order) compound pages of order @new_order, or
> > into order-0 pages when @new_order is 0. All pieces are returned frozen=
,
> > with a zero refcount, so that the caller can keep them in a pool and
> > publish each piece with page_ref_unfreeze() when it hands it out.
> > Memcg-charged pages are rejected, and a page that someone else holds a
> > reference to fails with -EBUSY.
> >
> > The page_pool memory provider added later in this series uses it to cut
> > a 2 MiB block, which is DMA-mapped once, into compound pages of the
> > order that a page pool asks for.
> >
> > Signed-off-by: Luigi Rizzo <lrizzo@google.com>
> > Signed-off-by: Naman Gulati <namangulati@google.com>
> > ---
> >  include/linux/mm.h |  2 ++
> >  mm/page_alloc.c    | 71 ++++++++++++++++++++++++++++++++++++++++++++++
> >  2 files changed, 73 insertions(+)
> >
> > diff --git a/include/linux/mm.h b/include/linux/mm.h
> > index 040cff64381bf..eef6543c03810 100644
> > --- a/include/linux/mm.h
> > +++ b/include/linux/mm.h
> > @@ -2129,6 +2129,8 @@ static inline struct folio *virt_to_folio(const v=
oid *x)
> >  void __folio_put(struct folio *folio);
> >
> >  void split_page(struct page *page, unsigned int order);
> > +int split_page_compound(struct page *page, unsigned int old_order,
> > +                     unsigned int new_order);
> >  void folio_copy(struct folio *dst, struct folio *src);
> >  int folio_mc_copy(struct folio *dst, struct folio *src);
> >
> > diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> > index 2fef4092c913c..c7cc8501d604e 100644
> > --- a/mm/page_alloc.c
> > +++ b/mm/page_alloc.c
> > @@ -3138,6 +3138,77 @@ void split_page(struct page *page, unsigned int =
order)
> >  }
> >  EXPORT_SYMBOL_GPL(split_page);
> >
> > +/**
> > + * split_page_compound() - split a page into compound pages of a lower=
 order
> > + * @page: the page to split
> > + * @old_order: the current order of @page
> > + * @new_order: the order of the resulting pages
> > + *
> > + * Unlike split_page(), which produces order-0 pages, this produces
> > + * 1 << (@old_order - @new_order) compound pages, each with its own he=
ad.
> > + * @page must not be compound, and the caller must hold the only refer=
ence to
> > + * it: the block is frozen while the new heads are built.
> > + *
> > + * All pieces (including @page at index 0) are returned frozen, with a=
 zero
> > + * refcount. Publish each piece with page_ref_unfreeze(piece, 1) befor=
e
> > + * handing it out: its release store orders the compound layout built =
here
> > + * against anyone who then observes the refcount. A relaxed set_page_c=
ount()
> > + * would not, and on a weakly ordered machine a PFN walker could see a=
 live
> > + * refcount on a head whose layout is not visible yet.
> > + *
> > + * Memcg-charged pages are rejected: the accounting helpers assume a s=
plit
> > + * produces order-0 pages and would mis-attribute the new compound hea=
ds.
> > + *
> > + * Return: 0 on success, -EINVAL if @page cannot be split or if @new_o=
rder is
> > + * larger than @old_order, -EBUSY if anyone but the caller holds a ref=
erence
> > + * to it.
> > + */
> > +int split_page_compound(struct page *page, unsigned int old_order,
> > +                     unsigned int new_order)
> > +{
>
> This function is a complete hack. It will not work well.
>
> > +     unsigned int i, step =3D 1U << new_order, nr =3D 1U << old_order;
> > +
> > +     if (WARN_ON_ONCE(PageCompound(page) || !page_count(page)))
> > +             return -EINVAL;
> > +
> > +     if (WARN_ON_ONCE(new_order > old_order))
> > +             return -EINVAL;
> > +
> > +     if (WARN_ON_ONCE(folio_memcg_charged(page_folio(page))))
> > +             return -EINVAL;
> > +
> > +     /*
> > +      * Shape the new compound pages while the block is frozen, which =
is
> > +      * the order __alloc_pages_noprof() itself uses: prep_new_page()
> > +      * builds the page with a zero refcount and the set_page_refcount=
ed()
> > +      * that follows is what makes it visible.
> > +      *
> > +      * Freezing stops a speculative PFN walker from resolving a compo=
und
> > +      * page that is only half built: get_page_unless_zero() fails for=
 as
> > +      * long as the layout below is being written.
> > +      *
> > +      * A failed freeze means that someone, in practice only the hwpoi=
son
> > +      * code, holds a speculative reference. That is not a bug, so ret=
urn
> > +      * -EBUSY without a warning and let the caller fall back.
> > +      */
> > +     if (!page_ref_freeze(page, 1))
> > +             return -EBUSY;
>
> There are other sources of speculative references, e.g., GUP-fast. More
> details on in [1].
>
> [1] https://lore.kernel.org/all/20261209-set_page_refcounted-v1-1-9608eeb=
c4f7d@kernel.org/

Right, thanks for the pointer.

>
> > +
> > +     if (new_order < old_order) {
> > +             split_page_owner(page, old_order, new_order);
> > +             pgalloc_tag_split(page_folio(page), old_order, new_order)=
;
> > +     }
>
> pfmemalloc bit in page->lru.next is not adjusted. It seems that the next
> patch is trying to fix it.
>
> > +
> > +     /* Subpages of a non-compound block are already order-0 pages. */
> > +     if (!new_order)
> > +             return 0;
> > +
> > +     for (i =3D 0; i < nr; i +=3D step)
> > +             prep_compound_page(page + i, new_order);
> > +
> > +     return 0;
> > +}
> > +
> >  int __isolate_free_page(struct page *page, unsigned int order)
> >  {
> >       struct zone *zone =3D page_zone(page);
>
> Can you explain why not just allocate 2MB compound pages and manage sub
> ranges in net layer? It seems that struct net_iov is supposed to be used
> to achieve what you want to do. Is that true?

net_iov in the network layer is used to represent memory that the
kernel must not read and an skb carrying a net_iov is marked
unreadable. My series looks to hand regular pages to the kernel
network stack so it can read and manipulate them to hold and process
data received from the NIC.

The subregions of the hugepage must be individual pages themselves as
that is the API that page_pool exposes to the driver and the network
stack - which takes individual references on the buffers carved from
the 2MB page. Allocating it as a single 2MB compound page would land
each reference only on the head page.

>
> As a short term solution, the 2MB page should be allocated as frozen,
> then be split into smaller compound ones. But that is just a better
> hack.

Allocating the 2MB as frozen makes sense to me, I guess the result
would be to instead add a helper that allocates a frozen 2MB page, and
splits it as needed before unfreezing and handing out the subpages? I
can update accordingly in the next iteration.

>
> --
> Best Regards,
> Yan, Zi
>
