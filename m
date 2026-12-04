Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385606;
	b=kMJPgfjsgtS+1REab/0XFh1MIYtJjh8yFAC01o9hTde70/5IREg5WIajMnSnjLmReqdT
	 p58m2XKnYzjzU9istFyFoxrb5dZCa/LNqkPPYXGpwA7BbquFERATstExK2us/Z92U1MSz
	 K9TWJRaLB65fmJFdrIFg99R3koDezxjE0/Gj+Wuoo/+0eeHEZnBypdWW9U0MIlEgxPDYn
	 CQUBbw0daSWFRuzq5cPX0c9UvfIzQVOGZNuuviJIz7vBJ2/kdpwYvjlKTYrYoHKT8CgjD
	 RhJXiXv877BpaFh7WoRkppz+4wiwGQObDIuUsxHbqega8w3dpT2Z9tFoPFQPwK6e4Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385606;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=MguC0uJoivsS3Sd776GP+06QbSDDwWkajerRVppP2tU=;
	b=pmgX7cCzEVblF9M5WwQFkQfF+LPOL66wJoKdei5x8uKkW1XhAWjd0NEE6AT658ABZwm5
	 0axI6P7SMgwRT+E/SW7Y8M0fkCf82iSZ5Cs53R6IPvHRpPypp8/gsnMeYCug/5Q1HA3ao
	 ngZvxtm4ugY9h2pkiooOBTNrBz1cO85+w8lwrh547qbAgyVNNo1P+bve2JZ2sacfYL3gO
	 4rERBxASdbhBhD4PAtBlLn0s+5holvTxrBjCm2v31WW8fltlEKHl8Pqca3to9gikagjqY
	 LNRPnusYevtXsYOso9QVJk+f0BWuniwKDLxG6/0lEkrOknFQWWR1rAuthdyuNmp07SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SWOSE8uV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FEBC606A332
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 12:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SWOSE8uV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E20421F000C2;
	Fri,  4 Dec 2026 12:00:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796385605;
	bh=MguC0uJoivsS3Sd776GP+06QbSDDwWkajerRVppP2tU=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=SWOSE8uVqVjRKoQh9JV1J7EE2hc0mGWXcuG1WTZrvWXT3oxv5KUyHUONWUpfBGijA
	 +Lpn/jjCq3Ls9jvfC3DNnxey0Kj1/2YkkMpWheAUH9I2tMSNkeHsMiWHermcUVbXRx
	 ro9EdpSDOW21/inl/ANchso1ACtH/gdQ2bgCHGQU3y4yG4ni992LykB6jNRHkUZ9sM
	 5bSR+iEgnKpT1g43dn+Ru+KhvGCSEBJWyocqSEKx6grSZIni7ZlgL1xxny45nmQoup
	 lLWQT4+h/wg2cNQ12lLDGSfr2xMwdvovFv4kNdUw+m24nJ1C10NCApcBknDFNIZZU9
	 f4NXduxGx1nnA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3C0A3808236;
	Fri,  4 Dec 2026 12:00:05 +0000 (UTC)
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
Subject: Re: [PATCH net] net: dpaa2-eth: recycle the UMEM frame on XDP_PASS in
 zero-copy
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179638560440.1051566.4176405739707339034.git-patchwork-notify@kernel.org>
Date: Fri, 04 Dec 2026 12:00:04 +0000
References: <20261126151816.173729-1-pierpaoloiannelli18@gmail.com>
In-Reply-To: <20261126151816.173729-1-pierpaoloiannelli18@gmail.com>
To: Pierpaolo Iannelli <pierpaoloiannelli18@gmail.com>
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, ioana.ciornei@nxp.com, andrew+netdev@lunn.ch,
 netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Thu, 26 Nov 2026 16:18:16 +0100 you wrote:
> dpaa2_xsk_rx() copies the frame into an skb and hands it to the networking
> stack, but never returns the UMEM frame to the hardware buffer pool. The
> frame is neither redirected nor recycled, and ch->buf_count is left
> untouched, so dpaa2_eth_refill_pool() never runs: after
> DPAA2_ETH_NUM_BUFS (1280) XDP_PASS packets per channel the pool is empty
> and the queue stops receiving.
> 
> [...]

Here is the summary with links:
  - [net] net: dpaa2-eth: recycle the UMEM frame on XDP_PASS in zero-copy
    https://git.kernel.org/netdev/net/c/5a3d7fad06b5

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


