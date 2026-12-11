Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796962824;
	b=K+7CiNwoYeAQTyYUsQvBvCgM3RDFoUfbdJR8ZGSiqAIe39b/6WB8o7BP7apjZRNpJhht
	 EnHRLEW4CRu7YBy36kA2/rB+iN5CxaJENzz0j/cR6dCc4BhEu7fr6KMeI9iJBkjF1ga1O
	 6hXehLrRQkBIRoA3eK/rUjtIMIVxTgc5H2x/0xVEWikyIF0OmqtbRvcJEvNrgR8JggqiA
	 3quYKpSpIcLb0nq/jl1gR2qYv7bLJR3g4oTCDGbdPxxynh5PgtfMwKcK9EdDHDh8mg6zH
	 sxcVxJQCT5O89mNfZY5dfZVIcCqceAaKCNae2o2XYnax+GnqME8zTPTToAapVVVWisA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796962824;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=qhsVBgRZFjV5kD1sMSxPiMc7GYKAmazib5OW4JxI3cI=;
	b=3xepXW7KqrORMd4u/Pg1dXLf6A/OhV23VDmaCGJnmPpdnDcoVAx8oP53PH6i/TZJbWF6
	 fqkn2cXmRhbttJQCDM8QQnote5RVj4qglZFe5RsW6lRueFriNx7RLhYjjGlWap88aP0rh
	 kG5WzGuQm2C8qAY8ITu6+8qp+wJdszI6IX4aWCBMk/UYBTT93deBtcX2373/XccxRRlO5
	 1lciIwL9seOqG1fsRvLE9sMdTgATyMkgszHXPSUjlFJ88XnYhILmqHAXSd7PwT+FjI3fk
	 M6zrpk44Sf4HVTbPyydxKr2egzpy34z45tFZvqPIuzpQ1dGsO2NisSbCEdSkW8nlJlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SUDxyjrb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C3AB606A68A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 04:20:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SUDxyjrb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D10E1F0092B;
	Fri, 11 Dec 2026 04:20:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796962824;
	bh=qhsVBgRZFjV5kD1sMSxPiMc7GYKAmazib5OW4JxI3cI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=SUDxyjrbcitvPcPUZWRuSJkznOhDhCY2buLOgWGamCFkLQj+qRcsdABTqnD4ROXXR
	 Q/I2G9N3uTOneee3J8eQ4Z3X5iZ3F7QCtPoSQLjdDZkjt1iKWHdW9FThWtjwn7bjLY
	 jJWM3cczux3bdInG0XAKqi2x3lU8n01FzkAQ9lHGzS+4TVcJMzFEdGaElTBOVuSPmQ
	 PgW10IbsuYjjtleVln9/642VPB3yQiBKF9rGKd6SOdzCxt0lI6g9bFXje93Mq6DRrD
	 QN8nqOzehgG9GnVlMWBMwB2srlFrmfYYP8bHeYg6wYH1rsUFYzemGuya5sYXZLSOVj
	 MboxUac2dBITQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C96A3803221;
	Fri, 11 Dec 2026 04:20:24 +0000 (UTC)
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
Subject: Re: [PATCH net] mlxbf_gige: propagate IRQ lookup errors
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179696282265.4064330.6866430699298682144.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 04:20:22 +0000
References: <179646975038.118578.13289418743188183076@gmail.com>
In-Reply-To: <179646975038.118578.13289418743188183076@gmail.com>
To: yusuhao <ryusoohow@gmail.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, davthompson@nvidia.com,
 limings@nvidia.com, asmaa@nvidia.com, netdev@vger.kernel.org,
 2025461029@korea.edu

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sat, 05 Dec 2026 11:22:30 +0000 you wrote:
> From: yusuhao <2025461029@korea.edu>
> 
> platform_get_irq() can return an error when an interrupt provider is not
> ready. The probe stores all three interrupt lookup results and later
> passes them to request_irq(), which hides a negative lookup error as an
> invalid IRQ number.
> 
> [...]

Here is the summary with links:
  - [net] mlxbf_gige: propagate IRQ lookup errors
    https://git.kernel.org/netdev/net-next/c/1014ba4e94b0

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


