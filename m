Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798651214;
	b=lVUWsx18R/YYBTA6bCTaX6Jh+xp7RSsxCFqiwdL9Oma73Jjakk7gMlkCnRFbkNH1dd6L
	 GDHzd4ZRNF3UbEEf96+I8F6DJEE40C4Uxyg31lGZbEDA2kpD77FMa8NNLajnLgF9MsNwr
	 fKf9MFtdub6BTvlacg3ArYqwJ5+rdJxMROLGra8p80qpfPSLQq6ynqcicjv7IpU7yTr6J
	 ztpLvm+uEcmD9HrwLyAKQ7VxMj8XO2idMbUZjAn54SoRpxxN+m2A9VXSgBhGJNQXuCUnJ
	 W2oqY1a5bwMJJ+UGbcpbpJYvs81aCV0ApXZOcMq730NMVXP5r37PNm5S6srBLQa7rAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798651214;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=lWxkBzYq7g3sTIMCSKHYgH7h17BeE+oecWNCzbqSETc=;
	b=z9cmw0x77Mddmrg6gV7a57fABPOjG8o6bI+uSEBd1IsWdhdc1GItV3lBA5+Mf8Sbk1uw
	 TMsc14K52wXPn62CfF0/RYNZptJ6V/GQKYFE9v/bbInLJf6h3yaoO+53npLJ2chQ3/5Wo
	 5+hul/bC4Mv3Drpdxy+w5RyCJWnXLuxg7xRrug0oWMKxPs+UOoTkpD2wV9yyUw2wA1R62
	 R+lMawpcHoYijgxrXqWpAiIM8SeqqTKYslLq7c5eO8/EpT50Qzxv3O0GXwLOkLso6o9xm
	 6p0uc1evy2Pkgim0ks8l1BsMLGdr5Wbg6n0iTrId7TbiipU1NEa7HvNp7y5JdCy8xMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dxlxfIuT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD3D0606A68C
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 17:20:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dxlxfIuT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8767B1F00A08;
	Wed, 30 Dec 2026 17:20:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798651214;
	bh=lWxkBzYq7g3sTIMCSKHYgH7h17BeE+oecWNCzbqSETc=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=dxlxfIuTwJfLBdId4XNnoPNrThMZhNChw+WMMpUFs3D68m3EFS5XqSiYr21Gj0Of9
	 /QONijum6AjiosjneFJhciqqNjOBhAZQs64PSQ5sYrpoUMmzkgfljVDU4V6iHqslj9
	 TcXRkoMSdoDFUF2EHbIOCCAel/XHQda3ytwTkZHH1+gOBHBpAZb2/VwQie5/j3YfqT
	 m7cvk3q0T/kaPZB8w+G4w6jIQcsCqCyqtlIPc4UuGDqY8tB01ASUnQ0HgeOtBFGxWc
	 nZUGN0w4hMDa0rpYt1WuwFtUzaqGFx/lqvxVAMhQaM0tYa6wlcsMNn4fxcOcfW/AGy
	 APymDPTUf69mw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 79C3B380820F;
	Wed, 30 Dec 2026 17:20:14 +0000 (UTC)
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
Subject: Re: [PATCH net v2 0/2] gve: Fix IRQ affinity and preserve user XPS
 settings
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179865121302.3595695.2295889710581358148.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 17:20:13 +0000
References: <20261224001915.287248-1-joshwash@google.com>
In-Reply-To: <20261224001915.287248-1-joshwash@google.com>
To: Joshua Washington <joshwash@google.com>
Cc: netdev@vger.kernel.org, hramamurthy@google.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 jordanrhee@google.com, willemb@google.com, przemyslaw.kitszel@intel.com,
 maolson@google.com, amaan.cheval@gmail.com, nktgrg@google.com,
 horms@kernel.org, jeroendb@google.com, awogbemila@google.com,
 csully@google.com

Hello:

This series was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Wed, 23 Dec 2026 16:19:13 -0800 you wrote:
> This series fixes two issues with IRQ affinity and default XPS mappings
> in the gve driver:
> 
> - Patch 1 updates IRQ affinity setup to only assign online CPUs and hold
>   cpus_read_lock(), instead of potentially picking offline CPUs.
> - Patch 2 moves default XPS setup out of the soft reset path so user XPS
>   settings are preserved, and aligns default XPS mappings with the
>   NUMA-local IRQ affinities using the helper from patch 1.
> 
> [...]

Here is the summary with links:
  - [net,v2,1/2] gve: Only assign IRQ affinity to online CPUs
    https://git.kernel.org/netdev/net/c/06f0f30db4ee
  - [net,v2,2/2] gve: Move XPS configurations to preserve user settings
    https://git.kernel.org/netdev/net/c/a30ea476c8dc

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


