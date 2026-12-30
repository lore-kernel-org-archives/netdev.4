Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798598477;
	b=eHCoG3EjgCLGxGu+r3CHy1D9kbx3dfq9ikgSVS6kni98BiBaFeD5szMS8tsMX63QqeAb
	 YK5ToWXVATua0NMUZvyHFdBlTAV7akkBIK0W9N/JfI4/AT4Zis6KI5mYer5YOM+qYbyKt
	 zZnXmWXxyUOgwjdOAkK4pJQboVdWeTkiVxy/sP703sXZ/6Oauvom07gLHU//JJ9fkJdD2
	 +CtQzuO+QPqd1IgzLnS5mzSUAbDeq/5mxdktBNJX+C6AgholBuTOFtG5KufFFHJbn/Ziq
	 BmGACHu9k5UZs1awNcE0C6lF1vY37x+BWPX126LeWg6U75+Sb7JwurlIn7d/rdBoQgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798598477;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=/BuyAs5gP5+zJFMOdTTNc8M8e5qk2OroXzXboCnveHc=;
	b=VzhwFk7RhrnmhqpeCZ1X+IJNOZOgHjafFO4zPh8obrJzPTy+BEr/G2x7TUllpiJeXS6X
	 yIdzN3Qrt1DKPRaS23/6oR/9lIoIOvcFwrPRGgFFz4bUHC/gdp/Cu/lZkoZy5eACctFhm
	 SS01mvuFHJ+yz7OTpSD6Hxkz4OZDz7YiR8S+FcM+xeqUfc6BBAFtcdc85CgvHEVjk1vTA
	 3altN53lO7Un6fsBrLCW7BDF5dEXrWAi6Yn9ys9klj50xi8Md2Q8cqGInqe5A+WPJtxK0
	 KjOnsT1SG9DcJSttMTrFmYv73hJmxcisctu8xm/8XvLwwQDI2Eb3/hU2cbqrx9mVDoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NAqZd5yM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E77D9606A686
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 02:41:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NAqZd5yM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C30241F000DA;
	Wed, 30 Dec 2026 02:41:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798598476;
	bh=/BuyAs5gP5+zJFMOdTTNc8M8e5qk2OroXzXboCnveHc=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=NAqZd5yMbKpqT//EmAcpgFK3hyMWzIbjG+N9c9K/CbBmTjGeJauOwbQh+44rXeI4i
	 oHTIgGdf0QSp7nbQblsbZdSZZOtJVGeNeB3zYBZvfZqB6gcz9Yr4mTewq6TXOzjilh
	 X0XqhRA2Gdwg12gMfGaU7mky1tHdOOoB5K+q/g+TV5jWne2VM+rT943LeGkZfRFs7d
	 14U2pNQStxvRuL2uFttkySKabNrMZ8q2II1f70ovn5UuEWhWbG3q1vlgAENt0uourT
	 6xfKuBUCJ0+5kxFbKihRfp7Ten1cuHJ4VAMhiWXvXgBxM0K8Pedo3uLqQECTi3hWlf
	 BZH+FUkMn4R3A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B6C1A380820F;
	Wed, 30 Dec 2026 02:41:16 +0000 (UTC)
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
Subject: Re: [PATCH net] net: fman: defer probe when the MAC address is not
 ready
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179859847529.3146947.3957902124201993480.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 02:41:15 +0000
References: <20261222224637.1930690-1-paweldembicki@gmail.com>
In-Reply-To: <20261222224637.1930690-1-paweldembicki@gmail.com>
To: Pawel Dembicki <paweldembicki@gmail.com>
Cc: netdev@vger.kernel.org, madalin.bucur@nxp.com, sean.anderson@linux.dev,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, john@phrozen.org, ynezz@true.cz,
 nbd@nbd.name

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Tue, 22 Dec 2026 23:46:34 +0100 you wrote:
> of_get_mac_address() can return -EPROBE_DEFER if the NVMEM cell
> containing the MAC address is not yet available. mac_probe() treats
> this like a missing address and continues probing. DPAA then assigns
> a random MAC address and the driver core never retries the probe.
> 
> Commit b5be87951929 ("nvmem: layouts: Add fixed-layout driver") exposed
> this bug on the WatchGuard Firebox T20. The SPI NOR partition holding
> the factory addresses is registered before FMan probes, but the
> fixed-layout driver registers the cells afterwards.
> 
> [...]

Here is the summary with links:
  - [net] net: fman: defer probe when the MAC address is not ready
    https://git.kernel.org/netdev/net/c/23598107c427

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


