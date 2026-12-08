Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698219;
	b=RM84uPHFJnTfY9TVFheGJ4gOWCIAboBAVyWa2LIYlkiLKYkjtQKKI0NugUrfRKgWIlmX
	 hjNixBU7TJQbhGz0E1ohxKVBx1JtNzMItHwRTYd92+JrCkYTOxJbi6Ld2u45TbiAnEn54
	 Bspjzkpwqg44HNiKewhgDjxJeTdUo515mBsi0+K8gSfX9+E+PuXJxDLRyZoQIc7kw9PTE
	 310To8v3KTurK+q13PV3+t2hZunkZ2GqKqhkJAQYwE8g8CLsAheyJ9InQR5Y5mLLyuh6T
	 0qogphf5EAxisLPrurr+S7UCEpiLcJnuWuawMJdaC/h+NgjxCFSohDWZdGKMiNukPBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698219;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=qS0Q/YuNJZc3Fp9qU6X0/MLkTAer6808nKlgMi+gjzE=;
	b=f45l1iAMfu8oZJbQOM1Oz1xPdOX5/BoJ2gCgE9p+IlIFxZN27UXt5UAWwUC4+KHoxZdT
	 zYAdYjbQ/QQrNFo3Ld3OlPrP+8eBqTmpheu1rf5oOTB+vybUHoQ082OigEfcKg5IJWXXa
	 /9lgBkgsgp4zFZP4csNNtoBl+K4P5iL3xR68gKPUIsJREOLojsj0EbU2qKqARHOhO7HbH
	 ypV8wboQU7rwG/BSsWJIzlsibC1DmdPxYp2qDM1+f3/odfMtpyhoEHuDJtU/8wjVt6OLO
	 H0AYyAaA+5l8h95wVC5zLShXEH/AqsNgAi5h57yXZWhYoRu3Ma0iRaxJH9FsQU/Xesw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N3y4zH9i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72C7E60A2600
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 02:50:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N3y4zH9i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7D121F00A1F;
	Tue,  8 Dec 2026 02:50:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796698219;
	bh=qS0Q/YuNJZc3Fp9qU6X0/MLkTAer6808nKlgMi+gjzE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=N3y4zH9iLUVjV1cUVhdFuKLAgjpXVHPKw5C9ZSAA5ahPqp33KI/kzu9BE7e4+JYI/
	 U9oanPxE4DKircni3mNiZCtLwWthP78l22jUgfyi0gSAzycHf0MMWpdqjOhaEfIXEX
	 EphgyvWZXkgIZ9xYtNUfghXxF6HDXoav8bKIdhax1EwZqEwkZFF7CIfZR6eoeI2ZUK
	 pb7aLlUhunp0fBNcTFqcBeUSO4+lFFJQEcWAhUyX2KrJyoSQtwR4Pm2egfErsiFUxB
	 0fwJDDgkJKLxuDk9pV+ZLF4fmpmsEL9wAI1svbf7NSuk+2JV3Y9vI8NLJaUn3an+3J
	 pmJD1avBkbNbw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3CE53924A6A;
	Tue,  8 Dec 2026 02:50:18 +0000 (UTC)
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
Subject: Re: [PATCH net] net: wan: fsl_ucc_hdlc: Fix resource leak on probe
 failure
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179669821743.427128.2872879655372374427.git-patchwork-notify@kernel.org>
Date: Tue, 08 Dec 2026 02:50:17 +0000
References: <20261201075757.3160459-1-fuwh1120@163.com>
In-Reply-To: <20261201075757.3160459-1-fuwh1120@163.com>
To: Wanhui Fu <fuwh1120@163.com>
Cc: qiang.zhao@nxp.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linuxppc-dev@lists.ozlabs.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue,  1 Dec 2026 15:57:57 +0800 you wrote:
> If alloc_hdlcdev() or register_hdlc_device() fails after
> uhdlc_init() succeeds, ucc_hdlc_probe() fails to free the
> resources acquired by uhdlc_init(), causing a resource leak.
> 
> Fix this by calling uhdlc_memclean() on both error paths.
> 
> Found it by self-developed static analysis tool and compile-
> test passed.
> 
> [...]

Here is the summary with links:
  - [net] net: wan: fsl_ucc_hdlc: Fix resource leak on probe failure
    https://git.kernel.org/netdev/net-next/c/4e8ed5ea898c

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


