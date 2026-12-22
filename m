Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976807;
	b=q4kkWzv+BqiS5uhehz62WxDXmm07n/37+QIZ5pidUEACsJOFcB/8DgOZDhwKdp19/h0G
	 EpAr6dok6Qm7SmpiqfgJaB966cIDFolbvo18FBE43oe6RiQW4te5c3P5paaoJHz2BUWJY
	 Hkc0IFc0KfVeId01cdArpdjDGSYEpTbcIw8IMFi5oVQAjgFgoV/kfvfskrObAYxiX2PIM
	 nf80ENkfIGSLl2tLOzNDaGLkO1xEcpwlNnZERJhV9OXU5CKxoyxC//dYXw8d4NV4ggu3t
	 1BcY81tAwL5M3F/Q/HCjuziLqWxLFPAjhXAlBfZu9Y44V+brOx/d4bE6Wz+1iGSE/qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976807;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=qNO5trOCiBv5aBhzkdHLViUQjlsXiwbN4Gd2BPpG8s8=;
	b=bs8zSIxwce66Wz1EUEp+4FINaNjN6/8SJk7vcSMN1uEMlsplRErMu/547LAi/+rfWyEx
	 Ijz8G3jRtoeI2vnGqqkh1J6YjBnWPuEdgVilcmKhlHexu7nb5TnHIyS4uvzmAdCBOJg+m
	 B/sN8H6GKv6X22AELGwQwIR+f4tp83Optj/o8yq3jenHZRWLCRz4GHJjEWws2CeZ0Esdv
	 aATvN1ELmqR/sk7wQ6D8J74L58gI1ArgWCuj1qgmwyBbJyJz4OrJ+CBvSzBHdhZa0nQOn
	 r25omN7rWgSWccq/m2CGM7nbc4gteCa3abhv6T/IDvSsKyR/3Ms66NwirrIFK4v4otQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OwDpoPwl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FCAA606A337
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 22:00:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OwDpoPwl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 023021F000D9;
	Tue, 22 Dec 2026 22:00:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797976807;
	bh=qNO5trOCiBv5aBhzkdHLViUQjlsXiwbN4Gd2BPpG8s8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=OwDpoPwlXBgY5jqcnXfWoxaX7LDaeth4Fm5QE8NTpeo5PRu7I1tz3uf3b7xhylTHW
	 hxCdFsXKqXFy+B6H9hkpJMWBzZy9lKpc1q9uFAOuGc0oQnI5L0cq2xct8BbFi5HymF
	 p7hwV0HW280c05Zj+14lZFSRmP0PWqVB8BgsmdngaEXs6Syd/v1Q+HJVXhTUsh9zT2
	 f7U3z8fULz4a6IfNdt9Wv9OlGoB0TN5YvzZYaFkAwSObjfCwEEStCdxAZ7INRUWRPy
	 z2+GPOf6jioz3c+RotW3mISqFbWSJT1AKnx2IEYrxFlb2Z654sOjvn90jeWRgx3hRU
	 76vYsOaNyrkLA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9E7C3808236;
	Tue, 22 Dec 2026 22:00:06 +0000 (UTC)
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
Subject: Re: [PATCH net] bnx2x: fix SGE page leak on 4K page systems
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179797680550.1308466.16202902918970707815.git-patchwork-notify@kernel.org>
Date: Tue, 22 Dec 2026 22:00:05 +0000
References: <20261214075912.712564-1-andrey.misyrov@gmail.com>
In-Reply-To: <20261214075912.712564-1-andrey.misyrov@gmail.com>
To: Andrey Misiurov <andrey.misyrov@gmail.com>
Cc: skalluru@marvell.com, manishc@marvell.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@kernel.org, pabeni@redhat.com,
 andrew+netdev@lunn.ch, netdev@vger.kernel.org, thinhtr@linux.ibm.com,
 jiri@nvidia.com

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Mon, 14 Dec 2026 08:59:12 +0100 you wrote:
> Commit d27e2da94a42 ("net/bnx2x: Prevent access to a freed page in
> page_pool") made bnx2x_free_rx_sge_range() return early when
> fp->page_pool.page is NULL.
> 
> With 4K pages SGE_PAGE_SIZE equals PAGE_SIZE, so every successful
> bnx2x_alloc_rx_sge() hands the whole pool page to the ring and sets
> pool->page to NULL. Once the ring is filled the pool pointer is NULL
> and bnx2x_free_rx_sge_range() frees nothing: each unload, MTU change
> or reset leaks all SGE pages of every TPA-enabled RX queue, together
> with their DMA mappings. With 64K pages the same leak happens whenever
> the last pool page has been used up.
> 
> [...]

Here is the summary with links:
  - [net] bnx2x: fix SGE page leak on 4K page systems
    https://git.kernel.org/netdev/net/c/1cc7d0da57c1

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


