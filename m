Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796214007;
	b=uiwZDWGqtN4Qi+dKz2k6u1m5vpGSUa/QOnOtl5+5LJUklph8ffQsjcNBogjW1uBsW7GU
	 4xeHo9iMyo5TMs1ViQnWXlg7iiJw5NnPoI3PHVdu45JSWDRH4DUwhdKUz+tASeLgKIxFD
	 plaTYJyOdbYsV+3M8Z0Ny7tzOdEZffxwOCGLSl2JmI1jVg/p6KQyJggBa1DWPxkZN4Y6B
	 VDcLY8vJH4ne8BPKbgm2KrByneipeky5ZeQ5x1cnRwmmHfvI0cAeISlKDBETulkuZs2Yg
	 paLHSzoeYQYaVTD+cE7iOSqNCHw+5wmGyZ2CDXvEIhFD+ZQsXysgkdpL5L6zv+e+vKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214007;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=nn9UBwf+9KvZ7EoxuEI2tjmCZKB/rxZWTOHIB6Z7i4I=;
	b=qGsqEeHUP2v9GDQWtYlKJGNnzzTGskdh7f4QdWrgMsJIrutiia+yy2YDpCTlG2tRbOkv
	 GMS0TXoPWWJogap2eEkwERbgwym9dd/ISUHKjeaHJ+YFrBHVz0tzhspxm/lLTlNmpBy1c
	 cCcBVb3PoWfiLgKRi2OPdu5zfucDT7R2Cc4iGTVabyhhjoOEhZ7zXzZ65DGbTljqjDVBv
	 U9ifAWrXWjMV7Yd0Mvz/kCT88D6a/Gd7A0Y+HwWJG+howjKZdsMrgH0rGRWxJmWAQBo58
	 coUWks+ODJiz9x4dWKIQuPW/5E67erC0TvVYbygomHFU4qKzvBe6WxxKJbdeQ97U4gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OXADEiuh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A3F5606A322
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 12:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OXADEiuh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8D111F00899;
	Wed,  2 Dec 2026 12:20:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796214006;
	bh=nn9UBwf+9KvZ7EoxuEI2tjmCZKB/rxZWTOHIB6Z7i4I=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=OXADEiuhnuLnQaDqZzd/oDrDZaB9V7qnoFlkSKaJEp7ZtFKeevmYjqYQ8Y+brBDhg
	 bXQUztiGmTVDsngmv3mGVdy1AUIMZRYawerEwWF04mo+qk6GN20WT//exy1802v+sn
	 SgiAHnR4Xof31yY1Mp7LYbTTQayHkOqccEG49hwOPJpHHxLVqA3NtprN3gZMI5Tc7E
	 /Zk+KPQNhs8Bad2fAI+0nwUihTfUgTLXrpo7TUbnsTGD1Yp5OB53xhTAm8apnS0kOv
	 szmW4RWA4EGgUDt5E8OPovV1TkuVO0yzd7Bfm6cC7J7f2KF0voS/E57WKMyoqMYSDU
	 iYY9qUCU021hQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AE7C53808235;
	Wed,  2 Dec 2026 12:20:06 +0000 (UTC)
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
Subject: Re: [net PATCH 0/3] fbnic: FW coredump fixes    
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179621400550.1421685.9159471504259258237.git-patchwork-notify@kernel.org>
Date: Wed, 02 Dec 2026 12:20:05 +0000
References: 
 <179555657536.7867.497419917946087787.stgit@ahduyck-xeon-server.home.arpa>
In-Reply-To: 
 <179555657536.7867.497419917946087787.stgit@ahduyck-xeon-server.home.arpa>
To: Alexander Duyck <alexander.duyck@gmail.com>
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@google.com, horms@kernel.org, kernel-team@meta.com, kuba@kernel.org,
 pabeni@redhat.com

Hello:

This series was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Tue, 24 Nov 2026 13:44:18 -0800 you wrote:
> Fixes for reading and reporting the FW coredump.
> 
> Patch 1 limits TLV_MAX_DATA to the 4K page the firmware uses. On hosts
> with 64K pages it was derived from PAGE_SIZE, so coredump reads asked
> for more data than the firmware can return and failed.
> 
> Patch 2 stops the coredump info response handler from returning the
> error the FW reports. The mailbox Rx path logged that as a message it
> could not process, with a hex dump. The error still reaches the request
> through the completion.
> 
> [...]

Here is the summary with links:
  - [net,1/3] fbnic: Limit TLV_MAX_DATA to the firmware's 4K page
    https://git.kernel.org/netdev/net-next/c/ab9272e5d91c
  - [net,2/3] fbnic: Do not report a FW coredump info error as a parse failure
    https://git.kernel.org/netdev/net-next/c/741a04d02cd4
  - [net,3/3] fbnic: Only create a FW coredump when the user asks for one
    https://git.kernel.org/netdev/net-next/c/bd939731dc23

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


