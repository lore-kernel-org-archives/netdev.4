Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331862;
	b=LrcFBhZAIdXmcHJVwoY2RNSlGzBdA9+yTBiyo5dS9bHt5XBLCS7ymSsTmLynlM0u1aCV
	 p9HmTskeqC4V2hM1rfLNd8xMu8iA1i7a/Hrk/j36BH7ZxgcADvFQ6c1Yo0jHqW40zwRfr
	 z/cnfKvZKyM4bY6tCdcUfVIj6C9LzEMAkggKYOmyTyAANRVp43LGqcctCvR8nUDLKPdYZ
	 wNxQ3nx8sDVRwx7WcnYX10A8NtjtpXspJ5JL2sxZf/Wmgp9n1hoGDbGAwb4lzZcIku7db
	 eK73CDWNxXmDHZPji4PXnaedMghHZO5FOuUb7dTuC5OkTch153uMEUxp9ULk9MpbzrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331862;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=g9m7jnkqQa82RNED32B8JFtHJuJoTpVOmQ7UJd2/WD4=;
	b=CsXcKkgcWfz9EBKq27DKL6U9o4/PSFY1BMN4x18OTirgHQB43Rzjndeka05IC9UDTrDj
	 t+qrBFWo1Lp7sNYr3mQxU9uokE289FqKKXB49sBNqcGoemRzLspxzvnPuSxkLsftFCx5F
	 XYOHm7ETG/E3Jm6NSPuxMvSgdYQI7xP4FfKf/ibCWCwjpoYby4c4zyRltGEvR530BjTEb
	 80Schnv+DOaoPgL8xS/rTkihs1AUSfr6hvClGO/4FyQ+vedx//s7WHpCkQeC+/XeqsXrA
	 e15ifUhk+GNXFKXjViuUYe8XrSZ2t8wOMQ3FjS4Ol49hmtaUZcI4YsBWa9E1hcrRI1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JWe/WQet";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23DDA606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 10:51:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JWe/WQet
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F25221F01564;
	Tue, 15 Dec 2026 10:50:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797331861;
	bh=g9m7jnkqQa82RNED32B8JFtHJuJoTpVOmQ7UJd2/WD4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=JWe/WQetj/EtFuY7ugWE0+Xx/5cQAoD/ScZi5VbgJfFz8DSXhLba7g6HeOvvLw2Nr
	 1A5w50QdhcSZ96Kr5mdJQd8g8oamB8nvFcPmWZK09LuVy8Ixavh+21d9h/ozccgYVd
	 r7cqihJ65qbC9/m25Ql0GtkmXnZTk1BRjmUZdahPlegJ9A+vVDdwMg7X3GrGYi41fV
	 scVuvkLD6WDHxZWiM/1fJ4v9HuI8tSnksyS5qUXqYHgOZhpyRNgBqbzEM9akGbTGyd
	 rfkuoPM7On62tsJ9QBUpMgV5CAXKEhyQSxhIcmj7HmFNgiP7+AoZls3GEBxc/hdTAH
	 lMbAdmZDboeAg==
Message-ID: <65bed7e9-01f2-461b-b60d-ae5588216cb1@kernel.org>
Date: Tue, 15 Dec 2026 11:50:52 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC net-next 4/8] mm: add split_page_compound()
To: Zi Yan <ziy@nvidia.com>, Naman Gulati <namangulati@google.com>,
 netdev@vger.kernel.org
Cc: linux-mm@kvack.org, Jesper Dangaard Brouer <hawk@kernel.org>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Johannes Weiner <hannes@cmpxchg.org>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R . Howlett" <liam@infradead.org>, Vlastimil Babka
 <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Mina Almasry <almasrymina@google.com>, Willem de Bruijn
 <willemb@google.com>, Luigi Rizzo <lrizzo@google.com>
References: <20261212010810.3436586-1-namangulati@google.com>
 <20261212010810.3436586-5-namangulati@google.com>
 <DNIZ4DCVGJ33.3KHOBRO12NLOD@nvidia.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <DNIZ4DCVGJ33.3KHOBRO12NLOD@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/12/26 19:42, Zi Yan wrote:
