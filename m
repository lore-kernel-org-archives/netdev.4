Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796094406;
	b=WJzsi9wM8h/vJDwjrx0s+1E8MDz08e75EvNydRWqu43p9le4HQmw4TL8vZH6DElJ8Mv/
	 bAk1wZdBazNISn1LN/TwfW2VqnDq3FEb7YTCeoT3qcIfcvEQFlOb/s/JIoyILkXNHukgf
	 4bBu0/iXrnmz0xip9bXbmlBnaOMN8hkzoVd09dGfK0f5zHY1USpiK9lQiqvjRYvCyz2Rg
	 s03SMGFppceb6biia7JJz6QohPx3oo03A9Q8Dl/KYXJlPOvih02a8J69c+GBwDr1D/zJg
	 AQu8X8qqpD+x8O2Mc0HhzSTk0jbwn9huqdgAJciW4iQ8RVjdC/kb+Tl7KrubxUd49bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796094406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=vNkA+9n9a8TbTHdBwKSSfsyNYeAknIo90DPGZmdIwcE=;
	b=tR2U5ALYJrRsyta2qGhFEkQQ0hrl8yvLPdxiMs2Kj/RPtDycQQM1zrXhnN30vUjkLOWv
	 zzV97dmsCg4lkqgiOc1nvg5cif2kAzITTDFd1xLgss8rNaM/AtnlSzEdig6QLt2N4XZii
	 SU9dbt0XTZjZCq2yS8Nau8DHhdPf7+ci1fQ6h2Ksr7Mp9hHpcEaaFDCfTbgZm/dJaJcD6
	 cTUfj6hCupXRWtol7OTXxOSlryI6LPNYCTovidkmCH8tGCzHmE4A+N2/udXbztaa9YEGb
	 78m47/SOJ/Cf6/4E9Jlm5LSNIAOr/Kshj+V+wCKKKxEC/UwcwA9SZDOCdx8aneydcGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GitD5Yeu;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4090606A320
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 03:06:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4090606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GitD5Yeu
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cded697ba49so1578250a12.1
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 19:06:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796094405; x=1796699205; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vNkA+9n9a8TbTHdBwKSSfsyNYeAknIo90DPGZmdIwcE=;
        b=GitD5Yeu2hYAmY+mOOYq0z+RbOKylRMnV1wPLpoH0tXyb+oqGO5BX+S1trIW0eaREh
         qGTMo6HikDIaFeMs8FIEGr8ssq4+W/kN8i9AIRq18EG/bOmFMVIg8mpRuwpSUUYXy1Ad
         X5gpY+wUpVoB8RXixtyplZbZHVJTaajn0wMt0QrlWMD0DNdB33mDpXzF1OsT8Phord3P
         PIPzsA/xcpIW3oxdGlPJeidk/c5IGCmargmPX+ANiTBELTZaujqOU2eDfPZJWDoAnNCF
         NKAdbzxed8QQxAp7VlSfjF6b3ktvQh1/UGyiUQcAtR/SFtzrLQPWhI5wW3E1/SKw1Qgc
         2qww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796094405; x=1796699205;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vNkA+9n9a8TbTHdBwKSSfsyNYeAknIo90DPGZmdIwcE=;
        b=z4dGNgB25dTmCRsesOF8ytFnCjEme/n1Iir4Y3kHpvx78BD6M4gPu3rgDAITxkmsdu
         m1+2AS5nrUv0X9a5NBjIOuGX1+O8tiWxBp4J+LD8jY6YW3W+MsYjW5QxJy6apjYprZBT
         nJ+hkD2LxXUYfLSSv27Q8CvfQJIKmfpXYpJjOW3GE016OPhXNXsW8efg+lnkP/VMBare
         fe0bEsSaI/p/r+UGrM6s0b+5RaF0cuiecfpXn7zc44tnYPOWfZORfCR98uIefjVSiXvF
         YqA5KtbbLrUZl5zUR9po0iVJwHi/WT1BhrNOiQv6bovikikVgePGqP6Q01+vd8PuQ62h
         re9g==
