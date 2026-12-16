Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797464419;
	b=Ahz8F5NeaUxCMP6fUFj53OUgTR3Z9/qeoTUHFk/h97/k6iJsZdasJ7srAcVt+Rd3CSRk
	 fHvCiM/6t1nvMwQUYQVicN405X2AE/1fwDp8xGBXpWBuo1j/kyDKeGQPK18EuKbSQ0INH
	 RhvcdYTc+uE/HzQBZ5t7LHkN3jUY45TSRVJoQn3O2Zz0vwEMyvVySq2In/N0o+mxg0yfi
	 7QaTvkzgN0RTdmgSdstm5NU7yKQt48cc8TDAMbS61qbocoGGYZMrzo0zupRaoyhJu2Y55
	 oOfEmlX2mweNv6xrEp8aZJqlcz464IgChjgmDceD5m2prsTOs1GFb/iT3dktNL3mI3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797464419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5NY3COGz3slk9p0EWDD7JD+tLOkKwhQXc3tgdKQDw3w=;
	b=yij6hEYbPh1W2xwLabMpPVSk+l1JLF8ds8f9lr9NjMwtEFkoEzFxjpA4zYcwaLztC7jC
	 HaGpY8cxgv07P3KKkqNbbBCGKSVNrHA746ffSMWnFdqBTmVM/a5BWPm2sNke2o2VGJDVX
	 XWpwdeg5QWnG/wE3o+7A2uLCG/ZcLm/DhxyKX58NCIZ824Dweo84XE6jC9jFVMOCEa82B
	 0AmeNkI4f6ibn4AyvE3Y3Zwt1SdOl1oBZoE4Ha/IEZdY6RaFutEwbruS3HJADSbBXEGzY
	 JTSiEbnLb9vbrrZkhU631QnkB5DAkW9yYnFiFSGaFST3EF9fdeU8lbvHXo4FWhOUbQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=Mb6KPFq5;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B024606A321
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 23:40:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B024606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=Mb6KPFq5
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6c507d540a1so152925a12.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 15:40:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1797464417; x=1798069217; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5NY3COGz3slk9p0EWDD7JD+tLOkKwhQXc3tgdKQDw3w=;
        b=Mb6KPFq5eoiHn/TMK/1fpwj0qK8R8UQfENtWmQkNrtl4jvQSCO9IOYHkVlTYoRpJa7
         zaaJbqU2rPhh66IlR/WYjEAMKeUDFWE+UgvcIIBaBhiCLmUJlMr93d/sqLPbkzgDh1EH
         UUDHi/Lca+NdoRVh8Y6mkCsWI5atN5/63TKXKILU2N2L7cC7WWaCzsyl6Lx4hec8kkUc
         rYO1/Ck6CYaeBQZ96Rf15Ct3e1DGM6JJesyrYIVHdv1x6LDevqTebFISKgq6BkSpX517
         Vi1g00RBaw2TChK1yQEhn8T1K0lfISLAXYgHpwo+uQDYozEMVAqx0QOQECW0iU0aDpDY
         URoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797464417; x=1798069217;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5NY3COGz3slk9p0EWDD7JD+tLOkKwhQXc3tgdKQDw3w=;
        b=OOi10RiTpP4l9DqD6qpiFvCt9DTOzIHp4NVgYB9ra+tv4PKlhFAYmbiHqabHeauamX
         8TIIEvIwrnsOKSDHNUC9zYVyA5H8DXUcakBzeM2X3J95UfEyFuDRgQlnMlZwr6E/o5I8
         JHKUjcAbTJVm0EUSbF5r/zSCOJcwVp5YPqrkH/WQA7p/AptOb96duviSKzCr8YAIR5O/
         yTF+xsLjmFoms8q2p9a1os4yG4wOnZa7Ik/yWOyNjhZjxENHhdhkQts8Tkh/f2G9GrJj
         SiV9PwdT9PTai6Ibf4jKuCQlWGj0vEaK0VkkAhHn5m27O1lh7HJ6WGOW7QybPA7RIvmj
         LcPg==
X-Gm-Message-State: AB4q+uFfo4oK3mN5itvrlwHA826rhampI8RJcHOZRvxCk0yVNDY9Ncmm
	PtVjuOWlW/cwlwTqT4o0ho+ezsg/h+mcbP+XswlqHWojP8XOsuXpL0obtJiS3gtUGs/e89K8+uN
	Ba5SODVA=
