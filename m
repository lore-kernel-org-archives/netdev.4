Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403045;
	b=u4Bnv4/OpM+q46WK14gedJ6DkbHS2LFWvkGvz8JFIlaINOBQXxGEpiFYgOe6/MEtToi8
	 DrDtNm45uQqaTvIa9JIQO3mRu+cwKLP+hgU66BQYZj9hsq9ifFdgKh6KN22avPcXn3/Wi
	 b5sWQJxiX16vqdllZl+WmfwZIvDIItY3N6lt47yw4OiM3EcQb7aFgBeKSD10EPX8OFU84
	 niD3AXElZSJDH5iYoaTwaLm7Aw3tx7RQTD7dixAS24MT4mgCc63KI1HTB4NnoUHAF0Qx4
	 Urt5mStTMt3JqaJ2ClBzIeA9/WdUrkcSUYSHnDIrRer6RTLXOdX2e/FiBsH/NH3glgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403045;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=xqc/Dmvxo2n93x1q+hVPgWCPXDyWNd0HlVEZoJ1LNJE=;
	b=FnH2xD1YA4RqDKCmvYpPdwThHTgJEGz2mEQ5KyaW+kw8JaSPoxyVnsBT/XHwi+xPq6Su
	 NxqQSoG9Ub8jz1CT8dRt9JJUNgqDt2nDoBupPROysTwPt4Z7+eCNSCKIi09AJUeprtbpf
	 QJUX1CDW5JI9kllMjZPuzBZTaf7s2aiAVVlLFkTh0MGQ6e+Jk0/gKHCn7IqKDLB0k7fZ5
	 g2qZern+QSpH8OOJ/lMsyNsQeEUMfhCccRj/F/zijKTOLx6go65X+KjPevdDze+XtnLy0
	 BXnaJZP7UZG4otL5DTvNj7La9UEaVCpF121Swcw0FUEYIj7G79/MKDnjnMfckedFuWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J38XKUV8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 281B3606A321
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 06:37:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J38XKUV8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E1621F00936;
	Wed, 16 Dec 2026 06:37:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797403044;
	bh=xqc/Dmvxo2n93x1q+hVPgWCPXDyWNd0HlVEZoJ1LNJE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=J38XKUV8O5xXTXTF46autQqAm3GlKO8s3f+ku395hrUpcPOmzrNA6vANugZbnPxPD
	 ox4rhMwpAa6/T+ETsnKz0aUHPwG9VUe7fUErmwWNjioO4OCLwp8gSkG1Y1AYsDQrkl
	 l3sVXsJKu2YbfEidBomWcxp6FKTHnl7F9RU4bMLBVo/pdQXMAnmBf4GPXWmaQfMtOT
	 OzEQAscg5SNqlFSkqUpeL9S/3OXl7EFqeDz6a/Vl6mYi8O8hqB7Co5r2/ZGxHlSLZF
	 0RvnfTKUdHjIrJJRY096AWtRxFeQpu8NmQGRjmKhZIUEsqTelU4FSfSAD2V379Oz/m
	 D9Z0WIEfkevZw==
Subject: Re: [PATCH net-next v11 05/14] net: ethernet: cortina: Correct free
 queue DMA mappings
From: netdev-bot+sashiko@kernel.org
To: linusw@kernel.org
Cc: ulli.kroll@googlemail.com, willemb@google.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 mirq-linux@rere.qmqm.pl, mhun512@gmail.com, edumazet@kernel.org,
 netdev@vger.kernel.org
Date: Wed, 16 Dec 2026 06:37:23 +0000
Message-ID: <179740304384.3136.8669671877941106947@kernel.org>
In-Reply-To: <20261213-gemini-ethernet-fixes-3-v11-5-ecc01681f695@kernel.org>
References: <20261213-gemini-ethernet-fixes-3-v11-5-ecc01681f695@kernel.org>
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

- [Low] The commit message of "net: ethernet: cortina: Correct free queue
  DMA mappings" has no Fixes: tag and no Cc: stable, even though it…

--

net: ethernet: cortina: Correct free queue DMA mappings

This patch keeps the page DMA base for the free queue separate from the
fragment iterator. It also drops the invalid unmap on replacement, uses
the saved base and PAGE_SIZE when unwinding and tearing down, and replaces
gmac_get_queue_page() with a locked lookup, geth_freeq_lookup(). That
lookup derives fragment offsets from the saved DMA base, and mappings that
do not fit in 32 bits are now rejected.

> The locked linear scan is temporary: the following "Index free queue
> fragments with XArray" patch removes it. Backport this change together
> with that patch, "Preserve in-flight free queue pages" and "Recycle
> claimed free queue pages", which complete the mapping lifetime and DMA
> synchronization fixes.
>
> Signed-off-by: Linus Walleij <linusw@kernel.org>

[Severity: Low]
Should this have a Fixes: tag and a Cc: stable?

The message asks for a backport together with three follow-up patches.
The only trailer is Signed-off-by, though, and none of the later patches
in the series has a Fixes: tag either. Without those tags the stable
tooling will not pick up this fix or its companions.

The code being fixed in geth_freeq_alloc_map_page() comes from the commit
that added the driver. That includes saving the advanced iterator as
gpage->mapping, and re-reading the descriptor on replacement:

    mapping = geth->freeq_ring[pn << fpp_order].word2.buf_adr;
    dma_unmap_single(geth->dev, mapping, frag_len, DMA_FROM_DEVICE);
    ...
    gpage->mapping = mapping;

git blame points to:

Fixes: 4d5ae32f5e1e ("net: ethernet: Add a driver for Gemini gigabit ethernet")

Would it make sense to add this tag here, plus matching tags on the
companion patches the message says must be backported with it?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213-gemini-ethernet-fixes-3-v11-0-ecc01681f695%40kernel.org
