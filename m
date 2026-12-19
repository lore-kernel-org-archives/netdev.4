Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797704410;
	b=uyjMNAoU8esW4tfn5L4EmUUvAUVviE3/gM48XtKio1GhlsSpaEkpSSYV9zP5p6/hVoCm
	 b+8P2MD6EanVgIcbRmAvT4dyOyi/xDg7GnUULaLlpSpitTyfz7h//LCSYE0WXbUfSWkPV
	 PTZVjE6JoCBNHSVN6SAqmlLSeqsZYbrKyO/BSKzSf8yRkznxlQ+QWAln3pMe+xATbQr+A
	 UV+ro3CMB/k5PgsNhz9WGI5yhnyBvNQidwSLx66y/KbGySnbVz1991xvAAm8qFbR6Of9e
	 6IVKvflGXZKFIhpOgW0Xceot7LZuQeVsUh8qYKlhw+XLqJYi7mzeVvr9hHK+uxUjU3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797704410;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=dm3DM/SVlZwDatImHAf1QbenxPqIkU8hw4eJHe36S/o=;
	b=WQQtu1EL/bF+SND3OtyUS0cYJAsIe8s+LLc2EQzTeQ2h0qnX4UZUYXG+v+6ABO2+oUA6
	 hgiGPP1EVXI2gBXtuWpE+ppRA2N5+L3gOw4hnq1YUEXLyA9P0WPf/HweQD2h+fSVVD2yY
	 IntoOp4yW9viIqpIfuSEbWY4J3h22WsYWSsqIUjrhR9OLQCSMtJzd097x+CmTSPcQ0ue1
	 tDhd7CtPugOI9rFC4Twv24rvCaKQgssTVArJrfpFnLBcovk7JW2HzBO5OJtXhaDH2z5Fi
	 wkqS05uNH5zkgljJjXnAfRBsZvYpw6YXZY4C2QxZEbMM5BNwYeFQZ4o5bHx2bvMRNxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lKkqCFdR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62CC1606A334
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 18:20:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lKkqCFdR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CC651F000D9;
	Sat, 19 Dec 2026 18:20:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797704410;
	bh=dm3DM/SVlZwDatImHAf1QbenxPqIkU8hw4eJHe36S/o=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=lKkqCFdRTgygTrRYCB8hVsMFyci0MPpKMwHUFxzaiwSucVxz71srme/A0m9IcQ7wa
	 f5g2nMi4EfPqSeJEaYVl/xgpqo07NlXaEMaD5W8O7EunwpJEYl2nDe3WjRGnRjiVDU
	 r7gsnxR5EeMF6Lp3BAwaIcPm33ZfbjaKPS9yEwsozehtbBTfrtYQO0dFWOP3D/0fI4
	 +FZr40GJ1m6YjlWAtcYBVmnhGQG6dAxTs/eD54HsabGqbkI2+rL26yTL0uwqVhVqUf
	 JAoczU02L9gH06ye2hIq/WHPBydhHpA7XgaeUEJ56D7+JsZAOR7E4eXqpYVMpSX2TD
	 fZvEnTtIhwDMA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32A7B39D0C3A;
	Sat, 19 Dec 2026 18:20:10 +0000 (UTC)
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
Subject: Re: [PATCH net] net: niu: take netdev_lock before np->lock in
 niu_resume()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179770440875.2427616.10621336326269829742.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 18:20:08 +0000
References: <20261217130423.2741683-1-sashal@kernel.org>
In-Reply-To: <20261217130423.2741683-1-sashal@kernel.org>
To: Sasha Levin <sashal@kernel.org>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, kuniyu@google.com, romieu@fr.zoreil.com,
 netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Thu, 17 Dec 2026 08:04:23 -0500 you wrote:
> niu_resume() takes np->lock with interrupts disabled and then calls
> netdev_lock(), which is mutex_lock() on dev->lock. Every system resume
> or hibernation restore with a Neptune interface up therefore calls a
> sleeping function in atomic context. Debug kernels print "BUG: sleeping
> function called from invalid context" and lockdep reports an invalid
> wait context. If dev->lock is contended at that point the task can
> schedule with a spinlock held and interrupts off.
> 
> [...]

Here is the summary with links:
  - [net] net: niu: take netdev_lock before np->lock in niu_resume()
    https://git.kernel.org/netdev/net-next/c/bfca80665c5c

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


