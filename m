Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798598480;
	b=0an8rTUNXVwLiwXtiNR/TvBs0BBlT0A3wBZHaV7/CSJ+UrJlITX8R/IGtlcuB79UIjX7
	 lcozXzzC/N+kuYUtPKCEbSzbuQT4+hFNANtaFMeEkJXUX0ytrvs/a1lFw5SHeOiEEthsU
	 aoUQ1nLAwNDfcVtTkaIJLF9Z3Cnet5KM6C+cGA0B89w5VEWgM5kS6yuZtkmAX1cLiKbyO
	 +SkmdfPLYY5guETwNoF61pfuUk80aaCEQ/MDRWY7zLYIYuDgUd0dP9cB6pY402bqd/GGu
	 rZVnRM/3mNH1iFzomuiPKTKdggFfv7vKChEkx4ED8OEAr9FJS4wvHdtzG6JhgTWSMjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798598480;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=vpCyEBnKqlQqFI+nEF+6HlXzRrM3dO2wA6uG6HM+NUE=;
	b=RuMBCdk78HlbEIRlr2aIa9B2urDpivfJC230H8APW1qCy7DZUz1oteiClephnyik0Kly
	 2cnaSXCsxlD1SaVrsIEkdeWUmF1tMV1aD3ygqADDqfdFbzxOM8lD8xF22UcFyaaV+960w
	 RozUQhVQwfcWcRG4q+MJ3g3PPC754z6ZcPrNec/JkBzmXQsnA+qcdVZW9MiCIUktsyDKN
	 Vg9WzaiU3Q7Y4j2uIHOU22gqcG6yMqNmdndFk8Irr4fUR8POL4sLEmu4LnTK70XFT8g3b
	 zTbnRGeD+WNcVzCV0NXyIkxyUba5y+02rnC4A1w6s9xy/XEY6A8TdZG4Gecy9yYpFzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G02E6TiZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E298F606A68A
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 02:41:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G02E6TiZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDDB61F000DA;
	Wed, 30 Dec 2026 02:41:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798598479;
	bh=vpCyEBnKqlQqFI+nEF+6HlXzRrM3dO2wA6uG6HM+NUE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=G02E6TiZikutG7i98dM1tfirLuzHZ0Jgusl9xazB9pLs8pmpDYna57jMos7r6V7f4
	 ivoVVzIQr6TkdDTEuPmNcR0HLgCZbwmJ1a0F1xC5S+FKXPqTVAGL4N/fpsMTQ5+pGT
	 0w9zg9cwaoLy2LFMlsmvhXXe+CEujJUZrYApvl0jD1bOJ8dABQJDWvewCQQdAM//P0
	 ciMItro7Ns3I2ZdE97yAO4dQvcU4k7HKtdgt0pPZZeHMdf3xLFakIvcotklx0Uxi2b
	 s2fZ9jHHqH0FkvW5WnIgXTUYTNCfpDaqe2RhazIWYatsJJsfZGMRkGa5TORKR3J3jO
	 6ZmPrTGz8LyVw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B6D4B380820F;
	Wed, 30 Dec 2026 02:41:19 +0000 (UTC)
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
Subject: Re: [PATCH] rtase: add missing read barrier in tx_handler()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179859847829.3146947.16818068647074214675.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 02:41:18 +0000
References: <20261221144454.82899-2-fourier.thomas@gmail.com>
In-Reply-To: <20261221144454.82899-2-fourier.thomas@gmail.com>
To: Thomas Fourier <fourier.thomas@gmail.com>
Cc: justinlai0215@realtek.com, larry.chiu@realtek.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Mon, 21 Dec 2026 15:44:50 +0100 you wrote:
> rtase_start_xmit() fills the TX descriptor and ring->skbuff[], sets
> RTASE_DESC_OWN, then issues smp_wmb() before publishing ring->cur_idx.
> tx_handler() has no matching read barrier between loading cur_idx and
> loading the descriptor opts1, mis.len[] and skbuff[] of the new
> entries. On weakly ordered CPUs, tx_handler() can read the len[] and
> skbuff[] before they are filled.
> 
> [...]

Here is the summary with links:
  - rtase: add missing read barrier in tx_handler()
    https://git.kernel.org/netdev/net/c/9cbb6ce8a9db

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


