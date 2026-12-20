Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727437;
	b=KOIOHPRnt/memZEul7jB5haEnZUSaZ4fE1VQmITjaVHvh6mtpXJuxiRG1FJjQwJY3IsD
	 Qg94vk9sKuXUVHbb0ZYqT8o8zwOqF6T86ebLFCeKcB8XGMwVlO/nwS5FcFouZMjIrkyGP
	 4Z+fBYkOswzOGzxMV3LJzGyEu+4Nmd7HR5THv3GcUV2eS5Lt6wQ1xO4xPu82ahmc7HzOq
	 rklEysOMmhnFePrxJkoXnsKQgipe+7Nysf2LuvJJYM8GEEpy2R9mFGQnh8bpBcOS9ZVu+
	 oWskp+Hqy5n7kTNwMoLKNpUKILvZWFw6dqPNBHTrLMuKpnyEsivr6EI4hsL0shA3p0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727437;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=LwT4Lf/A5GO1rOJveJzI7/nc9V0s1vEiNEqat+ZU8YY=;
	b=G/S4U30maBkPpIXz4/0t8POYhdaSDLo2LOTyom/x9P2KLOMDsv+Wki+htvWDkdhnp2TU
	 wiNRGxg2A8E9xxk6lDsPndHXU/05WhBGZiNjrVwj9SQxNFBWkZrScFUWbpc7bNZ4RQ5SY
	 W6KQgcRvvYcIOwHfN0qDEzt+60jXyC9nSBpZl1XkAD7G4ZA0jD2zISiuPutQ6NrxQVzeY
	 YGbn4lUA1mdoJFNtlz/hT888KE+fEOY6BAIq72QqJXAUKe2MXZLWcdnKIY254eFH6HQBF
	 ztnXpIzQ/q+zdG0ob+F8O1wK0flM/Yx2CKYbshQYorxfvR9IprVOiusLS5ltiryz+Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iLR4bei7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 867EB606A33E
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:43:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iLR4bei7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A13101F000D9;
	Sun, 20 Dec 2026 00:43:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727437;
	bh=LwT4Lf/A5GO1rOJveJzI7/nc9V0s1vEiNEqat+ZU8YY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=iLR4bei7sijFaPaHz0TID6H/+GwLW/GpnHKEttHYD4634o8MTEHqmqg5wwxvIsaKs
	 Uzx2Opnj6x5cG3Q21IiyAKIND/Y58+55mBvb1zOxJdLDP1V4bgAnh5dM2oBSR5di3D
	 jW+ZkW3gZQ5h/s+vDW50i5oltYrwtjG9gUvFqxLN/aIBqZ8IDiL2NVNMIZTUIMKQF3
	 0g6NL9thk0gi5oVs8iJFNFy19KgsjegZ5dTU4HtSZ54DN/+5JOaS2eMs0LBBkgi1hy
	 NSDuRAOGtwLO8RNFHlOUqMYB+NCfjAb5eAMZThI4HOzuXfg3pgLRZvRX27BuMn0/rc
	 WQMcH6r6brOKg==
Subject: Re: [PATCH net-next v12 11/14] net: ethernet: cortina: Validate RX
 fragment lengths
From: netdev-bot+sashiko@kernel.org
To: linusw@kernel.org
Cc: ulli.kroll@googlemail.com, willemb@google.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 mirq-linux@rere.qmqm.pl, mhun512@gmail.com, edumazet@kernel.org,
 netdev@vger.kernel.org
Date: Sun, 20 Dec 2026 00:43:56 +0000
Message-ID: <179772743622.3147.9832352413744802444@kernel.org>
In-Reply-To: <20261217-gemini-ethernet-fixes-3-v12-11-5734fa072481@kernel.org>
References: <20261217-gemini-ethernet-fixes-3-v12-11-5734fa072481@kernel.org>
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

- [Low] The commit fixes a long-standing defect in gmac_rx()
  (drivers/net/ethernet/cortina/gemini.c) but has no Fixes: tag.

--

net: ethernet: cortina: Validate RX fragment lengths

This patch adds checks in gmac_rx() so malformed RX descriptor lengths
are dropped and never become skb fragments. It rejects a short SOF
fragment before NET_IP_ALIGN is applied, and an EOF frame length below
ETH_ZLEN or below the bytes already collected. It also rejects zero-length
non-final descriptors and any fragment that would extend past its DMA
fragment or page.

> The issue was found by inspecting the descriptor arithmetic and validated
> against the Gemini receive descriptor definitions. The series was tested on
> a D-Link DIR-685 with media playback and ksmbd transfers under ping load.
>
> Signed-off-by: Linus Walleij <linusw@kernel.org>

[Severity: Low]
Should this patch carry a Fixes: tag?

The unchecked arithmetic in gmac_rx() that this patch guards against seems
to date back to when the driver was added. Before this patch, the SOF path
did this with no check on buffer_size:

    page_offs += NET_IP_ALIGN;
    frag_len -= NET_IP_ALIGN;

The EOF path also had no underflow check:

    if (word3.bits32 & EOF_BIT)
        frag_len = frame_len - skb->len;

Both results went straight into skb_fill_page_desc() and into
skb->len/skb->data_len. Zero-length fragments were logged but still
appended.

git blame attributes these lines to the original driver commit:

    Fixes: 4d5ae32f5e1e ("net: ethernet: Add a driver for Gemini gigabit ethernet")

Other patches in this series ("Normalize free queue pointers on rebuild",
"Correct free queue DMA mappings", "Preserve in-flight free queue pages")
give backport instructions, but none of them has a Fixes: tag. Without one,
stable tooling may not pick up this fix for kernels that still have the
unchecked length arithmetic.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217-gemini-ethernet-fixes-3-v12-0-5734fa072481%40kernel.org
