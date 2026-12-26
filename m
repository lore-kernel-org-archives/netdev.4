Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798329011;
	b=z4EVael9Cguj146kBxu5KP0GocMuNYF4YkAYG+NDTE4p8JvIABi75oMQYig9D7iS9eyy
	 gri7qjTkbGFGRqAmRLer2H6P+bOna85TBwM37m7QM/aoOQ/CLm3pGCJCYEqNNHChsBw95
	 c3TU8VAZFMdXyCUTJYCua7sBy6cU/5Jux6xi4XxH37hXj0RQT9/ckIwYRE401kRlXgmiW
	 Ym5rnmNF6lc+EgttI/QMfYweWVZsbvrJUk+PFj9ZY+sGZ8diZWDOXXr/Iv9tJ+4pGDz+S
	 o+H17b18GliXJAuRN6Kar4jDo6RLY7uw9ipcdKoQKtH7grbRhWoNWekddwcJXTPfMMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798329011;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=LzSLoepNqfkw84Lqz6bkQgT1A8aDVxBg3wczzvHGhFA=;
	b=czKdpy31y9KhCG8nMc4NExDA/PQgrfbWoS/IEtyv2bXV06dr2ECE5Nm6gYcaM+rd6gyn
	 H0UsExAu5IupeVoy90OzQlHr04vJOr7UyCyCYD2qCF/KNqq/JzbQtiwxuCH+OOgvXrdS2
	 CwbxRrRAPFa6rHsHu5GQWepDh716c9n9H2eZatrUf8n/PMx2ivPkqd4O9EHAM1l488Vth
	 NcB5jtWTHjVp0Dq/mZT2GpjbZfReOtwbSIZGoSIeaTxGubQqp6HJ77kFAQK3YZvY75wI0
	 Jba9O3oIQaRKqCIOyMpcQW3E8RIWO8c3UxOdQJiDbl3uXVZ+p014+PTpN7cEXWZMWjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ay9ype3L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FF81606A33B
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 23:50:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ay9ype3L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 097951F000DE;
	Sat, 26 Dec 2026 23:50:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798329011;
	bh=LzSLoepNqfkw84Lqz6bkQgT1A8aDVxBg3wczzvHGhFA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Ay9ype3LZ2yh/f/clnxy05rKFIeS8aqnSKFHwQsyZTMaP5YvIfV5C7uZho3IpgFpu
	 7Hf4ijTgduLU1jG4wWw/NNAQZzxXoRQpWjpfsExg0qa2bdhiByXAPlnIsEjCmNbSfc
	 ftoE2ijwEk8pVaoVuZqmVv/Y3deMWPCWAHpnuxwYiNNzBp6LiTVPIziZ0SFaXGgJLB
	 f0nr4z54s3cdHJGGFhzqMA8HxKNY+fOIw9P9JVVr3RuPOHrzqAqOpgb9g+aTmI64MJ
	 3fCR+g5A1WWmkEGGaYnePv15ILbtHG4M5ujEB9yUAaVz4A+zxDm/NRskorO8ano/5L
	 EnPLV52K8pkRQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id F3C3B392653D;
	Sat, 26 Dec 2026 23:50:10 +0000 (UTC)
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
Subject: Re: [PATCH net] ice: fix slow signal rise on SDPs
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179832900961.1081085.9897449067849964798.git-patchwork-notify@kernel.org>
Date: Sat, 26 Dec 2026 23:50:09 +0000
References: <20261222192000.3463938-1-anthony.l.nguyen@intel.com>
In-Reply-To: <20261222192000.3463938-1-anthony.l.nguyen@intel.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>
Cc: davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 edumazet@kernel.org, andrew+netdev@lunn.ch, willemb@google.com,
 netdev@vger.kernel.org, maciej.machnikowski@intel.com,
 jacob.e.keller@intel.com, przemyslaw.kitszel@intel.com,
 vadim.fedorenko@linux.dev, richardcochran@gmail.com

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Tue, 22 Dec 2026 11:19:55 -0800 you wrote:
> From: Maciek Machnikowski <maciej.machnikowski@intel.com>
> 
> When an SDP (Software Definable Pin) is configured as a periodic output,
> the driver already sets PIN_DIR (output) and PIN_FUNC (routing the pin
> to the timer's AUX output) in GPIO_CTL, but leaves TRI_CTL cleared. Per
> the hardware definition, TRI_CTL (bit 5) is meaningful only for single
> ended GPIOs configured as output and driven high: 0b tristates the pin,
> 1b drives it high.
> 
> [...]

Here is the summary with links:
  - [net] ice: fix slow signal rise on SDPs
    https://git.kernel.org/netdev/net/c/87baeaae5d96

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


