Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818805;
	b=VCtv4+xWl5rlkE57PWcyHwN8TizhI5zSQBTYlk2qmA2PeSzqDLx8r92vQyTHMAFkVGLq
	 4sD0epnb2ufPBNfbQPngAJDdSfotaPsXCt+jRlJKDKXk0knxDomatkVmS+Ly5KBupLfVF
	 TuftQ1bn9V9FBbC8bxE02y9mnu2Fw6+AZZniVRzO5sROj6sdMr0NnbIAwjfkH+h/rmXn5
	 cwJd/J7MUIpXoc8rVwj2titY31yGq/r6GdgUzBttSBGyW3i85VBybRhoFNHYAxVo1gJUS
	 T1u8JF0JrV1tiPhI0jMJ90pXtMvsE3ApYYwEDMa+SgAwlZ/D/UlKyc5/aDZZEwJ2u+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818805;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=8qQQkknLw3vxR4eyT2IfCN8jcVWdsDhx8CGtqyAdQmI=;
	b=0F4jEbBaVSa9gjH/Tf+dZzOjkLC7hdUDudDz7QHMHAwXNSKG8ZE3pGXkKbVZwgYl5FZZ
	 KN/1iNLeRJZrkk18kEcpIflwxSwuomz0/fulXyB67YAqo5PtFEngbU8W/h9x0c/SIeCaA
	 xVWB/Ca575UPl8lpW0co2D5yrXNvTyZzr3auyONHTaiGjxnZEeaoza8YyTlOAoQMlpy1I
	 dBzlfrIOYtS/tIUMx8x3KKj8nFAV5sXveqszmYqQ7+CkoV/enqCRZY/7MQfxDDLCgKce3
	 FHwowaPG6/2MaJ9O3gWt6rklojySlC9TUPgXedsSuwNvJGrdnO2sZPrBSHBzhJRZbTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gq0ZInOY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C58BF606A334
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 12:20:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gq0ZInOY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A25811F0092B;
	Wed,  9 Dec 2026 12:20:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796818805;
	bh=8qQQkknLw3vxR4eyT2IfCN8jcVWdsDhx8CGtqyAdQmI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=gq0ZInOYDgVmyJNzseEQNP8GRAT+Y8Nhe53d+iqE7xaw5oiE51rlZqJxhMud4VF0p
	 i/CeLCvvymbrzpjiH4irWV+cxmO5xTPxyq+PspLF/XT8IweajKTUC25s7l6w/23r1S
	 xwOOCe/Ievw/lVMVAyhnU6oD4lgtua1EbIosW5tP7/NkXjoq6jsPiR8xbq+Ey1K8XC
	 FcbK5JuvZq04cczatue2VagUDbBH993ftlAGRGoAeF3Elm/MGQeXpi5YWFntiao0bv
	 Nj55slGjXLFmmafcB8e+Cb2OdcP+nU76LCJXVOzB2GQnf2MzB7rGmumNPBgMeS0UXc
	 splQNkzuV8sZA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96C683809A0C;
	Wed,  9 Dec 2026 12:20:05 +0000 (UTC)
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
Subject: Re: [PATCH net] net: libwx: determine the device role without
 pci_dev::is_virtfn
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179681880441.1847489.17411710580637044875.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 12:20:04 +0000
References: <20261202094451.68743-1-mengyuanlou@net-swift.com>
In-Reply-To: <20261202094451.68743-1-mengyuanlou@net-swift.com>
To: mengyuanlou@net-swift.com <mengyuanlou@net-swift.com>
Cc: netdev@vger.kernel.org, jiawenwu@trustnetic.com,
 duanqiangwen@net-swift.com, linglingzhang@net-swift.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Wed,  2 Dec 2026 17:44:51 +0800 you wrote:
> libwx decides whether it drives a PF or a VF by checking
> pci_dev::is_virtfn. Only pci_iov_scan_device() sets that flag, for a VF
> that the local PCI core enumerated, so it stays clear when a VF is passed
> through to a guest, which is how VFs are normally deployed. A VF that the
> guest enumerated itself therefore takes the PF branch of every check in
> libwx:
> 
> [...]

Here is the summary with links:
  - [net] net: libwx: determine the device role without pci_dev::is_virtfn
    https://git.kernel.org/netdev/net-next/c/cfb957f31984

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


