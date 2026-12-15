Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797301214;
	b=V9MpXVZoXvA37a/In1LjW5lgkxIjJNvnzCHidSJz+V6l7ksJUzkyJdqmmbuTzfvlHUgt
	 jHhAPc1O5iUzOSk39dMvQzg0koSNnR8KmwXLvu3pc1rhsZycs0HnMqJz582RrZE9LNvKq
	 2huvBhYB0KaOZUp96ULXfKUb8w1ZitFpZOK4sZtuXY5U/hfHc9Uxgb0DyfsFKWWctvl32
	 BA5VJB2oJkgjGXUk5fINbC7YdTzoP6rEIucw5IyR4TLpPXobH2E5N+kj1x+Iqv0QehnjQ
	 iXUwazApvl9MuCPVYh0dUAMhYXwZ6axDh9qVa+am9V+pZHKU+Rog5CBZRPRcuiqEexg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797301214;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=6e03n93bb3DUmP9xkg6WkOQ4iK7eTVAhrtBjqQ24fMk=;
	b=GQkfCsImEaUHab9eRcW35PVL59eM4jyTcA+VwExDdQp4vQBivqw0fwtiuKKOvWudl5Q0
	 J0U5eSqrXSc+eBEUKvTNK9/TQ8rkbJfgA/0/x2Jn1dbjl0ncgOKBq1+Zbcd9wWWTZrgGT
	 /OVXFj/S/STZ2hsqwdZVhd6TVPEmKqCL9dUKHf1+KDBJ0gDFvbJ4oWw8VTAc9wYHwGfDe
	 DXeKcSGbkSX1Op/Dw/j36XwBhAkaxeNUo/7Fmi+1uh2iMOSiguM3NTIn0Xux2mqf3erpd
	 w5YgB7Q0jzts3eQydtGLuG+4r+SMsv4gfTmq2+zcFK5LXKogD4C2YCsNfPMNqRtfuPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dMuzPXvl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95123606A322;
	Tue, 15 Dec 2026 02:20:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dMuzPXvl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63CBA1F00936;
	Tue, 15 Dec 2026 02:20:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797301214;
	bh=6e03n93bb3DUmP9xkg6WkOQ4iK7eTVAhrtBjqQ24fMk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=dMuzPXvltTVqIm2qpwP9H0FTQJS+dW5Wp3psM/RpIhSXOr6aTDMQ6QdO1gm+6AKFB
	 7hQnkH1OUC4DXlHs3b4q6W31VogXd+vw22QvmxNkhkh5+x/cI69SHM0dnGUTEapUUp
	 OaO/rGG9PhFy6Dzw1VB3dof9FffwpVhDOZwGp82Kt6inHqQm8aJmxdJVPfPb7yEtSN
	 WLTRBbDLiUgwararuOTe2YtGbU15mN3bVoQptTzmbZYu27CA55ZcLMpBxqzZVQZg62
	 6cEmCDmXyXixAmokE92KGYWosuUdiz9Z0WXfE4unf7ANROs60X0VNQ7fITB2pZhuC4
	 kzPwZHLErpRCg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59BCD3805DAD;
	Tue, 15 Dec 2026 02:20:14 +0000 (UTC)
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
Subject: Re: [PATCH net-next v2 0/2] net: qrtr: tun: honor IOCB_NOWAIT
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179730121289.3801267.1460219734938079500.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 02:20:12 +0000
References: <20261214-nowait-qrtr-v2-0-3f7bc8d87107@kernel.dk>
In-Reply-To: <20261214-nowait-qrtr-v2-0-3f7bc8d87107@kernel.dk>
To: Jens Axboe <axboe@kernel.dk>
Cc: mani@kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, willemb@google.com,
 linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 14 Dec 2026 17:00:27 -0700 you wrote:
> Hi,
> 
> This makes the qrtr tun file usable for nonblocking IO that is asked
> for per call, which is what io_uring and RWF_NOWAIT do, rather than
> only with O_NONBLOCK set on the file.
> 
> Patch 1 is a fix for an existing problem, poll never reports the file
> as writable even though a write never waits. Patch 2 honors IOCB_NOWAIT
> for a read, and sets FMODE_NOWAIT.
> 
> [...]

Here is the summary with links:
  - [net-next,v2,1/2] net: qrtr: tun: report the file as writable in poll
    (no matching commit)
  - [net-next,v2,2/2] net: qrtr: tun: honor IOCB_NOWAIT
    https://git.kernel.org/netdev/net-next/c/86fd18c9fcf0

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


