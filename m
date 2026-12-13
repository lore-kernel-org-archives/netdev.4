Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177007;
	b=sBPRdqsFAHdmQWppx4P6RnzUGEenJnkUbDPn2+TnrKmsXM33NGpu1yTkppVV6PVWEhVk
	 Pm4LVLMJwe5EEq2jz/5tG54N/opEJvWw9a3wlUcYwhtsiqHqVh4q004XFFFTF3Z3xojI4
	 nRnTJJGO/f/89g1kkkir5lt0O14fStiri14MkUi8aCLTzlHkeq/CP/ljYaVQnvjx5/awI
	 6ox1dqZC1vT7SGSyfVkg/guf49IGCrMxxFHiURjkmwHf7EfjCv/iNMw6IgnvJd9gJeesn
	 i2Et2Xppx8mTGptsob3yAJ4UqOU5l/n+Clo1dXIRerQd8zFVHMzxvDh5OyvLxGFfOUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177007;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=jHssduPGOdNsIOxeG37x4/C+O2VwBZIsfgWu/BJwiRY=;
	b=IPCHy6qTfNsQ9s+N/wXcOQRP5D1QxOF0sH6t8VKorzY5sDpKXEggnLOwrpvOw1YbWvFE
	 nXj5IMkbmAh5Ivq80Cn21YEPw3zCc3C4Vsje7GxTQHe76JyNqduZILrTWEbbU4em5s2yM
	 50EquX6t1WHdFH85aLqs2duSIrT/mI0OF1pqA2214RysVWYmmyL8pfKO0loeN7oZX/d3X
	 mxz8KS+poLbzVyLhAVQFWBrQxesc7AGzs/bu67WbhWnssc/y2z7BtUyrFRYgx4SMX8tEc
	 CJ5l6akhCAgF4UgugKTy9AL47xYluT4pF62DcsFm1ZLZ8wmhOllvVVvihRxxVCMIGTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jdGUCPGh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B506606A31D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 15:50:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jdGUCPGh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A05F71F01562;
	Sun, 13 Dec 2026 15:50:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797177006;
	bh=jHssduPGOdNsIOxeG37x4/C+O2VwBZIsfgWu/BJwiRY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=jdGUCPGhioR8Srki73tFArqQETKipIod5fXwuB3RHFLrJUVJeT3MKPfyOupS1SKIM
	 zuFXezyIBaJUTMobmgo03YCZGgNH8jbkC9uDnyqG/AbvTjbngOzYnwttJfW7QSh9Eq
	 /whbDJbyGEf1PlSeTxQ/uVXv4uKwMI/19Oq8Nr+G45sh7mvPWmndxUzByTqpKKF4rc
	 unFfFbQ7CjS2d49uRiMm97YwtfA2HxPT/U6EboaFnmrpU9Ia26oqysOeJmk4UM9DwO
	 T778aynSmH0RW3Okzz5wbM00QKFElpwa6XNAjutC59ylAWB5heK1fGHv0fuwyou3SS
	 KkCb5qiFyeKdQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96C363808236;
	Sun, 13 Dec 2026 15:50:06 +0000 (UTC)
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
Subject: Re: [PATCH net v2 0/6][pull request] Intel Wired LAN Driver Updates
 2026-11-25 (idpf)
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179717700540.1868532.8182552688346176497.git-patchwork-notify@kernel.org>
Date: Sun, 13 Dec 2026 15:50:05 +0000
References: <20261204194642.3048406-1-anthony.l.nguyen@intel.com>
In-Reply-To: <20261204194642.3048406-1-anthony.l.nguyen@intel.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>
Cc: davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 edumazet@kernel.org, andrew+netdev@lunn.ch, willemb@google.com,
 netdev@vger.kernel.org, oss.patchbox@gmail.com, tianxun.ng@bytedance.com,
 luckilystar08@gmail.com, emil.s.tantilov@intel.com, richardcochran@gmail.com,
 milena.olech@intel.com, konstantin.ilichev@intel.com

Hello:

This series was applied to netdev/net.git (main)
by Tony Nguyen <anthony.l.nguyen@intel.com>:

On Fri,  4 Dec 2026 11:46:35 -0800 you wrote:
> Yuho Choi fixes memory leak of IRQ name in failure path; also returns
> -ENOMEM if name allocation fails.
> 
> Tian Xun Ng fixes shutdown and removal races by ignoring Tx timestamp
> and link events during teardown and keeping the mailbox active long
> enough to disable and remove vports.
> 
> [...]

Here is the summary with links:
  - [net,v2,1/6] idpf: Fix vport IRQ name leak on request failure
    https://git.kernel.org/netdev/net/c/968c6a5a7d83
  - [net,v2,2/6] idpf: ignore Tx timestamp replies once removal has started
    https://git.kernel.org/netdev/net/c/e2f982de55b0
  - [net,v2,3/6] idpf: ignore link events once removal has started
    https://git.kernel.org/netdev/net/c/4ab1095faaae
  - [net,v2,4/6] idpf: keep the mailbox up while tearing down vports on shutdown
    https://git.kernel.org/netdev/net/c/2d03acea61cb
  - [net,v2,5/6] idpf: fix use-after-free in the PTP auxiliary worker
    https://git.kernel.org/netdev/net/c/a190340ae1fb
  - [net,v2,6/6] idpf: release PTP before freeing vports on the init task error path
    https://git.kernel.org/netdev/net/c/2d63b57b3d82

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


