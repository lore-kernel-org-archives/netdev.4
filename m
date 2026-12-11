Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797027027;
	b=Op5xKxhaYaBQZE0VsIFq81VILC2M0Ea6DmIMsDSIj05/Zc9tpf4tBXmiF8Ff5MQVgIsd
	 i9y4ZzwlNaO07mBsnTxo7AQjBXr8jtAzq1wkQzZK4bwhjw2e3RuIsiLytZ7CFd3Vlqx31
	 HbbpPFoPYjzvxJK9w+v7C3uBfRUy8rH2Tywg/6aC1JiPlMPZupfgSp5D7lh3embTk5CY8
	 Aa3pK1vjS5PwiE204is1ByTI2Hj7+TlqrV9h93BokuqWI05gIdhidXcwky04UALZPOpbE
	 yC33h4rMVNi5i1i339LDOOrstiSRvx3GlIwmWpq/bUgGxQxKpGhVyU9kVkxrmT2mL/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027027;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=wOQXWnXHeP0juREPZauEEwKJM2wh9VEY8l0dsu5qhk8=;
	b=Yx9lNpiISVETxKv1kQF7xW91CQTfJD9x+8/Hz5jFY2rr/OLjFKfYqKKoBqVUfjRR+Gx4
	 nWkhHDKLsmmSSSog3rrrQB4de1MnG3bL3+iYNGy4XZTP7KJ6bqQgkcnWTqQ53PcfQdgij
	 ePmWjZmMmQNzDJgCEIzcU8qNnKaSIwMNrRY+6BJuWKVACaHYgHN8uJBNfsshjoy+nt7ok
	 yXArtLE6+p3bVDLBpOYhwXmiwIVbZlgh9A2E9NpL0msfi0m6JbEyRuMrC0uHp21TonUOv
	 i+4Reyydx6JCAIK4ohZMeY5legThydJq5zR27Tn7E3uHhK/f7LdQo3JESkrZVzrf5sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bJzVqNXD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 360B3606A325;
	Fri, 11 Dec 2026 22:10:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bJzVqNXD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0B4E1F01566;
	Fri, 11 Dec 2026 22:10:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797027026;
	bh=wOQXWnXHeP0juREPZauEEwKJM2wh9VEY8l0dsu5qhk8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=bJzVqNXDxEyqJF7VuMNykm2d4s724vyimQmI5vr75zzpA95HMCgKTGfpJ9RwmwC7a
	 1f66IXkVM4TWb8K4FzbTXyg311vtf0PJjSKaEiFUyGdJh16q99IwtHufg/44Orc+Ai
	 UsoV+5Fu9+R2RQO1K/mJU/GtVNNXy3Rgvt23JY3ee1QaL4PL/dOeUpiCGGV3nXCWhZ
	 I5Vaywo/+KmqcZQJPOOzgfys7N/lTKQk6eawm3Cf1L6QuwFeniqHTE8HezBBi2kaci
	 NunCjziWCSwFp5gvuBfITsO3opijqawrWiyOxj/5gaDEb78aAhXXaKPoUV+zcLwPBo
	 00x3g/ZQbi/WQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3C053808236;
	Fri, 11 Dec 2026 22:10:26 +0000 (UTC)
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
Subject: Re: [PATCH net-next] dt-bindings: net: dsa: lan9303: add Microchip
 LAN9354 compatible
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179702702541.976783.157827219916566646.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 22:10:25 +0000
References: <20261208-lan9303-compatible-v1-1-9ab313ccdd2a@bootlin.com>
In-Reply-To: <20261208-lan9303-compatible-v1-1-9ab313ccdd2a@bootlin.com>
To: Paul Louvel <paul.louvel@bootlin.com>
Cc: andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, Frank.Li@nxp.com,
 netdev@vger.kernel.org, devicetree@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue, 08 Dec 2026 17:25:34 +0100 you wrote:
> The driver has matched "microchip,lan9354-mdio" since commit 13248b975038
> ("net: dsa: LAN9303: Add basic support for LAN9354"), but the binding only
> documents the two SMSC compatibles. A board using the LAN9354 therefore
> fails dtbs_check even though the driver binds.
> 
> Add the compatible to the enum and mention the LAN9354 in the title and
> description.
> 
> [...]

Here is the summary with links:
  - [net-next] dt-bindings: net: dsa: lan9303: add Microchip LAN9354 compatible
    https://git.kernel.org/netdev/net-next/c/3c1aa2ee6bd8

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


