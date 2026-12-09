Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826008;
	b=5mMKRDA5wuTqwTLs4F3pEy8SXT4/RhWXmmVsYg7F5XB9h1s95c7mXTNU2OzLg/swifxM
	 jP6T8rflTwHagqhtnooJFnDhY6BXtxLsrtQp5QnKfoC8EhXJbb9okHr7fbKgDABgaWwnj
	 V9q44z2zhR7Ualwb2YE85LsHBsNGSoUR2hlivL6rsKhI4WOgnXuutIXXQVZCpMZX+PLJo
	 CVwRDaMh3XKHSwZJoXYM/IiYzEL/13JHq45MZSoznX1ycnRqH5ci/Scg3hF9ugoyqseBN
	 wCIQsmXMEWW4NbZWNeqkPTrxpYNYKFqYVdBJoI0UmQD7NtWSiAPM53SUJnq2Lru0Fqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826008;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=iGpOXYs5RQ8GlF1DML8S8D2TNma+Y7yrW4LSxXkb26o=;
	b=vbkT9BS3w11bOMkwJCfsw/3sB0ObE5uJEtJaeAuL453ZAdNKjpSaE4MIjadqAHVcrI//
	 bGAOiEjpuFvNWCW478q9tTwpgOCxKZbR7e8cv06muV9nXYwPN380xcfuQveGIZAIOdYeW
	 Q2XNomJYcsJwnlVfjPMcnZRHOcgziUYb9G1wCuomIdC3u+qUGIdJIl1PeRSv4LFgkOclK
	 8Sxb1U5qjF10z3LJuaUXOFXoZDgJs53oKZsDEPBVs8hjRH/Y7irFPlbh4c3rxjEJ5Oj3y
	 bTE9H5A0xhvt+UVFewj+C+/IO+Dh+EI/T9tRKAUyHbzsur6LTtXbeeVRFUJjjRBGNAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jAxdeEwg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D7F3606A33F
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 14:20:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jAxdeEwg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E04411F0092B;
	Wed,  9 Dec 2026 14:20:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796826007;
	bh=iGpOXYs5RQ8GlF1DML8S8D2TNma+Y7yrW4LSxXkb26o=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=jAxdeEwgEgDGd9fhnEqXKy0FRq63+i1Ew0dZrOVk/WfT1LI4r1BbfkkpKbcuYI48U
	 vUsTHRLlhe45+z2fZZ7BATubtQZKr/XyaK+xkUQ/i9edFB/LsCaZSbOPX3uMkc9OrX
	 QW+C1nNsFRbQ3HJnWu3aNf50LIYdsflFyBVJmhuzjtq1BH0OL9p4cANmMQ2evs1Io3
	 fMzk+JGw7mc/PK2uyB7Ri6G+PT7iZ2Kx5NxKo/1pSrrKb5+2QTEWqcYAeaUtIv8HcM
	 3XJ9jJ+DY9PuYi/XlDXWQxu9jKC9781jw6UtuqEkSjku2BU8MdxvCtAOTkUnWTuN1z
	 w+A30+DmE8DOQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3BFB3809A0D;
	Wed,  9 Dec 2026 14:20:07 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net] net: wwan: t7xx: Do not call pcim_enable_device() on
 every reinit
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179682600640.1914122.13026484286799384974.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 14:20:06 +0000
References: <20261201-s2p-d64-v1-1-c9147b2eedb0@mbzuai.ac.ae>
In-Reply-To: <20261201-s2p-d64-v1-1-c9147b2eedb0@mbzuai.ac.ae>
To: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Cc: chandrashekar.devegowda@intel.com, haijun.liu@mediatek.com,
 ricardo.martinez@linux.intel.com, loic.poulain@oss.qualcomm.com,
 ryazanov.s.a@gmail.com, johannes@sipsolutions.net, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 pstanner@redhat.com, kwilczynski@kernel.org, bhelgaas@google.com,
 netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Tue, 01 Dec 2026 02:56:31 +0400 you wrote:
> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> 
> t7xx_pcie_reinit() runs on resume from L2 or L3 and on every reprobe
> after a modem reset. It calls pcim_enable_device(), which did nothing
> for an already enabled managed device until commit 77f79ac8de0f
> ("PCI: Remove struct pci_devres.enabled status bit"). Since then each
> call raises the enable count. Since commit f748a07a0b64 ("PCI: Remove
> legacy pcim_release()") each call also registers a new
> pcim_disable_device() devres action, and the actions pile up until the
> device is unbound.
> 
> [...]

Here is the summary with links:
  - [net] net: wwan: t7xx: Do not call pcim_enable_device() on every reinit
    https://git.kernel.org/netdev/net-next/c/eae29792e7c9

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


