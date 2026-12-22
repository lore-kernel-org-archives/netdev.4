Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797981010;
	b=U6JmGVBRzC9YV+E4pCIk6X4xeEmT/KDPPLHdMI6ZydhLktrWtyHztzxx5IQcI6fGY7U2
	 /V2kOhWt22YVWZvvU6do5Erbw+ovCovFchWqKQmA8E7Mn+bhR7OtMuD3cZcw+Mrl4xb9V
	 27HXMLSFMMTkpV1/91vzExCEv4zmzmLwDMHI8hkfodJcTxkiq5E1w0mPKs9au6OTU58qU
	 YIs58r+zd11bG2Tfr/wZKNP3hHJ5I/dckMVl5X0NrKMh2CrHpOLJmwyXoXMtm21gTuZ7M
	 /O2txmmWGDIs+CGLFzMQrT29Pg6GMlngg5Y1YzDxFTwFPcgqnvrIwhwADi8bjEqNc9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797981010;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=ZTR7D/O8G7qikbnU67mdcCuGB8/uAb366GfgY9d25I4=;
	b=npmXDXTmOpj6FgPIY2BvV9Y//hEuDDkPF/pD0b3VbWy3VZHWHNmkeoCZLLRomRg6mW2+
	 WNKD92vG+sLB/YSlk6efyOCCcD0w95OPsgWfjqOo1J03W5l+clckHJZXksbtG6Ar+PtXq
	 lg5VI67APV/jderGGKyp4b3KTKiHJO93r36AH6S4GGKpEhj/en+F3sfiJ+Ya7NzdRkhzP
	 uFYI57kFQp3+slIPqOLJBWBr8tZUgRWYN//Q6rLFdrYXZ5oUwRZuvnmZVUA17wrUTkD0S
	 orVni9bYm1F1jFBEnz58USP40uJ2gjjgeFfJi7tuds38//hIdPYQnfnfUScg0OOfMmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ngSMVsrb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36CE3606A33F
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 23:10:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ngSMVsrb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 012241F000D9;
	Tue, 22 Dec 2026 23:10:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797981010;
	bh=ZTR7D/O8G7qikbnU67mdcCuGB8/uAb366GfgY9d25I4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ngSMVsrbVXiYsqns1yYVPxbIIRPuEFywWLsIFhvQ9B3a9Onwj0oK9AtVSJOcjK2fO
	 l7dUjECghgjSiBNR72/60zSLcABVMXU94ujVt110CKQDfwVyjbLhvEacADb4lXtLar
	 Iwi+BTkR0LH899BQtqmBoZUl4qnVukejQ5vUacFpKehk9Jga6c8mBEM3m3fB4geX2a
	 3kQOY6SjZo3UCrF5jtDiagHSZfsdJgFkixyuQVbSeU0aPbcKcsyu+qDm4tK996aQP2
	 9S1RyvPgf7uwbWSvi2s1KJ+r7tW0JzvjemfG3O5i+alKKU4uWKjG8vVxFenrtfWtUn
	 dlrI210aYmgEQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9CF03808236;
	Tue, 22 Dec 2026 23:10:09 +0000 (UTC)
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
Subject: Re: [PATCH net] net/sched: pie: do not let prob exceed MAX_PROB
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179798100849.1335774.13888774557825676176.git-patchwork-notify@kernel.org>
Date: Tue, 22 Dec 2026 23:10:08 +0000
References: <20261217160100.823430-1-edumazet@kernel.org>
In-Reply-To: <20261217160100.823430-1-edumazet@kernel.org>
To: Eric Dumazet <edumazet@kernel.org>
Cc: davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, netdev@vger.kernel.org,
 jhs@mojatatu.com

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Thu, 17 Dec 2026 17:01:00 +0100 you wrote:
> Blamed commit changed MAX_PROB from U64_MAX to U64_MAX >> 8, but
> pie_calculate_probability() still relies on a u64 wrap to detect that
> vars->prob went over its maximum value.
> 
> vars->prob can then grow up to 256 times MAX_PROB when the queue delay
> stays above the target. This has two effects:
> 
> [...]

Here is the summary with links:
  - [net] net/sched: pie: do not let prob exceed MAX_PROB
    https://git.kernel.org/netdev/net/c/a050b073d1df

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


