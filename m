Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720012;
	b=HZcwTpUYBPuyVmY9ohXTn8+oCU7RRiGVDUoT4jO4GNkHWJKDX6+SiCq5XYuOQRXtpT/K
	 8dtjfgW6OJ56MTYX39FeOFFxgP7YoomruInDaZGwuG6Q4uONhZe8cdhHGP/Ts7PO37vWx
	 RtODM0ohXGXsyvXyGdn3+g7O9/K+oi9EbVXankKteuU7kXMftZBTtWA9NVkrQA+Za0nh6
	 4JTZ8C0QQ2znRQ5Kmx4dzmuzTB1lDqUtz5Cof53i/mCtx9x5Q/wVQE1dfjq+x7gP+lYEc
	 FDdyAE2nL/w2jc38/6VuGONUHtuW1Kk8pCUEIrT2OgOTipBX6sOIVQJ2cPA7trtLzGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720012;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=1S97PZ3YXnnkgD2uG+6Z1GAsnJgHmxY9imkabMgU8to=;
	b=ulo28Tqj276M7bHAEWCQ4Zy06WAb9KbWKA3k3s35TYKxhgvSnkOGcvwd59XXiCYeJmn6
	 2cINY7wZWhRAHNdU+26IIzFLqXUswOHjRDEP1dZj0zjLd0qrn8/oI7J6GbNcHzw3BnAnT
	 ig9VshEJ2w9pt/Qza5VO9A/KOD8pNgNs8vbz2uWPC7p1k+tZWOSwRNG7CGK70pWSMBdKh
	 t96dO5HCSm59uvotfQ0Ia1N2DXoafbDIUTv3HhPLD+98yikyzNyUQ60x4+BBUIYFw4AWi
	 kBUmZZGkFM0+kUWr1mebUL9c21PIjedWwNMQj/ISprmR4ld+PH3O7aZm3A425/vSs7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aUtFOBe1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73403606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 22:40:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aUtFOBe1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 020641F000D9;
	Sat, 19 Dec 2026 22:40:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797720012;
	bh=1S97PZ3YXnnkgD2uG+6Z1GAsnJgHmxY9imkabMgU8to=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=aUtFOBe1KvzM/vM/2Yoy8Q2cEa7ILcRQHNpS6SW0G5AjaAiy95QaBoadcZnHFn6qG
	 ans0BXCrFDxmhyXpTJ3Tn9SDUOlO+l1TQ8l+89sqsqobbW3aOu5ju2PyfrwhLj5t+3
	 LjEFjjYyfTdqGO0Emg+00fX3ujaATqWPfQL5Yje6WqDsPgoOIaCb65eGd+rWalluKP
	 iViClzkoi6lmcqYfufDsNek6gEtD4hnpoM4xoNDExm4vO2nFwS8jxAN3Uz9nvrbx9y
	 g2SEzU1YJNf2ZQMf0o7sr/5JAa/aL6xEcizCZoeD7ekWnAkKOHCguRx4k/aJRgu0+8
	 KHd1KZ4o0Kshg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9CC339D237B;
	Sat, 19 Dec 2026 22:40:11 +0000 (UTC)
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
Subject: Re: [PATCH net-next v2 0/2] net: mctp: test: fix RCU usage and
 gateway
 test teardown
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179772001076.2503627.9173121218465474684.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 22:40:10 +0000
References: <20261214-net-mctp-test-fixes-v2-0-68d602869395@microsoft.com>
In-Reply-To: <20261214-net-mctp-test-fixes-v2-0-68d602869395@microsoft.com>
To: Felix Marti <felixmarti@microsoft.com>
Cc: jk@codeconstruct.com.au, matt@codeconstruct.com.au, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, netdev@vger.kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 14 Dec 2026 17:53:17 +0100 you wrote:
> Two fixes for the MCTP KUnit tests.
> 
> Patch 1 fixes a "suspicious RCU usage" warning seen when the route
> tests first run with PROVE_LOCKING. Two test paths call
> __mctp_dev_get() without rcu_read_lock(), only to take a reference on an
> mctp_dev that the test already owns; they now use mctp_dev_hold().
> 
> [...]

Here is the summary with links:
  - [net-next,v2,1/2] net: mctp: test: take mctp_dev references with mctp_dev_hold()
    https://git.kernel.org/netdev/net-next/c/ea399ce99ed6
  - [net-next,v2,2/2] net: mctp: test: fix gateway output test teardown
    https://git.kernel.org/netdev/net-next/c/1c2f0bb159c4

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


