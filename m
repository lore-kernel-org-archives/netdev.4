Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727434;
	b=LDhRdJNFE20eWk//Ec6G17WWqz7qwrqXOTHBQmKgSQZQC+wohO+tNt7K2YdbiJ5ObNC7
	 NDNYPtXk55ggz0aNH14HW/jfQTj5VOHsRvnI5kdKETq4SlP2RCJziI0ctyT5iuRqcLKMG
	 WBYXGFDz5m1dkAunDD99PoZh31U/al6FkzxljnXKX9EhQwuD3Jw6DOrMYBRLs4JSvnx3H
	 q2VyO4EnHvp/7HmXUKG8mEgf1lGZNT1+ZENuRDVRexN0/i40mhK0tXjaGBOQzAJF67SWw
	 NASgzsvMKIbjAeUaEHXFtqu23dn4EFIT4Emyos3djw/XZ4mVULdiaDtRzY7VyxnBd0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727434;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=8YjMEl1paS0SQfT1TTo9wLqu88ShyhXnfYvJypblTyw=;
	b=xxpeXvtc7DRTtxnDpSEFmdH9hpY/98t1w8OSwjxe1Bo5l/xGzcXFhyqVona8OP1aG2rA
	 X44+DIFFC5DVtuJhTnk5QM1NWQkyUo+XmJgYaJkwSLMmFWULrpF6/0/N3gjXVaLk6dduY
	 wPylFduJs2QDN/hSkad9hcNL6KR8nQZDZowEXTEF8DmvN/ddFAgiPguF1z6TXkjQpoLX5
	 lj6YybP54i8SFB66Dr4JmPRMLZL6H8KET4abl7j8i6wfQ56hq4pDRgcEpfPVWqsItzVT0
	 IF5iy+4THxqtlsgap45HQXyZm+6IxDG7Mmglv4N2zU2IgwR4c/AexiMDseAGee9ksOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VL+zDmHy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC2BB606A334
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:43:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VL+zDmHy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C80C1F000DA;
	Sun, 20 Dec 2026 00:43:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727434;
	bh=8YjMEl1paS0SQfT1TTo9wLqu88ShyhXnfYvJypblTyw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=VL+zDmHyeDY5YMVcTS2rWDgXeUYHfH6CTBlye2vHTLBdSMxlWN6rE8q0uHwDIh2QS
	 C1+POM8XZQXZsGRqDx6v3xfA513bqgaqiwKiYrGakpyVElaxaPZll2vaMl1q9GgG89
	 fsGr2c0m2BOzOGTI5yemfao9d9M1NgUKeMzt/MAUos5SabTdkqKvQt35E0ASoRyipc
	 kj+klycQNmE1+RRx64dOgqqHOgkADpDGdhfMWoKufICa065VnOblXa0THDhAQHA1DF
	 sz3Lwvuch/gA2rEicGPeVoYdsGsucF4ods7YXtz97rv1JBGZ25ereCFlwAs2gXfhWG
	 i3taXT3yx1AYw==
Subject: Re: [PATCH net-next v12 05/14] net: ethernet: cortina: Correct free
 queue DMA mappings
From: netdev-bot+sashiko@kernel.org
To: linusw@kernel.org
Cc: ulli.kroll@googlemail.com, willemb@google.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 mirq-linux@rere.qmqm.pl, mhun512@gmail.com, edumazet@kernel.org,
 netdev@vger.kernel.org
Date: Sun, 20 Dec 2026 00:43:53 +0000
Message-ID: <179772743371.3147.2166936510365042743@kernel.org>
In-Reply-To: <20261217-gemini-ethernet-fixes-3-v12-5-5734fa072481@kernel.org>
References: <20261217-gemini-ethernet-fixes-3-v12-5-5734fa072481@kernel.org>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] net: cortina: sleeping freeq_lock in u64_stats_update_begin() on
  PREEMPT_RT
- [Low] The commit message of "net: ethernet: cortina: Correct free queue
  DMA mappings" asks for a backport ("Backport this change together with…

--

net: ethernet: cortina: Correct free queue DMA mappings

The patch keeps the free queue page DMA base separate from the fragment
iterator and drops the invalid unmap in the replacement path. It also
replaces the PAGE_SIZE-offset lookup with geth_freeq_lookup(), which takes
the free queue lock and works out the fragment offset from the saved DMA
base. Mappings that do not fit in the 32-bit hardware descriptors are now
rejected.

> The locked linear scan is temporary: the following "Index free queue
> fragments with XArray" patch removes it. Backport this change together
> with that patch, "Preserve in-flight free queue pages" and "Recycle
> claimed free queue pages", which complete the mapping lifetime and DMA
> synchronization fixes.
>
> Signed-off-by: Linus Walleij <linusw@kernel.org>

[Severity: Low]
The commit message asks for a backport. Should it also carry a Fixes: tag
and a Cc: stable@vger.kernel.org tag?

The lines this patch removes all come from the original driver commit:

  4d5ae32f5e1e ("net: ethernet: Add a driver for Gemini gigabit ethernet")

