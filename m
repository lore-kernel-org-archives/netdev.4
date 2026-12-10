Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869817;
	b=aoMwICunE5ZAJyMoM2PsvGZ63F739k1XOCLs+IPqHDwNZQ5Z7615hSVFwA4RDaTdyVfu
	 dFho8ov1WNdvV9Yzo82gvtsiCn0Qn9qlIq3kNAvMbDZ21e6RlIyQVhsTEUGg6qEIwq1kY
	 7Z8+dNYMiw8V6MwU7uYuDLbzh/qMg5TzChxXZIaFbO+klbitHeoDB8zfu/znGjLePMbZL
	 eixZWXWmANwzdjv0emhxw58VNGH+AjzdvNrqCS7ZXU8zRMiJRwBl+HvV/RHhiFAL5n9dv
	 gD3oTZuWcdiFTmubrSypRwAp6bZX9vC0xRE5T7kisc4gnQ11k9BzG7EjckK0EJOQtaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869817;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=YzGV/8kJc37dj3xX34iYt/eEkQRIXa6s+Ys++vsh1J0=;
	b=sT1PNaaQEeid7i0YthwtqYqoogTCm34TRj2SNp1Mmw/L8BSJRERN+rzjsmwl5RrGNErE
	 BTUU/JTEuzahGyzjF3/MdmSVuTsr2tEGZqnWmN75jVvcXpkqLMU0HQ53ZeM9pN6IGGNEQ
	 JXZViMi6wrgnw+EQrKYAwgVpOb6oPSkhfZuNKPaXbOLfKX7d2XCZ7mjkK8vmf8hQzFghm
	 haP9YGvJUM4P3NYp8zbi+ByOG0Vk9jIjDtCXJ1Rq4zEcf7GTO1t0khlWOFnPlH2OVtM5u
	 b4nUM8n1M6Vv4m6gMOzlbnIUTNHyjox+qEPd/F2vAadzkk3uCSVzqSnI+LoH9g2u37w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bc/5qCwT";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08863606A329
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 02:30:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bc/5qCwT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A146D1F0092B;
	Thu, 10 Dec 2026 02:30:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796869816;
	bh=YzGV/8kJc37dj3xX34iYt/eEkQRIXa6s+Ys++vsh1J0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=bc/5qCwT71ij6EoCnM4R1T3aIEt7iTDsTOv2Id4VTsK9whPPf9mkgxawmXixYlOA2
	 bJdnxZB3sD05UcL8CrVA2vidGk+qTgsSOeopN9LWyFQfogd0Kf33bIrQX8JOfRLC04
	 D2STpZ41UWKp9dQ5iGK2NgU/7EMn7Fyc4Uw1thx2G/syK116AS+qqgA7BeUrCDiLrh
	 0IUw947HM6fdDn0pQ81P5HSP/a1eVBd1agP3hmXy/9pezCtXUmm2b2sKaweyBDu40z
	 84LZzDlxCU/QG7ZVWYiLVPTsZknqVB0agt8aPxyk3Dbrq5PBAskdHvnUi83MwYqhzV
	 pPrZPQlKEuSsA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96BD3380AA5D;
	Thu, 10 Dec 2026 02:30:16 +0000 (UTC)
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
Subject: Re: [PATCH net-next] net: ksz884x: skip buffer cleanup for
 unallocated
 descriptor rings
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179686981515.2773679.16187262359649228996.git-patchwork-notify@kernel.org>
Date: Thu, 10 Dec 2026 02:30:15 +0000
References: <20261204103411.1695198-1-fuwh1120@163.com>
In-Reply-To: <20261204103411.1695198-1-fuwh1120@163.com>
To: fuwh1120 <fuwh1120@163.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, arend.vanspriel@broadcom.com,
 aleksandr.loktionov@intel.com, shaojijie@huawei.com,
 jacob.e.keller@intel.com, rdunlap@infradead.org, yiconghui@gmail.com,
 u.kleine-koenig@baylibre.com, Tristram.Ha@micrel.com, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri,  4 Dec 2026 18:34:11 +0800 you wrote:
> ksz_alloc_mem() sets the RX and TX descriptor counts before
> allocating the descriptor rings. If allocation fails, pcidev_init()
> calls ksz_free_mem() to clean up both rings. ksz_free_buffers()
> uses the descriptor count to walk the ring, which can cause a NULL
> pointer dereference when the software ring was never allocated.
> 
> Skip buffer cleanup when desc_info->ring is NULL.
> 
> [...]

Here is the summary with links:
  - [net-next] net: ksz884x: skip buffer cleanup for unallocated descriptor rings
    https://git.kernel.org/netdev/net-next/c/f7166940d5db

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


