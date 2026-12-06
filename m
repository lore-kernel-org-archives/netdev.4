Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796528409;
	b=RsH7o7kLjrrdDg372XQwL9ZwT5iDhLJ457POxspt29CaG2bmszOQZ3QBxCiUd9y84iGE
	 cj5WEOXsoioQl8KcF/nswPkzn7Bz5oYNN/zTsb7MDWM9a0oeorHfCrLwqmSqzRqU/BqjP
	 N7U/sjjL9mvE2ynEY3aGp8lcenou0rvVQjq9fXw2y4XGQgP1KplTxGVkuQ0oH6vLWCPX8
	 jIJIWkbt23S72zPgwIdI49XqbzWUHRtL8pmRBwG01iW4U2k+GZ9D61L7NPTDgR6JwyECy
	 l/brxaWoHF1Cc5LKJlgEn9zT5YgFAE5KByAUse2GcutOfqvuNGF2TV2UN/tL7La0dcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796528409;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=FLXiGMx+LFNytzxFC2MjK/VNSfPA8bXajtis/BRotmE=;
	b=IUitePyKO+Y8ySZaWCJvzWHKEOLhZ8r8rAMZ7WcWoZU84uW8ShbpnfArodaXWg5zs+eD
	 pjW4142cDu9x5jxTod82fRnP98870t2K9M+c8Fv7d6acinZ2jcZ+CIHqb9LI/4h3/JBE7
	 pJ+3vTGc5egCVHF8FABTNcMnN7W4ny5X0Od7SaC+ULyIJRmJimi5NSw3jYxlzOLSp6kaR
	 wavJgGENi3KgllD0jtDQ42OpiSbSnUgv4WWwdEZ2F7SCtFOBLTmyWsXZ7fK8X9X7Xg0on
	 TZUux+BOiS6hkJ2yuujQpUI+i8s+gJO55t/vXoD2mEi6YVYg3YqT7MJsDlPrgllfLAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HgiIjplj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BA23606A335
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 03:40:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HgiIjplj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 329C71F0093B;
	Sun,  6 Dec 2026 03:40:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796528409;
	bh=FLXiGMx+LFNytzxFC2MjK/VNSfPA8bXajtis/BRotmE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=HgiIjpljiQSrNbAeERKiuNUQczg2w5hyKcRhIEfQE3mH4ppyPr03B8Y+4NKI73emZ
	 eHPsXG9i42jHEk9gdSoKTcRmV7dVxwN/v9ZebOIHE+MG5z6rEbF6g0wjLUOKtgBVnx
	 2ehzizmPUWTmBrVyv9GvJ7dE/QbPWpI5yeGSgKnq0+Z9iLVihWtSqcImeEA5UOkRSl
	 VrawR6eH8tph0v4qgcrJW77m6CTIYNvw0AKEmB33Y85JNeA6f1Jk53nWLIbg4tVqV0
	 9AKE1Gcti6xCORYZvMSthBAvrAEPYcHR/7PSefcp7bKN+4cQxxNGXJEyoVajkdKVXW
	 lx0/iPvyoSbrw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 28E9E3808236;
	Sun,  6 Dec 2026 03:40:09 +0000 (UTC)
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
Subject: Re: [PATCH net] net: wwan: iosm: return the callback result of
 synchronous tasks
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179652840790.2468365.382373962628908669.git-patchwork-notify@kernel.org>
Date: Sun, 06 Dec 2026 03:40:07 +0000
References: <20261127034849.11770-1-davidlwesten@gmail.com>
In-Reply-To: <20261127034849.11770-1-davidlwesten@gmail.com>
To: David Westen <davidlwesten@gmail.com>
Cc: netdev@vger.kernel.org, loic.poulain@oss.qualcomm.com,
 ryazanov.s.a@gmail.com, johannes@sipsolutions.net, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 m.chetan.kumar@intel.com

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu, 26 Nov 2026 19:48:49 -0800 you wrote:
> ipc_task_queue_send_task() is documented to return the callback's
> result, but returns 0 whenever the callback succeeds.
> ipc_protocol_msg_send() uses that result as the message ring slot that
> points to its on-stack response, so a timeout clears slot 0 and leaves
> the real slot pointing to the returned stack frame. A late reply then
> calls complete() on it:
> 
> [...]

Here is the summary with links:
  - [net] net: wwan: iosm: return the callback result of synchronous tasks
    https://git.kernel.org/netdev/net/c/0bb7528278b6

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


