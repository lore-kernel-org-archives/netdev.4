Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097586;
	b=12hYy2lPBS7cqqwMTpbs2Nk5nBQGmBt97EhUHYdcFlL0/WJTpJ3kxfrwGj88MoUf37xX
	 izNeSY2zigfsXZX8WOHEojDAP/KKPDGsW6z+N+c9XgT4w1a0xY5ZZ4WHU47D2VCqXxQtL
	 xRTE5aBwOCb/EThmJkqp7aCX0OcojVxk3SiyNPDtnVvIkNU0gnVeoOiUz9WgsMVdM/T5p
	 FuN/QHpUlxY/o5yNi9nPlWTTH3tE6W4kD4/30W0eQsU9QdK3YAeITeyoJBJK5E/WoRLrz
	 wVNV0LkYGvXiZoomct0aQxwHkR4ZlbV45h3YGBCbkxZGhpffCMOyv+kMFRi94aWbq1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097586;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=aYPtH1I/T8xHMBPQjA0VNHEnD7e71wVnmJfNGO93+pM=;
	b=YYjW/fsLSJE+9fo/xPr5KUB8maK+2qOlAN7gkK/583w9CMoF/l2IdTvhZh08psf8mZsI
	 N+AkZiM5fEDRggVYYLdG+vpLV5CZ57DV+IZvwOcyyTKds4n4oOWsdvlwRc1u3gVlPp8IL
	 Vxx0LkIdgl3jjvS/iQJCw9X4JQM3A7boingZWhYempbuHIu4OrKu+CCpppFgnpPeBStfS
	 1MZUmXbCFkZJgVIRwZ4D5NBI05OsfSv6JXF3y62aC7sCgmStpnGPZXat2UJj8IpxG+kkX
	 a2ddgd9AcU0abkTYROHBwQCXHjamYRIkFwwtZxIoqxU+HBjGeYg0WQCdwY00kkA5yRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ro0zcBLG;
	arc=none smtp.remote-ip=95.215.58.148
Received: from out-148.mta1.migadu.com (out-148.mta1.migadu.com [95.215.58.148])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09746606A31F
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 07:33:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09746606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ro0zcBLG
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Tx3gn/9+FeiRmXiyLZaejwbBDHKeawvtsNJuzBTrluA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798097583; v=1; x=1798702383;
 b=ro0zcBLGwUs9NetyJ4m+J7VNjJ4ONcfUg/SSczRar9DarALjq0P8a2PzoWG9dEKNQjf/tbq7
 OaZpwUj4/RODrvlNsmyIdOH8zZa3VFfnpvWiDMJKAF3UyhI8UZklItGeOzneyiJ7XfZKvxeh8LN
 HrrAAmmxMxBEL8E4an3kmDJc=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2a96fb4c525148bd;
	Thu, 24 Dec 2026 07:33:02 +0000
X-Mizu-Trace-ID: 2a96fb4c525148bd
X-Migadu-Flow: FLOW_OUT
Message-ID: <898775eb-0e4f-40e4-b7db-50d79963db13@linux.dev>
Date: Thu, 24 Dec 2026 16:32:52 +0900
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
Subject: Re: [PATCH net] net: kunit: align build_skb() sizes in
 gso_test_func()
To: Eric Biggers <ebiggers@kernel.org>
Cc: Simon Horman <horms@kernel.org>, Josef Bacik <josef@bacik.io>,
 linuxppc-dev@lists.ozlabs.org, netdev@vger.kernel.org,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 "David S . Miller" <davem@davemloft.net>
References: <20261224030047.407161-1-ebiggers@kernel.org>
From: Xuanqiang Luo <xuanqiang.luo@linux.dev>
In-Reply-To: <20261224030047.407161-1-ebiggers@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 2026/12/24 at 12:00 Eric Biggers wrote:
> gso_test_func() passes misaligned frag_size values to build_skb(), which
> places the skb_shared_info at a misaligned address.  This causes a crash
> in frag_list_non_uniform_sg on ppc64le due to a misaligned access fault
> when executing atomic_inc(&skb_shinfo(skb)->dataref).
> 
> Fix this by using SKB_HEAD_ALIGN() to compute the aligned frag_size
> needed for the data and struct skb_shared_info.
> 
> The two misaligned build_skb() calls were introduced by
> commit b3098d32ed6e ("net: add skb_segment kunit test") and
> commit 4688ecb1385f ("net: expand skb_segment unit test with frag_list
> coverage").  The crash was later exposed by
> commit 7d02a2b23764 ("net: test the skb layouts skb_segment() refuses").
> 
> Fixes: b3098d32ed6e ("net: add skb_segment kunit test")
> Fixes: 4688ecb1385f ("net: expand skb_segment unit test with frag_list coverage")
> Signed-off-by: Eric Biggers <ebiggers@kernel.org>
Reviewed-by: Xuanqiang Luo <luoxuanqiang@kylinos.cn>

Thanks!
Xuanqiang
