Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037906;
	b=pTUpVxC4NPQDyo3MdH2IG7F8LaztVVSGu3OU3vaf2nOYWYemVhntpNDNZpZkPp0zeDSQ
	 5XwUC434lyb1QknUnmMaeUJHavH9aJsXeGxIwC538y2x1arg8m+lcCMpt3UykTEg0+nWz
	 yw6fqpfnUVIsLkz/WAe5YsRIPxdwX7EbGOZfU/VsRYFt6VQJRDJVXPgV3CkqRN6HjSZ0N
	 GxTnJ3mGGXTNJihaJ1u4eSyDj+YWz+C5xDA2M7QNcqYqahVb5lKrlqLs4gqbqg9R9JrO7
	 L0UFDdAZ8nPkjtXTEZ6OoaeFC9yzhhL6Nx5+nVVYGbtG8q7+N1rYRBTdNEKuflFZRXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=uRLT5b1AbpFkzB/HNIHo4XqMruSGPyMzyeTCSli6mPE=;
	b=P3y+cwfltl7nVcV6/3/Qw7XRTDvB6/USj1ercHnxkFcYPit2CAWlvwTfTx20sXTRuTmW
	 8MmnThZPbrr1QGugyDQ+UieZb7xrCAeUJjqLvQgdwyVJqJCTPTPvd1uX47JyWqYxVN974
	 ML6/tWJxoq2f/AWH5xxlDDtwxwCvmqVgGr6Cu9up+AmiBWvH5qfiCS3cReicTZ/QtjmWB
	 DPJTtl+vXbM+kvHb3sFjJiRUe4EeFpAzKH2s8El4L/jeKz+07Ogh1Pdc9aqT8cxcKmRbx
	 Kgf5dQ8sCdv7DF5jbJtw4fhRhNhA+NUp9QBfT+bZi7sUV9GH2MD4Mv6yg31RRzKGc7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--namangulati.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ix3JIrUA;
	arc=none smtp.remote-ip=209.85.219.70
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6642E606A692
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 01:11:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6642E606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--namangulati.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ix3JIrUA
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-92135a58c91so35885196d6.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 17:11:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797037905; x=1797642705; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uRLT5b1AbpFkzB/HNIHo4XqMruSGPyMzyeTCSli6mPE=;
        b=Ix3JIrUAH6uyph1rJwIiklgBrzBga2JWWyDpTduND6ruHTV0R7SdL7/KrsCN/TGnCO
         Bg2KtxVBQ+nZhqliphcn3drkuncLTz4dN+lWsEbNIzTQ+0RnLY92qTQ1bIm2qBrSOpe2
         Zf9BPNm3C3npsdImRrJmJ5hg+BsOzXjimSaBHbLDi655w8LMEknYYBEqZQky5kKMRqD3
         vpRPmNAjHaZHhpC451hMY8T5aaeKjq1eb0yNbFnl17TTWsbKP0eGzQEw7ecl9jr7AqIq
         158Drpsjb15DU8uxmTSfPAGdpG/rCcfDBkrlkyZtXn45HPBrX25KjKG3ZsvpKu6aJZd1
         mdtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037905; x=1797642705;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uRLT5b1AbpFkzB/HNIHo4XqMruSGPyMzyeTCSli6mPE=;
        b=0PtuDzyCe/5jLM4eKjtXi+jOmxLyokghqr2IGj2UayXz61L8gr8qK5Tp10bRPX7TPV
         2kgXmaTfrMyM4GZ8++6EIubbQ/9H4pcjcUFwGrNPBDNKNY9GbJ/5XTp11Hc1oHJdR0OP
         0gFKgbU3WUvSubyCJbWu7aTx+mQK6p1fzGt3VG2CS3nWd/zd4Mfvt5PvjtSSJyi7dPiW
         0Cs4WofTgXtl5lh3m/jmVzquhIc9youk4RMPz6uB6owdSocO0VWxPEwHPiLvSwFd5uc1
         Y0ixK+b6eXLIvN49sFhZvYEOO8Xb77bCxo6RSpfU2dVroYP18rtGI5thdDkd3XgiYp1u
         3vWg==
X-Gm-Message-State: AB4q+uHSg6XGKOUVJ8xz/6jqKliI7lubN6nAd79IuPDzFjQh++U67Enk
	I46bSRiieTtWjQUO267nzf3q7puID5e2siigTnN6UeNqnqr6Yu7yek4JoPLalvB2MSjFMcdO//K
	9KPYWwTQ8aZv+yF+i9rqV9aNOXWllMleKNEv2Pr/G2VPKTz4MdxuNNJU1eEaiOW7x0oNJhS9Jdu
	2EF8bfyzU36RbP8s+qVGNty4IXLeDRnNEv91kb3J51WOypZmnIgw3zxSbKncQulvc=
