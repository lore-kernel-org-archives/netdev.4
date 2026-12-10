Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901334;
	b=FVVccAzxlXw3XTSDJiAf5EdY1eyAKZ8MD7Dm6GSKRT+FxlpImc0xmgCEh2X6vHgFGxbk
	 i7PAazwWaAXcan14fgApVZ/Y0xE4fkOTwwm+7sauOBlAvhD5W/1uUB1mFYdYYbhJE5hbB
	 ZRnRdfPMFKWpD6V5yLkzkIXZt+KtQ3i/FeAptEMUVWrQ/XwsN1u8nnE+RRfM3SwszwhNA
	 Q2nrHDJPRdMpCSRBjds7SswRVmI7hL2NEIht92SQNRcXSXICbe2ZboPEoR1fxPDhldiYi
	 7DixRjYoNdfe9mVUKkzc4NSHAyZufmUXBCSRNb63HpA74MgPXTxhSK4YiXohmqEu4Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901334;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=wt/xtqrTYytYsJaXa5kWUnpXPehfYMC7Zbswk1eL77M=;
	b=WaEr9BedXpJuGSGhIJxeUqO9LqXsZ1KtI1CIAbSpUkT2SyAjA7iaMiked5DONnH5TYsc
	 TuzFGg2wdURffREp+pjT2qkZ+fCR1SWCk7H2NC+Jaejwrt0p/3Uc3FJA05bEn4QDUYbRi
	 3pMuq+Kmq5+KiuerMnIOf8mShE2+BgqcWP4LpplkZAXF/McXeNK8VUodgOh28DQRRfj8O
	 mVS8VAlvtsRsA232ti6l2E2lUN8ZhrBDrD495CtUUqczFCo+QaTX5hgBtOxInPjihJfj6
	 FlCN8M+HeS72+RoJ6BDVYn0H8FHXNQh6AKJhyY/u85W+2gdsoqtmhOs7ct/o3bKNV1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bunuCEft;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11075606A31A;
	Thu, 10 Dec 2026 11:15:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bunuCEft
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1C891F0092B;
	Thu, 10 Dec 2026 11:15:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796901333;
	bh=wt/xtqrTYytYsJaXa5kWUnpXPehfYMC7Zbswk1eL77M=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=bunuCEftfzsul0jpJLdEWH1fadKzIriUfybslnlYTCbqSQyKQWbOzK1k9O+TDlSU3
	 RmkHaVU/YXTM34w/YwVVJOCTcAyf1Jrl0fqoEyEf3w+VCLDp2OVH9+2E3x24hslx6L
	 jQVswtWRP7EEuDqG+vH9hpNkCP0uzCBmnS4gRaHqvjjuzs6FnzBoOOnb4P5+PAhhCZ
	 XgmbqZ77BqsQzvxb354BaRgwCbJ4NG/yiAtFWp/3JUVe2plX0rAc2r5kp/ZRGSw9j6
	 id+V3Em/vJ0y68b3yEJxAKNiiMBn1OnkIXoWl0w+5Xxaoxmkxi7MCB7Rr/6QFhfaMr
	 +rBLd1uirwizw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96B743811962;
	Thu, 10 Dec 2026 11:15:33 +0000 (UTC)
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
Subject: Re: [GIT PULL] wireless-next-2026-12-03
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179690133205.3014526.8597272385516991294.git-patchwork-notify@kernel.org>
Date: Thu, 10 Dec 2026 11:15:32 +0000
References: <20261203172208.48957-3-johannes@sipsolutions.net>
In-Reply-To: <20261203172208.48957-3-johannes@sipsolutions.net>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: netdev@vger.kernel.org, linux-wireless@vger.kernel.org

Hello:

This pull request was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Thu,  3 Dec 2026 09:20:08 -0800 you wrote:
> Hi,
> 
> And for -next also quite a lot of new work, just to flush my
> queue for the drivers. As I said, I don't have a lot of time
> this and next week.
> 
> Please pull and let us know if there's any problem.
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] wireless-next-2026-12-03
    https://git.kernel.org/netdev/net-next/c/cf8d283d5db6

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


