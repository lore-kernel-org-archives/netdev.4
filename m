Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354013;
	b=noaHJbU8txP4QLdcziDybCwW6Kb8fDQDYHRPawSMLDcDeMO6PllhhBB+Q4CPv6eDMVaW
	 Q725n/12wZ2oOMfH8niP9HzttKxb5fBIGSOH1AQm1YKReU+KL7t9y43Q8XLQfxu4/uFEC
	 z6Be2Dw7aHkkaz7BzmsJ4vbj/PbOhHFsehUKs6INMNUtxOcbs4RWVQXRiftkztGkuQvW7
	 QA1lnUQgAi+RIyIsdSCXAwDVZslFjqWQg1rOZQbOP33PthPuTJz7WHm6elqAY3CKArASl
	 S6Vh0pEe7VwQVLtGuGyNJOdSfmPE5jfnLuRGtdZg3qLO6LVB4IU7B3EY75bV9thVauA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354013;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=zHkacECATIh4B3yxDHL0UgLg8stzzxjZNB++0zmAtdQ=;
	b=ZMTdIkLeNvtn6R7csZBL7a7NFJLSh1NaWSQyKm4oB2RB1vf0VHwFTy643GuP0PST3GAz
	 jZbT+DyDA6g+ME8tWv4xLQ/ToNUmqXkG/ERAF8CxnqtPJCFTLSDFVZq7h7s9wTLFaBOis
	 ZzbUCVPUwo8GP9BddlgEwnSZvsijRq15FLs8Cjh04/+JkHISZaEyurnL1yQSKOgWXtTZG
	 68ISjqjG9Avvj0Syf2UHXbXc9W1zI4aC1TeIL6qN0kP+UG+vZnJHUSxYhW2yNCmqCDmf/
	 HBLLlb+uspSS/suiNTq48WJaeGLubYrubLk37FklFO2Q3wQ4wdkGsD+C3DacbvgEXhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QKru1UWr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2217E606A324
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 17:00:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QKru1UWr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A08531F01564;
	Tue, 15 Dec 2026 17:00:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797354012;
	bh=zHkacECATIh4B3yxDHL0UgLg8stzzxjZNB++0zmAtdQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=QKru1UWrOphd+KPU3AWTVca5/Q+Cjoz6b+zCQNWKPsjOzq8hmHxd6YaqqdUszjPm5
	 EFS1iUwRurQ0gWTqfHtwbzPu3m3BNgbaGAMGAkV9LQwpzU/D5qObIO6zNCyrmtImHG
	 864RS27uUzAc9OOFc+bwQhPnOhshGp9Sv1oLWgwK+CZu/uHnm5OyR3AKSrzSZ/fGwn
	 bgdRtxgDqVejZOAjZeNWy1XKTBXpDo/E5HwEkiEOq9ftu+f9jBuDgtYKsTH7Bf0273
	 1GOJwF5YXENbo9qTAHvGhpCa/PnGAsfJU08bt+ZNmVDzvhWlAI4WYNTyTT/4KGWGXi
	 z49T0TQv3MGuA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 969F2392ED01;
	Tue, 15 Dec 2026 17:00:12 +0000 (UTC)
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
Subject: Re: [PATCH iproute2] ip: seg6: check getpass() for failure
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179735401114.545658.13944439810572002247.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 17:00:11 +0000
References: <20261215165108.353259-1-stephen@networkplumber.org>
In-Reply-To: <20261215165108.353259-1-stephen@networkplumber.org>
To: Stephen Hemminger <stephen@networkplumber.org>
Cc: netdev@vger.kernel.org, dsahern@kernel.org

Hello:

This patch was applied to iproute2/iproute2.git (main)
by Stephen Hemminger <stephen@networkplumber.org>:

On Tue, 15 Dec 2026 08:51:08 -0800 you wrote:
> getpass() returns NULL on error, and the result is passed straight to
> strlen(), which crashes. Report the error instead.
> 
> Note an empty secret is not an error here; the prompt offers it as the
> way to delete a key.
> 
> Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
> 
> [...]

Here is the summary with links:
  - [iproute2] ip: seg6: check getpass() for failure
    https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/commit/?id=ee771593154a

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


