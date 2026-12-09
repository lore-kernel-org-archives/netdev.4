Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827208;
	b=pI7pa4KWRHoLcdlboh748SFo4CpGkT2OU7Z3GLRx7P/dY9qhGhzcbVcLTt2BY91gQszQ
	 6fxvk4nMBt+KFDgjF5VDqjKIcWPNNoGzAEEpQgLNWY7td7PyN4KYUflfQcznCZQFVM3eS
	 bpgWrb0ty7hGNNtyhlMuEvR5IRbWEC/+5kHiGxD1q1DH75vUvJaKQaGU8vDj0khm2fyUP
	 V6izSB6MSF5NpK26HrTHFcN8tXCt1cYPpgljWeT2MGxFJs9l4Nz3eo/vjkAwxIdcpnJ6E
	 MHIfyM4pA3flj4mAz4fCxymDDt+IK2xKRUWtxcSIrDfi7WdAVULcBLFVEGJ0P0tmtpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827208;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=f31SVOCIaQ1XHRahLZDNCynTJ0A/m4PJqntmy3hrCTg=;
	b=X/knzXc6E/hjSa1knTJZKth6hSef+DGU41agh36g0NFwRfwkKcvP0uzJvJiLuaBMhoNO
	 ar9Q/RGqe0VDX6db5AvflCGBhYKW34skAruSql5VIVzzrxZzdbVSPG5YMLG3daM4/OYqz
	 slkDRR2uFLK1ECl7m0H7g2d++taew1ulgj40vAWaf4X/boIny/NNvMsWhnPHqF8sgOfGi
	 1mefHKc5QJCKNtmtNCr2IaEcJ+Yd4MxH0zLsLOkjWi61AXbxjCtAacaC0qOadEFJK5lKO
	 vZ+94sq/T2BdFAbFguLXFp/4WyKu9udYmHYwt7u8qBVfJsXMjaniHVBaIWgF3qJs4pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="k/kTUeIW";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91DF160A260F
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 14:40:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k/kTUeIW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 277441F00AD5;
	Wed,  9 Dec 2026 14:40:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796827208;
	bh=f31SVOCIaQ1XHRahLZDNCynTJ0A/m4PJqntmy3hrCTg=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=k/kTUeIWJLoZJjiE9vXxAYaD8YBpA5TTkcViYuyxjkf84tMoDqEHxWk9Yw/DiKo6I
	 ZrgoFPpB3Z1Vk1RWD0MHxqdq1VlHSkj6LBRk7q2YQi9aNrrLYK9loEYUcRjzNKQn1Y
	 PIroPMaZtmmE+sJFyEWR10IVP0xaRm1iAjjP7A11NQjQ8gGgTs5opP8WuapPpueNDv
	 b1lTrbtgYI1X0jYaLitaWhFOYFYC3AaakNrZZk3mrFuKuIyGHrTP9l2lCKH6blp9tL
	 cqobUXzOEsjLMeQnIIOXGb6+BlJtgMN+nAg82f/oe1C5Hi5+zdP9VvHvqqeGu+7ijM
	 STFKa6G7r/Avg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CB6B3809A18;
	Wed,  9 Dec 2026 14:40:08 +0000 (UTC)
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
Subject: Re: [PATCH net-next v7 0/6] ionic: FEC reporting fixes and
 .get_fec_stats handler
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179682720690.1928872.14886005339988686118.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 14:40:06 +0000
References: <20261130-ionic-get-fec-stats-v7-0-730c1672f561@amd.com>
In-Reply-To: <20261130-ionic-get-fec-stats-v7-0-730c1672f561@amd.com>
To: Eric Joyner <eric.joyner@amd.com>
Cc: netdev@vger.kernel.org, brett.creeley@amd.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 vadim.fedorenko@linux.dev, nikhil.rao@amd.com, edumazet@kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Mon, 30 Nov 2026 22:48:52 -0800 you wrote:
> Add a .get_fec_stats ethtool handler, and fix the FEC reporting it
> depends on.
> 
> Patch 1 makes the driver write the IONIC_STAT_INVALID markers in
> extra_stats, and take the ethtool -S snapshot of that block, one
> counter at a time, so a reader that tests a single counter cannot see a
> torn value.
> 
> [...]

Here is the summary with links:
  - [net-next,v7,1/6] ionic: access the extra_stats counters one at a time
    https://git.kernel.org/netdev/net-next/c/9676b274d1f9
  - [net-next,v7,2/6] ionic: report FEC off as a supported link mode
    https://git.kernel.org/netdev/net-next/c/6a6e5f3d252d
  - [net-next,v7,3/6] ionic: report the configured FEC mode in ethtool_fecparam.fec
    https://git.kernel.org/netdev/net-next/c/22bb824a40b9
  - [net-next,v7,4/6] ionic: map the FEC type through a helper in ionic_get_fecparam()
    https://git.kernel.org/netdev/net-next/c/1892bd0e2a27
  - [net-next,v7,5/6] ionic: report the operational FEC mode from ethtool --show-fec
    https://git.kernel.org/netdev/net-next/c/55fd85f7f6d2
  - [net-next,v7,6/6] ionic: Add .get_fec_stats ethtool handler
    https://git.kernel.org/netdev/net-next/c/5e424a51d669

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