X-Gm-Gg: AZFdTZdHLVEbln06UoGwWSVXF41+FwedFzqivb7jJGtLIE/HOOV1p6joMDsbyIHipq1
	Y694hd8s7hI4Z+TX09Rk4wv/dXauyhss/LScaje46K7e1CWslWeIWY0QtDLKmBIiuzYWGjGLb22
	t1TuJ/psbnEBCHGm2iLD4+ot1ELiSEh7b/KaM4oyN4Umj4jgj4RzsWoLRJT7k0BrgUIaqqXJxQz
	hQJhuYm51kH8F54KjugW3+98FBouH2W5tSFuBnS80c+SFKh30MKu2S7nFauif15En8PNnxL9LZG
	wNXOFU1HGgczk9kU0ZwO+V0NJQF54ZTe6YTXGguce37dajzYhh+mHwA1Mh4Mm8PzT5iG5+zQfYE
	YMNYd4g6Q4hCGFHmTJHQ7CAMF/xmwkSZVTxh4BgHPqGScT+5A38oVK98vaDx4JY7rTqw0ifT/Dq
	LGwR6d6k9LJqrCxWCHgjftMz25oqTzYqftKbciFPnSZ52IKT5pFS5U1PssrrxCbsNBJ4BANSTAV
	AjJeJASWMIsmCr9Inj9AqlJuOt1GfNjeAGTflP7dIM1Y494XXPF7loBT4SXo2oNiGXm+a5xd1Lr
	mTj3P0rBXCRwcy7Obp6nDEdW/jSOBQVuSHaQvGAzwvZLtVXzEZNc49qrcv+QvQfLn8zs
X-Received: by 2002:a05:6402:270a:b0:6bb:d5d7:8c50 with SMTP id 4fb4d7f45d1cf-6cb35866284mr68299a12.7.1797464417594;
        Wed, 16 Dec 2026 15:40:17 -0800 (PST)
Received: from L9JK9NPFH9 ([2a09:bac6:37ad:1e5a::306:a])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b28675sm2215923a12.20.2026.12.16.15.40.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 15:40:17 -0800 (PST)
From: Tianyi Gao <tianyi@cloudflare.com>
To: netdev@vger.kernel.org,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Willem de Bruijn <willemb@google.com>
Cc: "David S. Miller" <davem@davemloft.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Simon Horman <horms@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	Shuah Khan <shuah@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	Slawomir Stepien <sst@poczta.fm>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	Jakub Sitnicki <jakub@cloudflare.com>,
	kernel-team@cloudflare.com,
	Tianyi Gao <tianyi.gao@linux.dev>,
	Tianyi Gao <tianyi@cloudflare.com>
Subject: [RFC PATCH net-next 1/4] net: keep skb_shared_info aligned in skb_pp_cow_data()
Date: Wed, 16 Dec 2026 23:40:05 +0000
Message-ID: <b40aa9b7afa24b6aeadf1dedd2db890aabac7ea7.1797463846.git.tianyi@cloudflare.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1797463846.git.tianyi@cloudflare.com>
References: <cover.1797463846.git.tianyi@cloudflare.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

napi_build_skb() puts skb_shared_info at the end of the buffer, so it
sits at data + truesize minus the aligned size of skb_shared_info. The
buffer from page_pool starts aligned, so skb_shared_info is aligned
only if truesize is a multiple of SMP_CACHE_BYTES.

skb_pp_cow_data() sets truesize to SKB_HEAD_ALIGN(size) + headroom.
page_pool aligns the start of each fragment, but not its truesize. So
truesize is a multiple of SMP_CACHE_BYTES only if headroom is one. All
callers pass XDP_PACKET_HEADROOM, which is a multiple of
SMP_CACHE_BYTES, so skb_shared_info is aligned today.

A following veth patch passes the headroom that an XDP program left.
After bpf_xdp_adjust_head(ctx, -14), this headroom is 242 bytes, and
skb_shared_info is no longer aligned.

Align size + headroom together instead. For XDP_PACKET_HEADROOM, the
truesize does not change. The truesize also stays within PAGE_SIZE,
because max_head_size already keeps size + headroom within
SKB_WITH_OVERHEAD(PAGE_SIZE), which is a multiple of SMP_CACHE_BYTES.

Signed-off-by: Tianyi Gao <tianyi@cloudflare.com>
---
 net/core/skbuff.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 07405863676a..0f54e2b6066f 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -975,7 +975,7 @@ int skb_pp_cow_data(struct page_pool *pool, struct sk_buff **pskb,
 		return -ENOMEM;
 
 	size = min_t(u32, skb->len, max_head_size);
-	truesize = SKB_HEAD_ALIGN(size) + headroom;
+	truesize = SKB_HEAD_ALIGN(size + headroom);
 	data = page_pool_dev_alloc_va(pool, &truesize);
 	if (!data)
 		return -ENOMEM;
-- 
2.56.0

