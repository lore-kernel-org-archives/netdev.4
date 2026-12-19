Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797700807;
	b=FN7bPzl6ZHCAEpBgxO1cfVOUo7bDLQxAgIyHpl7yJLgaBtWnBBhcbw5LNDSliFNh7nYT
	 HbnGRCz9MN02KBWk6CuJ6sMCIm670Vv7/fCUH7ZmttZC7qvAm/4ACnuQRIjl7RAXxExtQ
	 +N9fxGZ9G2FzEWCzyDeUopRRT3b32BVRshVf5pC9/AoOfsGfs4iuk+Gw9PMC8NCXLJNS3
	 jVnQUwOprKapqQUIbtb9paUmWcUsuNVS4Y9LDl4sR87/JiaLxhhRC0+bQdKCsnA/T5wJH
	 FJC8V6wTbCo/o5duH8EYT7ZpL3EPpTgy4ptzmV1eQIvw4OPjmdQC0jAM0pDPGz2wRbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797700807;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=OYVE+wtKaXWmnnxZRF7S9C/s5EnE9ImtJqf51OOlAY4=;
	b=FRF3Atv6y1ZocO6d3QBMe70raqzGWB9JoLQD/yyHUEpT+drVS9zE1Bgf5hCGE8MjTjj1
	 cw0bUfYgSLJWF1NGQGnHy+u/5Hs9dtgx+C0tpqTCX7d1zJszcbtoQ78b2rrYpWJfG54GU
	 G7wM3YjNkSXHwG2HgmSzqtEBwi3yIw7GIXi5yq1f79BmC7pIas5oUdrTZkq5TNKisz+TZ
	 U7jlStaK2VzQteM3rw/sE6l8+Lp2RjP1nsubsTqF7vl3BpjlLkF9RHQv98yR95YA6f2c8
	 loQxqLGDR4Ue16T7Pp9VQW1MPPE8E5zVASTXd/T+sYgOg5bfLU1LWmkNf/l0uHPYSzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hZDE8gDq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B56A7606A333
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 17:20:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hZDE8gDq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 799EE1F000D9;
	Sat, 19 Dec 2026 17:20:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797700807;
	bh=OYVE+wtKaXWmnnxZRF7S9C/s5EnE9ImtJqf51OOlAY4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=hZDE8gDqRHV9pjs/oSRLVBkSlrsa+up4kY8HxAcT2504LfQ3pbvto8OjUGRv9Isy3
	 5VMLfFPIOfuM/zTEvvGNNbvAsJ/4cqakKUXVVQljAY4ood6tRpexUQuy02fQ4Tk+bL
	 4GIA8MN3OtKTlLv85FhN/LYdSUiHDzEGbDO7KrS4Eq21zcBn3eT1pv51Tnp5ejZ//I
	 oiAOkdaEIQzB8LoumK6xOYoSlPa+gjcxGqCH3UatblXiYbTgujRLyfiD/KLxEvyshs
	 d2BuxCW24x3aOymJ8XR4ImHCDJHJX3TCy6xjbupX5f8iK/zfvq86Ir9m8xMuWnLChq
	 5nzYF8U4AebDg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FCEF39D0C2F;
	Sat, 19 Dec 2026 17:20:07 +0000 (UTC)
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
Subject: Re: [PATCH net 0/3] net: airoha: NPU/PPE IRQ, device-link,
 and stats lifetime fixes
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179770080625.2405585.10797044199794714740.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 17:20:06 +0000
References: <20261211014852.2956651-1-yyh94306@gmail.com>
In-Reply-To: <20261211014852.2956651-1-yyh94306@gmail.com>
To: Yanghan Ye <yyh94306@gmail.com>
Cc: lorenzo@kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 netdev@vger.kernel.org

Hello:

This series was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Thu, 10 Dec 2026 17:48:49 -0800 you wrote:
> This 3-patch series fixes three bugs in the Airoha EN7581/AN7583 NPU
> and PPE offload path:
> 
> 1. Mask REG_IRQ_STATUS with NPU_IRQ_RX_MASK(q) in
>    airoha_npu_wlan_irq_status_get() so one WLAN RX ring handler does not
>    acknowledge the other ring's pending interrupt bit.
> 2. Switch offload consumer device links in airoha_npu_get() and
>    airoha_ppe_get_dev() to DL_FLAG_AUTOREMOVE_CONSUMER so consumer unbind
>    or probe failure tears down the managed dependency.
> 3. Release npu->stats with devm_iounmap() at the start of
>    airoha_npu_ppe_deinit() so Ethernet teardown/reprobe does not leave
>    orphaned mappings on npu->dev.
> 
> [...]

Here is the summary with links:
  - [net,1/3] net: airoha: npu: acknowledge only the requested WLAN RX IRQ
    https://git.kernel.org/netdev/net/c/7dd7820c6071
  - [net,2/3] net: airoha: autoremove offload provider device links on consumer unbind
    https://git.kernel.org/netdev/net/c/f3c90fdda1ea
  - [net,3/3] net: airoha: npu: release PPE statistics mapping on deinit
    https://git.kernel.org/netdev/net/c/2a4f53590464

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


