Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527409;
	b=Q4ZZCosVVkLIl0RSaOE3bf85AwTbkGhICn8ofo5nQdjZu19241E2Wex7vnZqTQclxV9t
	 PYOkWlZ2uOwSjwALULr9pU6boJ4772VKjgL0TDH8Xs3ZY/A/uNE5pEGCL7b3vsADaSGeI
	 cCeN0jW37lCpIvy2sstl2CPvverWvF3ogMOC7UmjdYJOKfaojGl0X9hgbWZbxJP3sf/gM
	 AG4VPoiU8SXWzc8uZHhkHU2/kkkrwj3Zb1t00UlvFuqBf2LSxTmgLPZEkE/rLzOSDeXKX
	 0KU3+K25cz93CndPwLB1bnCt+ZQGw2o4Ka81+RqQaHWzF1Mby0X4cSTEfsyTET+JTrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527409;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=2hqkWzuVwuoBLBUxydV0xcGXDymFYlVXPaHkDO36Mmw=;
	b=gm5iLcRNmmEbYfpQ+SDDS/vzS0AqfrMm9/OaARdkjs6bwRMCEn0ThBVo+qzqvb5xBmY2
	 FoSe4dWlzock10cWmEYlR8boFGVfvSW7grcICEn16aiazfM0iIOhGM4eVEqr2+EGwkYxa
	 2+uuQQt1tE+aFi51bQNnd5HTi4u5x7XE27K9IBiqYf0w27C0Kzjo9pvYG5t9za+HK1JJl
	 /05SdxDIfAMIFaeFBYFQ7je2cLIsW9Jv9jFwj00Jv6UknvPsQBayfsnuyLp0o5dOwcbza
	 x18WKEZisIAxmtkIbZoFT5yEqbKdOaK8rKiU066n0Q98aiSHXHec+BVZM2Xfc/rNAMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VfS5DiZ6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F369606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:10:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VfS5DiZ6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BAA71F000D9;
	Thu, 17 Dec 2026 17:10:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797527409;
	bh=2hqkWzuVwuoBLBUxydV0xcGXDymFYlVXPaHkDO36Mmw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=VfS5DiZ6niGLmU7YfGHF9vCFFQ4o/wOTMs8W151rGxVyzoCbgujJF8Z1GMbZxB7va
	 zu9j8DOY0VOSDJMENIQ1KRF0AFkuCr8Y95pfmSDCH8RfMLQzfIVL13LyqDen33knZe
	 +yXXIFxesSotJHsnVqtM0NA9EwciSmr2tuItzx1ukdCdSL+n26e39sE5H7/Rhei4nn
	 JcyjxU7XHohVTildbvYWmbPJHiLFPLeAOngA/LoRE0OHxExzEMwcKlt6noDTpcPV/1
	 2JOJzjHIQugT9EkkF6yg5eKuy1laXwDaQjAF1EMzbd2flMerghSkX3xOhxJkhYXL6u
	 8hW1guYZ/+VNg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FAD7380823D;
	Thu, 17 Dec 2026 17:10:09 +0000 (UTC)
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
Subject: Re: [PATCH 4/5] lib: validate UTF-8 continuation bytes when escaping
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179752740824.566927.13606661486661909284.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 17:10:08 +0000
References: <20261216221337.942426-1-stephen@networkplumber.org>
In-Reply-To: <20261216221337.942426-1-stephen@networkplumber.org>
To: Stephen Hemminger <stephen@networkplumber.org>
Cc: netdev@vger.kernel.org, dsahern@kernel.org

Hello:

This patch was applied to iproute2/iproute2.git (main)
by Stephen Hemminger <stephen@networkplumber.org>:

On Wed, 16 Dec 2026 14:13:33 -0800 you wrote:
> esc_ctl() takes the length of a multibyte sequence from the lead byte
> and skips that many bytes without checking them, so any byte hidden
> behind a lead byte is never escaped:
> 
>   name of "\xc2\x22" passes the double quote through unchanged
> 
> ss wraps process names in users:(("name",pid=N)), so an owner can pick
> a name that closes the quote or carries a terminal escape sequence.
> 
> [...]

Here is the summary with links:
  - [4/5] lib: validate UTF-8 continuation bytes when escaping
    https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/commit/?id=d4b42516013f

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