X-Forwarded-Encrypted: i=1; AL+hErF4aHiYfX6J9K2RyXa5EBfdOOBkvVTXGkSNwwfSvBip3aSNhpQJvhy1LevP0zC7WLnAguQyjck=@vger.kernel.org
X-Gm-Message-State: APuU4Z/G0P6xzjXBef9787NAwglGRnEHj/98hzTWEvptHj1y6ckizUkr
	X73S/1YOuBypxXoeUDfHvJHoWyCTS1rK2msKPrTXmvBuWx110fAl/wGq
X-Gm-Gg: AZFdTZfOTHL6wqLZycmsuEs254j5yqo00UJvuw3xIenH6Qw3sp0KTwZ47prgBf5ahPZ
	GPsjgah4K5Hy+jbIp/q4sWtUpGgA6utiBIlZ5NN8Z0yUyKUREPrxEckXc35rjEtC3WsdiVKEm80
	/P9E8t3TSPMaTtoqcH/fZvHLyJanq+/4OKmHZFG5+0NcAmzvM6UNxRZFehVPo6HYL2NE2rPLS74
	ZlF5MutLjLozoEiZ3UgFLXVThBhem/WizX1jA6WmpPIFndUXUo3kwj5VOf1q2bv1ODiVe82lAoa
	58KKwwFvVuPGpnjAac8eIi/iVNWdhyuLagJzZIORkMwWkH6E1zLHW6/32lSKIjhwE/3f9UFfFU8
	zbUl0+SHc6I9X1c9NFHJQnz2diQ4qHxR+Ua68NilNWZ87LvvGveAhgyKbjbVKdT4qcD4G0XJxra
	MEXV5tOi/FHaD9R0ry6MFrJeGZbkEHaRJjIWEwZu/6fKebf4F4x0feyOht4ECW8mdUQRoaKi8g8
	0lST5CWsvTqAAJFhPS/8D7kXwXEUPnNnYOQwNzLvTvmA9yzLoIHks2LEs9mDThQop30AAWwHEjI
	NRtdb3EdqL5O+RHz8Kb81v94+KlYvmb5nOynTUmI12hajw9zoGcsFTIFOWyh1XYXTTymKFjJom4
	TI+jbfuOZXVjENIc1mqxr1Wz1Mbm8MWEiGL0q6r/tgbXjWA6fNOEnej0=
X-Received: by 2002:a17:90a:e7d0:b0:3b0:aaa3:ce8c with SMTP id 98e67ed59e1d1-3b41c8debe8mr34326863a91.14.1796094404888;
        Mon, 30 Nov 2026 19:06:44 -0800 (PST)
Received: from localhost ([153.61.198.246])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d97356sm57000078a91.13.2026.11.30.19.06.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 19:06:44 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 03:06:43 +0000
Message-Id: <DN92BUAQMX7H.3NKLFY0FRORT7@gmail.com>
Subject: Re: [PATCH bpf-next v2 00/13] bpf: Embed local storage values in
 the storage object
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Mykyta Yatsenko" <mykyta.yatsenko5@gmail.com>, <bpf@vger.kernel.org>,
 <andrii@kernel.org>, <daniel@iogearbox.net>, <kernel-team@meta.com>,
 <eddyz87@gmail.com>
Cc: "Mykyta Yatsenko" <yatsenko@meta.com>, <edumazet@kernel.org>,
 <ncardwell@google.com>, <kuniyu@google.com>, <martin.lau@linux.dev>,
 <netdev@vger.kernel.org>
In-Reply-To: <1f34507a-bca5-4c7a-83ad-19b9dd5b03ce@gmail.com>
References: <20261123-sls_f1-v2-0-76474de9b052@meta.com> <DN84Y298SZZL.3GHOLS9WYETHQ@gmail.com> <DN8A36W906WG.1BTUYRC2FIIR@gmail.com> <1f34507a-bca5-4c7a-83ad-19b9dd5b03ce@gmail.com>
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

On Mon, Nov 30, 2026 at 04:33 PM Mykyta Yatsenko <mykyta.yatsenko5@gmail.com> wrote:
> On my setup prefetch works faster as well. The only case where my series
> worked better was when value is absent, prefetch does not optimise that.
> Either way, I'm happy to move forward with the prefetch approach.

Interesting.
I explored couple ideas and the following looks the best to me...

