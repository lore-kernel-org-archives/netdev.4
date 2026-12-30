Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798657210;
	b=a1lqkBwkxnXxrPfUPp3lz586OkWM5MP+YgKd5wPTFnEpv7DCLHFAduzQkS34Ce+7k6yV
	 BauA2xtkwB9LtZ6WeEdjlL6Rwio16j9yKVqwrkD103OYu1+L+bmyGupSPF8CzbwCtBMh0
	 tz3Voqm2Wec+6MaBkqMLDJO3Sru7x9O09+zJvIlMZNQ/nC93cYuOpkmETf77W5nJmzRJd
	 THobUv7XnBUFzjR6DJQbjzTR4Zw6d2LDkTxcR+6U9lAb8ikA3hnIWpvPO5Zqn9X5Y0b8X
	 fP+Lcosn3mOccyejFeV/764AThzBu70/fYNeFeTeC09t+oshLEX3A9Cdum981FMJ3Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798657210;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=MJGOr+U8a0/7Cnuo12KZrhnxY1io7hcurBtT4iHt308=;
	b=rCtr8ZvtviDNUic0Y/WEZKRxdHEJjTRFo44H5P58Z1QDPu65CKtN7IgcVH9FBP8TwnV8
	 AVW9gnzYN8I9LDKMFWyNZAGd5McbFBQbQP14TAjOHHd+RxjFhezHKHa2hjeW2/cdr3cL4
	 9nOIZkxeuJ4p2nbsZ/f72+E5StFSl4lCQPQ8xfSMhNCQ/hCa3nXQrX5q3Z/tN6eqOExQv
	 MFdIgToHdvs7yuO870AWaFPQ0pfp7EEGZsWwbF8Z1UaXTEmpdaNsOrpbeXd/dTB3bbT7f
	 h1xwg7AFTFs6LneP/BNOzQiNDV83WyD7XbV9KalzLMGQCQL34T+Z6j6CE7AaT/TNA6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K8vGcruA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99BFA606A685
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 19:00:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K8vGcruA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 462651F000DA;
	Wed, 30 Dec 2026 19:00:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798657210;
	bh=MJGOr+U8a0/7Cnuo12KZrhnxY1io7hcurBtT4iHt308=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=K8vGcruAynRnzfgl3wAlca0EWioZ09CuAo+NHsScHMJbsrw9P0EF68s7jkRb18zlQ
	 j347dqeTJ4q7S6TDsv6Ri4DDGM28Bcp2fxJB8OGYOc978rl13obJ7uAZEGltSA1qrZ
	 uAiIWoiTRqaklA1iW0ReOqMregzQP5JTqjOoFmcPlOZwVFX2cV8O9rMcajZFoGYPT7
	 1E3NdPJpIsnMf38nz0PPx4KHDl7ImeTWQM0fJiL1+eK5DOSIvRVHIDt+Ir49qg3oak
	 rW3vcvQnb6dyJ9bIfy1k+vt7j3cS1nj4bnZLSpNhKZF8NPOUWUNEnezVrQpC2GrxB5
	 h1Rv8u9+8q4Rg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3CEBA380820F;
	Wed, 30 Dec 2026 19:00:10 +0000 (UTC)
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
Subject: Re: [PATCH net v3 0/2] net: phy: air_en8811h: fix CKO gating
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179865720877.3634766.15834709432703004263.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 19:00:08 +0000
References: <20261224-en8811h-cko-v3-0-59f82241dd1b@gmail.com>
In-Reply-To: <20261224-en8811h-cko-v3-0-59f82241dd1b@gmail.com>
To: Dawid Czajka <czaja52@gmail.com>
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, lucienzx159@gmail.com, bjorn@mork.no,
 lucienx123@gmail.com

Hello:

This series was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu, 24 Dec 2026 02:58:16 +0100 you wrote:
> The CKO clock provider of the EN8811H and the AN8811HB has two
> problems. Its gate ops reach the MDIO bus mutex but are called with
> enable_lock held, and the clk_save_context()/clk_restore_context()
> calls in the PHY resume and suspend paths gate CKO on the first PHY
> attach. Patch 1 moves the gate to .prepare and .unprepare. Patch 2
> keeps the CKO state per PHY across the MCU restart instead of saving
> and restoring every clock in the system.
> 
> [...]

Here is the summary with links:
  - [net,v3,1/2] net: phy: air_en8811h: gate CKO in .prepare and .unprepare
    https://git.kernel.org/netdev/net/c/9685e423e4ac
  - [net,v3,2/2] net: phy: air_en8811h: keep CKO state per PHY across MCU restart
    https://git.kernel.org/netdev/net/c/840ef4cc3074

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


