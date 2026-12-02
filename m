Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796185218;
	b=ZbDKialIIODHZFaBdGZ4z4ADMzWCpAUFUCLlDXKUUGdYsPf1WSrTGgXYMAx0Nnlnyq2E
	 4GruH858e8gui9gbnPNzlyZlhtrXTyN2Ff0Ez/3Zcs51tbiBi7VKLeqVrMRqfUEwSZwWh
	 LYf/7CklfkE3STBEPq/hRqR0MNadCk6YPwrpamPr04LveUuEzr1JOLvA3GRyxEtly6feg
	 amPcTKUrzwQgltr/IXQy5+nU8jRO83UDot+C90rnrjdMThw/S62o3wLezAsI9Y1vnpalX
	 wlbvPJhnMK7K4TDnaUxPZ0HjKYkH14peEYHqsco7RfJPs+NVzW2rChbGJgDqVc+wIaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796185218;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=AGwS71IebiXK97SIANwl63cdqsCIUBrHY0F6WpNtq0E=;
	b=m/elBGGzEt5RpnkVMMvFnbnyZuKrZAtM9SEPNEIriPYo2z+jAQqOzBp/ws9Z5OF2lhi0
	 svOSAjNLzyBCaBWSY6veK2qvhhVBqqsJ/7Pfs9AigjR1bkTPw1B4W+mM2G8XBXOLrF9Ux
	 pWgZAZjIVQWCFxDbZlwJfIpsPaC1Q2tn2mZHommhWg/Dxib2DY622FmpDJSozUalPu12K
	 c31yZROJNtG67M+aDR0gE4nvwPrA2ZoKwf7yxI90XXmFMgesl75S9Cg6IJh+b1UIidJco
	 6lgwRsMzjjJwNDO/74Fo+Dz/bQYYl8gvvPw1A+zHblW2/36PEyOjF/nqx7d7ejXll3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JIhIy1dJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE913606A322
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 04:20:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JIhIy1dJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B824A1F00896;
	Wed,  2 Dec 2026 04:20:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796185218;
	bh=AGwS71IebiXK97SIANwl63cdqsCIUBrHY0F6WpNtq0E=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=JIhIy1dJ+ctdI0T3oDkO7RWZuqUCLjki6jx1sYXhHVjBp14m4m06b/f7BqqOjJgVv
	 e96wiAn/VRQvg8gFBRZ05tS7GRovWy1JVpSFAK+nSJCdBTUdbyOyMIGMDiB+RMp9hV
	 BgE6yJ/BcCERTBE6SKu30O/J0EBJtrw8rp9ndBnObo2uZYuAEe9cP0C97ThW+YGIi2
	 2RaJvrm754/wEpEnJwY753wQt7Vxk8TxVlpz+DFT8rh3plfNqSeHp7pP5ZxBNTtoiS
	 QDD1wSKgbioMTV/slWupDhcCYG8Olww9bA501ERpFdzEl/uvMH65EhMWdWPt9fLbbK
	 L2oNXcwxJ42rw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AE817380821E;
	Wed,  2 Dec 2026 04:20:18 +0000 (UTC)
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
Subject: Re: [PATCH net] xsk: parse Tx batches in packet units for all
 shared-UMEM
 pools
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179618521724.1177297.16169729874643193674.git-patchwork-notify@kernel.org>
Date: Wed, 02 Dec 2026 04:20:17 +0000
References: <20261124134808.1103307-1-magnus.karlsson@intel.com>
In-Reply-To: <20261124134808.1103307-1-magnus.karlsson@intel.com>
To: Magnus Karlsson <magnus.karlsson@intel.com>
Cc: netdev@vger.kernel.org, magnus.karlsson@gmail.com,
 maciej.fijalkowski@intel.com, sdf@fomichev.me, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 bjorn@kernel.org, kerneljasonxing@gmail.com

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue, 24 Nov 2026 14:48:08 +0100 you wrote:
> Zero-copy drivers that use xsk_tx_peek_release_desc_batch() are meant to
> receive only complete packets of at most xdp_zc_max_segs descriptors.
> Single-socket pools and shared-UMEM pools with XDP_UMEM_SG_FLAG get this
> from xskq_cons_read_desc_batch(), which also drains invalid and
> oversized packets. Shared-UMEM pools without XDP_UMEM_SG_FLAG still use
> xsk_tx_peek_release_fallback(), which peeks one descriptor at a time,
> on the assumption that such pools never carry multi-buffer packets.
> 
> [...]

Here is the summary with links:
  - [net] xsk: parse Tx batches in packet units for all shared-UMEM pools
    https://git.kernel.org/netdev/net/c/0d546d385c30

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


