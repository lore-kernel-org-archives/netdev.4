Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796962823;
	b=WxK5GHUJVTxHPRwTEXAEDpyjcIuKvqSc8XpsFH5qnRkCXwNPP9wDFjQIHBVXHqRuSPtD
	 4WhueqdYM2BtcXg/Geyth1H9LOmb02dDKAo0UObNYmqUxDe/uwH7vqaKNaGt+NrRtXOUF
	 IKDcKtGw/PMaXwtcAu9FOqOv7lgdw4LNcH1hBpP88fYIirmN+AvXz3GaoWK+aMRqfMx/S
	 yHyQ+4enm8F16EtTsL/iufDG59HUkj4b7RHEm2IZu1m54yf97V0OJ3I7Tfl3ZLmZT096h
	 dnMbDrs1pMomSREX8TnY8LMFuY/m5xBEQjaHTiVT21pq1k4QYNaeV0zED0E3ksXBL8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796962823;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=b5oLzmgBSNzEO4ieDIo7afTJoc2uZPpz8ltS/bRWVDI=;
	b=ibwsYBW8FG/qndIXG/DJLelLQ9bU1psXEk9XWprhJfaiq+Y+PRl1T0+rcUjMf1Bac3lS
	 CW40TbRjag6YBDZcOE6sRDDAf6itp5zuOuClc0k6CnbyMJeeEPgKPSqwozzRMezFMYaIA
	 3O2olBO7TxS38qiSB8AIdXt5j6JLSCPZUjZphuVg53eOcXcvarRXjuk3JRu6YrRR39zTr
	 cc+xRujytS771pDAURsqKYGRggfxR61FOYyu0Tra7fJ8SEKbuGjsaIZzbju++LhN0hVAl
	 +DAQ0tYDUJAqacb7bL4XdnXGSNyNT86SAYAD3EAkqtqTQgxEJKihPRmgmm4ZZgNiwyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KjGFvYpj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10118606A69E
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 04:20:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KjGFvYpj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A400C1F00A10;
	Fri, 11 Dec 2026 04:20:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796962822;
	bh=b5oLzmgBSNzEO4ieDIo7afTJoc2uZPpz8ltS/bRWVDI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=KjGFvYpjxMOyvO9OwdqbVP/obYlMd3d1FFWZ9c1rDIYLOe20+ewDOWPMhKw1Apgn1
	 G8Lqme8l5FuJjQ59HPen6x5BB3IcLZRBMnfbv0iRv54Uzq0bBNPo7agpRlWkN/9dxX
	 uARUW5YRZzTBoOWnNzUWq+xODFfFw7hIX99/TX0KMQyAG3xiIijYvGd5Kn1aRPysum
	 Fli7Th/3a8QxgVMtCATz26+X47tH3cg3CLD3oispIYHRjmXtxaSCqmfS+lX71jAfJ0
	 X1XpNxUJGlwvHpyN6c4BIGhcDxVIIVuGl8ZuXFTWfv17Dem8VB3sjoC8M0N6jvBNbA
	 ahIBt5QD3/LLA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96CE63803221;
	Fri, 11 Dec 2026 04:20:22 +0000 (UTC)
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
Subject: Re: [PATCH net v4 0/5] net/sched: u32_change() fixes
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179696282114.4064330.14201657608370868594.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 04:20:21 +0000
References: <20261203124056.547555-1-jedrzej.jagielski@intel.com>
In-Reply-To: <20261203124056.547555-1-jedrzej.jagielski@intel.com>
To: Jagielski@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org,
	Jedrzej <jedrzej.jagielski@intel.com>
Cc: netdev@vger.kernel.org, anthony.l.nguyen@intel.com, kuba@kernel.org,
 jhs@mojatatu.com, jiri@resnulli.us, edumazet@google.com

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu,  3 Dec 2026 13:40:51 +0100 you wrote:
> Hi,
> 
> This series fixes four bugs in cls_u32's u32_change() function:
> 
> Since commit 695176bfe5de ("net_sched: refactor TC action init API")
> u32_change() passes TCA_ACT_FLAGS_* instead of the u32 classifier flags
> to u32_replace_hw_knode(), so skip_sw is ignored when offloading u32
> knodes: tc_setup_cb_add() runs with err_stop == false, driver errors
> are swallowed and a skip_sw filter that cannot be offloaded is reported
> as successfully installed, while it matches neither in SW nor in HW.
> 
> [...]

Here is the summary with links:
  - [net,v4,1/5] net/sched: cls_u32: fix linked hash table refcount leak
    https://git.kernel.org/netdev/net-next/c/7e9e98434501
  - [net,v4,2/5] net/sched: cls_u32: remove erroneous refcount_inc()
    https://git.kernel.org/netdev/net-next/c/90191b31390e
  - [net,v4,3/5] net/sched: cls_u32: don't remove old HW rule on failed knode replace
    https://git.kernel.org/netdev/net-next/c/f919ba38d95a
  - [net,v4,4/5] net/sched: cls_u32: feed u32_replace_hw_knode() with correct set of flags
    https://git.kernel.org/netdev/net-next/c/81b93bf7a432
  - [net,v4,5/5] selftests: tc-testing: add u32 skip_sw test
    https://git.kernel.org/netdev/net-next/c/f4f0e264b3b1

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


