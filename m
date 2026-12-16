Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445610;
	b=XvNX1N8TrIJAtfVedPsfv30r+O/j775ZB4RD6W1kTggcp9MClhjIr6S3EDe8d3PeXybk
	 PfR3eobP0xyvmw8kEiWdM1wqlXInpveWfCvfVLd+4HR49LTh0et18CJKAC+e95DtyqVhQ
	 dQDE4QMCG7JGFmyaytarW++iqlaebuDxb/HIDoRbuRDUEAERG8vXVA5Cj1WwO1cZ9EAVw
	 eW+Ec9CrM2Jdat1FTu7FhAySJsqQimDg/NDemUbqbqJMhPUAnwBK+DNqa9sMgSnJpWtu+
	 0NF4ieaW0V2m6G38lIb8nYbHUcJkprieST5/zleuaKIb9yRUjEf166Ewvd5h6PmdJSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445610;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=3qhn7es9QOZfD3STqlJVRFLDtpo7LQwYtUEuXOd8eDw=;
	b=xarz3adT6fqTTm9mh3xQ9M4+H51x9Zg+23XTdDeDVfekHyWMFSYvm3QJ4pLvVjJ3CeZN
	 bFAnr4eqTjlpWxD9bvU0ur78PSSZttXh0tTqsb0oAMfXpSfGFiQ4zyv54zilnSPL73zIZ
	 gSwNn/R84jtcnA2swRRzj23OBgHknJvfI8YpLa/vL45QuNOMituE8ELJmcuAeoiBvdu/t
	 IK/FT5CbN8zsP3/GPv5kFt39AvmBLd6oTTHKajzlLAgQqb0VpMXo+aUaZNj48k/+tBXv4
	 k+oU5kjqUQb0txVnhaZSbOXnjrJHxLijPD0tJfIcOzoTi9gSLg5ssSCL8xzKRhIibHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l8muTOUo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95E82606A331
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 18:26:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l8muTOUo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AE791F01565;
	Wed, 16 Dec 2026 18:26:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797445610;
	bh=3qhn7es9QOZfD3STqlJVRFLDtpo7LQwYtUEuXOd8eDw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=l8muTOUowkNSSeqQQGPdNpTAQQU6oWilhNR2w9peMV11VFrJZ1aIztkvThAmDCQ1V
	 ukQLGQFRFtdtayCi4R1PKVYCw03rnPNQUlIU1cR3r/IpjbqjOoXw6Bg6Ooc4CKlDwl
	 wgYXtJPyiTiEjjLxv5qlAj9k8zzGoGH26epCpRkZ2FllVaEVvgI+yLzndCYIk6Jcw5
	 bQ5TwtJvcew2E5NC328HMsQVgm8RRy9rZADosZNXeLbiZ4oHhv8ppV2Xn8v2dnBzW5
	 N2+6EmTy2S8Dz82gMahJOvrriF4Cj1vkdF+Sx2wYWUHc75vs/RD3dqSCJYAvUPFdIK
	 K/ZThKfNos7Ig==
Subject: Re: [PATCH net v2 2/2] net: stmmac: align BUF_SIZE_8KiB to 16 bytes
 within 13-bit descriptor field
From: netdev-bot+sashiko@kernel.org
To: wens@kernel.org
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 aiyengar1990@gmail.com, david.laight.linux@gmail.com,
 james.hilliard1@gmail.com, lorenzo.bianconi@oss.qualcomm.com
Date: Wed, 16 Dec 2026 18:26:49 +0000
Message-ID: <179744560913.3136.10582322612845886234@kernel.org>
In-Reply-To: <20261213112607.477267-3-wens@kernel.org>
References: <20261213112607.477267-3-wens@kernel.org>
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

- [Low] The commit message undersells what the new chain-mode cap in
  stmmac_setup_dma_desc() changes.

--

net: stmmac: align BUF_SIZE_8KiB to 16 bytes within 13-bit descriptor field

This commit lowers BUF_SIZE_8KiB from 8188 to 8176. That makes the RX
buffer size a multiple of the 16-byte DMA bus width, and two 8 KiB
buffers then fit within BUF_SIZE_16KiB in enhanced ring mode. It also
caps dma_buf_sz to BUF_SIZE_8KiB in stmmac_setup_dma_desc() for
enhanced descriptors in chain mode.

> Also cap dma_buf_sz to BUF_SIZE_8KiB in stmmac_setup_dma_desc() for
> enhanced descriptors in chain mode, where des3 holds the next-descriptor
> pointer and hardware can only write up to BUF_SIZE_8KiB bytes into
> buffer 1. Otherwise, lowering BUF_SIZE_8KiB shifts the stmmac_set_bfsize()
> 8 KiB/16 KiB threshold down to MTU 8151..8162 and allocates 16 KiB
> buffers that chain-mode descriptors cannot use.

[Severity: Low]
Does this paragraph describe the full effect of the new cap? In enhanced
chain mode, the cap in stmmac_setup_dma_desc() changes dma_buf_sz for
every MTU above 8150, not only for the 8151..8162 window.

chain_mode_ops in drivers/net/ethernet/stmicro/stmmac/chain_mode.c has no
.set_16kib_bfsize callback. So stmmac_set_16kib_bfsize() returns -EINVAL,
bfsize becomes 0, and the code falls through to stmmac_set_bfsize(len):

drivers/net/ethernet/stmicro/stmmac/stmmac_main.c:stmmac_set_bfsize() {
	if (len > BUF_SIZE_8KiB)
		ret = BUF_SIZE_16KiB;
    ...
}

With the old BUF_SIZE_8KiB of 8188, this already returned BUF_SIZE_16KiB
for MTU 8163..9000 (len = mtu + 26 > 8188). Chain mode never programs
buffer 2, so the second half of those buffers was never used.

After this patch, those MTUs get a dma_buf_sz of 8176 instead of 16368.
On 4 KiB pages, __alloc_dma_rx_desc_resources() then computes num_pages
as 3 instead of 5:

	pp_params.order = order_base_2(num_pages);

As a result, the page pool order drops from 3 to 2, which halves the RX
memory used per buffer at those MTUs.

The code change itself looks fine. Since the patch carries a Fixes: tag,
could the commit message also say that the cap changes RX buffer
allocation for the existing MTU 8163..9000 range in enhanced chain mode?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213112607.477267-1-wens%40kernel.org
