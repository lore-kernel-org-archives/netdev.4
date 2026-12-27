Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798329608;
	b=WaxqowOYHxF/MEkX2PIKaW6vfCPo4pJo3Trr2atJrl+Z8Qu7/4UAIXx8KilR95P4sOdA
	 qCIYhyqR247y+d8wT3nGfZQNc5ny4EViTTbHi2sk0j+ehpOhuluz060h7J7HsRBBq02O5
	 ouhVGkmoxKeCb1cB47lYweQ0UkNYqtfAkrFAaFV+WCbAUzyXXa8zmS4QemZRqP5CsECME
	 zYfdZDGXV21LtP+Z6Bshnl8ZBI64zuL1VZ+NTJWsnOTX3e+PxHUlAyg///CCC3iwDQTvn
	 lrd1x8LuYxdzCzyluPn9mpueDaBautoHRUuSQ0k9S5a0rNdxGCPyMFgyKwcYHcKoTxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798329608;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=VncLX8vQrrUWohlwl3OQwdj/v407ei+zs1GV4hwVZU8=;
	b=iHstGatoUg3KOB0wxPxAgVXQYy5hbY0c+8DaIac4xYYEnPNqHfln6+fDrSa6vpjdMwxO
	 cWQyvwD/p68j/oU6w12nma+As1UwGshhtT58r2T151zoorYzcVHJXbn8yeZ624U1VF5N2
	 B5X3u3nDJfURIps5aBd0vVEEJNH5+nWeeHoLzOa+zNnFsWeN5nThotiCAFnCSK2osnmUq
	 8pEYNlTL7wSKRfDjy66WRYZYnVNsCY9fh2nceYEYh8QrhRbHBo4H6X9+9h6L3Dwk9sdCf
	 F+6eK91MGImoGP9VNstO7cHvJWXcMlbP00kFEWxl8/urLrFXQ2Sjfp9Rza6oX9sJgEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PdV0bYeA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91755606A31A
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 00:00:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PdV0bYeA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 130061F000D9;
	Sun, 27 Dec 2026 00:00:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798329608;
	bh=VncLX8vQrrUWohlwl3OQwdj/v407ei+zs1GV4hwVZU8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=PdV0bYeAIYh0jdcThrU69U7X/epTZfjNOi3rKimtrGJwodh8/VFNWDfczJcbsmOiW
	 SUe8ipWZ/y2MhybMR+oCqlUwg63XS87/AlXi4CoewgA7PFoHZHMxME/86tVo3zr+fT
	 WLaUSrW8HlwjzfDVkFevekcYqQTfz9/tr2Z2j75cv4uvM5FWJXIzCDGQ7Te7+mgr5V
	 65rXFQN4h7ObTDkPu/zQlfC88VmqGT5agkstQ6viVXmVlJwM66I4ui09VMoViXlEzy
	 /JcDzqcQoXfmCk3tr8A+yLk/yJoMYzJdTJ4P67DPbgyj2u0x6S7PwQtY5JGqIMh+kP
	 zJLW3mBekJIZg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id F3CFC392653D;
	Sun, 27 Dec 2026 00:00:07 +0000 (UTC)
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
Subject: Re: [PATCH net v3 0/2] net: stmmac: Fix normal descriptor and 8 KiB
 DMA
 buffer sizes
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179832960654.1083781.15460722936201967661.git-patchwork-notify@kernel.org>
Date: Sun, 27 Dec 2026 00:00:06 +0000
References: <20261221184837.3003136-1-wens@kernel.org>
In-Reply-To: <20261221184837.3003136-1-wens@kernel.org>
To: Chen-Yu Tsai <wens@kernel.org>
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 aiyengar1990@gmail.com, david.laight.linux@gmail.com,
 james.hilliard1@gmail.com, lorenzo.bianconi@oss.qualcomm.com

Hello:

This series was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Tue, 22 Dec 2026 02:48:32 +0800 you wrote:
> Hi,
> 
> This is v3 of the two standalone fixes ensuring stmmac RX DMA buffer
> sizes fit within their descriptor bitfields and satisfy the 4/8/16-byte
> DMA bus-width alignment requirement across all DWMAC cores.
> 
> Patch 1 leaves BUF_SIZE_2KiB (2048) untouched so enhanced-descriptor,
> GMAC4, and XGMAC cores are unaffected, defines a new macro for the
> 16-byte-aligned 11-bit RX buffer size limit (2032 bytes) used in
> stmmac_setup_dma_desc() (without calling stmmac_set_bfsize()) and
> ndesc_init_rx_desc(), removes the broken RBS2 programming in
> ndesc_rx_set_on_ring(), and replaces BUF_SIZE_2KiB - 1 with
> FIELD_MAX(TDES1_BUFFER1_SIZE_MASK) (2047) in
> norm_set_tx_desc_len_on_ring().
> 
> [...]

Here is the summary with links:
  - [net,v3,1/2] net: stmmac: Explicitly limit normal descriptor buffer sizes
    https://git.kernel.org/netdev/net/c/71da2bd997c1
  - [net,v3,2/2] net: stmmac: Align BUF_SIZE_8KiB to 16 bytes within 13-bit descriptor field
    https://git.kernel.org/netdev/net/c/3d9d0f41cbc3

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


