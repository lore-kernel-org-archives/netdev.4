Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797129009;
	b=HuH88YMy7KCCgPQ4l05ix+N9iD45RbauegfMSmg/lDJ5WLtnX3cN3zUfeMT1rhc8yT4d
	 rrnr618/HQ1synOqhFE3g8n8Rg2QiJg76mqX/x1pvZF5iH05ko1KxTB9KYwjhVyWX2z9Q
	 VyGEc1F04L1akf48yl4omeHphg2oilOHJ1IpZ0lWC/zivKY06cBtkdy5Vxa2ATsajE0d4
	 /VJz3Gk2X6EEEoMiGH02AxrbrGJQschi14LFL5kBHeE4ME35QyiGEm5WNxy5yuf4eVKiv
	 Dju9toO8jAVo5rXkg6vKqifNUF3zCVGcA1O3LWRmWGJcXeCDNGJy0ALrZpbBnP55+GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797129009;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=8mkjFkYjm2sQyQCoTsLoyOZiwnqyqVPRK2dyJl60MGA=;
	b=sznuwWgTJKko+aXE+vJqUL+u9GZLjkkZN4dXXD892j62+cNXYzGMDurc9R5UM5HWJ5QF
	 IlTyJoGp/5pvhzf2VFciZYHsuePIpgtlVt9E4F6ThH/S78/u1iAXiyL7PcRn4mWJYHqzZ
	 1u9AIIZPy8bfgFSXtmkVW2+BgO1mtI766HQTCpAYVrnpDcV89uAnFT1TTo6Pw4p1UAR9K
	 Xj5Ji4WWQNm/VXdmoFSp8ojIWxdBSepRcXH5kVXQ9RNtVo/j4S4358rPvcb62hOOcAS2r
	 cpFLc56Z1IjYjyZxgrabubN4A5mifGt2qRCqtR4Lj4WdgeRYo87CEkumMGtFDxgxqMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FFKuy741;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6548A606A329
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 02:30:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FFKuy741
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 259981F00936;
	Sun, 13 Dec 2026 02:30:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797129009;
	bh=8mkjFkYjm2sQyQCoTsLoyOZiwnqyqVPRK2dyJl60MGA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=FFKuy7414Hkk7ZN0+gAdmgXuoy6scdF34N/huxW2GIO2Inq8g47pP1Cd/dc7zttK4
	 N99EQdsZf0o2DEz1AgjwsdVbBbHgVa/ChtFUgJiDY6/4Vlg85KZakJ3WFWFQeiGb+e
	 VfGH7qhtkyPU5iMpI87+oH5q3A0SzINfYdAYzXC0M9FyNpGrB9P5jESauGFf/FLBaA
	 h7I0AYM4wkgPoaSz6VFdtdKg3NgChiaomNxxXPbaRKNLY0a1hVgOO49bWQrWnRUiiQ
	 2YDkLou/uGQgGsRCkcg7WV3TaYjuLC7ZD7PX0QStDg1JdVaPclA4LAZlMYo02TFCkD
	 yvZ8gJSBWCioQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CBB43808236;
	Sun, 13 Dec 2026 02:30:09 +0000 (UTC)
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
Subject: Re: [PATCH net-next] net: apply the time namespace offset to
 SCM_TXTIME
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179712900790.1592911.5983810823513931289.git-patchwork-notify@kernel.org>
Date: Sun, 13 Dec 2026 02:30:07 +0000
References: <20261209120952.64730-1-dennylin0707@gmail.com>
In-Reply-To: <20261209120952.64730-1-dennylin0707@gmail.com>
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: edumazet@kernel.org, kuniyu@google.com, pabeni@redhat.com,
 willemb@google.com, davem@davemloft.net, kuba@kernel.org, horms@kernel.org,
 tglx@kernel.org, avagin@openvz.org, 0x7f454c46@gmail.com,
 netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed,  9 Dec 2026 12:09:52 +0000 you wrote:
> With SO_TXTIME on CLOCK_MONOTONIC, the SCM_TXTIME value is an absolute
> transmit time that sch_fq compares with ktime_get_ns(). A sender in a
> time namespace reads CLOCK_MONOTONIC with the namespace offset added, so
> the time it computes is off by that offset. With a positive offset the
> packet is held back by the offset, or dropped when that puts it beyond
> the fq horizon (10 seconds by default).
> 
> [...]

Here is the summary with links:
  - [net-next] net: apply the time namespace offset to SCM_TXTIME
    https://git.kernel.org/netdev/net-next/c/0bc16079dc1f

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


