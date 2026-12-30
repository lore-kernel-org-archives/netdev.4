Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798589407;
	b=q1joBxaiSi43tbjXzWm/z7jM5/9OGlCeGmwYS6AlxYiFEKzOLi62Lc37hlysao8E06Gy
	 DF859+YZwjwhOV4kMxUYAepF0ValJelTNgaTlLL8oBfhtkPPgD8JcTGmyzEt6/XmgG6Wh
	 HQmQkz4Vs96tg5TDtMDM5xlxXafc6/deQ8HphYtXmYMXdXE+cvTEKJTqAAHnVbPx1SwkM
	 yGX0Pufi0XwycdP2Md2gFYDAhCOl/PzSkyXHjSWFwTfUsC2tS/qnG0RkjOTVOJ3EBj8ro
	 rfUW4sJURGTscAAhI5L3kC7YLQ4viAfOilz5qqDfZUcZWytTEhodm9EIzm+0YPg2gmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798589407;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=uAJed7A/R80piuSwoJp4i/XbozYYv++Vyx3lipqhKGM=;
	b=LdoEmlOKnXFCApyGjnpuBHZ9GO8ipSNCzu/NcumifbFvkWO8CYuF0O47HInW8DYUL5Yq
	 ozoIt3kdL+GCBma/1zUpLW4jFn8L0IQipdPwuSqrT6qfuiq0rmsg7sLezdlJQim5g+5Id
	 WaXJfHw7HQ0dQAJllbT3hbuYoy1MZbYvV69w2ulzIRhdoEJLUgNOOmouoncTdS46tK2BG
	 L9wO0OF5COE1a3dQoCIm39O4GyBMC/v8q7qi5O3zDGNlit4hoFFYnxhlHQPYCm7fYY76y
	 R0K1yDMsyepIS0JMepMfh4N0IZIyrCsYVI6cwc8va1DHLBXmwP1T8Rg6I3Ox1qVc+zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e2jURZUO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A351B606A68B
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 00:10:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e2jURZUO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 467D51F000DB;
	Wed, 30 Dec 2026 00:10:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798589407;
	bh=uAJed7A/R80piuSwoJp4i/XbozYYv++Vyx3lipqhKGM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=e2jURZUO4s4/wiIohGUoU7cwNt66fvLRM3MzYSR/BIR5E4d8XBCgydPQMHClm4s2H
	 B9b30WmLa9l1ep0vlSUSb3re/8ulplOqgrPtxk24F4pkq0VLwC3cnnQ3hoSzE8qAY9
	 OEKj6i8hcSKf6C0deGTL0p23jWRgocjQmalT1rvcC5zmgi9s27YOILDAOpqBRYyxvG
	 P5r9iEDRgs5pZCdNbgF/HNlYaaF51Uv3BnEfuln38j/oxMgQwEQHwSp9EZlEKbT54o
	 aOUuffylEVDJn1cHV2DCSxChfIX84p5Yz+mMXfvZ9v0HdCuXx+NanDEyRBQ40XBuC6
	 ak8fXiSu+dpWA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3CCBE380820F;
	Wed, 30 Dec 2026 00:10:07 +0000 (UTC)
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
Subject: Re: [PATCH net] tcp: fix nasty UAF when listen() fails on a
 previously
 connected socket
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179858940579.3122432.7998771082479218742.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 00:10:05 +0000
References: <20261219162112.25733-1-juanagusnicco@gmail.com>
In-Reply-To: <20261219162112.25733-1-juanagusnicco@gmail.com>
To: Juan Agustin Niccolini <juanagusnicco@gmail.com>
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, ncardwell@google.com, kuniyu@google.com,
 willemb@google.com, horms@kernel.org, dtatulea@nvidia.com,
 netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Sat, 19 Dec 2026 11:21:12 -0500 you wrote:
> inet_csk_listen_start() sets TCP_LISTEN before calling get_port() and
> hash(). A socket that was hashed as a connection cannot listen: hash()
> rejects it since commit 8cc3aef0cb19 ("tcp: Do not allow buggy
> transitions between ehash and lhash2."), and get_port() fails when no
> port is free. Either way, the socket is in TCP_LISTEN for a while
> before listen() fails.
> 
> [...]

Here is the summary with links:
  - [net] tcp: fix nasty UAF when listen() fails on a previously connected socket
    https://git.kernel.org/netdev/net/c/589cd1356f75

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


