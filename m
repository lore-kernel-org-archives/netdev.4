Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797693038;
	b=CGCf/a5hC182aOOF69INPdlJ0n+v6J6eBCK7HDV47Mj0XOc6xCHNhN693Y+n4FxIsosr
	 /6eES5YaNy1ynogipq2qc7qoDlIn3ebXH/A8ZQguOWGYg4FnMqoN567gws/N5Ra/T2GnM
	 nljWiwxd8/9ki6fnqD2uhKz/Ko2AvoBCZokwsOxhqC83JAxVNd5F2IIUzHX5oseJ2irKK
	 BPRzM+nPgALspu1GLAUAQy5JB+f5tIWMiH3V8ptz/9oFbAZQn3tKrQFjY98gsYG7iH6W1
	 KUq1IMoW+0e+FgMqgZ+o9wra+FR6BLbgmjUKCUWpBtorr58ZALZJrEvS8G8WWem3B+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797693038;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=NYfE8pxGc3tsBtHE/57/Q/cjYp3ZI8klTQNzcpL5DDM=;
	b=j5CoQb4/jGo8GDk6mUJoPv7XNFqMK9lX0BqY4qmIx7nsjskKS7GdHpKMsfWQfKoxeh5w
	 bBCd6VZVi2huM1hp/txaCu/bxxDH3kpLgP6m0Ctw9VQaOO3ZldgA/+0ZuP8Y+3P7KJUIB
	 +FnmZ3kgEH9HFnESVenZhGZiZnw2FDUZ7OLPZ41TjHSuZm1EXDTIQvFVRPy77EjQC8UmC
	 ZhcXT+Kiop7qGhw76bZzWaOLB/qfpbXpXMV8KiSMI1ILFt8kCtV8o+c65uyo5svENV54V
	 zfVdKEhf/sMByznJ/eU2kkbOLDIZOePM9vfaGjsfJZbYPEjJpQwXnUTHHEL/4dm1t8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJVAJSyG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECE83606A336
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 15:10:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJVAJSyG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7C6C1F000DD;
	Sat, 19 Dec 2026 15:10:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797693037;
	bh=NYfE8pxGc3tsBtHE/57/Q/cjYp3ZI8klTQNzcpL5DDM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=GJVAJSyGzuMUyMO6BB/bdDg7Otf4X9+BzzJTa1nBYODOl0TvkBFFO+4sjvNJZsuHl
	 z0tNJJvEYJbzoppwx3h6QFLdAfa/2up3UwBruv7fU1dr2kHzU6+tkWALupmv49Q1aP
	 INvYTMuCGXi+bjlRP27hb49teRnk2BTskaWK0NwEKOqIK6mY1zdu+j/Bd8NJ+pYtwn
	 L3iP94NfqOvTRCdkg35AdxVW6i3PTENtGoI5gOGAzfIsJ0hRS0sLbXY6ShP8+vBQsS
	 R4+b1rEDMD0kvauSDYjjr7u0IAiSjjOTHIWpwrSYoDdfeQNjwlNSG+aSK9IEl1va8i
	 A10BTloXAYtwA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACAE239358FA;
	Sat, 19 Dec 2026 15:10:37 +0000 (UTC)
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
Subject: Re: [PATCH net-next] netlink: specs: rt-link: add the amt link kind
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179769303637.2357254.5413450919934355831.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 15:10:36 +0000
References: <20261214212153.1957916-1-omar@blockcast.net>
In-Reply-To: <20261214212153.1957916-1-omar@blockcast.net>
To: Omar Ramadan <omar@blockcast.net>
Cc: donald.hunter@gmail.com, kuba@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 horms@kernel.org, willemb@google.com, ap420073@gmail.com,
 antonio@mandelbit.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Mon, 14 Dec 2026 21:21:53 +0000 you wrote:
> Describe the amt (Automatic Multicast Tunneling) link kind, so that
> YNL can create and dump amt devices without a hand-built IFLA_INFO_DATA.
> 
> The types follow amt_policy and amt_fill_info() in drivers/net/amt.c:
> the ports are big-endian u16 and the IPv4 addresses big-endian u32.
> The set is IFLA_AMT_MODE to IFLA_AMT_MAX_TUNNELS, the attributes in
> include/uapi/linux/amt.h.
> 
> [...]

Here is the summary with links:
  - [net-next] netlink: specs: rt-link: add the amt link kind
    https://git.kernel.org/netdev/net-next/c/1c6632a65c29

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


