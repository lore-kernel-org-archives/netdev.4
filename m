Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798485008;
	b=s/nzJfbhHljGxfevtiK+fHTaWuugoWB8qAfBV2egMRfn5zDS6GqTuNd8cV66G0WQrrRc
	 IN/ROQpjqb2ePzBmMTptwdNCEbU/suWZsxa4dCktKVi8SOkctvAU32OV4mB8Ly2Pl3zII
	 QYv2tKGcH6nCbrO1xOKP50u83cLYIFA86OoBB67+xW8weLGM/NXSvuPNHeEwJqZkyLn+m
	 iULlEA849uebrEQyXOk1jR4FUff9pbv3XKUuXfPFACFDtzmXqtG5pnRHRukIYOgM3Kwls
	 7M7zsSKV0VykcCTrxIioLdLrma3IrPygxLCpgzD3bneLVLuoIWIpfNlkSR8vTrIBI2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798485008;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=hsZC0tkdEF6x6s6VmXCI2aqRUQoUzRNcsjxg7xoBu4s=;
	b=DpHd96fGYbVkVBe5w4tRZscf/di7pzEGcOJyjoXCp2UC8vdm/6Klh0ZJwaL3q989xZQd
	 SqwSniESWrEEzSr4jBKpOi4ZPZpKL0BAkykxANZtueTV8c2laAyTZwc0QerTGJETGFqgZ
	 pCPiYhVwAtRh6p+YYF5IsVsk+pIQbBYoi2+g/R7bNAnDqoPK72vr/63RkJZH1hidFsqcu
	 GiuzNNHfHlQYHB32Lp9PnkLiv6aQ1VOzPi9THwpb83pSz425mcmUgGFuqyOl4xkvi1Zvz
	 iSHrKhH6nStOE2O6Qmch1kD5ZHEbiOMZpWi6dVUqYzRqnxdjSCbwQQpzbgK4mDZEoQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Usz/QKbf";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 015AA606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 19:10:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Usz/QKbf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 840021F000DA;
	Mon, 28 Dec 2026 19:10:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798485007;
	bh=hsZC0tkdEF6x6s6VmXCI2aqRUQoUzRNcsjxg7xoBu4s=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Usz/QKbfzQ1GLdF0E5yR6Oc9BNs8QPX4tYRCrxN/SLiL/dsVcIWXQRmaQd0x6YOBC
	 sgFQD1FdGFuCy3mg+DjRq3L1n+Y/zxObKgwZQkNZ/Lr2XnpnuuqFEX62wpJXs1bJ9q
	 gBB4g8tD9Uw8bWO3w0Ame2SECoRp/mvEv1jTgScZyYGuI/JaE13j0uuet3SWBmYUdF
	 z5sajwPV/fvvnHVoujhaEYJP0VyqHZTcejom9/D9xnuYNJGJIYMxOKcLfyyjfNB7Hu
	 5s2R8j8gMFAysr65ovqFiTMLjlt5SfwtUZUKYm6IpYZ+lO19QlQrzT7pYtpWXzRrEO
	 E8ZF3pqQ7YR+g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 79BBD393105E;
	Mon, 28 Dec 2026 19:10:07 +0000 (UTC)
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
Subject: Re: [PATCH net 0/4] net: add missing netif_device_present() checks
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179848500629.1935194.16273884448205672132.git-patchwork-notify@kernel.org>
Date: Mon, 28 Dec 2026 19:10:06 +0000
References: <20261222163753.84577-1-kuba@kernel.org>
In-Reply-To: <20261222163753.84577-1-kuba@kernel.org>
To: Jakub Kicinski <kuba@kernel.org>
Cc: davem@davemloft.net, netdev@vger.kernel.org, edumazet@google.com,
 pabeni@redhat.com, andrew+netdev@lunn.ch, horms@kernel.org

Hello:

This series was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Tue, 22 Dec 2026 08:37:49 -0800 you wrote:
> Someone at Meta reported that their machine crashed while playing
> with switchdev modes on mlx5. Crash came from our stats collection
> daemon which was trying to get qstats at the same time as the user
> was changing the switchdev mode.
> 
> While, ideally, the driver should not be using the detached device
> state as a way to work around locking problems (I think that's
> what's happening here?) most of net's driver facing APIs already
> check that the device is present. So qstats not checking feels
> like a legitimate gap.
> 
> [...]

Here is the summary with links:
  - [net,1/4] netdev: qstats: check netif_device_present()
    https://git.kernel.org/netdev/net/c/262a4ae7a98b
  - [net,2/4] net-sysfs: check netif_device_present() in tx_maxrate_store()
    https://git.kernel.org/netdev/net/c/e69010107e68
  - [net,3/4] dcbnl: check netif_device_present()
    https://git.kernel.org/netdev/net/c/e943bdf0dad5
  - [net,4/4] rtnetlink: check netif_device_present() for bridge SELF ops
    https://git.kernel.org/netdev/net/c/0db03d0c24ad

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


