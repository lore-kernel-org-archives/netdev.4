Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985821;
	b=cCybCtY4zYf9s5mZwdBcC7fhskl/FcbBuFjmDCtTa713mUf42X1nFOaFiQKlI4a+THpS
	 WzoUDtGMy9ENGxIPROMc9tljFUaJC8yDUcJAyclQWoef0zjdRdhdCw90KF4J7vKRa7bMP
	 6WsXt5d36npyty/+jvbDkea2SKLy2F+7oKbe0WWKzq+121TuWgxSTxIAbPmwVWdCDKmlH
	 rAYyCp2Syao7fhoC2B6/0D3PBFQQNpNPosrcT/pOD0EEEZD85a+DQ5l0o+rOrmYo3QmHf
	 xsgHoNGQ1YWOaq29DZbqW+78gMCMV3JUqPbhDX4d4EIKjuhVcHR0CxszZDRQrNGk9uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985821;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=0tjtZiccdylaYbVsDQ3Pqjt1qw8rfAfQg+OtUCKooys=;
	b=nPU5QauzW2XC/26r6wF5/+pJiOcVCyBWqFdis7ndlVULSr9fMULZkyWyEKLT5w62xzRs
	 sYmseL69WVwHr7wguKXrNSJdxFemf87EB35Q87FTXF7equCXbb6SUBhV1sg4XznwcpilS
	 bLdaDg3sifVaek/NV6DsnkQxe/v0f0Vi7QeOqWULUuHcxcYtr/r8fgZBd9+LccyvE86B1
	 E9OLhb5Dr/8+9YYevtbQBDG06jDfiaSr7TESi7SiWnnt7zVSZGGjywlofrrA6oAlkJo5q
	 pWo79nff9fLOqY6WDPK031CK2WT7IqEpvvAOR0dmmMqO1UIBecuxLymngC6wDHb6cOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SsOpD7EK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63807606A336
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 00:30:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SsOpD7EK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F17971F000D9;
	Wed, 23 Dec 2026 00:30:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797985821;
	bh=0tjtZiccdylaYbVsDQ3Pqjt1qw8rfAfQg+OtUCKooys=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=SsOpD7EKwxgg8b9lRb1zZt/EodxwtARpRDEB74UJNU1vOg+0fHrYmSgqTF3U9JIc/
	 TIjxZLqGJeHUKazhwlCzLHtGVmCLT9bXl1UKPG4CEjxKTH5Aa85G535RIGIWK5fOeZ
	 oyRDcBatqCIFEoLwG9K9CfQpXfDFRIy6l+XMR5X2bWc7UqHJ6hZHNIkoiE1UEIhmd7
	 fmWbJXZU8hpUk6NlVsoiOc2rESGmwfeGOZcJVZBhtDcPiHaecDhiT1lT2cMlzVvK89
	 05pPATZi47QMw2GGvLNOcobGPog7308VXcXgFLCTlsmM49qfAe/oDVWqqC9m8IV8tG
	 ho7NSH0VuOfeQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9BF03808236;
	Wed, 23 Dec 2026 00:30:20 +0000 (UTC)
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
Subject: Re: [PATCH net] rocker: fix lock recursion in ofdpa_fib4_abort()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179798581949.1371170.15038864889073771322.git-patchwork-notify@kernel.org>
Date: Wed, 23 Dec 2026 00:30:19 +0000
References: <20261218164731.3543850-1-sashal@kernel.org>
In-Reply-To: <20261218164731.3543850-1-sashal@kernel.org>
To: Sasha Levin <sashal@kernel.org>
Cc: jiri@resnulli.us, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Fri, 18 Dec 2026 11:47:30 -0500 you wrote:
> ofdpa_fib4_abort() holds ofdpa->flow_tbl_lock while it calls
> ofdpa_flow_tbl_del(), which takes the same lock again. Once an IPv4 route
> is offloaded to a rocker port, the first non-default IPv4 rule hangs the
> rocker workqueue with irqs off and rtnl held:
> 
>   WARNING: possible recursive locking detected
>   kworker/u16:0/13 is trying to acquire lock:
>   (&ofdpa->flow_tbl_lock){....}-{3:3}, at: ofdpa_flow_tbl_del+0xb3/0x2d0
>   but task is already holding lock:
>   (&ofdpa->flow_tbl_lock){....}-{3:3}, at: ofdpa_fib4_abort+0x80/0x290
>    ofdpa_flow_tbl_del+0xb3/0x2d0
>    ofdpa_fib4_abort+0x1da/0x290
>    rocker_router_fib_event_work+0x1c8/0x2d0
> 
> [...]

Here is the summary with links:
  - [net] rocker: fix lock recursion in ofdpa_fib4_abort()
    https://git.kernel.org/netdev/net/c/3c6ab409dff7

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


