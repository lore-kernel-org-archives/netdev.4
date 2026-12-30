Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798598466;
	b=ce39hdMQWsO7mxFW5DtB3DCedgW5ykOqs7eXYxSm9eyQM7WlSCJcMlf+8yooACcOSZx9
	 3L2uiEsPQBOCzTG1h7mdnwCh1Eh8e7duxkk8pjhxmsLgkaZqlYEUwhwR3RiATwdOvKtsa
	 X/T9hI6iwP1NtGLlLbBtbs/EDqo1+GJfoq31OAx6xqU/knziSDKxcWctk7Ib7V9h+Ygp4
	 AKc4/qHOvLh7So32PGTR4xEKXp3b3ypQk3sGAnu9eS/jVXGNjv+FfWa+fQb8f3QmC8i3K
	 YeYWIV/tZzDVIQh/or6cN1ofeSqYfc8bgcOxXckmP7Du9dl0Boqa9QUvBmqxJWr2l5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798598466;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=eRE1bQd4qaOJaY1wN2rS7RSqkxoGLI0rU+ZkVRYiRP0=;
	b=fCejxQAfaiFmO/4Tb/IQjkH549VDtmLAFXMZjSzPQlhgg02Wlemr1mB06r797UQKRTD/
	 COqtOSM9FS6XETSZWq1j6FUJFimh2PkBUrYo5s5IJOLA0ptejy4XJsJr//wVh/a/w0iKW
	 ANniCCFQXD1zF4rlNPiFU0zLHhKGUB4iwsAslNAVSdPm9NtPHciDFNQk7ov24oillcN5r
	 Gr3mNpHeJKHIQ5Q8BA/a07ZIM1XNdzl6rr+/elFheyzuUshXVkj+/OgoiUK704C1ZI3X1
	 o+ZAO6zxFeE/aBERoHe/SDBTMgdGCJbjEUyKDxaXerCLHQzvWDzlE6KssIXJ6LsfuZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SQh9Cvp6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9C25606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 02:41:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SQh9Cvp6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47E301F000DD;
	Wed, 30 Dec 2026 02:41:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798598466;
	bh=eRE1bQd4qaOJaY1wN2rS7RSqkxoGLI0rU+ZkVRYiRP0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=SQh9Cvp6a5sUs8awbdWCP3bt2oWJLKc0hk8i/4bOgmJaGkCtjhG9rIbUFS7teImSc
	 tpB/K9QgOVNYhsEIjJ1VtY9swQfVux7UI5pG69vLn+464fh775y7VAHF2nDIu0aRpa
	 BnbjsZcOoDMWiaNsxgulEPefU/lIykTRCfNv4sdCxeKdqEM5Lvzy4XoLBh6p52rwII
	 4IryngqkiX6QXYLC715xOXwe/FKQDs5scSHvT/VSU2ztKMZkZVuM3wWQZbpAtGL6UZ
	 zEvApxZkNpLUIgbvpk5bCGlVzHDO+vgIVlt22+8dZNcA7CSbTKC6NiD6RPsRAApgTm
	 yv5HSj49F4Unw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3CDA2380820F;
	Wed, 30 Dec 2026 02:41:06 +0000 (UTC)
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
Subject: Re: [PATCH net 0/6][pull request] Intel Wired LAN Driver Updates
 2026-12-22 (e1000e)
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179859846478.3146947.14730490846958877805.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 02:41:04 +0000
References: <20261222190954.3459950-1-anthony.l.nguyen@intel.com>
In-Reply-To: <20261222190954.3459950-1-anthony.l.nguyen@intel.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>
Cc: davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 edumazet@kernel.org, andrew+netdev@lunn.ch, willemb@google.com,
 netdev@vger.kernel.org, dima.ruinskiy@intel.com, tactii@gmail.com,
 andrebrait@gmail.com, ivan.fedyunin@gmail.com

Hello:

This series was applied to netdev/net.git (main)
by Tony Nguyen <anthony.l.nguyen@intel.com>:

On Tue, 22 Dec 2026 11:09:47 -0800 you wrote:
> Matt Vollrath fixes a receive buffer overrun that can occur with rx-all
> by recalculating the buffer size during adapter configuration to ensure
> buffers are large enough.
> 
> Andre Brait fixes a TSO erratum by limiting the first data descriptor to
> prevent corrupted packets and Tx DMA hangs.
> 
> [...]

Here is the summary with links:
  - [net,1/6] e1000e: fix NETIF_F_RXALL buffer overrun
    https://git.kernel.org/netdev/net/c/18dbe7f2798b
  - [net,2/6] e1000e: work around TSO erratum that corrupts data and hangs Tx
    https://git.kernel.org/netdev/net/c/7064393d8548
  - [net,3/6] e1000e: Add additional systems to disable K1 list
    https://git.kernel.org/netdev/net/c/ebeac2e4a4dc
  - [net,4/6] e1000e: add Dell Latitude 5450 to disable K1 list
    https://git.kernel.org/netdev/net/c/f3d41a1b4899
  - [net,5/6] e1000e: introduce new board type for Nova Lake PCH
    https://git.kernel.org/netdev/net/c/1b9f18ee563c
  - [net,6/6] e1000e: remove K1 workaround from Nova Lake
    https://git.kernel.org/netdev/net/c/e3ba1b41f210

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


