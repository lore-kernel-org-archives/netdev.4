Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617809;
	b=uzLVN9PEpzsOxbnXtq2WH4O6UmnxO1uI7pOc164cTL+0wf/PriC6zQJTLOW+zFRek/0V
	 ye9quisgpl7YJEU+LONwar87KKfQIx83bgjjHlloJ6aGLODX2nJR+oFg7fyZmOZ3lT3X0
	 XHVIRoBEHJz++gSe3heUSEnXtYgpFpNjx48aZE8QhvE7o9tDaFbpi8B6tw9eXPXPO9umL
	 xpR801F0k481/D/mWpfFhkjtvagDqBB7970YTlL+eHTG4KUU5CuRDzivpx7yUWrrdYVSV
	 vdfDoR3gfvkij0Grvfew/kVUSa6cNg3z7ns+bhGzsAySSSlPfaovI2oqL8Ii3F9NrWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617809;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=NGhLwGN0H3EL7R1yUI76qjkhdhQMbgDn7AqcX6MKsME=;
	b=K8lWVZ+asL5dSszPX6UCPcAnCCiI2y48is/DG6J8FdVZb31J/9C+rIoq3TNSrmNDhUZb
	 ItRrYeGvk2J0w/VawUg5iDX/nYyCFOHjY3ZvrNP5cPr0mFUwepK5Hm/BGx/LvT/9Xa5oP
	 MyG4ymoFon1posb9pM+HEMEtS6IgnPheyAZRR+a0qDGRsg1vyR1CnNEoRNheQgDTpNBAp
	 jgHcmsM0Nn0bdpoASiQL3I4L/XkcnE8ps6RijYTpnbH5bLApUgP9aUYrgoVFrym9oSMRK
	 csTEMCIixNmPNbBkMz9fSH9mR/I/Br74dsPKAcRq09+PdSmhy3VGRqhx1lnsPtdO5gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iCt+KXfo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCC1E606A330
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 04:30:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iCt+KXfo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6367C1F0093B;
	Mon,  7 Dec 2026 04:30:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796617809;
	bh=NGhLwGN0H3EL7R1yUI76qjkhdhQMbgDn7AqcX6MKsME=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=iCt+KXfoDoj3VHlxIv3nFnDfXC31endh32KHeGR2ODgTuMh51ofaDdub8LF0TBPr9
	 bBqIrXz+aTMXnibymuYBMOlwf1iHuM0v1Ia40TQgzAEMCkXrNzte5Zjb0GKqAx5hNG
	 Jmzsez7QRZ/Y5o+iw6jR18LtdYOb6RlsukrsJwaDM2kEJBQdtvRFs1pY3dWXu/X9Qf
	 pYu6XtjfqX1isJEdy6gFbKmfdZ34yIL5/cgZGcrIOeD+/dZpsu+Y++P5BhSqAviJhN
	 y6S4uxurpjv20ru5Ntm+yCNlWDpxg5rb2Yf3VLK7c1EiozUjIyGvKsEEup4G6rHujr
	 2XnKNomdBSnmw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59B1B3808236;
	Mon,  7 Dec 2026 04:30:09 +0000 (UTC)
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
Subject: Re: [PATCH net] bnxt_en: Acknowledge the NQ before completing NAPI
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179661780790.3387864.10588970994007504226.git-patchwork-notify@kernel.org>
Date: Mon, 07 Dec 2026 04:30:07 +0000
References: <20261203112343.3524699-1-bjorn@kernel.org>
In-Reply-To: <20261203112343.3524699-1-bjorn@kernel.org>
To: =?utf-8?b?QmrDtnJuIFTDtnBlbCA8Ympvcm5Aa2VybmVsLm9yZz4=?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org
Cc: michael.chan@broadcom.com, pavan.chebbi@broadcom.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu,  3 Dec 2026 12:23:39 +0100 you wrote:
> On P5 and newer chips, NAPI tells the device how far it read the NQ
> with a doorbell. Currently, a poll that finds the NQ empty does so
> only with the IRQ re-arm, after napi_complete_done() returns true. It
> returns false while busy polling or deferring IRQs, so a NAPI that
> completes without re-arming never frees the notifications it reads.
> Once the NQ is full, the device stops notifying of RX and TX
> completions. TX times out, the reset fails to free and allocate rings,
> and the device stays down.
> 
> [...]

Here is the summary with links:
  - [net] bnxt_en: Acknowledge the NQ before completing NAPI
    https://git.kernel.org/netdev/net/c/bde171e8b8ed

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


