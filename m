Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796055023;
	b=4+mVTddQ8x0sUPDAsJgK66eODgIFUEl8/JvEjFI8Mu+fLNpvF4gqck/txgmYEwyPzCZm
	 OGWSBBqj3HQKGgcp0jlJ/w4HHeVdLnkKKB21SSY6b/DBDjucB5Su6yQMK2QEeRZ3k7jtE
	 Yc1nu9G+hI2gm/AfheVgzC+d3ecZ7FlIffPrXfvbGND19zNd2IT6lLaScxa9rQU4PNbpp
	 W3J8R4R7M0ltR/EdYvxhqfQV7ZvkVe87HEVcX8bw2nzCOrt3Jn9q/NGP4dBuqiQ6T4qo0
	 tQ44lkPlT8WLrMT03gMggAkoAnqvN3wo3ED62gvr7MIMXJCTeqgdIjZZJJgwxYjRFPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055023;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=OUEaJmwqESdxvM4jQnf2GsYhNycFKOoZfJZCx4C7VBU=;
	b=cqi2vGptKpuKJVdjZQnVa/1ILFE4HrfDFjdm/IzMYo62q7JfZg31d+vTVPgDWjqUq6B0
	 mv6TvjujnFon3uO+zFGeaqA04kMoE/hGsqwCRf76b0o9klPDQ3PLlXzyRdBybunXsLSvd
	 b9NUmUIfYfw0EU1vi0fMxQPpr9yA6XpdgJv1/gCp9EPum9Q6gSJ64i4ffYFLm8nNtCdSA
	 kjAaMtEKQXJXP0nAABsdHIXVTqDwqLmyP4vreIVwb4fbGExOwKEfBOBgjGRH+HMNbW5nX
	 Wlmtqf9yelm8jiXq907zDNeSNzu3EMufusWSEr9kZzBT8JXR/BFrD/osoToC9KmXAnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FirZvujs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B34FA606A31C
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 16:10:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FirZvujs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 802BA1F00898;
	Mon, 30 Nov 2026 16:10:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796055023;
	bh=OUEaJmwqESdxvM4jQnf2GsYhNycFKOoZfJZCx4C7VBU=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=FirZvujsSUSAI71La7po6PCM0UT0G3W8BWiptcat3Bl6rwULJRxH+JDBwwgJb8KIb
	 NBokSvQV4ghN3LZHCK+AyzNpeTZZNO2l2qjewmF7I+LcUz1nZ5grHso6pJl9PYt4fb
	 VdvxI6se9nq5h58sVJMvRpny22qLr7y6BBoyE1y19XxvyER/tdkocAWlwBXEj7i8y+
	 vpC8SewST5VwZwenF1dJSLumcdrf2R+1+Obq1rRIdUvu/RFM61UnMyZgu75XYl/IGk
	 djNyfSc3VNkFd14r3RnDGiqnKxsybX64y1U6Wq0tAwM1zV7WG+VpqRxfy9lolL1CAT
	 1B6Wn2SiqmEzw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 7173539E4DAB;
	Mon, 30 Nov 2026 16:10:23 +0000 (UTC)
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
Subject: Re: [PATCH net-next v2 0/2] ibmveth: two TX and reset fixes
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179605502199.3403811.4379247868395033122.git-patchwork-notify@kernel.org>
Date: Mon, 30 Nov 2026 16:10:21 +0000
References: <20261123075102.2962-1-mmc@linux.ibm.com>
In-Reply-To: <20261123075102.2962-1-mmc@linux.ibm.com>
To: mingming cao <mmc@linux.ibm.com>
Cc: netdev@vger.kernel.org, nnac123@linux.ibm.com, maddy@linux.ibm.com,
 mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org,
 ritesh.list@gmail.com, sshegde@linux.ibm.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linuxppc-dev@lists.ozlabs.org, horms@kernel.org, davemarq@linux.ibm.com,
 haren@linux.ibm.com, ricklind@linux.ibm.com, bjking1@linux.ibm.com,
 shaik.abdulla1@ibm.com

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sun, 22 Nov 2026 23:51:00 -0800 you wrote:
> Two independent bugs in ibmveth that exist on today's kernels.
> 
>   1. After ethtool -L shrinks the TX queues, a sender that already
>      picked a removed queue (AF_PACKET PACKET_QDISC_BYPASS, pktgen)
>      can memcpy into a NULL long-term buffer. Drop that packet, and
>      stop TX with netif_tx_disable() so a sender already in xmit is
>      done before ethtool -L allocates or frees a buffer.
> 
> [...]

Here is the summary with links:
  - [net-next,v2,1/2] ibmveth: drop TX on a queue whose long term buffer was freed
    https://git.kernel.org/netdev/net-next/c/eeb2b4377350
  - [net-next,v2,2/2] ibmveth: do not reopen a device that was set down before reset ran
    https://git.kernel.org/netdev/net-next/c/60838e936e1c

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


