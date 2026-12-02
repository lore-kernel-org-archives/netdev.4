Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796179221;
	b=BZJ9/xksXHe+3aQf/P0utG0yD19bhTPkP1WyVL0Pkgojx5l2gfAM88si6o+1vW2cKX46
	 1TLaBilih5xz8IQ+4ChaBaGdVqDlBMecOcTfjEIZZn9r6BIH/S4A6h9bB1bJN4kPbrWdb
	 wijQBjtrYHAAaYfnhtBuYoUQOnCBE/Egj84/wBPRC/hAPuaUiL0i57GDSqMyg5nrrkU1E
	 ZU0fVk4mmWNdlsxHTxo/11PWxvyZbHXHh5+J8qjgWwcEHV1ePslq2ktDW5dd42L9cFURV
	 Za27VreP36Iw0FqypV9Rxm075Fg2VthcrGZPQ7wb1t6e30kOvh2L9NBx3Drjc8kIDHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179221;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=6wy7rol+qdQDX8Cycjd4fUFHlLHtsE2qV2P+R39ONSY=;
	b=tKL527LW366Ct+xVDEj16IHZ9v34H+XV1i6qOv9ASwqddnbST1ra6dfYo80bxMuR6b0b
	 Ti3I6TvJA/4i6v+MjdjywwYi3do9swAoJ1kKb06uN7TjNXpkGVUIkQZRMZTEz+szUsYn5
	 +Xxe2PHTZidNstXvecaGW5e0/bkKPWuX5zfNdsFb2CB4ZWeMofPOR94pXIFoXDuikupiJ
	 aeKWfCfvAYg7AYai/LEy3qdmY19SSa1OJrtX5w04VxfaSZJz6Rbui5lNpz/pCghu5TfXb
	 N/php6ArsqEyvUBHsYphz9RNXvo+P/LWKpevahf3I4JBOZLzp0x9KwQuayYlNBwXgpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jhM8acPA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AADA606CCE1
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 02:40:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jhM8acPA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5B461F0092F;
	Wed,  2 Dec 2026 02:40:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796179220;
	bh=6wy7rol+qdQDX8Cycjd4fUFHlLHtsE2qV2P+R39ONSY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=jhM8acPAKjRU8qdQ5pMZOCCiZLsyrw6MHJRwGWMFzRT0ZuUCaM2YAHPbSM2fxXfZX
	 KIAls4igK5kjz5xS+uniPtBlnHCCoUw9gQ/J4a11sO+eserotLds0+4j6GEsESeCFN
	 LUtZaYXaWUx3XK+1GDWe42hAU1SN9lXoEpXyJ7T68dUJh+KOaW3mGKfXtN3DNStawQ
	 wIhbybBtlLIpn6gAhcttB61YipAAzluiPmS20I8t7bIbfW/QLFnG78cwg9dBvrl3Cq
	 NfyLxpp2xi5KvgAZcSfLW07ocHuOiNlBYhKPPmqBlkDAhB00HurOeTeI2HchKzG/vi
	 mEkzV+64g1F5A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AE79A380821E;
	Wed,  2 Dec 2026 02:40:20 +0000 (UTC)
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
Subject: Re: [PATCH RESEND net v2] vlan: drop the promisc/allmulti references
 on
 the real device on delete
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179617921924.1132066.12346405410337870916.git-patchwork-notify@kernel.org>
Date: Wed, 02 Dec 2026 02:40:19 +0000
References: <179562437889.3453587.11037378125876087336@gmail.com>
In-Reply-To: <179562437889.3453587.11037378125876087336@gmail.com>
To: Kyuwon Cho <kyuwoncho18@gmail.com>
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, sdf@fomichev.me, willemb@google.com, horms@kernel.org,
 andrew+netdev@lunn.ch, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu, 26 Nov 2026 01:37:04 +0900 you wrote:
> Since commit 27b918007d96 ("net: vlan: don't propagate flags on open"),
> vlan_dev_change_rx_flags() passes IFF_PROMISC and IFF_ALLMULTI changes
> on to the real device whether or not the VLAN device is up, and
> vlan_dev_open()/vlan_dev_stop() no longer take or drop those references.
> Nothing drops them when the VLAN device is deleted, so the real device
> stays promiscuous or allmulti for good:
> 
> [...]

Here is the summary with links:
  - [RESEND,net,v2] vlan: drop the promisc/allmulti references on the real device on delete
    https://git.kernel.org/netdev/net/c/04ca6fe63d63

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


