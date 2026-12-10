Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869827;
	b=1GIGt6h/+nt0IRuNkwU+xeYzZ9ODBrjduS6EAnzSULubLFlfSoVA0hVUvzLe1Qqmw7ao
	 eN9Lh5osajiOB96QHYhf1tCf069uPfYCzYsSuiKsp5K1fq2Sl1pt13+HKpxvtmBmzNc+i
	 sNnzgvifrMk3xEShy2eUtEXELpDS3UCiGz4PPR+DpL/aAJYOEPGJEV63mQwGQm6Gsw9p5
	 EPlRUrHXJCQe1pYr5762V40Da6Bha+iP0Vaa57yQr8fcXC6l/+2/VQjf/Z18qFIASOUCp
	 JzWxkhlY5UzXYG/7wVEKhzMsFHz4ArgFpU6gWb7zgSKemle/oafusUQ9y5waRcuhP8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869827;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Opj4EDsiq6w6OVYF93Ya8rnmdIqFcr8lmxO3txK98+E=;
	b=lJlN3aIrE1/bGXBqLzapx2diQPNVIaBvmsMnUTsXdS2RpuU+Sm/TYp/kvFU9Z/Ofc6N7
	 iK+BFExi7ukDBBcSbk5jnGFvep8qxIBcwrF9y80+eQiUaiR7FKyFoM1C2PETlvWkKUnU/
	 MFF3TnilYLU1xEgX1+SHiO3Fbf2HPoNqt2RoFVpKBxrWJQjKMImKcFqLqnUXgevW6k4Kb
	 +Oqx0mO6ol+w6XTrnipZNvrd06RQu+sw0RJZUNFjXGo4YuVDB+PyqBzBtaFaIfOM7eQV4
	 he2mAQusDgZbqY9po5N59N/OVKTSDenzJas+91bunp2iKQjkuC06FH+VcbomzPOxFOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jgcNU744;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 807AB606A6A2
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 02:30:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jgcNU744
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2611F1F00A04;
	Thu, 10 Dec 2026 02:30:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796869827;
	bh=Opj4EDsiq6w6OVYF93Ya8rnmdIqFcr8lmxO3txK98+E=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=jgcNU744TabfyUcvpACJ4tZI1RrhJBPP2EPeB831d2teT42CRxFUH+22GiHkL/kj9
	 kfQ8odY8eCIZnD6zI13Wa9g30klgMRGpB8U6ZWhNj0UoNHHFpZnxm2YDhySQETLEWN
	 Uo7OuhZE25D/fu5jbnMakCohw66ggHzayLzDeJsCZCJhIq6OCsc0LPzRZdyWJw4xDS
	 6azaBOSsJ/yIoa63uU02xOAVB78DB6tm2GG69zl74/c9T5ak8yZ2/uM2BDlN2w/cva
	 x6cQ/g5+gzkodw4V5ibS2lSjkf6JZVDK3NUrOgC7eWNwkqkhy6a3Ab1kA27jv53A2v
	 Bkf1n+7sF1rFw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C94F380AA5D;
	Thu, 10 Dec 2026 02:30:27 +0000 (UTC)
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
Subject: Re: [PATCH net-next] net: dsa: mv88e6xxx: Free irq if checker setup
 fails
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179686982565.2773679.13845006574936410699.git-patchwork-notify@kernel.org>
Date: Thu, 10 Dec 2026 02:30:25 +0000
References: <20261204080153.1587161-1-fuwh1120@163.com>
In-Reply-To: <20261204080153.1587161-1-fuwh1120@163.com>
To: fuwh1120 <fuwh1120@163.com>
Cc: andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 rmk+kernel@armlinux.org.uk, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri,  4 Dec 2026 16:01:53 +0800 you wrote:
> mv88e639x_pcs_setup_irq() may successfully request an irq. If
> enabling the checker fails, the PCS structure is freed without
> freeing the irq, potentially causing a use-after-free.
> 
> Free the irq on error path if it was successfully requested.
> 
> Found by a self-developed static analysis tool and compile-
> test passed.
> 
> [...]

Here is the summary with links:
  - [net-next] net: dsa: mv88e6xxx: Free irq if checker setup fails
    https://git.kernel.org/netdev/net-next/c/66f35533024f

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


