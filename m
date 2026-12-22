Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797903608;
	b=QfQj7n5ecvHt8oTdL+ayzAgKIYcv/TiApjwUHvfcgpymPokou/OYndVDUSd56dsWOCrh
	 8W8giSAn39FVWJn27XdKzLRDJNYxs2m3bl4fxQG0lmPOqC52xAq4v+SJ2nHfNQ8c89ezF
	 f3eySuMcKH97HtNE0s6WXyytZt4gevKIWCnWcsLQYhjnCBuDDg+ey1id0VXLxzyCxgeda
	 E9qndDqWeRXI4L2l6DVsguJc0VMZ6SgaVQxYBy7DFxfF8BOGS3gsZsqY0PCx/MnbeGMFu
	 xbfAEVk7lcwyD7rBwpiEu3l1hSOXxepvvIa9vVsHe0VosjKSa4DviVJRBh4VYya8Pyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797903608;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=WZP0JNRAZ+0jlrcATb6sCIYYksCaYXH0G4+vJesh0zQ=;
	b=fr49bC+AENHh1UVzB19XXz4X9dutXQY2Ekmbo4EJq5taqJcn8gCOP0Zjgh+krm7+VImz
	 41NptKrm1R9Z/4xwet/CfEjDI693o8ZEUEFhJ9L50kh7sJGGA54WoRzlRLqic31lk/xzy
	 J2Tg5iFQooTEpl77GZ+pdpJZ7j+I4o/4XUnfn1AxMqteD+CNcX1pfxIdU6J4dpk8CPN3L
	 aZFl1cd5RpbQXOIPWI1iqej+wmcWruOls93Eid2avaCJWu0X8hp4iSC+k8hhPlHzySnTy
	 okRNAMuXNg/c8C0h3vFecmgUMA8NL3QBWYMDJOyifh5+1LDsLYoa1uNE3dcaUkjxVeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kMsWGBoW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 617E0606A33C
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 01:40:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kMsWGBoW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 007D11F000D9;
	Tue, 22 Dec 2026 01:40:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797903608;
	bh=WZP0JNRAZ+0jlrcATb6sCIYYksCaYXH0G4+vJesh0zQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=kMsWGBoWSZ+vZF1rS3WMIvSVTPqfPc/AGpLISUNs4CNbQx9+7nWfGBMT2FZIye0hV
	 cclLrMqhR/0F6B/mpu9LuBw6c/A4Wi86fsVgrAvyswozUJCger+hWjziHOgGhgUE1J
	 SKDOSzGWZK3G3nbprMCMsLvwbtog/ZxHgoxunU4tDHM1bknDP7p++JtdJuLJ5Trf8i
	 Bnq/xwW0qE+OpScbhikCVlIsA3fuF3LZL+x1QXMn22SV5aeONTsfvoYmQFF+76EyxT
	 m8cvOFNOfwtGdT9hQjwvMfdW5bqIeqUu9i+BUXtaiqAGF/3s51LSGDZwrpdor9k7pF
	 qJ+gWWNiFwifQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9C573808236;
	Tue, 22 Dec 2026 01:40:07 +0000 (UTC)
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
Subject: Re: [PATCH iproute2-next] tc: end show records with a real newline
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179790360649.524085.14289722500152800358.git-patchwork-notify@kernel.org>
Date: Tue, 22 Dec 2026 01:40:06 +0000
References: <20261217191528.533547-1-stephen@networkplumber.org>
In-Reply-To: <20261217191528.533547-1-stephen@networkplumber.org>
To: Stephen Hemminger <stephen@networkplumber.org>
Cc: netdev@vger.kernel.org, dsahern@kernel.org, jhs@mojatatu.com

Hello:

This patch was applied to iproute2/iproute2-next.git (main)
by David Ahern <dsahern@kernel.org>:

On Thu, 17 Dec 2026 11:15:28 -0800 you wrote:
> print_nl() emits _SL_, which in oneline mode is the backslash marking
> where a separator newline would go.  Using it to end a record leaves a
> trailing backslash and no newline at all:
> 
>   $ tc -o qdisc show dev lo
>   qdisc noqueue 0: root refcnt 2 \
> 
> [...]

Here is the summary with links:
  - [iproute2-next] tc: end show records with a real newline
    https://git.kernel.org/pub/scm/network/iproute2/iproute2-next.git/commit/?id=f12e5bf3f464

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


