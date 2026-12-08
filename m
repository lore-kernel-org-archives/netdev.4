Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752210;
	b=fTMZJDt9eN7FonF95kv3QyQHUbpbnPBZmNLBE0yOk6GczE/I8wnYMiqdg8M7ruxj8icg
	 vVGNY4EGCjckVQzevIFcbpdxwhKFz/d3c/UdyV2w7RKD9mRrM4fqqMmR271knTiaNDe9X
	 gxNYS963ttydQ6y77qYM+6mOiPghsOcSWUDFAznecW+cCzNHDzdLwKYU565iRLqzac4f2
	 SkTvJB+hinFOf/sZrotZ2VXSJmZ3gL7VXPARi1QAjiTRRzVxoT+89y5kRabgLGxJQCtCp
	 Zm79d/sAHIqgaQc0ONqBOkBSp0vUVc8OL9fCPIMAeAjb9DJIAKIawcsrU6Oins308CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752210;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=QP0iRNz6HUOJXhuUvuJKcDTixLIyq+Ckb0vkkrO8r2Y=;
	b=bWpHOg6x3FqVES3Nht17dRav/kKM0obY9RxQEhwL4ZjlXyLrHEqmgAyGayQP5kSZD4dy
	 oJEwVolo0W/6uuosNMpiQsJSuAA3cFgJBqfXnYNboN6TCd+/OwkGByyJZ5hj/4oFgEE7j
	 RmvZM5uGYkAPIeKsi4BZ6EWKeyxAYl8DR1oy4YOKDLArjq/+rDXwayTUyoCn5VPtla0No
	 TxHXvZ9WTNGQAYH77Hzapn/h5WyPrvWa249zCNUpIJ+fwH+GpPBgSb7NvIZsCPnHt/9lD
	 uXKXbkIUEP7C+Ch83CNK5vwwICDCXMFD0HCEDtdfuHvYQ+bdDQe+KdK9UZnF41wSU+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i5x4qIs3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6975F606A334
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 17:50:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i5x4qIs3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A9181F0092B;
	Tue,  8 Dec 2026 17:50:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796752210;
	bh=QP0iRNz6HUOJXhuUvuJKcDTixLIyq+Ckb0vkkrO8r2Y=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=i5x4qIs3kDy3YthgNosz6zxZtazzaw6YDgR9W28H9pUA2wCNJKTRW7vEHERD5T1Py
	 oesWep0aorGFvK6gv/8N5McOr10aZpf89f3DiNNr2VYZvcyjicwz70dKL84YwONlGX
	 VdRUMgWTN8niuimjVcFtgER3XyK5nnkRKmLgziozsps0yMWvQUWBtFQJ+jBXAsAX+c
	 nt7RJYE1aNB/ZFS73bbn9aTPID/9xJhR2YXdsBaTBSvy+3ORedzRN/K4mUWFbfaBJw
	 dNrGfsJm/6atZor+mRRSk9+Rf68XC77EZ0ijo3d2Boq+PL3YAZRwCkBoHxLtNfortU
	 mv47SscBMGWMw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C9383808236;
	Tue,  8 Dec 2026 17:50:10 +0000 (UTC)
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
Subject: Re: [PATCH iproute2] tc: NULL terminate the argv passed to
 parse_eopt_argv
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179675220864.1352373.9379513904550622568.git-patchwork-notify@kernel.org>
Date: Tue, 08 Dec 2026 17:50:08 +0000
References: <20261208160816.4085824-1-stephen@networkplumber.org>
In-Reply-To: <20261208160816.4085824-1-stephen@networkplumber.org>
To: Stephen Hemminger <stephen@networkplumber.org>
Cc: netdev@vger.kernel.org, dsahern@kernel.org

Hello:

This patch was applied to iproute2/iproute2.git (main)
by Stephen Hemminger <stephen@networkplumber.org>:

On Tue,  8 Dec 2026 08:08:16 -0800 you wrote:
> This is bug found while analyzing ematch.
> The function em_parse_call() allocates an argv arrayb but
> forgets that POSIX expects argv[argc] to be valid and NULL.
> 
> Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
> ---
>  tc/m_ematch.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

Here is the summary with links:
  - [iproute2] tc: NULL terminate the argv passed to parse_eopt_argv
    https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/commit/?id=83bb5632a6c0

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


