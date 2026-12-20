Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797732622;
	b=p0nf+sGnQydZbfVl0dj/yZbopqyEPuzLIJnUH2Z+0/0B3amBjohiWeufRjm1tyb6/muQ
	 H8+auP+nT/p0hacX/jkRwI470ocPqGMrScX9uNWx0uN744qUYFRK7A1kmVyucpIx/l/Lo
	 2lgfH0Mci9DSRS9GwQr0F+WflZ+EhLQjh8oz3d034aYoYy2SmpRX6XwzL1VyZfdJ4CNJ9
	 lwARwGh6e/i6Zq1hVB6JfhiUKsoUa3MJ7xVd31CBnuS6mAoMuPiQLBgHXrCBDLgxyWiZh
	 6b+HWOyQct2ozlweCSbCRC32frjKU7FTXo/d4IorODN09NJMaHvUh3S5uef/rqiU2Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797732622;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=dPYmH5o5ASk0kYzTGxWkt+dyL0Pts5ja7HaR6vCo/3k=;
	b=T7lYp98if5bZHIZS9eQhaibUbcZBOidhLL3w4kMsyXbi/idbUClEJz0MyjwrvcqO9anw
	 FbXOjAxKzv8SYSBLA0l8kKXMRXhQu03JPKE57YuyDvbsW29im3zZazYYuWxoPEX6qxI04
	 RXtWY9mdaZJw3QwmMW2gwixxJ5ql5/HTAb//AsU57zwEYW+Jebz7M2JzDrg78U7VMRZuy
	 UTnVPNsv6jJnV9zRzASGhMSGq2Bxqb/Xz/c7zaZ6rDNTtDSWiwZwwTZde+cDneB5hyFir
	 Z1SdHPy7LXn9iC7ETyyQc9vcATPIoLZXck1qkISfo9DJj8v0B3z98CoonNXyVGJ7mxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PW8QM8Po;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 776D6606A32F
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 02:10:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PW8QM8Po
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00C091F000D9;
	Sun, 20 Dec 2026 02:10:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797732622;
	bh=dPYmH5o5ASk0kYzTGxWkt+dyL0Pts5ja7HaR6vCo/3k=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=PW8QM8Poy1taXoNyI6MKIayzaY9BoYzO/R46oQUEU/FlDWJchWXNEkgfPKbkyawv8
	 vp0kYezJuxx9dP72b+jbNs0h1TDdysFkEDTct4bBnr/1x0QKCW/u8WzKx8rggVPA6M
	 B85kaFVdCOBNrsmY2cM/7fv/6hIaxK9eAB3fWSrxZxjE/YVeJbQcBJ4kAfyEuKWXz5
	 5KzU9enYMswdyh4APQaby4yGXVX6Chcrs6KUaLq2aoyGJkIOVjmmmX+8uHcuLyM9kM
	 9ynhJRmXq/uuj/tIkPyuBacA6WMVGbsVQ3MBuaJdOSqDgVodlordfaxvWBcRVX1iST
	 rX02NojW1DcTg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9C8739D5FDB;
	Sun, 20 Dec 2026 02:10:21 +0000 (UTC)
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
Subject: Re: [PATCH net-next] qca_spi: omit unnecessary memset of netdev
 private
 data
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179773262054.2575760.8728933818890605488.git-patchwork-notify@kernel.org>
Date: Sun, 20 Dec 2026 02:10:20 +0000
References: <20261217103917.17513-1-tklauser@distanz.ch>
In-Reply-To: <20261217103917.17513-1-tklauser@distanz.ch>
To: Tobias Klauser <tklauser@distanz.ch>
Cc: wahrenst@gmx.net, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Thu, 17 Dec 2026 11:39:17 +0100 you wrote:
> alloc_etherdev() zeroes the netdev private data before
> qcaspi_netdev_setup(). This includes the embedded qca->txr, so both
> memset() calls are redundant
> 
> Signed-off-by: Tobias Klauser <tklauser@distanz.ch>
> ---
>  drivers/net/ethernet/qualcomm/qca_spi.c | 3 ---
>  1 file changed, 3 deletions(-)

Here is the summary with links:
  - [net-next] qca_spi: omit unnecessary memset of netdev private data
    https://git.kernel.org/netdev/net-next/c/69999c4c06b9

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


