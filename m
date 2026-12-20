Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797784214;
	b=F9AjXoeoYCRihrLu0X2ZVDRiCPd+X9uxresoLffuzZgSKw9KBtvTu5ef6dLP8IudwwnW
	 Pzklk89NumP0h0ac+OXXDfozJiP1G58wLxMyeULZ9QR7xihutSCIiCdG/XLos2BcNx98e
	 qbe17A7zOUsI43EYwizMNYoA798Z8kXdY0CyD1gnWc19Obfh3yyWt9qOBWneAyx+iJEcj
	 7XIgP6yN6+9xrt1Nl8FKCFIIIs3g9mZa1i/p991X999XySZgGxzSiKgzlMnuxahbYdoEM
	 ashUqb4NHY54jxFI/fmRY85+Q3Bk3dpX/bpsCOtkNwe7yMhcWSkUchfeVZp6fUjdA1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797784214;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=SFD/vN2Zvjcd/3PcKmMXcoFTzBg9hl7hTsC9WqV2K90=;
	b=jk+WthGIqn9+ue2JcdHfOVG2bxoZiSmmrnb3A3Kd9chQZ2tSMZXHo1NDwc0AGnwandP0
	 sUTneD3uvtlqKRJG2CyAZBhT0jEtlcf91MM+VAPieOvTtyS8g9PZ+3YfKaDCMheUJMXqQ
	 0Zc5jSBVg6nUGZRVFjEk9rzK+q36i+v1d0wPJGk4yZt9agqMMv3GyJ4f15gS/AzkeBFn+
	 iusJWljGdm9/7faSEuaYWTZz0ubTlCTk5960ltaYcBncA0bnnWUgcunZWBj3+RMctZIgR
	 b/QUH7CVtTXsWyd4Q02eeXg5yMt2MREWTzuWbR+zLeJa00SNr8yK2c+j6Zjv1UTKUXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jyBs8Kgy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EA48606A32F
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 16:30:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jyBs8Kgy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7ADE81F000DB;
	Sun, 20 Dec 2026 16:30:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797784214;
	bh=SFD/vN2Zvjcd/3PcKmMXcoFTzBg9hl7hTsC9WqV2K90=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=jyBs8KgyV6nQ405AvnKbHpXUbu+Ujq3lVs1ahSLOdSdRetKbfOWnlBDZhmIawkC3b
	 4RG3pdogZlZaOZ/j9YfjcmYl09USPDOhNdEorSNYYmmrvSv4QLyKB8GHhAK0wGsy0y
	 mRR4oFBCl74VFigjKrYSEuF2LODBC9FvYEHUXm1X4yQEVgKsJAbQpdg9ROR26A6iBS
	 Un6FxMgCwSvZIycRN/AAK0Qe2BSQMgxZQkqWNep5diEIHcYknVUCAgoYmohWtwgU8Y
	 cBfRJQcOcE+NWsjNosqo+DGQfdQCkRPIF2VkqxNF6Lih4I+r17G/j09jOoKHHEwVuL
	 1q3A4sN4EqMIA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FAB93AA9433;
	Sun, 20 Dec 2026 16:30:14 +0000 (UTC)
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
Subject: Re: [PATCH net-next v8 00/13] bnxt_en: Ring accounting fixes
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179778421299.2853779.3773065612752013041.git-patchwork-notify@kernel.org>
Date: Sun, 20 Dec 2026 16:30:12 +0000
References: <20261218041645.3889945-1-michael.chan@broadcom.com>
In-Reply-To: <20261218041645.3889945-1-michael.chan@broadcom.com>
To: Michael Chan <michael.chan@broadcom.com>
Cc: davem@davemloft.net, netdev@vger.kernel.org, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, andrew+netdev@lunn.ch,
 pavan.chebbi@broadcom.com, andrew.gospodarek@broadcom.com

Hello:

This series was applied to netdev/net-next.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Thu, 17 Dec 2026 20:16:32 -0800 you wrote:
> The main purpose of this patchset is to fix ring accounting bugs
> specifically when FW is unable to reserve all the rings requested
> by the driver or when there are not enough MSI-X vectors.  This
> issue was first reported by Sashiko when reviewing the driver
> patches to support kTLS (patch #3 of 15):
> 
> https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20260810051358.1244418-7-michael.chan@broadcom.com
> 
> [...]

Here is the summary with links:
  - [net-next,v8,01/13] bnxt_en: Fix lockless read of bp->irq_tbl in bnxt_ulp_start()
    https://git.kernel.org/netdev/net-next/c/45f966a45b7c
  - [net-next,v8,02/13] bnxt_en: Clear bp->total_irqs when disabling IRQs
    https://git.kernel.org/netdev/net-next/c/bb0a692edc38
  - [net-next,v8,03/13] bnxt_en: Fix bnxt_reinit_features() when irq_re_init is true
    https://git.kernel.org/netdev/net-next/c/8933ff35dd55
  - [net-next,v8,04/13] bnxt_en: Refactor RSS table check logic
    https://git.kernel.org/netdev/net-next/c/2e76c552d38d
  - [net-next,v8,05/13] bnxt_en: Refactor IRQs required logic
    https://git.kernel.org/netdev/net-next/c/d0d3660d3b13
  - [net-next,v8,06/13] bnxt_en: Don't move the ULP MSI-X base when irq_re_init is false
    https://git.kernel.org/netdev/net-next/c/6f0db3422e8d
  - [net-next,v8,07/13] bnxt_en: Reinit IRQ when configuring LRO/GRO/HDS
    https://git.kernel.org/netdev/net-next/c/9edb25a5ce47
  - [net-next,v8,08/13] bnxt_en: Remove support for the old NITRO A0 chip
    https://git.kernel.org/netdev/net-next/c/7b89071edfb0
  - [net-next,v8,09/13] bnxt_en: Rebuild the default RSS table in the reservation path
    https://git.kernel.org/netdev/net-next/c/c598135deab6
  - [net-next,v8,10/13] bnxt_en: Refactor bnxt_num_cp_to_tx()/bnxt_num_tx_to_cp() helpers
    https://git.kernel.org/netdev/net-next/c/0f76b044026c
  - [net-next,v8,11/13] bnxt_en: Restore the TC configuration if the reopen fails
    https://git.kernel.org/netdev/net-next/c/ad477637a22a
  - [net-next,v8,12/13] bnxt_en: Fix ring accounting/validation when rings are constrained by FW
    https://git.kernel.org/netdev/net-next/c/82b2c8722c4a
  - [net-next,v8,13/13] bnxt_en: Fix ring accounting/validation when IRQs are constrained
    https://git.kernel.org/netdev/net-next/c/ecd96c8d9085

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


