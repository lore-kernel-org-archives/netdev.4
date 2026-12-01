Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796154606;
	b=bln3BO0s/+c3ET84QXU7GspmjSf1ZEeiTEe//en9fRLTCIB8nGpv3yeOPBy0v+pXRQo3
	 XJYUpgTrhhZ/R/kzoJG82Oh4U/5rdDWlcePT8o7AS+O30wxqWKbaLM3e5J4V4XnueKRkA
	 wyvLiVKy9yktog+23/6lyhujgA4Qz/UKD4Z+v3EQMQOnXvhV/EL7im0K5MaotFT+JZOyE
	 gFBMvQtlmfEz2aavLg6gwLAudZFP9Sb+s+G5rgRqO3oSndGOytjsyn5U4HApVIilRpi8c
	 bIMASv4jvIGT89sHYBPGh0GTQ+WAAuyKAQTwRFqfQLCtAhX1Mi5JKbb7xiLLH6osCjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154606;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=rXIlsex63PK1VZwuG5hJVUJ9+V5SLTYKVT0atTsNbzY=;
	b=VPZcD8kbEsyCyE9QB+lp9JNosFPfVF996gyC2bIx0bdr9JNBTpwkuzNt3kE2GfwRIkki
	 gPLP+KtbVZ9bPHUag0WNJ4OCWTyR5nb4atMA/cz0BFxd7iFl3HpYJBeu2EB9rtyohal9c
	 rR9UXqeCAMw87jFwxlfg85wv3F2HjVi3CP3zgqQSadNkYwDcoihNk0zS3ZeUO71XSkWAG
	 N37RniENMfFSzVZfSUKiggQcc4wEd5SZrrSzVsRo3f+Ci5gC/htCxA73oD+v1keclfUal
	 W6EDFUjSiR4klWVId6SJQxj0yvISKa0Q15BRFAvnOMOnGiWcpbwQGv6jm5eMQf3GzAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OSh7MmO4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC744606A338
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 19:50:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OSh7MmO4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B8021F00898;
	Tue,  1 Dec 2026 19:50:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796154606;
	bh=rXIlsex63PK1VZwuG5hJVUJ9+V5SLTYKVT0atTsNbzY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=OSh7MmO4pY1082XDzlUtbgtXC4oD4dQZKFPhoFfDQiRX0uM0Lh3BMtIttadkNGOEu
	 fAhYLiar0wEJU1D5WqWb/hL9r0/BxtpGFwke8I5XEEnUVZGPAcuBXH1M7Ng79iFgfK
	 maHfLe96HMY3xPQJtZPHpUPQmyZkDWFsbtT/lCDvjGaa0WKdHQYsUSSBrGkF0D52D6
	 d0D1/C6/E/43gociWgrKiOFnKvWpS3AopFplofecUb2pqENrjpHi56g9fsPtilqK1M
	 5F4KxD14p6zgLSxjN+S/0h+T2aK0xF6k9gCDrLjQ39Q5whAeIuAZVwIy8pu6F5/RhF
	 mWEQ+MEVCtqWw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 716C1380821E;
	Tue,  1 Dec 2026 19:50:06 +0000 (UTC)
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
Subject: Re: [PATCH iproute2] seg6local: fix crash when next-csid ends the
 command
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179615460525.972312.5959570855695969092.git-patchwork-notify@kernel.org>
Date: Tue, 01 Dec 2026 19:50:05 +0000
References: <20261124055551.3390282-1-dave.seddon.ca@gmail.com>
In-Reply-To: <20261124055551.3390282-1-dave.seddon.ca@gmail.com>
To: dave seddon <dave.seddon.ca@gmail.com>
Cc: netdev@vger.kernel.org, stephen@networkplumber.org, dsahern@kernel.org,
 paolo.lungaroni@uniroma2.it

Hello:

This patch was applied to iproute2/iproute2.git (main)
by Stephen Hemminger <stephen@networkplumber.org>:

On Mon, 23 Nov 2026 21:55:51 -0800 you wrote:
> ip crashes when "flavors next-csid" ends the command, with or without
> "lblen N":
> 
>   ip -6 route add 2001:db8:2::/64 dev lo encap seg6local action End \
>     flavors next-csid
> 
> seg6local_parse_flavors() steps past the last argument and passes the
> NULL terminator to strcmp(). Check argc first.
> 
> [...]

Here is the summary with links:
  - [iproute2] seg6local: fix crash when next-csid ends the command
    https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/commit/?id=20955538f787

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


