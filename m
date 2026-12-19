Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797693033;
	b=UDqcLjU9Q9JEmtt83Ri2nWINjzLjtbLD+8rF2U8tru2Hu2vZjB2pIAI8gXQTY4yWuVMs
	 bcUoCfWRB/9e6W7xint1KA8C/eHzgrmQAd1Gp+uqSFwQHSg+F5IZ9fI3irjUPdoq7Xydv
	 AailGjJyzbIUEyD0clW6DVfHCpbjbgGGfBrIMJtHfoEF9dDurC7diwHIauyeXqbYWihfh
	 3Pi0tYGv0QyZ/e0agvD1MhCaO8VvrVFHquRa8OxnliZExY7XxtaQh4i2H0rxW3yN9kJeP
	 wSRoRsUh09Un8Zd3+cihhEd7WMuYXOziRbniX7FJRvSXEmYzc6ptktQ4h0a9NLlDf1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797693033;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=XSPsCctZrVQj2bSwgiomlpO2rRCGrd4zTh3KZw9D+KI=;
	b=TfsxoWGuOvdgVhbDcKPFXAMu19OkIdwNvDE1VY5A5uefioY2w12ONcdOvJs7hM1jLjFZ
	 3haTRhORbtt9C5x8BIf6nCH2pMhGkfJfPc7QKz+912egp3Xq7GUiyt/JgSoBE90GihXTK
	 +gcglFup8PB9Gyzrq5+dk8CKvDk07B+2Rmf6X+7EYEK2NB+UD+a2fJcL7fIpsqWwwNYIo
	 vcsYT//Lw6UM2K9MsJoIjmSOY1KYax5rn6ZObXqm4ZEUGL6KENHCzN1Te+RC3kJp+4F3f
	 kJIkTUR8+M82CjTYzKORnFIzAkPxOGCejPQcn9UrYENGsEUvoRqv81cWxNGPMD62kbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HNu5oNpF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC8CD606A337
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 15:10:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HNu5oNpF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 403D41F000D9;
	Sat, 19 Dec 2026 15:10:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797693033;
	bh=XSPsCctZrVQj2bSwgiomlpO2rRCGrd4zTh3KZw9D+KI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=HNu5oNpFisZmxim0iD3N1nEYq/C9SotaI7r+Exf9l7HmMHSBqeYxwNOqCA8CvQqUX
	 04zeBOEnvbPtT7VOJxCZVgfoGwLTW4SYHvSyiJossZdqFEB8RYSt0BHRQLZaIBKvH4
	 IcpiMmmgjQy8aWsSJqfrQqrBLbyBATFMdg95gBOcX4EgnBBv6nAAqw3+yT5K3Chfpr
	 NrOUkXVWpT1tUrhSD/EAlPLiwBS4hMEoYcuYPxQkH73UqBteWKnXoZ4oo5jUUQzHKi
	 cB9LgDA39BSV1T8jJJxpy4jzx3bdYc8xtHmsxnLjsVJ1/+KhL+OaTM/EUfZzHNBHBt
	 rQDeJ/c4vd96w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32A3F39358FA;
	Sat, 19 Dec 2026 15:10:33 +0000 (UTC)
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
Subject: Re: [net-next PATCH 0/5] fbnic: FW mailbox response fixes    
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179769303177.2357254.3720324712652296380.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 15:10:31 +0000
References: 
 <179701687884.268913.17750237306935361223.stgit@ahduyck-xeon-server.home.arpa>
In-Reply-To: 
 <179701687884.268913.17750237306935361223.stgit@ahduyck-xeon-server.home.arpa>
To: Alexander Duyck <alexander.duyck@gmail.com>
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@google.com, horms@kernel.org, kernel-team@meta.com, kuba@kernel.org,
 pabeni@redhat.com

Hello:

This series was applied to netdev/net-next.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Fri, 11 Dec 2026 11:24:57 -0800 you wrote:
> This series fixes the handling of several FW mailbox responses found
> in review.
> 
> A FW error for a coredump or QSFP read is no longer treated as a
> mailbox parse failure, and a failed coredump chunk read now reports the
> error the FW returned. Short MAC address and QSFP read data attributes
> are rejected. The first patch keeps the PCS and RS-FEC counters from
> adding the value of a failed register read.
> 
> [...]

Here is the summary with links:
  - [net-next,1/5] fbnic: Do not accumulate PCS and RS-FEC stats from failed register reads
    https://git.kernel.org/netdev/net-next/c/1c6fe5a8b256
  - [net-next,2/5] fbnic: Do not report FW read errors as parse failures
    https://git.kernel.org/netdev/net-next/c/2851dc6d9f4d
  - [net-next,3/5] fbnic: Report the FW error for a failed coredump chunk read
    https://git.kernel.org/netdev/net-next/c/accef97c9255
  - [net-next,4/5] fbnic: Reject a short MAC address attribute from firmware
    https://git.kernel.org/netdev/net-next/c/f8bbcc780bed
  - [net-next,5/5] fbnic: Check the QSFP read data attribute against the requested length
    https://git.kernel.org/netdev/net-next/c/5f0c3cffc8cd

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


