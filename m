Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798330211;
	b=0oQP1NnTK5hHu11CumzF6LQJUydLhE2tdLkZ+nFsKRplrKNsa6EcOb+2Dhl+N1NQQqlV
	 +z1/ymiDQlEq2WK6NGRPp8i9Xd4BWINBmaQSvE785t4H52lBOsM4+Yhj3tsKyB87j9zNU
	 VLYK4JbCavD0o6cEhXsRTJkmuJIfG27635sm1swPByjpxlld+6+uBU1ulf/EdsDc/LINn
	 s0kzJU2LP7wZWaLZXwoUUjxoAuzTAN6Grf2y5qVStf1AnOplAuR1NTlM4taaKAcYj1vtf
	 jymjwVVcsFqEPft2/ySFjhhjae9vX9b7GJ+trUulpp3KSkvqZICbjJns71mxN6d1HJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798330211;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=KBysaRGfLnZ0MoyPGb/jpiHb9i/6QDR0q9tuQQ2SA/g=;
	b=QY73q0tsrz9vfY6FKVAA2AL+TrhOLrzlt2eA86JUjwGvCar491O09djt+rpIR4PbQDvr
	 AS4C6HmrPADGnqollXuAdS9JNWR3GGipnpO4fCzojZubHhmmGezDDY/lvsmVpSD2nfwzk
	 /7yP7c5ZsW88Dr+TCUKQPrpwSyG3ru7rSrVpq9z6fmJM/K5BxfbfCJGJRZyM9x8f55Kou
	 L9668R3wvptEIvXcu3p1UxU+CCCJXeJJTryWLTUqUXd5ROGARqepStN5zFr61FTYG5X2K
	 TDZC+llehliZiQV1nQ6Y80t5t+o67KzIlTsGQuul8xP67TxzBs2iBTz6HcnOG1cyuyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ljOUMvDK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7CE0606A329
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 00:10:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ljOUMvDK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83D031F000DA;
	Sun, 27 Dec 2026 00:10:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798330211;
	bh=KBysaRGfLnZ0MoyPGb/jpiHb9i/6QDR0q9tuQQ2SA/g=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ljOUMvDKBUtcTMa0Je7SqJGZ0qKSgcuwV07HKFoVu53StoJ6Q5SyLVIO8WNYbnDJV
	 gCDM1rVmOLkwH3B3RCr0aTlP1n3VPP8aOYNV+/ujdqkVLPJdB+r81vr8KyycX0zi/a
	 u6KinO99xh9gNfR9avjTJEvX28RL1AFigBm0/kGJEcq+nKzb5xVC27MbWF7BnaA7cR
	 EKNiaW78iYMjD4p7PoI/3NNI+3gsD1jmUAj+o/Vh25bfLrNUGDRSZHnTTsY4IX96/g
	 Xrp/hv5QBMYLHW4l97Emklna9pUxyxCgI7BtRNFi7vNOUnUniG/KbfJWHvbDrnyFkE
	 k0OJUXD6a5fkA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 79C8C392653D;
	Sun, 27 Dec 2026 00:10:11 +0000 (UTC)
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
Subject: Re: [PATCH net v2] e1000: always cancel the reset task in
 e1000_remove()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179833021004.1086393.8600569776091402292.git-patchwork-notify@kernel.org>
Date: Sun, 27 Dec 2026 00:10:10 +0000
References: <20261221-e1000-remove-reset-task-v2-1-b1acf20cf888@telaak.dev>
In-Reply-To: <20261221-e1000-remove-reset-task-v2-1-b1acf20cf888@telaak.dev>
To: Joseph Telaak <joseph@telaak.dev>
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, sdf@fomichev.me, joe@dama.to,
 jacob.e.keller@intel.com, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Mon, 21 Dec 2026 12:28:01 -0500 you wrote:
> e1000_remove() skips cancel_work_sync() on the reset task while
> __E1000_RESETTING is set. The check was needed when the cancel was in
> e1000_down_and_stop(), which the reset task reaches through
> e1000_down(), and it stayed when commit b4a8085ceefb ("e1000: Move
> cancel_work_sync to avoid deadlock") moved the cancel after
> unregister_netdev() in e1000_remove().
> 
> [...]

Here is the summary with links:
  - [net,v2] e1000: always cancel the reset task in e1000_remove()
    https://git.kernel.org/netdev/net/c/0046ebb6ff54

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


