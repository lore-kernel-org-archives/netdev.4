Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797698436;
	b=dMaVegyvzO9U7PBSe4PDJzg33chgV762zeYL4J3dbwxogtzpCsI3ng4M14AAv66Fy0Jx
	 BeSn+62wD92vAxroHindYaKl66cqdB6XkJwJLgocsW22WUJADzINdNBUCa9Ic60iR8T/a
	 Cta0eqMbxnfA3msHTO6vwOhyHGwAzY9j/qtokPyxyEggopT1gHm9iPvjPeLvFhbnb8oRF
	 X0udRyeS8SlEstjy+tjbNuMOtiS4iOh5Pb0+rDqJ3RzLh0wXmmINQhVz3IY9QSc0KlQwT
	 WCzj6P/mFIeond7d7STRZpaKLV0mkBC60fAJvA/yARkez4EWPucTX/MSPYg4JCkYIiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797698436;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=US+mIoAED3rluWfwkBqjk29Pf2B8xT2TpgS1puz32z8=;
	b=knfhFudG79jySwN5RVpVp3srrp3QpUdsXlXc3tVk+beldAIX58WUxt4dyDMpFB+YZpBv
	 VR/7vpiMZtc+mOd27uNJuEpNcv9sDTCP5v1wz89Znqwy3mrgtmrVR7uSCrCR0Kck87Ykw
	 hHV54DiH91EFH80FhOp+X9GtciMhwtmhVTGzqIYmFQjkkolY4cw34cF5Ne/BpXmFWVb/g
	 7Qg9hTNfUW5yKfsy02iO3Df7Tw9bhZqtvchHDoezmhrN/rqHn1rb6Dreg7vjT0xzCL4ne
	 /bvok7qFhv2b0Hdka1kmdFvo3kCPyYZyoh1GTT2gKHDH47ZqNVy+HoDhfuPEtlzWg+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nsgBf39r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78748606A336
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 16:40:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nsgBf39r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3F551F000D9;
	Sat, 19 Dec 2026 16:40:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797698436;
	bh=US+mIoAED3rluWfwkBqjk29Pf2B8xT2TpgS1puz32z8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=nsgBf39rHcnKG1+oe74PloZKC6V7pj7SA1+jGhglhhyUuEczod3BtbkXtYdRu2yo+
	 gBNkGIWIdxqZsxDeka00prnPtomu6+O1OIJo7MDhxsNA0qVciJuY//CW86GmAZjBCL
	 DDUSHvTB7Su+ZNG/sxTQzMaPJVKwXG9oCUAQyVpghPuTlQ6Z8cmUgSxAiAZgq4XLe6
	 tU0sIdPEuAvvBHUoS0wOJHdQ/gH5B/aJZTX6OKH0wu5niFyYbsfssHvV6n8o55fWcq
	 6LLYRvsdgtYyPF3b0xFk+HC75KKvDANzUkRUldqrK6ypHgrtkbqW/e80HVNg7vglB9
	 CmQshSrTwza2A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9D3439D0C2D;
	Sat, 19 Dec 2026 16:40:35 +0000 (UTC)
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
Subject: Re: [PATCH net-next 00/10] mlxsw: Clean up error handling in PTP and
 parsing depth config
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179769843457.2390732.2398039681517247226.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 16:40:34 +0000
References: <cover.1797352127.git.petrm@nvidia.com>
In-Reply-To: <cover.1797352127.git.petrm@nvidia.com>
To: Petr Machata <petrm@nvidia.com>
Cc: netdev@vger.kernel.org, idosch@nvidia.com, danieller@nvidia.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 andrew+netdev@lunn.ch, richardcochran@gmail.com, mlxsw@nvidia.com

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue, 15 Dec 2026 17:54:46 +0100 you wrote:
> This series started from an LLM-generated report that
> mlxsw_sp1_ptp_mtpppc_update() does not roll back its work when the final
> MTPPPC write fails. The enable side of that was fixed by
> commit 1dadb4afc18c ("mlxsw: spectrum_ptp: release parsing depth on MTPPPC
> write failure"), itself a product of an LLM report. Looking into the rest
> of the function turned up that its disable side has the same problem, and
> that fixing it properly needs a bit more than a local tweak. Subsequent
> reviews of the patches with the Sashiko LLM reviewer, using several
> different models, surfaced further issues in the same area, and the series
> grew to cover them.
> 
> [...]

Here is the summary with links:
  - [net-next,01/10] mlxsw: spectrum_ptp: Serialize PTP shaper work against hwtstamp_set()
    https://git.kernel.org/netdev/net-next/c/d7d063d1c677
  - [net-next,02/10] mlxsw: spectrum_ptp: Zero-initialize new_config on Spectrum-2
    https://git.kernel.org/netdev/net-next/c/116a9049a9fe
  - [net-next,03/10] mlxsw: spectrum_ptp: Pass proposed state to mlxsw_sp1_ptp_port_shaper_check()
    https://git.kernel.org/netdev/net-next/c/ce4d22094a20
  - [net-next,04/10] mlxsw: spectrum: Drop the last parsing depth reference after the write
    https://git.kernel.org/netdev/net-next/c/466400d7b439
  - [net-next,05/10] mlxsw: spectrum: Add a fallible parsing depth decrease
    https://git.kernel.org/netdev/net-next/c/0d09c92fbd4d
  - [net-next,06/10] mlxsw: spectrum_ptp: Split up mlxsw_sp1_ptp_mtpppc_update()
    https://git.kernel.org/netdev/net-next/c/12b0657df987
  - [net-next,07/10] mlxsw: spectrum_ptp: Do not roll back during teardown
    https://git.kernel.org/netdev/net-next/c/72e7cedd7eb4
  - [net-next,08/10] mlxsw: spectrum_ptp: Do not roll back during teardown on Spectrum-2
    https://git.kernel.org/netdev/net-next/c/afc02b5d1507
  - [net-next,09/10] mlxsw: spectrum_ptp: Roll back failed reconfiguration on Spectrum-1
    https://git.kernel.org/netdev/net-next/c/b92cb7856cc1
  - [net-next,10/10] mlxsw: spectrum_ptp: Spectrum-1: Roll back on failure to reconfigure shaper
    https://git.kernel.org/netdev/net-next/c/59fe52cf0100

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


