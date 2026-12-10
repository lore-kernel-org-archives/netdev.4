Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903713;
	b=i/QCo1KfQFsA/zFcp2egPePyJoa1RET0OK6WBIF1+ALrwbmHCa2yrgklhBNZqy26fm8p
	 aouizYKi3tGmkmyMpWsoem3P1YKcdGNKgnXlzMYJMw862kXbvpJ2zEv2ewjIU9mvm59A1
	 tX3OcCauUyxauca/BgwA3UnbJaVmMfCmPMsNwp64g5KkYwP7VtWv1rvOvptXyoMbIlz/U
	 0Bz+GHdp9Vb1TJvhQBihG/6MSOqCEwH0k0mCXYT7cfjzKN0Jy/WJ6HJGFAyaU8RnXaB5T
	 /hIVKx23DExV6NqZcXt/j6O8cto8mGzXiN4nSLJlD3h9dTax9QPVOL7Zq4dPbIngs9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903713;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=GErvZRKZXarA95S5Li+74odtth7z1TmR3j490noqd9U=;
	b=KEMIkZW43idMjzU6ewoXxMrLMc4E4paEyBm5krfveyhzNOmSAh8IjzSubYdcvfPitoeF
	 Skiwm5VZD/0CWX3h2phWPVm37HDBwnDZT636hqwN7lSIgvt0u8mAaLlCVtKgtL5JnviQX
	 jazGOxbszgHpR7BDZU7D73+bVbQVk2TsPkLbU3hNDfRjUDNdGLohhlI9u5vmkhaapwUhh
	 wzfT1f6beg8HXHJMIUD7ziLhMrUMBeZ35dxM/IpnYeUPaV0Dt3aCT4sohSo+9TF4y7ERg
	 90oUuLRauG8zJ8RAIhHC1enqTh4gxRxgWze+7vTReN5k7mUFQTvDlWRmqDkorQoPLYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DjNAoGmQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95A77606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 11:55:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DjNAoGmQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 633091F0092B;
	Thu, 10 Dec 2026 11:55:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903713;
	bh=GErvZRKZXarA95S5Li+74odtth7z1TmR3j490noqd9U=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=DjNAoGmQLUzlL+brI7fU5F+a3fkdKpK89Re2xykJERWcTyYYm6bPEDs/he40fWBST
	 odbIuljv+735D6vUBLM69PoqRh2ODH5JVIvIqWS1OM5WULWp4BNNBPXeBN8iEdx2ur
	 le9q9UzRY95deezSfQg6q1TBHIqOsXFv/+OiDgUz1ZNNzuri+Uie/DBy8me4l0AtTM
	 RBm4UlBOdgzUTfFubRLRNXqIYnolrI8xvHu6+roVfgMaV260+sajozTuAhPsk2G7G5
	 ah4NlpLzY5VXSXY7MwDXLDdGN3Rx61EVYAPY7ncdtNJh/MCaRVFu+KhXmFh14iWQl1
	 DnFHa2S11vBPg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59B6B3811966;
	Thu, 10 Dec 2026 11:55:13 +0000 (UTC)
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
Subject: Re: [PATCH net-next 0/4][pull request] Intel Wired LAN Driver Updates
 2026-12-02 (ice)
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179690371199.3049574.9154918948576254023.git-patchwork-notify@kernel.org>
Date: Thu, 10 Dec 2026 11:55:11 +0000
References: <20261203002248.348492-1-anthony.l.nguyen@intel.com>
In-Reply-To: <20261203002248.348492-1-anthony.l.nguyen@intel.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>
Cc: davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 edumazet@kernel.org, andrew+netdev@lunn.ch, willemb@google.com,
 netdev@vger.kernel.org, arkadiusz.kubalewski@intel.com, poros@redhat.com,
 david.m.ertman@intel.com, marcin.szycik@intel.com,
 przemyslaw.kitszel@intel.com

Hello:

This series was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Wed,  2 Dec 2026 16:22:42 -0800 you wrote:
> Arkadiusz Kubalewski adds support for an unmanaged DPLL interface on
> E830 devices. Enabling users to check the DPLL lock status and obtain
> relevant configuration information through the DPLL netlink, even though
> the physical DPLL settings are hard coded within the hardware.
> 
> Petr Oros improves generic DPLL pin descriptions using firmware provided
> classifications to assign unique, correctly typed labels.
> 
> [...]

Here is the summary with links:
  - [net-next,1/4] ice: add support for unmanaged DPLL on E830 NIC
    (no matching commit)
  - [net-next,2/4] ice: describe generic DPLL pins from firmware pin classification
    https://git.kernel.org/netdev/net-next/c/95e826cdc975
  - [net-next,3/4] ice: translate FW to SW for max num TCs encoding
    (no matching commit)
  - [net-next,4/4] ice: remove excessive memory allocation in ice_create_lag_recipe()
    https://git.kernel.org/netdev/net-next/c/321c503e81aa

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


