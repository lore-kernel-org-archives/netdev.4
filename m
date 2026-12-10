Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913017;
	b=HRINwOn72sgTHmerLqd/0W+b+68rua1/V+HD+kOA3oKSokgHOptvPDT3HEpEVKzzu+uY
	 t2Bv295Kt2llDpVs2r8bJdAQbKwry5d6uXnp5b7oDNqbg/gNdtZh3FqsfzQ/lnQeb6GVO
	 vnW3OEPDnRvanl/AvDIC7w8knEaz3aBS6+fgaT6NhJt6v9dssFW9TfxBAof+8k0d6PcyA
	 67NyOQpAzuYiSFufIBcrTvyuN7AillqCONvRAUx6eIzTBkKCCqcNumRQWvPstSXyXreBh
	 KyDkiD3JEdEMiCato9VOTR20OWColOGUQ/6AubsdF44L53FDiKq2Ohd52WrBxzTETpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913017;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=6x7EiGTh/qXduhE/4Tjua16z9l/YNew+RhdzFcJsMFE=;
	b=onuNU4+gOzO6clcLHS9i4IkgE4rMjA8grw/p+fiP0Wqcx30+Z/orJNSkm2+rLbpYuM7Z
	 Jguvmmn+3tDBEhtzY+fmUy/6LI4w8AYKU1F/7iBYjw7veS240rAFeTODBba+JEY8b78xd
	 unLnq1ZMuppugwh5L2V8oo0ZR8Ym8i5Qf7HHiv5CHJaSUvbSIKs93hOOy1TV+8pfw0mSp
	 mVkHSjOunOX0LpbXsJLYTY2PSxUm8FY8ykmTsGexonHdCPCVNe8faQP+zCuUmNgl3rR77
	 95WlfxgectjMcsE3WmUpm4iufsukBzBt4itn95pmurpIfQL+P/6C/3BYdL23NOkoVyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GK3UGSdU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2FCB606A329
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 14:30:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GK3UGSdU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F4561F00936;
	Thu, 10 Dec 2026 14:30:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796913017;
	bh=6x7EiGTh/qXduhE/4Tjua16z9l/YNew+RhdzFcJsMFE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=GK3UGSdUz+s2R+sz89x4tSUdHmQEu6ljaohulBh5ZBABJkVCem+ddyDWbXai420gk
	 iDFenVm47P31uT+4nBemaWzOcQ4YLDxXmTX7DFNqKC0msph7OlU6/wYAysL6tLH3r5
	 T7bpU+wzOinR2a648I/T2SKbwx8LisNomlVgfiAjSROLRhcu5wra9uyyUtIa3as/xY
	 i86eJ7rhHD8kFPWeJfZhc58asXce7CF4COPSAU9I4zSBE4d2eD/WmDLq6qDQzpzoXI
	 ilG93s2Ew3X1tCMcu5J+NPBOv4++wspflGWvyIKCiPfu1gJuX1/oq+pfYSjwigh3hP
	 emM/TkB3/s9Rg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96AD03808236;
	Thu, 10 Dec 2026 14:30:17 +0000 (UTC)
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
Subject: Re: [PATCH net] dpll: zl3073x: fix parsing of the end of firmware
 file
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179691301619.3157572.948806868954376904.git-patchwork-notify@kernel.org>
Date: Thu, 10 Dec 2026 14:30:16 +0000
References: <20261204111331.380897-1-ivecera@redhat.com>
In-Reply-To: <20261204111331.380897-1-ivecera@redhat.com>
To: Ivan Vecera <ivecera@redhat.com>
Cc: netdev@vger.kernel.org, min.li@microchip.com, vadim.fedorenko@linux.dev,
 arkadiusz.kubalewski@intel.com, jiri@resnulli.us, kuba@kernel.org,
 przemyslaw.kitszel@intel.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Fri,  4 Dec 2026 12:13:31 +0100 you wrote:
> zl3073x_fw_component_load() copies the input into a local buffer with
> strscpy(buf, *psrc, min(sizeof(buf), *psize)). strscpy() needs room for
> the NUL terminator within the given size, so the last byte of the
> firmware file is never parsed. If the file does not end with
> whitespace, the last data word loses its last hex digit and the wrong
> value is written to the device flash without any error.
> 
> [...]

Here is the summary with links:
  - [net] dpll: zl3073x: fix parsing of the end of firmware file
    https://git.kernel.org/netdev/net-next/c/acf3ccff1b69

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


