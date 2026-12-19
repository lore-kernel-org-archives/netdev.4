Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797672008;
	b=rH8Z6JlL6/qRyatHZOhibLcXs4tCwb8LENF/Kix1xqdlfBuGsWHw3yZgwSMBkhH/CX5g
	 4CwvRwNulyJLcneWZwTkh7X19X+i4ujr5A1JVEQGsB/DgkbKvDCxFYC8MhZzYBAmSM4jB
	 UFSYNjwxVND7r0Wo9cicKCuXI7xBZpm5QXrWc/tcc1aqeSPM3UDyA/CY7Xxc8goPKAyHL
	 3tnKfngOQ0Elkk2jgt9rofLDEMMTlj+AqtzuDOy3HzgGg4KlpMhPbinPkEqC31ISOkhjR
	 +KOhjr85FUkJJ0pjN3/JSfXu1hyLUVMtnTLOc7fQVwvnPVoYT8SLNRgQ15pRyXb5pyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797672008;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Sd0Ioiytt2CAZ3XSoD/+FCfhBZ/4e+Ve/siIUcIsjb8=;
	b=BqVU5XOGooCF1nuF66OXWb72Ekj/bQAq7doF8/47jKlAtsw99rcC2kJQywxOLezAPidg
	 ztXI7DH10t9Xl1yhdslxZ+S4ZlfDhDhCNTtQ0P3NmO9XPYuZHWCqXszwFdeDAiQd9r8B1
	 wq6MXVwCzrrGx0IsE+V23mmMt2Bl7Pm8havAjMti7XDeYox/wYUoxZhMR6tH0P+u6+rOf
	 DSR7UFLtSEwMz1jIndXaaD+NTQ0Wxq2Er9JN+1qsQnS9ZDClTO5FtOkAIsnlZ+XnVxFmT
	 BYMUEIRHXOgM5tYVgobcptw3fKfWqcj5/1oi1yMdvnyU6XPn1g4+0m5Rp51AYD9c3FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oxHY393p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A7B4606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 09:20:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oxHY393p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F220C1F000D9;
	Sat, 19 Dec 2026 09:20:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797672008;
	bh=Sd0Ioiytt2CAZ3XSoD/+FCfhBZ/4e+Ve/siIUcIsjb8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=oxHY393pvn8b4YuMh6ZU5QetMfl5JiMxTP+del85YnJ2i8wo5MJt85WkmQ1k3zwUA
	 qJk+PmmCJsIFXog5XzrQx5dSkNoQzG0Z2ZdbgW0TQnesdKmXODgIhgQVZtWIxKQcsa
	 NkdfLWxaFswCDHs3GyAGAaJtOhLt5O1mNpRYdTIf0z+CGWv7QAK2vxS+QfDp8Euwcs
	 uWRCupJX4ExlGTDdy+p8qBC5xKATWsbLwB+JV1MAqti2qsdFqGVHlAi6/2/drKi3a5
	 PvPOIIKV+Z0uGV/nfyYn586g9X8zrBk+2F0D9qA9NTYBCBggzl4U1/OHDrprt3Q+PH
	 Nh5gvsdEBEYBQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9D0C3930220;
	Sat, 19 Dec 2026 09:20:07 +0000 (UTC)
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
Subject: Re: [PATCH net v3 0/3] net/tls: fix offload teardown on device
 shutdown
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179767200675.2230173.16417156103690556884.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 09:20:06 +0000
References: <20261210122938.75109-1-anantxgarg@gmail.com>
In-Reply-To: <20261210122938.75109-1-anantxgarg@gmail.com>
To: Anant Garg <anantxgarg@gmail.com>
Cc: netdev@vger.kernel.org, john.fastabend@gmail.com, kuba@kernel.org,
 sd@queasysnail.net, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 jiayuan.chen@linux.dev

Hello:

This series was applied to netdev/net.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Thu, 10 Dec 2026 17:59:35 +0530 you wrote:
> Thanks, Jiayuan. Patch 1 moves the fallback store into the locked
> loop. Patch 2 separates the TX and RX modes from the socket options
> and pairs RX mode publication with the lockless reader.
> 
> In QEMU/KVM with KASAN and lockdep, 8/8 netdevsim offload tests and
> 965/965 software TLS tests passed. Built with W=1, including net/tls
> with CONFIG_TLS_DEVICE disabled. The shutdown ordering was checked
> by source inspection.
> 
> [...]

Here is the summary with links:
  - [net,v3,1/3] net/tls: update the TX fallback under tls_device_lock
    https://git.kernel.org/netdev/net/c/66ab6a36203d
  - [net,v3,2/3] net/tls: publish offload state inside device_offload_lock
    https://git.kernel.org/netdev/net/c/4216ea8b13a8
  - [net,v3,3/3] net/tls: don't use the TX software fallback for RX-only sockets
    https://git.kernel.org/netdev/net/c/f9114ce75b59

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


