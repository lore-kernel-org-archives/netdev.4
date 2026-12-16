Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403047;
	b=lS1WC3aJLrQuodVSWApOpO12v/wDXSfRpq6yGwyd8X7IIQChN8bBPhwFA2CHgbX9aFpv
	 FveBq648YmfaNBXxkYJ3VnRHzBniVAloOY7L3F6Dg9Npq7g1y7sWZKyFBgWBDRiEyN/Wr
	 GTrhYzuYlmcQITZC0rlpnmNjLg50+PmU/SR0RA1RROhtXDpQYsKAWpTjcxQkvAHRstU2K
	 CnClNMuAc0C3+ijMq++5uOFRkNRLHeAvyat8uwsJ8BlJlLmmxjX7f/jtsjSl+LDFNa5jR
	 uW/TYVdZH1hwFNII6/IeRBL+Z25OThWLejTbn/+YC5S5yQ3YVn/Xxf7qmyEtOD/9g4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403047;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=plAFOLE0xraqWTombgwLsthT43ZixU8UCvrfXFtmna0=;
	b=en7eD6vChHAw9250Aaa+dA2oevLV2M/EJHCh1nVX9+MaJ90HwoWujjeOSv8a9+VwEQZC
	 fmQJt+yE4MCfos7HPg41mB4bHwSzc5Fi9iNpkOvWnlBzWY4P/u3n/BiDvzFNabUWb1gWA
	 y07K7O8K/4vjS0C7E82LaqRYR6OWcN7KugpOaoS5uCR/9+YJhM4pfItdLohPYT3xOgy77
	 Ggbfuy4S1zfmn1CVsxrzKvSWQtAb1DES5vtQIpudmdwJSviAMRhHr6dKKjgFKhXFh1oUV
	 gN4azBkjRkPv0XfEiME2SN5+QY/m/z3eAp32eV5mRdNj5B5dshiqyf9Gje2gigQhd9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fjN/ATot";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7746606A324
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 06:37:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fjN/ATot
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDF461F00936;
	Wed, 16 Dec 2026 06:37:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797403047;
	bh=plAFOLE0xraqWTombgwLsthT43ZixU8UCvrfXFtmna0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=fjN/ATotwQDG6vL0Bnp3VjPSHFhGMZrUPodngecHS6HTzMTK9vGeYkHh92nfrc4Z4
	 eeA0IxO/zML8YrWvnqyk995xOqv+Il7MB3tWJzpR6mY3BfCLggqG/wRxfvpOkdFq47
	 Glw9dGGuESPTSE5OW2X40zUynyVXy982VbEKsC48AJx3npApsArg8VQ+wd2N4AA5Dr
	 DizoYCLrTea2Lo21mzK1CQex1UtaCuymRzdINfo6xK4yK/Uz1xNs/Zmxg5rRm9bmCc
	 /TquBICG0ap4Sdb3KENs7m0oSU3inQAUn/PnJz7qwobb9+TG3BUix4UYr9DYDa9YX6
	 mibFmEizlnwOQ==
Subject: Re: [PATCH net-next v11 07/14] net: ethernet: cortina: Preserve
 in-flight free queue pages
From: netdev-bot+sashiko@kernel.org
To: linusw@kernel.org
Cc: ulli.kroll@googlemail.com, willemb@google.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 mirq-linux@rere.qmqm.pl, mhun512@gmail.com, edumazet@kernel.org,
 netdev@vger.kernel.org
Date: Wed, 16 Dec 2026 06:37:26 +0000
Message-ID: <179740304644.3136.16566074812196742785@kernel.org>
In-Reply-To: <20261213-gemini-ethernet-fixes-3-v11-7-ecc01681f695@kernel.org>
References: <20261213-gemini-ethernet-fixes-3-v11-7-ecc01681f695@kernel.org>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] geth_resize_freeq() now tears down and rebuilds the shared
  free queue when both ports are idle, even if the hardware geometry has…
- [Medium] Page metadata slots are now a finite pool, sized as ring pages
  + 2^rxq0 + 2^rxq1.
- [Low] The commit fixes a user-visible RX failure that dates back to the
  original driver.

--

net: ethernet: cortina: Preserve in-flight free queue pages

The gemini free queue page metadata used to be indexed by ring position.
This patch allocates it from a bitmap-tracked slot pool instead, so pages
still referenced by unprocessed RX descriptors keep their DMA-to-page
association. Each posted fragment gets its own page reference, and the
page is unmapped once both fragments are claimed. geth_resize_freeq() is
also reworked to reuse queues whose geometry and metadata capacity match.

> The following "Recycle claimed free queue pages" patch restores recycling
> independently of queue position. Backport both changes together with
> their prerequisites, including "Index free queue fragments with XArray".

[Severity: Low]
This asks for a stable backport, but this commit has no Fixes: or Cc:
stable tag, and neither do the related patches in the series.

The positional refill in geth_fill_freeq() overwrites freeq_pages[pn]
while RX descriptors still reference the old page. That code appears to
come from the original driver:

Fixes: 4d5ae32f5e1e ("net: ethernet: Add a driver for Gemini gigabit ethernet")

Could this tag be added so stable tooling can find the series?