Those lines are in geth_freeq_alloc_map_page(), gmac_get_queue_page(),
geth_setup_freeq() and geth_cleanup_freeq():

  - the advanced mapping iterator stored in gpage->mapping
  - the replacement path reading
    freeq_ring[pn << fpp_order].word2.buf_adr after it was overwritten,
    then unmapping the new buffer with frag_len
  - the "mapping + PAGE_SIZE" lookup key, which stops matching once a page
    is replaced

So something like this would seem to apply:

  Fixes: 4d5ae32f5e1e ("net: ethernet: Add a driver for Gemini gigabit ethernet")

The companion patches are only named by subject, and none of the patches in
the series has a Fixes: tag. Could stable tooling pick this patch without
them?

On its own, this patch leaves the in-flight fragments of replaced pages
unresolvable and leaked, and it adds no DMA sync. The later patches in the
series fix that. Would it help to state the dependency in a form the stable
process can act on?

[ ... ]

> diff --git a/drivers/net/ethernet/cortina/gemini.c b/drivers/net/ethernet/cortina/gemini.c
> --- a/drivers/net/ethernet/cortina/gemini.c
> +++ b/drivers/net/ethernet/cortina/gemini.c
> @@ -760,32 +760,43 @@ static int gmac_setup_rxq(struct net_device *netdev)
>  	return 0;
>  }
>  
> -static struct gmac_queue_page *
> -gmac_get_queue_page(struct gemini_ethernet *geth,
> -		    struct gemini_ethernet_port *port,
> -		    dma_addr_t addr)
> +static struct page *geth_freeq_lookup(struct gemini_ethernet *geth,
> +				      dma_addr_t mapping,
> +				      unsigned int *page_offs)
>  {
> +	unsigned int frag_len = 1 << geth->freeq_frag_order;
>  	struct gmac_queue_page *gpage;
> -	dma_addr_t mapping;
> +	unsigned long flags;
> +	dma_addr_t page_mapping;
> +	struct page *page = NULL;
>  	int i;
>  
> -	/* Only look for even pages */
> -	mapping = addr & PAGE_MASK;
> -
> +	spin_lock_irqsave(&geth->freeq_lock, flags);
>  	if (!geth->freeq_pages) {
>  		dev_err_ratelimited(geth->dev,
>  				    "try to get page with no page list\n");
> -		return NULL;
> +		goto unlock;
>  	}
>  
>  	/* Look up a ring buffer page from virtual mapping */
>  	for (i = 0; i < geth->num_freeq_pages; i++) {
>  		gpage = &geth->freeq_pages[i];
> -		if (gpage->mapping == mapping)
> -			return gpage;
> +		if (!gpage->page || mapping < gpage->mapping)
> +			continue;
> +
> +		page_mapping = gpage->mapping;
> +		if (mapping - page_mapping > PAGE_SIZE - frag_len ||
> +		    ((mapping - page_mapping) & (frag_len - 1)))
> +			continue;
> +
> +		page = gpage->page;
> +		*page_offs = mapping - page_mapping;
> +		break;
>  	}
>  
> -	return NULL;
> +unlock:
> +	spin_unlock_irqrestore(&geth->freeq_lock, flags);
> +	return page;
>  }
>  
>  static void gmac_cleanup_rxq(struct net_device *netdev)

[Severity: High]
On 32-bit PREEMPT_RT, which ARM Gemini can be built with, does this
new lock end up being taken with preemption disabled?

gmac_napi_poll() calls u64_stats_update_begin(&port->rx_stats_syncp)
before it calls gmac_rx(). It only calls u64_stats_update_end() after
gmac_rx() returns. On 32-bit, __u64_stats_update_begin() calls
preempt_disable_nested(), and under PREEMPT_RT that is a real
preempt_disable(). The whole RX loop therefore runs non-preemptible.

Before this patch gmac_get_queue_page() was a lockless scan. Now
gmac_rx() calls geth_freeq_lookup() for every RX descriptor, and
geth_freeq_lookup() takes geth->freeq_lock with spin_lock_irqsave().
On PREEMPT_RT, freeq_lock is a sleeping rtmutex-based lock. That
means:

  - rt_spin_lock() will trigger the sleeping-in-atomic check in
    rtlock_might_resched() on every received packet
  - it can really block when the lock is contended, for example by
    geth_fill_freeq() running from gemini_port_irq_thread(), or by
    the other port's NAPI poll

The broad u64_stats section around gmac_rx() was there before this
patch. However, this is the first patch that puts a sleeping lock
inside it. The later XArray patch keeps the same pattern through
geth_freeq_claim(), so it is still present at the end of the series.

Could the u64_stats_update_begin()/end() section be narrowed so it
covers only the rx counter updates in gmac_rx() and
port->rx_napi_exits, rather than the whole gmac_rx() call? If so,
should that change come earlier in the series than this patch, so
the lookup is never called inside the preempt-disabled region?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217-gemini-ethernet-fixes-3-v12-0-5734fa072481%40kernel.org