> On Fri Dec 11, 2026 at 8:08 PM EST, Naman Gulati wrote:
>> From: Luigi Rizzo <lrizzo@google.com>
>>
>> split_page() turns a non-compound high-order page into independent
>> order-0 pages. There is no counterpart that splits such a page into
>> smaller compound pages, which a caller needs when it allocates one large,
>> naturally aligned block and hands it out in pieces that get_page(),
>> put_page() and friends must treat as independent compound pages.
>>
>> Add split_page_compound(), which splits an order-@old_order page into
>> 1 << (@old_order - @new_order) compound pages of order @new_order, or
>> into order-0 pages when @new_order is 0. All pieces are returned frozen,
>> with a zero refcount, so that the caller can keep them in a pool and
>> publish each piece with page_ref_unfreeze() when it hands it out.
>> Memcg-charged pages are rejected, and a page that someone else holds a
>> reference to fails with -EBUSY.
>>
>> The page_pool memory provider added later in this series uses it to cut
>> a 2 MiB block, which is DMA-mapped once, into compound pages of the
>> order that a page pool asks for.
>>
>> Signed-off-by: Luigi Rizzo <lrizzo@google.com>
>> Signed-off-by: Naman Gulati <namangulati@google.com>
>> ---
>>  include/linux/mm.h |  2 ++
>>  mm/page_alloc.c    | 71 ++++++++++++++++++++++++++++++++++++++++++++++
>>  2 files changed, 73 insertions(+)
>>
>> diff --git a/include/linux/mm.h b/include/linux/mm.h
>> index 040cff64381bf..eef6543c03810 100644
>> --- a/include/linux/mm.h
>> +++ b/include/linux/mm.h
>> @@ -2129,6 +2129,8 @@ static inline struct folio *virt_to_folio(const void *x)
>>  void __folio_put(struct folio *folio);
>>  
>>  void split_page(struct page *page, unsigned int order);
>> +int split_page_compound(struct page *page, unsigned int old_order,
>> +			unsigned int new_order);
>>  void folio_copy(struct folio *dst, struct folio *src);
>>  int folio_mc_copy(struct folio *dst, struct folio *src);
>>  
>> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
>> index 2fef4092c913c..c7cc8501d604e 100644
>> --- a/mm/page_alloc.c
>> +++ b/mm/page_alloc.c
>> @@ -3138,6 +3138,77 @@ void split_page(struct page *page, unsigned int order)
>>  }
>>  EXPORT_SYMBOL_GPL(split_page);
>>  
>> +/**
>> + * split_page_compound() - split a page into compound pages of a lower order
>> + * @page: the page to split
>> + * @old_order: the current order of @page
>> + * @new_order: the order of the resulting pages
>> + *
>> + * Unlike split_page(), which produces order-0 pages, this produces
>> + * 1 << (@old_order - @new_order) compound pages, each with its own head.
>> + * @page must not be compound, and the caller must hold the only reference to
>> + * it: the block is frozen while the new heads are built.
>> + *
>> + * All pieces (including @page at index 0) are returned frozen, with a zero
>> + * refcount. Publish each piece with page_ref_unfreeze(piece, 1) before
>> + * handing it out: its release store orders the compound layout built here
>> + * against anyone who then observes the refcount. A relaxed set_page_count()
>> + * would not, and on a weakly ordered machine a PFN walker could see a live
>> + * refcount on a head whose layout is not visible yet.
>> + *
>> + * Memcg-charged pages are rejected: the accounting helpers assume a split
>> + * produces order-0 pages and would mis-attribute the new compound heads.
>> + *
>> + * Return: 0 on success, -EINVAL if @page cannot be split or if @new_order is
>> + * larger than @old_order, -EBUSY if anyone but the caller holds a reference
>> + * to it.
>> + */
>> +int split_page_compound(struct page *page, unsigned int old_order,
>> +			unsigned int new_order)
>> +{
> 
> This function is a complete hack. It will not work well.

Yeah, let's not go down that path. It's completely confusing how it would
interact with folios, which are really just compound pages right now.

-- 
Cheers,

David