X-Received: from qvbg14-n1.prod.google.com ([2002:a05:6214:83ce:10b0:91f:8f6:9128])
 (user=namangulati job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:20c1:b0:921:7e96:51a9 with SMTP id 6a1803df08f44-923f5ebab28mr6883866d6.52.1797037905043;
 Fri, 11 Dec 2026 17:11:45 -0800 (PST)
Date: Sat, 12 Dec 2026 01:08:06 +0000
In-Reply-To: <20261212010810.3436586-1-namangulati@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261212010810.3436586-1-namangulati@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261212010810.3436586-5-namangulati@google.com>
Subject: [RFC net-next 4/8] mm: add split_page_compound()
From: Naman Gulati <namangulati@google.com>
To: netdev@vger.kernel.org
Cc: linux-mm@kvack.org, Jesper Dangaard Brouer <hawk@kernel.org>, 
	Ilias Apalodimas <ilias.apalodimas@linaro.org>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R . Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Mina Almasry <almasrymina@google.com>, Willem de Bruijn <willemb@google.com>, 
	Luigi Rizzo <lrizzo@google.com>, Naman Gulati <namangulati@google.com>
Content-Type: text/plain; charset="UTF-8"

From: Luigi Rizzo <lrizzo@google.com>

split_page() turns a non-compound high-order page into independent
order-0 pages. There is no counterpart that splits such a page into
smaller compound pages, which a caller needs when it allocates one large,
naturally aligned block and hands it out in pieces that get_page(),
put_page() and friends must treat as independent compound pages.

Add split_page_compound(), which splits an order-@old_order page into
1 << (@old_order - @new_order) compound pages of order @new_order, or
into order-0 pages when @new_order is 0. All pieces are returned frozen,
with a zero refcount, so that the caller can keep them in a pool and
publish each piece with page_ref_unfreeze() when it hands it out.
Memcg-charged pages are rejected, and a page that someone else holds a
reference to fails with -EBUSY.

The page_pool memory provider added later in this series uses it to cut
a 2 MiB block, which is DMA-mapped once, into compound pages of the
order that a page pool asks for.

Signed-off-by: Luigi Rizzo <lrizzo@google.com>
Signed-off-by: Naman Gulati <namangulati@google.com>
---
 include/linux/mm.h |  2 ++
 mm/page_alloc.c    | 71 ++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 73 insertions(+)

diff --git a/include/linux/mm.h b/include/linux/mm.h
index 040cff64381bf..eef6543c03810 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -2129,6 +2129,8 @@ static inline struct folio *virt_to_folio(const void *x)
 void __folio_put(struct folio *folio);
 
 void split_page(struct page *page, unsigned int order);
+int split_page_compound(struct page *page, unsigned int old_order,
+			unsigned int new_order);
 void folio_copy(struct folio *dst, struct folio *src);
 int folio_mc_copy(struct folio *dst, struct folio *src);
 
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 2fef4092c913c..c7cc8501d604e 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -3138,6 +3138,77 @@ void split_page(struct page *page, unsigned int order)
 }
 EXPORT_SYMBOL_GPL(split_page);
 
+/**
+ * split_page_compound() - split a page into compound pages of a lower order
+ * @page: the page to split
+ * @old_order: the current order of @page
+ * @new_order: the order of the resulting pages
+ *
+ * Unlike split_page(), which produces order-0 pages, this produces
+ * 1 << (@old_order - @new_order) compound pages, each with its own head.
+ * @page must not be compound, and the caller must hold the only reference to
+ * it: the block is frozen while the new heads are built.
+ *
+ * All pieces (including @page at index 0) are returned frozen, with a zero
+ * refcount. Publish each piece with page_ref_unfreeze(piece, 1) before
+ * handing it out: its release store orders the compound layout built here
+ * against anyone who then observes the refcount. A relaxed set_page_count()
+ * would not, and on a weakly ordered machine a PFN walker could see a live
+ * refcount on a head whose layout is not visible yet.
+ *
+ * Memcg-charged pages are rejected: the accounting helpers assume a split
+ * produces order-0 pages and would mis-attribute the new compound heads.
+ *
+ * Return: 0 on success, -EINVAL if @page cannot be split or if @new_order is
+ * larger than @old_order, -EBUSY if anyone but the caller holds a reference
+ * to it.
+ */
+int split_page_compound(struct page *page, unsigned int old_order,
+			unsigned int new_order)
+{
+	unsigned int i, step = 1U << new_order, nr = 1U << old_order;
+
+	if (WARN_ON_ONCE(PageCompound(page) || !page_count(page)))
+		return -EINVAL;
+
+	if (WARN_ON_ONCE(new_order > old_order))
+		return -EINVAL;
+
+	if (WARN_ON_ONCE(folio_memcg_charged(page_folio(page))))
+		return -EINVAL;
+
+	/*
+	 * Shape the new compound pages while the block is frozen, which is
+	 * the order __alloc_pages_noprof() itself uses: prep_new_page()
+	 * builds the page with a zero refcount and the set_page_refcounted()
+	 * that follows is what makes it visible.
+	 *
+	 * Freezing stops a speculative PFN walker from resolving a compound
+	 * page that is only half built: get_page_unless_zero() fails for as
+	 * long as the layout below is being written.
+	 *
+	 * A failed freeze means that someone, in practice only the hwpoison
+	 * code, holds a speculative reference. That is not a bug, so return
+	 * -EBUSY without a warning and let the caller fall back.
+	 */
+	if (!page_ref_freeze(page, 1))
+		return -EBUSY;
+
+	if (new_order < old_order) {
+		split_page_owner(page, old_order, new_order);
+		pgalloc_tag_split(page_folio(page), old_order, new_order);
+	}
+
+	/* Subpages of a non-compound block are already order-0 pages. */
+	if (!new_order)
+		return 0;
+
+	for (i = 0; i < nr; i += step)
+		prep_compound_page(page + i, new_order);
+
+	return 0;
+}
+
 int __isolate_free_page(struct page *page, unsigned int order)
 {
 	struct zone *zone = page_zone(page);
-- 
2.56.1.987.g2ec0ab4260-goog

