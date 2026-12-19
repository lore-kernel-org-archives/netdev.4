Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797672009;
	b=XBpv2ulead+NjJfGbAJyBC1SOLbFWDdoHEUHikofb1c9Mmh0WqmdpMaaj2G7G7pz9HOT
	 8Q65wiuo7rvwir/uw74PTufgSdo8fK8t5wUQcR52rSUG9qvpWiyQ2A5qfl3a9Ou0Em+tf
	 jSvjZdwLMVeMp6L7KLhVd6eJMfsNYVb3aFHO5Uw4P+paKQCcrFOHnezS8L94QnGkyELs1
	 CKYxF0H+JJI1YLTy37X3IEPc/aLw3UyJiW+0dV6iVkQrmYVwzHgQ0kTGD4u6VyLSLwL11
	 MOFN/tddTD1pbocAyOIDPR8zcqlJCKAKIkOr1SUUTbyE6fCxC8N7xEDHSBBhfec4zkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797672009;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=FrPYTkLrvDey9iDjhm6fgedx3depbkVbhqjK1DbSjZc=;
	b=GQmyhU5uepCw/zkTD3w7I6kwzwMEFkZPWLSXaf7fEneAoIHh30aP6edyqk4mXyDCPBlg
	 LLP1KFJMovwhE2M+lK4EE7DLX8YGIGODIthVINS2z8PIbbXtHufnnftXs+v5gWesyRBLv
	 /peH4PMyEqgwLMf3x+sno9WM9uvwax67MFTmIW8EcCS6i6aFL39PS5+F7Cd2InrUXdImW
	 kmHE5LQ7Kh3pb7Xxvc6K8MDcIh+wJuQ+yQr1M1Ts86qNmXLsoz16CAb+US7H8bNffiPDK
	 YZqiCxq+uR8KiQJ4aFJt2pcl9fpZb3KJnW4Bxs2ju+3qK4yHjduWaG/j0fgLVjnbFuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qmbs+Qti;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDAE9606A332
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 09:20:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qmbs+Qti
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77C831F000D9;
	Sat, 19 Dec 2026 09:20:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797672009;
	bh=FrPYTkLrvDey9iDjhm6fgedx3depbkVbhqjK1DbSjZc=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Qmbs+Qti+OTUjdNQOXSjsxcIYVGwofUEJL7rRHc2Et4WdZvDQU5JwqvG+opBEffOR
	 +xA7R/sOBOBJ2VEnTOasDGfnJn/TxlZdsxHmDKOOgQ8md93a3Mz3UZFgwHbvZsG58f
	 Oxbz9r2ctChpoAGAvU4+vA8DwRAb4qY7Mk+Rw04qZri4iKeZoO2cKGx/Jx+v6zsaWW
	 4Gxenr+8PqXfl5HKHtsz4jP+pgPYR+Xc0gxI2OkAYrSOXwBQn33pUg09v87RJBh/XY
	 bHiyPRuTmr+I0nw1kr3ETnVFho+3IkvG3diWKbTDpWhhXT/F2nn23rqajf5N2DqUg7
	 4DrwFZVfTvwZQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FADD3930220;
	Sat, 19 Dec 2026 09:20:09 +0000 (UTC)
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
Subject: Re: [PATCH net v8 0/3] tls: fix device-down socket lifetime and
 offload
 state
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179767200802.2230173.1578130417650229723.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 09:20:08 +0000
References: <20261218180001.50146-1-rjethwani@purestorage.com>
In-Reply-To: <20261218180001.50146-1-rjethwani@purestorage.com>
To: Rishikesh Jethwani <rjethwani@purestorage.com>
Cc: netdev@vger.kernel.org, kuba@kernel.org, sd@queasysnail.net,
 john.fastabend@gmail.com, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, horms@kernel.org, tariqt@nvidia.com

Hello:

This series was applied to netdev/net.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Fri, 18 Dec 2026 10:59:58 -0700 you wrote:
> This series fixes a socket use-after-free and incorrect TX/RX driver-state
> handling in tls_device_down().
> 
> Patch 1 sets sk_validate_xmit_skb while holding tls_device_lock, before
> tls_device_queue_ctx_destruction() can drop the socket's context reference
> and allow __sk_destruct() to free the socket.
> 
> [...]

Here is the summary with links:
  - [net,v8,1/3] tls: fix socket use-after-free during device-down
    https://git.kernel.org/netdev/net/c/66ab6a36203d
  - [net,v8,2/3] tls: restrict device-down TX fallback to hardware TX sockets
    (no matching commit)
  - [net,v8,3/3] tls: use TLS_RX_DEV_CLOSED to skip RX tls_dev_del in device-down
    (no matching commit)

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


