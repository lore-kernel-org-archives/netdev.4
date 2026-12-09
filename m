Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799010;
	b=zU5GcLbHvh0AX92+h2gUO/elsL8OPG/UYN9a7wnWB8Q4ebay9da7HvxfotSV5v2hTqVc
	 PG6MYuF3fvuHhEf8z6OOxlUgqoaAPgLqG09Lp/ze9S2p75mUPBzOr/NoWdR2DJv8AzPAe
	 FtdwlAgCKl4kPS7bKeNT+GjM/D0wUSF+51/WOeUkZ3e0cl2wHj65OWJkanu8emQIZigUm
	 Af7Mch2OqH7iKiBWKoTduxUGcEOjYlNFQF/9EeNQzEokTSl6GEKODCAMkKSRhDzyOaGRs
	 oJ3ysw93vXkmklanNIv32AleyZUy6jPUtgZ0kKv7TBFGlPNcc7enYU+iSwnxSjWBTBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799010;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=HKmTG13/IiWcsB0UkjlTFB2EGSGRftNcng/HWju8+PI=;
	b=BCQx2UGsYRyjP82upwbezseGKJy8gnC1vbNel6xVd9mDC1ToQkuxKHTbnBZAysZbaXTg
	 7qOwUUcwqBJ8NiSOjmjx5+glN96G7EH41Ww3ejlv4GF+csKancVVv6o3UbKbmBXnbefrO
	 WK/tw3y75ESiUngznjG3U8gn8SFIVjb/N8P8dz05ecQYbZfjb9du0E/ahACl72xsD1O0v
	 k2LFPVqyCCVKzUv5D7HYz3wwOt0b5jt+IwULujPDG0q5H7y/ehezOjStqekqU255mdPjm
	 KIFojYwGjvUz578gKx6FG+bNxKCaMJjqzbkSP2K57dbW8fWsuV0xQZuPve69J491T0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gCcsoc6M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 948CC606A335
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 06:50:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gCcsoc6M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 903C61F00A06;
	Wed,  9 Dec 2026 06:50:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796799010;
	bh=HKmTG13/IiWcsB0UkjlTFB2EGSGRftNcng/HWju8+PI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=gCcsoc6MZbMNh0Bb+fGL6sp8y/pnADQIYlOe0l2UQXQqLLMatqRBFuS6ncvceNz7G
	 PPugLk/VzgnUqZn/DaVIwgs5OfNY0aen4YqZZiHuQcUyyGzmW48HF+XMD9UmEhjJ4W
	 u6WMreUQp1oE9Sty/Eew0adwtsB9uKPKfg4nSTGkWmIMfVsm8SL62cGJ40R4IG0jfk
	 vI4gTiRbUTeTGbIQlMmNrVq11i7wW4kjD4VyUqHPRvwZ9u7gVdonWWDEN2dlOpnkaG
	 SJfjlUbJzd1Fe+g3JDkLnz5sHz28Ii+SBg/4ll+GKzPtfOKe+XF/5FKyHRzi+DvB4m
	 grSdcFunIjUkA==
Subject: Re: [PATCH net-next v10 11/14] net: ethernet: cortina: Validate RX
 fragment lengths
From: netdev-bot+sashiko@kernel.org
To: linusw@kernel.org
Cc: ulli.kroll@googlemail.com, willemb@google.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 mirq-linux@rere.qmqm.pl, mhun512@gmail.com, edumazet@kernel.org,
 netdev@vger.kernel.org
Date: Wed, 09 Dec 2026 06:50:09 +0000
Message-ID: <179679900906.3148.2255591324699268779@kernel.org>
In-Reply-To: <20261205-gemini-ethernet-fixes-3-v10-11-9edd2057429c@kernel.org>
References: <20261205-gemini-ethernet-fixes-3-v10-11-9edd2057429c@kernel.org>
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

- [Low] Commit "net: ethernet: cortina: Validate RX fragment lengths"
  fixes length bugs in gmac_rx() (drivers/net/ethernet/cortina/gemini.c)…

--

net: ethernet: cortina: Validate RX fragment lengths

This patch adds bounds checks on the RX descriptor lengths in gmac_rx().
It rejects a short SOF fragment before NET_IP_ALIGN is applied, an EOF
byte count smaller than the assembled skb, and fragments that extend
past the DMA fragment or the page. Zero-length non-final descriptors are
dropped, and an empty EOF descriptor completes the frame.

> net: ethernet: cortina: Validate RX fragment lengths
>
> RX descriptor lengths are used to adjust the page offset and populate skb
> fragments without checking that the resulting range remains inside the
> posted free queue fragment. A zero-length descriptor is logged but is still
> appended.

[ ... ]

> Signed-off-by: Linus Walleij <linusw@kernel.org>

[Severity: Low]
Should this patch have a Fixes: tag?

Before this patch, frag_len in gmac_rx() could wrap in two places:

    frag_len -= NET_IP_ALIGN;           /* SOF, buffer_size < NET_IP_ALIGN */
    frag_len = frame_len - skb->len;    /* EOF, byte_count < skb->len */

Zero-length fragments were also logged and then appended anyway. The
wrapped value went into skb_fill_page_desc(), skb->len and
skb->data_len.

git blame traces these lines back to the original driver:

Fixes: 4d5ae32f5e1e ("net: ethernet: Add a driver for Gemini gigabit ethernet")

An earlier Gemini fix in netdev, c5faf1d4df8f5b ("Bound RX descriptor
processing"), also went in without a Fixes: tag. Leaving the tag out may
therefore be deliberate. Without it, though, stable tooling may not pick
up this fix.

Separately, the new range check depends on earlier patches in this
series:

    if (frag_len > freeq_frag_len -
               (page_offs & (freeq_frag_len - 1)) ||
        frag_len > PAGE_SIZE - page_offs)

page_offs here comes from geth_freeq_claim(), which is not in the
baseline tree. That helper was added in "net: ethernet: cortina: Index
free queue fragments with XArray". The check also needs page_offs to be
derived from the saved DMA base, which comes from "net: ethernet:
cortina: Correct free queue DMA mappings".

"Correct free queue DMA mappings", "Index free queue fragments with
XArray" and "Preserve in-flight free queue pages" already list their
backport prerequisites. Could this commit message list its prerequisites
too, so a backporter knows it cannot be applied on its own?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205-gemini-ethernet-fixes-3-v10-0-9edd2057429c%40kernel.org
