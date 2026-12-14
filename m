Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277154;
	b=wg+MI5RHLCxLbxHNhZgz9S/J5kMb+Y4kk+GxplB+VulQlZWIG/+VWOJ5gEsZRYwgOwSi
	 hOqw04vTyLAU1aN09yIoYt7tUgJvX3sfN67FhCJasSigrn15BH0lSVyTd/aq2TXmJc3ti
	 nz9ffkxPrG3yydJDklp/2GQD7aSQ8Cuu5qoczGeaIRxnlw0A3p6+VLTbjhJYxFGDbhgx1
	 5GoIGdFEuoGnnyD1lQl3BGP7pgsoZ4nIPB0dxoIkPA/fxCDx9k7NNR8fIJB2BL/UMNr+l
	 SAuH0NO1rJj0NLlolOwT5InOCJ73av+o1auQPDCLx7ZCsaqgWct04LfsLKWxZTZoaig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277154;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=132ATOC3QDH8jyxj3eOjDdzsnuQagw9GG4vXuGYX9/s=;
	b=bpmrVo57cAS6uKxSuf4a5xL4tM9AouKHZWBENft0aEdpBs1O+M2g0er/6mdLHMiFhnOE
	 OiGIzSAznNMSePp4YowVojRhCAU2WdnvPm7GLekedPA6y+RXM6Hv09t2Usw4ozagj4d8L
	 IxB/ERZPjMYLJI5gWU2Sye+XmMjwBxI6dXAuxY5VnzDvlSmdzrY2sxWdCvM6FI9OndmXF
	 BuQU7w9WKsZ1Z1couI360CYRqEg9dZWRnlDAXh1teQrhPx5pxEdoZucApLqHJRMAu3ZM4
	 WRk3BqMKI/YPnv4ndmOAfKjUj6mXVWLbLlGhGUWicCxWBreLUzPv8eFF+r3EWZFBvFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bRIaY60h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67B43606A321
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 19:39:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bRIaY60h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CEFA1F01564;
	Mon, 14 Dec 2026 19:39:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797277154;
	bh=132ATOC3QDH8jyxj3eOjDdzsnuQagw9GG4vXuGYX9/s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bRIaY60h8RzBs7hPJl4b2LRDqxF7IA0jnSf4EOtaJoFy8tYOYOb7RWHQFOIzqEe5s
	 R7bqfRNLC0z1Wn+pxyGC3LzX5nzmwq8lA5WSPVKv5VdiXAKEFhAacv1GkAaH18PuRl
	 dLkbCTY12sfSAS7bPoo1ZXM99EFi+3gK4o2NFCfSWfd1uShEb2uSEp7GkEnpuJWaoZ
	 y7uRPGcSej9Uk5AbxB+9pRmKiGIAyoU1sWaZSxfceFQSysgvputQq4O5WnLkMWdd1a
	 y+FO8Q3blIUy9QcZTF1QbIgh5BN/dgXMHFJ/qMm2VUamkqdzS6DdKnojI62VQhKFwF
	 dKXSd5T/l/ffg==
Date: Mon, 14 Dec 2026 19:39:09 +0000
From: Simon Horman <horms@kernel.org>
To: zhuorao yang <alex000young@gmail.com>
Cc: netdev-bot+sashiko@kernel.org, jhs@mojatatu.com, jiri@resnulli.us,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, willemb@google.com, netdev@vger.kernel.org
Subject: Re: [PATCH net] net/sched: cls_u32: fix hnode UAF in u32_change
Message-ID: <20261214193909.GV192805@horms.kernel.org>
References: <20261201075058.64049-1-alex000young@gmail.com>
 <179637065896.3146.17927365221769258223@kernel.org>
 <6f11cb528311461d8509dc220a21a306@kernelpatch.local>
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
In-Reply-To: <6f11cb528311461d8509dc220a21a306@kernelpatch.local>

On Mon, Dec 07, 2026 at 02:59:36AM +0000, zhuorao yang wrote:
> Thank you for the review. The hnode reference is now taken before every path that can reach erridr and only for non-root hash tables.
> 
> From f1ced8382a5f220f9a9cc308124ba4b63d126650 Mon Sep 17 00:00:00 2001
> From: zhuorao yang <alex000young@gmail.com>
> Date: Mon, 7 Dec 2026 10:33:49 +0800
> Subject: [PATCH v2] net/sched: cls_u32: balance hnode reference in u32_change
> 
> u32_change() may drop RTNL while loading an action module. A non-root
> hash node can then be removed by a concurrent RTM_DELTFILTER, leaving
> the error cleanup with a stale pointer. Pin non-root hash nodes before
> any path that jumps to erridr, and drop the pin on both success and
> failure. Root hash nodes remain protected by their owning tcf_proto and
> cannot be removed through u32_delete().
> 
> Fixes: e7614370d6f0 ("net_sched: use idr to allocate u32 filter handles")
> Signed-off-by: zhuorao yang <alex000young@gmail.com>
> ---

Hi Zhuorao,

Thanks for the update.

Please:

* Resend v2 in a new thread so that it can be treated
  as such by patchwork and our CI.

* Target this patch at net (or net-next)

  Subject: [PATCH net v2] ...

* Include a changelog below the scissors ("---") describing
  the changes between v1 and v2. And ideally including a link to v1 on
  lore.kernel.org.

-- 
pw-bot: changes-requested
