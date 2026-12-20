Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797781206;
	b=HSdqwRe/24mJd96oghhyUvXBKGFoicyAzw53oobAUM0orqqHVQbuoZVnA80V4RB3NLus
	 /xSt+jdh7RoJcT/cQcdCkG9DhOeW8NLq+v8Y5Ytne47MXUcd/Ae2CH0S5jlTjaNiX/Efg
	 iNap+Qb326QkTgNU7JNq5f83scX1IuYM2r3/295V8vKcmXIyE6Ie6JFH4iCZVX7EXHZLa
	 dOn8R/8Qecs43YYJX9A7UCKi9eOT7FX1sSVbk4f+Q+ATAhK8E71jK5dyJkNT3BtO91d4L
	 r7BigdPdIqsV6w+Ze0ZRGDdey6BLYosfgX6I60hBhb9PuIQLLuNfq6vZm3wkhFYxE0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797781206;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=vyS+jLn8SJMJbGDRDDVN0zxmjhRPBYCQkVdBVasvjJE=;
	b=aqhIZxV5fhQCHTRqY+ET/I1KQnx1PSeUPmw14LkKZaJwUc8wKUFEp3gtWlyuQ2kZOg1g
	 /O4YxEjLKOkzUVwQhX9ZMjQj2xUetuqPvbv18zNyRkhzWwo8CiSknxd38XBuLFNSYqKDn
	 IF4GfIE0s92bca/GQn6XPGhteaK5jz0XofO53BnOxde9O+cGNTREi2/cXVy812lxS2CjZ
	 dxlb7+8rjEVlZVp/lM7b9tbGtAoF/JPaZ80sI/Hcxu43XUNfqk0Sg8kVVTAEaB2W8Znxv
	 soCpncap7OiUoKR/fNUuadA5aqjEnlacmsYB6tz4FLS3VMUwStpFCe0qF4fkJS91kPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IwZ+JnBt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFD56606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 15:40:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IwZ+JnBt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BFC01F000D9;
	Sun, 20 Dec 2026 15:40:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797781206;
	bh=vyS+jLn8SJMJbGDRDDVN0zxmjhRPBYCQkVdBVasvjJE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=IwZ+JnBtauysINUG5Ti755lAaTFSOJ/MraS7CW3B25wd3rNsNjVMHa2GgGiG9kg8U
	 /hPYEKN1hTGJm2E4uoKNcb29YDamABv36noCzgq/skx8vFCxutgIVLcknztOQ2Vmgw
	 57olgWSKVqVYjrW03DhwLxoXcxDDvMoYdS6COUIneS6KUuOo+ZceQX8P+u44WpjYVL
	 o0OFR6+O7fpuxhonFZTlYBc6ZXGo462+GANNqM2bahejgmKZJCP+s2polpp7utyHwQ
	 ZQBKaUH1l86wENgVT5c+HnFh/qSR/VYaGhe/tLaoH/DWnrFn6pKNjutHX6HoDUDpsk
	 olyD8cZmXpoQQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32BF53AA9414;
	Sun, 20 Dec 2026 15:40:06 +0000 (UTC)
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
Subject: Re: [PATCH net] net/sched: pie: clear qdelay and prob in pie_reset()
 and
 fq_pie_reset()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179778120500.2832772.4482286626846080824.git-patchwork-notify@kernel.org>
Date: Sun, 20 Dec 2026 15:40:05 +0000
References: <20261217085804.800738-1-edumazet@kernel.org>
In-Reply-To: <20261217085804.800738-1-edumazet@kernel.org>
To: Eric Dumazet <edumazet@kernel.org>
Cc: davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, netdev@vger.kernel.org,
 jhs@mojatatu.com

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Thu, 17 Dec 2026 09:58:04 +0100 you wrote:
> pie_vars_init() does not clear vars->qdelay, vars->qdelay_old,
> vars->prob and vars->backlog_old.
> 
> With the default dq_rate_estimator=0, vars->qdelay is only refreshed
> from pie_process_dequeue(), which is not called for packets purged by
> a qdisc reset.
> 
> [...]

Here is the summary with links:
  - [net] net/sched: pie: clear qdelay and prob in pie_reset() and fq_pie_reset()
    https://git.kernel.org/netdev/net/c/8092f60a2062

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