> diff --git a/drivers/net/ethernet/cortina/gemini.c b/drivers/net/ethernet/cortina/gemini.c
> index 9bc9784bbbca0..b5d65799198fe 100644
> --- a/drivers/net/ethernet/cortina/gemini.c
> +++ b/drivers/net/ethernet/cortina/gemini.c

[ ... ]

> @@ -768,15 +773,35 @@ geth_freeq_mapping_index(const struct gemini_ethernet *geth,
>  	return (unsigned long)(mapping >> geth->freeq_frag_order);
>  }
>  
> -static struct page *geth_freeq_lookup(struct gemini_ethernet *geth,
> -				      dma_addr_t mapping,
> -				      unsigned int *page_offs)
> +static int geth_freeq_alloc_slot(struct gemini_ethernet *geth)
> +{
> +	unsigned int slot;
> +
> +	lockdep_assert_held(&geth->freeq_lock);
> +
> +	slot = find_first_zero_bit(geth->freeq_page_bitmap,
> +				   geth->num_freeq_pages);
> +	if (slot == geth->num_freeq_pages) {
> +		dev_warn_ratelimited(geth->dev,
> +				     "RX page metadata slots exhausted\n");
> +		return -ENOSPC;
> +	}

[Severity: Medium]
Slots now come from a fixed pool. A slot is only returned when
geth_freeq_claim() brings gpage->fragments to zero, or at teardown. What
happens to a fragment that the hardware takes from the free queue but
never reports back with its DMA address?

gmac_rx() already has one such path, which drops the descriptor without
claiming anything:

drivers/net/ethernet/cortina/gemini.c:gmac_rx() {
    ...
		if (!mapping) {
			if (net_ratelimit())
				netdev_err(netdev,
					   "rxq[%u]: HW BUG: zero DMA desc\n",
					   r);
			goto err_drop;
		}
    ...
}

The free queue buffer behind that descriptor keeps its XArray entry and
its fragment count, so its slot stays allocated.

An unchanged reopen now reuses the queue. The commit message also notes
"Unclaimed fragments are not reclaimed on an unchanged reopen". So
ifdown/ifup no longer clears these slots.

Once lost fragments use up the slack of roughly 2^rxq0 + 2^rxq1 slots,
does geth_freeq_alloc_slot() keep returning -ENOSPC? In that case
geth_fill_freeq() would post fewer and fewer buffers until RX stalls on
both ports.

Before this patch, refill overwrote the metadata by position, so a lost
buffer could not starve the ring. The later "Recycle claimed free queue
pages" patch only recycles slots whose fragment count reaches zero, so
this looks like it is still present at the end of the series.

[ ... ]

> @@ -1203,8 +1289,21 @@ static int geth_resize_freeq(struct gemini_ethernet_port *port)
>  	new_order = max_t(unsigned int, new_order, fls(rptr));
>  	dev_dbg(geth->dev, "set shared queue to size %d order %d\n",
>  		new_size, new_order);
> -	if (geth->freeq_ring && geth->freeq_order == new_order)
> -		return 0;
> +	if (new_order <= PAGE_SHIFT - geth->freeq_frag_order)
> +		return -EINVAL;
> +
> +	if (geth->freeq_ring) {
> +		page_slots = geth_freeq_page_slots(geth, geth->freeq_order);
> +		if (geth->freeq_order == new_order &&
> +		    geth->num_freeq_pages == page_slots)
> +			return 0;
> +		if (other_running && geth->freeq_order >= new_order &&
> +		    geth->num_freeq_pages >= page_slots)
> +			return 0;
> +	}
> +
> +	if (other_running)
> +		return -EBUSY;

[Severity: Medium]
Does this add a free queue rebuild that didn't happen before?

Previously, an unchanged freeq_order returned 0 here. Now, with the peer
down, any change in page_slots reaches geth_cleanup_freeq(), even though
the hardware ring geometry is the same.

For example, with both rxq orders at 7, new_size is 512, freeq_order is
9, and there are 512 slots. Running "ethtool -G ethX rx 64" on one down
port while the peer is also down gives new_size 384. freeq_order stays
at 9, but page_slots becomes 448.

The existing larger pool is only accepted when other_running is true, so
this case tears the queue down:

gmac_set_ringparam()
  geth_resize_freeq()
    geth_cleanup_freeq()
      geth_freeq_release_pages()

geth_cleanup_freeq() only rewinds wptr to rptr and clears
GLOBAL_SW_FREEQ_BASE_SIZE_REG. After that, geth_freeq_release_pages()
unmaps and drops references for every fragment still in the XArray.

That includes fragments the GMAC has already taken from the free queue
but not yet written into an RX descriptor. gmac_cleanup_rxq() never sees
those.

The commit message says "disabling DMA has not been shown to flush
prefetched buffer addresses". If the GMAC does keep a prefetched
address, could it later DMA into a page that has been unmapped and
freed?

Should the idle path also accept num_freeq_pages >= page_slots when
freeq_order is unchanged? At the end of the series the idle path still
requires num_freeq_pages == page_slots.

The commit message also says:

  This walks back the unconditional idle-reopen rebuild

The parent commit already returned 0 for an unchanged freeq_order, so
there doesn't seem to be an unconditional idle-reopen rebuild to walk
back. Could that sentence be updated to describe the actual change?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213-gemini-ethernet-fixes-3-v11-0-ecc01681f695%40kernel.org
