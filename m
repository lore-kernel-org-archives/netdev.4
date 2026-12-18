Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797636018;
	b=H3rOht3LNBizVBjfY+piRKqe7rwE9vWlI0Ef9Gn0LyJGENDEucJ9rFe9mlZdLg1BgDzg
	 UTOOeySJ7LHQ6RmeI1Jx6popbAcpOfY4qirftRWkQ8yRwuzxjcJRRwxVS4jGpEOLPMCD5
	 DBzJVqoXsmJBM+1Lm1+sLB1T6KdyTZGOy/Tq7s253N03RKr70zUIdgbkVu18mIMlP5JcV
	 YLL1u0oR7/4iVuTsdi9cBGK5C5UbbkyJ6nU76+FLCEdO2Bl+v+FhfIYHk69Apt0llV8gW
	 1QKnIumvUJ4XbAgI9pkVSjgsy5o38KA/TJa7LZYzlZp1RULd58mt97Ft3+DDLE5Ts8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797636018;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=vXkKD87yNXiORs+4ldpcyB474SKDJITI+LOteZW/FLo=;
	b=jlAxAFvsmRp596kTf8nENqnsiKs8LaT9Q5Q7l4rupVNbDSbAavgyR6nA1RceGq3QH4Vy
	 8W0Mp9cC+CjPK9trC4c/vHPbj3UhzgB+h2mrGGqUMFejDvTdwCwlw+zHgrn+9d9DvqX3z
	 e9hT1LpgmXC4QX0FvqKPVd5YNB978ygzruJRhS0vNEvI5WoSMyvQQg31dxJPLf5Nhaad4
	 HQqHwjeOeOMJiBq0+BBj8e9DbZ53lEq2L08MrAtfxO7pYQRWWmLyKjgnMhC6ghsLBOKbn
	 Jd9P7mgzpVb9/yJHTRmj56D4AaIUPLu9adTRymm2QcIse90V0Z7wBxSyjp0EDhVcNZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b6i2PfwB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FCEE606A690
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 23:20:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b6i2PfwB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7908C1F000DA;
	Fri, 18 Dec 2026 23:20:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797636018;
	bh=vXkKD87yNXiORs+4ldpcyB474SKDJITI+LOteZW/FLo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=b6i2PfwBZwb+wPGwMP5fGdaO4USjvLVO/c18eAgNIg/P21r3P98SFp89STwja4Zew
	 5kHocnVnj7nzIzOdG2EZ8fBnUzxFTWkTY+sI68yazVpwBJjm9/HAeE0r5Lu+ZfcaSE
	 gNDgvzz3I++jvyuzzXv8s1S5DC0JCanFHGPJQVdTfWWDbm8bCQNfSRmSqkbyMkLMYe
	 kV7M2TVEvZoD2A6mTC/tk1uCA7GpH2qNijIzdVngBBFNYXqT0sHWNIj4TG/t7Nr8vL
	 2tdBJeLAE83cS61McEsACw1LT7utNOcSL/RnGCS2TACq36JNeh8PYSB+E/gblv3Mqt
	 +3mP/gOR/89ig==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FB44392ED76;
	Fri, 18 Dec 2026 23:20:18 +0000 (UTC)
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
Subject: Re: [PATCH net-next] tcp_diag: reuse scratch arrays across hash
 buckets
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179763601699.2024598.10271303690756694464.git-patchwork-notify@kernel.org>
Date: Fri, 18 Dec 2026 23:20:16 +0000
References: <20261213222031.2060107-1-dave.seddon.ca@gmail.com>
In-Reply-To: <20261213222031.2060107-1-dave.seddon.ca@gmail.com>
To: Dave Seddon <dave.seddon.ca@gmail.com>
Cc: edumazet@kernel.org, ncardwell@google.com, kuniyu@google.com,
 davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sun, 13 Dec 2026 14:20:31 -0800 you wrote:
> tcp_diag_dump() declares two scratch arrays, 192 bytes together, inside
> the loop that walks the established hash table. With
> CONFIG_INIT_STACK_ALL_ZERO they are cleared on every iteration, before
> the test for an empty bucket. A dump pays for the clears on every
> bucket in the table, including the empty ones.
> 
> Move the arrays to function scope, so they are cleared once per dump
> callback. No functional change: both bucket walks reset accum for each
> batch and write every slot in [0, accum) before reading it.
> 
> [...]

Here is the summary with links:
  - [net-next] tcp_diag: reuse scratch arrays across hash buckets
    https://git.kernel.org/netdev/net-next/c/7294d37c32bd

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


