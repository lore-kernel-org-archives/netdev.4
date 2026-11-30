Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796067007;
	b=Px1OynXcBAfXLhxldYZxmkQ4QeBDbLM2xYBIIgXJpgUFdjdELNS+/yA4hBDIuOK2Z3i5
	 IkIA3grcs+83Z4tRR5+yXKN3TsWXKr4TuX9bd3aW7pdvu+kAzWysfzFcwv8QiKufPmoPN
	 pBfpAuQIhVSvs+kPQjJy/Ow+IQpt6dQVJB5SEtyOgmEYU4pHRlNh3hvIA/jN4DxnZuNno
	 NSLqtQ4GDdKgkWwL6d7Pikc4IMnPfFjYB3yJs6Wp59H4eceiZxGCEavynvTGYVDqYrs70
	 ICyA/sB4rz+K/MBIfJ+5e9FO3pXspTQHfs6DWaqY2j4lnR6P5CCLMHcLjGlXVtiwdjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067007;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=pV4WE9hTXPxlgIIQWBqbe5H9Up8lRiOTPHifDmvYJfw=;
	b=qXxh/xG46UFMfUCitFBC+H9QPo3p2+mi9KaiCOVVjU/Ygc3cOZdCiQcZ8VuPGQv+R5uT
	 gGpJdwAC+mBU4e1FRYlV6CVOGU/dPaGennzuCuuroI4acCDAxntgfRrNxp9w9t0ezOb4n
	 hvLL4aTYwc3MFiavbSlmAHQc+ZOE4HGTIsBdG0S8cPholx8AgAYAHo1joH0F8q+81najY
	 uG/CdXHNJFADDDSP5QFHPHYlnZ5cGTpGjNKSTJ8vQi2MFdilMwjvst5TFF8wZzagxRNE5
	 4i7isbKqfInTv7STGmfYda/gci3D55xYP3UVrCBv++C5Tp6Aqaf35tKGrjPiS7S9ksQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b3W+7eY8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9998606A32F
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 19:30:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b3W+7eY8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D29A1F00896;
	Mon, 30 Nov 2026 19:30:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796067007;
	bh=pV4WE9hTXPxlgIIQWBqbe5H9Up8lRiOTPHifDmvYJfw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=b3W+7eY8QAVGGix5ZDC1Lz78BZWSoqZz+PyvrS5fCOglxvXQHcnbSlK6dIlCiMQKD
	 jnIyQsc6p0CbNxB/zniVK73B7WK448kYrblseMU3msTJMK6D/XdmThzPPXCv6aQlMe
	 NT0KGPoQPksiS2yqgCsr22nEEhZRnY95vbW2g5Pljs7cicipGTA9wTBJcGTpOHUN87
	 0X09fM+kqID5PrPHntINVwF6xja9xDFoP7mxUkTYUjP6i6Xmsl2pKJAAJPyq1EGIvG
	 +umOK4PBYlbql/ogU5/33WnoOPn/NlQS+XVE81Byu4KrZbNxdFm6xR0HjOgDyO3EFT
	 gy5dnAhe5llZQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3464639E8A71;
	Mon, 30 Nov 2026 19:30:07 +0000 (UTC)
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
Subject: Re: [PATCH iproute2] xfrm: report unknown object instead of usage
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179606700574.3979689.15031240023447906462.git-patchwork-notify@kernel.org>
Date: Mon, 30 Nov 2026 19:30:05 +0000
References: <20261130184237.537191-1-stephen@networkplumber.org>
In-Reply-To: <20261130184237.537191-1-stephen@networkplumber.org>
To: Stephen Hemminger <stephen@networkplumber.org>
Cc: netdev@vger.kernel.org, dsahern@kernel.org

Hello:

This patch was applied to iproute2/iproute2.git (main)
by Stephen Hemminger <stephen@networkplumber.org>:

On Mon, 30 Nov 2026 10:42:37 -0800 you wrote:
> "ip xfrm <unknown>" printed the usage text and exited without saying
> which object was unrecognized.
> 
> Fall through to the message for an unrecognized object and keep
> usage() for the explicit help request, matching every other do_*
> dispatcher in the tree.
> 
> [...]

Here is the summary with links:
  - [iproute2] xfrm: report unknown object instead of usage
    https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/commit/?id=2785659ee4ff

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


