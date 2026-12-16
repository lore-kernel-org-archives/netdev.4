Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403044;
	b=U+QtjU3V4d6Nm/f/vWjMoYNHdxwWWk1M9sZL0oWnzRmLHa9LYQGAmItxYlmDWDjRkRqC
	 jB/g6EAaYpTzt/q1klwX0Zmd5WbJBYhGNnYE6TpOjwPaw7LmvB/vSE863uTplSd6cZeEi
	 kXBjvwWZbGQhSxx+QYPksfeULlvVE0Un9mewbPDQ7ZcOfRjmUQEJqQhVTeqtiQwL7KVhR
	 LHIUB3u07OUJXJ+Q5Ur7dKIJNPmErq7fadqktg7Vs27UF1Y0+NJKbz/P9c0HSLE1dAbKs
	 D9wM9MYQdQF8ill1yJ74YOkG3NFXBIPj+o7/CnjvN4MVFTOUpj8dec4HvdUVi13GciQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403044;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=odZc4CiulcWUKNqzyMik7nMM+Xu61NAvLjbTiwqCjyY=;
	b=K5kyaLxlfpzKp2vX5FtrUjayQGTyQEHnqwqZYKy3K2O2o4jNzYPjo+yrg5JFdfW5jSuV
	 RDtJBHXF5YsnJPcTBBfrrEqXBY0G26DLvekOUScQFQ0PMET+kiP4+tkrLToHmtVBwrit6
	 AHWCtjfl+rTOyfqnkjcFSp3no84OtjgLB+PfgI/rCrbCMnUmu+3tEh5lHZUtQES+b8Tws
	 j95gOkCH9b3ULuSRwJTXPl09GJ0gPehLQvOfq/eUB/jf7BTyGj+pQJDyiCVY91DN4XUh2
	 EFJQVdQw/ljASctIwWQuFjna63JQGPw2psdS+VZHFdnB3PxtnC/oH/JLmJtKd7JqrUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xd3f7J0t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B958606A324
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 06:37:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xd3f7J0t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DF261F01562;
	Wed, 16 Dec 2026 06:37:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797403043;
	bh=odZc4CiulcWUKNqzyMik7nMM+Xu61NAvLjbTiwqCjyY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Xd3f7J0tAGPDpQBjQsFJTENis8rgwnl4ze4dmpH8qw0mVBHnCxFsuWoapOCGf1gqI
	 /wCgkXtBbrB9IenadS79g0lD4UhMt0OVVGLFrDYcW5rt4Mrm4DgT+T4yXAqz9CjaUl
	 sUIn/JyLlrl6c3HJK+6qfnlEVLvmoymD4X57EV/z72e4OMyRHzFlzCtXdfhzJHhjmV
	 GL6Sc9SBu/BfzgI3gzup5NA/KGujUSs/3cDFP6KdaKhEnHpZY+pzEZv/s8eOd834pC
	 dRNPnJBEJvvWRtUwg6zI04Edfn1zoFEV+XE6MsyMVcYM6jnV2+CqSTfBBu3F9FP2vY
	 GmbaDjuCuVsNg==
Subject: Re: [PATCH net-next v11 04/14] net: ethernet: cortina: Normalize free
 queue pointers on rebuild
From: netdev-bot+sashiko@kernel.org
To: linusw@kernel.org
Cc: ulli.kroll@googlemail.com, willemb@google.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 mirq-linux@rere.qmqm.pl, mhun512@gmail.com, edumazet@kernel.org,
 netdev@vger.kernel.org
Date: Wed, 16 Dec 2026 06:37:22 +0000
Message-ID: <179740304259.3136.15870181368383777718@kernel.org>
In-Reply-To: <20261213-gemini-ethernet-fixes-3-v11-4-ecc01681f695@kernel.org>
References: <20261213-gemini-ethernet-fixes-3-v11-4-ecc01681f695@kernel.org>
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

- [Low] The commit fixes a real out-of-bounds index but has no Fixes: tag
  and no Cc: stable.

--

net: ethernet: cortina: Normalize free queue pointers on rebuild

This patch masks the software free queue page index to the active queue
order in geth_fill_freeq(). It also keeps the rebuilt free queue ring large
enough to contain the retained hardware read pointer. Before the ring is
filled, the software write pointer is initialized from that read pointer.

> diff --git a/drivers/net/ethernet/cortina/gemini.c b/drivers/net/ethernet/cortina/gemini.c
> index 895a1adb5d802..27fd7bceff8a1 100644
> --- a/drivers/net/ethernet/cortina/gemini.c
> +++ b/drivers/net/ethernet/cortina/gemini.c
> @@ -920,6 +920,7 @@ static unsigned int geth_fill_freeq(struct gemini_ethernet *geth, bool refill)
>  
>  	rw.bits32 = readl(geth->base + GLOBAL_SWFQ_RWPTR_REG);
>  	pn = (refill ? rw.bits.wptr : rw.bits.rptr) >> fpp_order;
> +	pn &= m_pn;

[Severity: Low]
Should this patch carry a Fixes: tag, and possibly Cc: stable?

The unmasked index being fixed here comes from the original driver commit.
git blame on the parent commit attributes this line to 4d5ae32f5e1e ("net:
ethernet: Add a driver for Gemini gigabit ethernet"):

	pn = (refill ? rw.bits.wptr : rw.bits.rptr) >> fpp_order;

After ethtool -G rx shrinks the shared free queue, this path can index
geth->freeq_pages[] past the new page table:

geth_setup_freeq()->geth_fill_freeq(geth, false)

The commit message talks about backporting explicitly. It says the later
patches "Preserve in-flight free queue pages" and "Separate RX buffer
capacity from free queue size" are "required companions when backporting
this series".

Without Fixes: tags pointing at 4d5ae32f5e1e, could stable tooling pick
this patch alone? That would bring in the intermediate limitations the
message describes, namely the odd retained rptr page lifetime issue and the
roughly 64 MiB RX page requirement, without the companion patches that
address them.

Would it make sense to add Fixes: tags to this patch and its companions?

>  	epn = (rw.bits.rptr >> fpp_order) - 1;
>  	epn &= m_pn;
>  

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213-gemini-ethernet-fixes-3-v11-0-ecc01681f695%40kernel.org
