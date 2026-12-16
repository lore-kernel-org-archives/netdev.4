Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403049;
	b=l/+MWuoj8Xr/Pig9l5By6OOW7EMD19SrrBvZellmeH4ujoyxV+r7FAXFn6EpLeWA9LcR
	 nEP/V6X2+8e/nppZU3w4z4aQdvdBfWkRE5cBFw0364HgVEbe85SbNfMXHf2kLzoVxU0Pf
	 mm+YJKJeHjanfTD16uzwmRqaz5bMl+KfJ8uMJrLu/Ox/d5sYheS7VZm9RistonN60qnx8
	 ldT6hWLpD2rnSByQxpLoPxB/wBcKkjT7xW2JoUMUCCla3xiQG5voIux2V6x4Rjs0s7cOC
	 J7kg68SnzK8w8n+wGpGjsFbOs1r4kaCQ5lrbQ/z7d2w991U0xC+ymvegGfTlxiBZfMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403049;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=3IzY0OP3WsX7mPT1Oh7kVjy+YKbzW9TXYxvFiYFUWoQ=;
	b=HV7jnSIxkGeYEh1fdx5RWReOCsCzguZvaOVfVILcMxtgorrT03gu4b+gnmzgMLFJee75
	 +EtnvdibPVy+8Af8+6/0aPhpxj3BoyGn7+fmqyPYQoG0bdgtbPI3y8bD9RCdkcOHprFY0
	 URNLawNGcx6aVawslpHCBEnUF/rbuKylwf1uDHuzFgVYRY5RE9vh3zWzkrbTuVWmp4FCi
	 QqrlUB0BTaBRrMe3lYiNVKJNrfeuVyN7CCC+5C2clB+4W+R2oRVxIuSPdCFkFABhGuz+5
	 FdQU1rH6w+R3O+sTZ5iwXUHfHbFnvYFtvayJrwSaZYKrbYL5z4aWzE+RPwjVRmqhrGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bnK/LFLS";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBD61606A32E
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 06:37:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bnK/LFLS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BEB61F01565;
	Wed, 16 Dec 2026 06:37:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797403048;
	bh=3IzY0OP3WsX7mPT1Oh7kVjy+YKbzW9TXYxvFiYFUWoQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=bnK/LFLSgyy9Pd36GdEA89xnQUGG59vzv/4dXtPYM1I10EP88xKpqiO6ozMgO5suB
	 vkgZSQPrWNU8zTcA/STYlkyx+fMC95r7IoHhMdU71Jmk/GXl6Gzfy/moDDqCPWZ2eN
	 L2IU9vXEBfAtIlgv+VowuwDO1WX+9ZYDmHwp+QJEP3vqvM38Xv2uO1xu/M1fZ0X57n
	 CcHL7UqrjVFhVz2PYz0DcRhKYiCvJYuwkLHsdygOj+f6fKiN/PodExbtp8ocITcUdn
	 GhUCPT7gUHKcSH88emfNvVuODYslgERYhhODRvUTJs5h3yVMcktYUoZYMj7FpX9ehA
	 xJIZU3DJSS4kg==
Subject: Re: [PATCH net-next v11 09/14] net: ethernet: cortina: Recycle
 claimed free queue pages
From: netdev-bot+sashiko@kernel.org
To: linusw@kernel.org
Cc: ulli.kroll@googlemail.com, willemb@google.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 mirq-linux@rere.qmqm.pl, mhun512@gmail.com, edumazet@kernel.org,
 netdev@vger.kernel.org
Date: Wed, 16 Dec 2026 06:37:27 +0000
Message-ID: <179740304769.3136.8810075831105163948@kernel.org>
In-Reply-To: <20261213-gemini-ethernet-fixes-3-v11-9-ecc01681f695@kernel.org>
References: <20261213-gemini-ethernet-fixes-3-v11-9-ecc01681f695@kernel.org>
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

- [Low] The commit message for "Recycle claimed free queue pages" gives
  only a performance reason for the patch, and no numbers.

--

net: ethernet: cortina: Recycle claimed free queue pages

After all fragments of a free queue page have been claimed, this patch
keeps the page's base reference and streaming DMA mapping. It tracks
those slots in a new recycle bitmap. During refill, a retained page whose
refcount is back to one, and which is not pfmemalloc, is synced for the
device and posted again; any other retained page is unmapped and
released, and geth_fill_freeq() gains -EAGAIN retry paths for this.

> The preceding "Preserve in-flight free queue pages" fix releases each
> mapping after its last descriptor is claimed. Refilling therefore
> allocates and maps a fresh page at line rate even after the network stack
> has released all references to an old page.

[Severity: Low]
The only reason given for this patch is avoiding page allocation and
mapping at line rate. No measurements are included. Is this patch meant to
be a fix or an optimization?

Two earlier patches in the series tell backporters to take it. "Correct
free queue DMA mappings" says:

    Backport this change together
    with that patch, "Preserve in-flight free queue pages" and "Recycle
    claimed free queue pages", which complete the mapping lifetime and DMA
    synchronization fixes.

"Preserve in-flight free queue pages" says:

    The following "Recycle claimed free queue pages" patch restores
    recycling independently of queue position. Backport both changes
    together with their prerequisites, ...

After "Preserve in-flight free queue pages", the page lifetime already
seems to be complete. geth_freeq_claim() unmaps the page and drops the
base reference when the last fragment is claimed:

	if (!--gpage->fragments) {
		slot = gpage - geth->freeq_pages;
		dma_unmap_single_attrs(geth->dev, page_mapping, PAGE_SIZE,
				       DMA_FROM_DEVICE,
				       DMA_ATTR_SKIP_CPU_SYNC);
		gpage->page = NULL;
		gpage->mapping = 0;
		__clear_bit(slot, geth->freeq_page_bitmap);
		put_page(page);
	}

The only DMA sync this patch adds is in geth_freeq_post_page() on the
recycle path:

	if (recycle)
		dma_sync_single_for_device(geth->dev, page_mapping, PAGE_SIZE,
					   DMA_FROM_DEVICE);

That call is only needed because this patch now keeps the streaming
mapping alive after the CPU has claimed the fragments. Does it complete any
earlier DMA synchronization fix, as the "Correct free queue DMA mappings"
message suggests?

As a result, the second bitmap, freeq_recycle_pending, the shared cursor
and the -EAGAIN retry paths in geth_fill_freeq() would go to stable as
part of a fix, with no defect stated.

One possible reason for stable is that the old driver reused pages by
queue position, so not recycling could be a performance regression. Could
this commit message say what goes wrong in stable without this patch, and
include some numbers?

Or could the backport notes in "Correct free queue DMA mappings" and
"Preserve in-flight free queue pages" be changed so this patch is not
listed as completing the lifetime and DMA sync fixes?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213-gemini-ethernet-fixes-3-v11-0-ecc01681f695%40kernel.org