Lets fill the slot at link time and refill it at unlink time.
Then a NULL slot means no value, and the lookup stops at the first load.
More than 16 maps share slots. These still walk the list.
Delete and map_free() do one walk under the lock instead.

Could you pls try it on top of the prefetch and send both if it helps?

It goes on bpf-next b7a509bd4470, with or without the prefetch diff.
I haven't built this one yet.

diff --git a/include/linux/bpf_local_storage.h b/include/linux/bpf_local_storage.h
index 6c643ac..4eaa76f 100644
--- a/include/linux/bpf_local_storage.h
+++ b/include/linux/bpf_local_storage.h
@@ -85,7 +85,8 @@ struct bpf_local_storage_elem {
 						 */
 	};
 	atomic_t state;
-	/* 4 bytes hole */
+	u16 cache_idx;		/* Copy of smap->cache_idx. smap can be NULL */
+	/* 2 bytes hole */
 	/* The data is stored in another cacheline to minimize
 	 * the number of cachelines access during a cache hit.
 	 */
@@ -164,10 +165,13 @@ bpf_local_storage_lookup(struct bpf_local_storage *local_storage,
 	/* Fast path (cache hit) */
 	sdata = rcu_dereference_check(local_storage->cache[smap->cache_idx],
 				      bpf_rcu_lock_held());
-	if (sdata && rcu_access_pointer(sdata->smap) == smap)
+	/* The slot is NULL only if no selem on the list has this cache_idx */
+	if (!sdata)
+		return NULL;
+	if (rcu_access_pointer(sdata->smap) == smap)
 		return sdata;
 
-	/* Slow path (cache miss) */
+	/* Slow path (another map has the slot) */
 	hlist_for_each_entry_rcu(selem, &local_storage->list, snode,
 				  rcu_read_lock_trace_held())
 		if (rcu_access_pointer(SDATA(selem)->smap) == smap)
diff --git a/kernel/bpf/bpf_local_storage.c b/kernel/bpf/bpf_local_storage.c
index b12fcec..6cff8ff 100644
--- a/kernel/bpf/bpf_local_storage.c
+++ b/kernel/bpf/bpf_local_storage.c
@@ -172,6 +172,20 @@ static void bpf_selem_free_list(struct hlist_head *list, bool reuse_now)
 		bpf_selem_free(selem, reuse_now);
 }
 
+/* Another sdata for the cache[] slot of @selem. local_storage->lock is held. */
+static struct bpf_local_storage_data *
+selem_cache_sibling(struct bpf_local_storage *local_storage,
+		    struct bpf_local_storage_elem *selem)
+{
+	struct bpf_local_storage_elem *pos;
+
+	hlist_for_each_entry(pos, &local_storage->list, snode)
+		if (pos != selem && pos->cache_idx == selem->cache_idx)
+			return SDATA(pos);
+
+	return NULL;
+}
+
 static void bpf_selem_unlink_storage_nolock_misc(struct bpf_local_storage_elem *selem,
 						 struct bpf_local_storage_map *smap,
 						 struct bpf_local_storage *local_storage,
@@ -182,7 +196,8 @@ static void bpf_selem_unlink_storage_nolock_misc(struct bpf_local_storage_elem *
 
 	if (rcu_access_pointer(local_storage->cache[smap->cache_idx]) ==
 	    SDATA(selem))
-		RCU_INIT_POINTER(local_storage->cache[smap->cache_idx], NULL);
+		rcu_assign_pointer(local_storage->cache[smap->cache_idx],
+				   selem_cache_sibling(local_storage, selem));
 
 	if (pin_owner && !refcount_inc_not_zero(&local_storage->owner_refcnt))
 		return;
@@ -236,8 +251,10 @@ void bpf_selem_link_storage_nolock(struct bpf_local_storage *local_storage,
 	smap = rcu_dereference_check(SDATA(selem)->smap, bpf_rcu_lock_held());
 	local_storage->mem_charge += smap->elem_size;
 
+	selem->cache_idx = smap->cache_idx;
 	RCU_INIT_POINTER(selem->local_storage, local_storage);
 	hlist_add_head_rcu(&selem->snode, &local_storage->list);
+	rcu_assign_pointer(local_storage->cache[smap->cache_idx], SDATA(selem));
 }
 
 /* Must be called with the owning local_storage->lock held. */
