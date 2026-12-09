Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799011;
	b=yeE2n3pBOYKoNSZW05HXi15OxQaoJNlvu375kZYpQR4B8JEfWgf7ahlKITQGygTJLvef
	 BNu6Zpo1zK5lwhY/WZ0G83XS+ETzeMNuLkpjO/vqWDHNPEWYnvCztec+GRIVm6aObCvZU
	 SALL1YMIXFnMbwBmqwEDvqJZGA0yxsnQTQb80LluVdxaPH86CbOTsHxATViSiNTxxzG/1
	 bNkhuaqH4iVxc6+yLiJerQu1+nid5BfxZYvyXGuX48JnHzclW4FwwZL30pTJpJdQ/9Bkd
	 Mfi0MY+fvWlXjyFZ/T8XZ3Sjhir74KMXrgIOEgEn22Thisrm62TzKFN0/CTQhhWc0HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799011;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=zMqtZWfbW65gd+FMXVUhSq3BPxlyfqFci28bQpOraaI=;
	b=h7aKhKNuUvREHhBHqN+NKncDlxcSk5cztuX7bXsZBJ5Z4KSxEnPdkUa4BdhcsoPBTFfT
	 pOEScdnzZlaOqUJP5QbAtshs/hfgIX7FEprFAgs67Qn/nSQx1w1A3gu7GdEJvEmu2MMhc
	 qR/KorGVkqcD28aZwAB3lSnMk571+wogyq7hfvcDBwPDk+oheQRifdRvL1BOBPClVXJVs
	 eYqqLZ4ZOX0F22zMCwbGMyRKEJodB1GJ8X0V8PIgeNxniYjK0HCiH2aWzJJ/RcYTlxqgF
	 Yg/DSsuTct6fk/CbJnOW5FabUItD2Lcl73SXy8w6Ez+RKBSiK+id4QUxp6dHcVmdCIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C0Rp22V6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B1D1606A336
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 06:50:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C0Rp22V6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7A0B1F00A04;
	Wed,  9 Dec 2026 06:50:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796799011;
	bh=zMqtZWfbW65gd+FMXVUhSq3BPxlyfqFci28bQpOraaI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=C0Rp22V69/1uBgydz8pGhEPu2HdnpkO7e7j6S9zZOPt/yFpdSAOSPQ7Hyjb6QweCA
	 43Nf5yA9woUc2Ha/jJ4B7DSUMOU3XaHaXlrllfTg/5srI3JDz3ynjdLzodSmHygu0h
	 9nVDlLZ1fURRkM0nnVV28JeaWUn7NOwjpFW3whMeZ2yQUG3NI9TMPII9d27UoxJoUa
	 i7y7FspQJdGrC1hE5OaZaf74My6Es5mtThkurVuJdWQZrBMCZErrzANVbA6Z+w07/p
	 4MElLMl8zoOw7A/b3wlOjg36iKw6T6X1eJy2IUz8zWNLRpNOG+qe9i6zH64arhHh6a
	 e9/77ORV7IGLQ==
Subject: Re: [PATCH net-next v10 12/14] net: ethernet: cortina: Account RX
 buffer size in truesize
From: netdev-bot+sashiko@kernel.org
To: linusw@kernel.org
Cc: ulli.kroll@googlemail.com, willemb@google.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 mirq-linux@rere.qmqm.pl, mhun512@gmail.com, edumazet@kernel.org,
 netdev@vger.kernel.org
Date: Wed, 09 Dec 2026 06:50:10 +0000
Message-ID: <179679901041.3148.2289684388397619649@kernel.org>
In-Reply-To: <20261205-gemini-ethernet-fixes-3-v10-12-9edd2057429c@kernel.org>
References: <20261205-gemini-ethernet-fixes-3-v10-12-9edd2057429c@kernel.org>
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

- [Low] The commit "net: ethernet: cortina: Account RX buffer size in
  truesize" fixes a real bug, but its message has no Fixes: tag.

--

net: ethernet: cortina: Account RX buffer size in truesize

This commit changes gmac_rx() to add the full free queue fragment size
(1 << geth->freeq_frag_order) to skb->truesize for each attached page
fragment. Previously it added only the received payload length. Short
packets are now charged for the whole DMA buffer they pin.

> The issue was found by reviewing the RX fragment accounting. The series was
> tested on a D-Link DIR-685 with media playback and ksmbd transfers under
> ping load.
>
> Signed-off-by: Linus Walleij <linusw@kernel.org>

[Severity: Low]
Should this patch carry a Fixes: tag?

The under-accounting in gmac_rx() seems to go back to the original driver
submission. This line has not changed since commit 4d5ae32f5e1e ("net:
ethernet: Add a driver for Gemini gigabit ethernet"):

    skb->truesize += frag_len;

The baseline already splits pages into fragments of
1 << freeq_frag_order bytes, which is 2048 by default. So a 64 byte frame
was charged about 64 bytes instead of about 2048.

The one-line change also does not seem to depend on the earlier patches in
the series.

Could this tag be added so that stable and backport tooling picks up the
fix?

Fixes: 4d5ae32f5e1e ("net: ethernet: Add a driver for Gemini gigabit ethernet")

If the patch is not meant for stable, could the commit message say why?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205-gemini-ethernet-fixes-3-v10-0-9edd2057429c%40kernel.org
