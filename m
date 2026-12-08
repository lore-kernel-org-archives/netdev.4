Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739008;
	b=drH8gSwgaozqUGtN/z66w6KLLbXs32gAfJUMWVChzL63fLAFpk0X8+SWd147Ew6WGYjv
	 JLXWSsgzMe4oSMistxs+s4kc3rLxmRmT4f55YswOlHbl4SfDlwxg0CBzMc6KykPQ2WPPz
	 Qf4F6gCy1pvjdhTIb7PJZBVUR1R4fkpAUaXKa8StuN0yWx1FG3yCc3hVQ7DgUtp9BK5yT
	 ctFZRwvsOKMC+24U+0qU1Ztuo0jJoNQzQq+bHOVQjy/E7g09yXmiq3htn4BLb7oIIl+wE
	 q357Sig56xA6gr7RplX1Py2OJjZ4MmFU3W4A89DitZXEmbDIFmjmkpYx6iwkzjjd2+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739008;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=yXHfyLdA1t9BiRyzWNMgYXaja3gvrmXulqpl/aW4tEc=;
	b=Ez3iQV1fh9RAsSAPddoiyW6bnlioJRJX0APYuIFJIjtuq2dk1gXVfK5BZfviqWVP+KbM
	 heRZV/nvYLTS1rDb8EVgR6ijVMUPY2IC617yrsRSIdu6QuS0/fcZq4pMRZ4SIenAv3OtS
	 wcpqS5gNtgnoIh6YYZItid/03eQM+o1mHOESxDqaV7C4HbMd3qQ8WAuoXPF+ZfOWR51UJ
	 eZrqqQgPBx3XAI8aLHWHDt00luN0iQT5w54Uo5Qv+ifovEcYZ8n3aHPCSgq3LwfKuPjpH
	 KbiEfelXnOXLSkg/uW+SVTOtSowGQdQu0qpnEY1siyF9BdL8BHi7zW5d8YSJUvJNt5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X+gSWvR4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E67B5606A698
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 14:10:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X+gSWvR4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61FF31F0092B;
	Tue,  8 Dec 2026 14:10:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796739007;
	bh=yXHfyLdA1t9BiRyzWNMgYXaja3gvrmXulqpl/aW4tEc=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=X+gSWvR4KAb7Nw4uRN6+70BoQ0J8VD457nKgSYKuK4c20lByyjCPGVNs70rr4xLeA
	 0oyjTB+1IQD4N+diZoq5E9fA9hkdESHAkCj/odwSEiapd4B81lBZ50yDI3Pkx0jIUG
	 VcfkhWCOQ+8vORuB42MWNtcCpMYieegSDPb4aGQOewqjQjqE+W6navn6216Pdb2gJO
	 010VxEFOOWoas4ok2ONvVwbQkV94saIKPvTEm+YUIzAMdVgACh/qJb6pB+RD31j84X
	 P4HeIwF8lA0ImBYVj/RTMvB6rrGlKs+GnoNUNWTgrF9iNAqeyTSHoWyJ7HPts41uvy
	 thhKzhKeHkDvA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59AE23808236;
	Tue,  8 Dec 2026 14:10:07 +0000 (UTC)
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
Subject: Re: [PATCH net 0/3] net: fix resource release in three old drivers
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179673900615.736255.5827530618089587868.git-patchwork-notify@kernel.org>
Date: Tue, 08 Dec 2026 14:10:06 +0000
References: <20261201-s2p-net2-v1-0-53345764a1dc@mbzuai.ac.ae>
In-Reply-To: <20261201-s2p-net2-v1-0-53345764a1dc@mbzuai.ac.ae>
To: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, chris@zankel.net,
 linux@dominikbrodowski.net, ratbert.chuang@gmail.com, netdev@vger.kernel.org,
 jcmvbkbc@gmail.com

Hello:

This series was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Tue, 01 Dec 2026 23:12:59 +0400 you wrote:
> Three small fixes for resources that probe or remove do not release
> correctly: the register region of xtsonic, the net device of
> xirc2ps_cs when its config fails, and the memory region of ftmac100.
> 
> I found these with spec2patch. I model-checked the probe and remove
> paths of each driver with CBMC against formal specifications of the
> kernel APIs they call. The specifications are checked against the kernel
> source, and some of them are proved in Rocq against a transcription of
> the kernel code. I also checked lock usage separately. With the help of
> an AI coding assistant (Claude); I reviewed the analysis and the fix.
> None of these was hit at runtime; all three were found statically.
> Compile-tested only, not tested on hardware.
> 
> [...]

Here is the summary with links:
  - [net,1/3] net: natsemi: xtsonic: fix release of the register memory region
    https://git.kernel.org/netdev/net-next/c/66d88ca2606b
  - [net,2/3] xirc2ps_cs: free the net device when xirc2ps_config() fails
    https://git.kernel.org/netdev/net-next/c/8c2f8ceb1562
  - [net,3/3] net: ftmac100: release the memory region with release_mem_region()
    https://git.kernel.org/netdev/net-next/c/1587be1183e2

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


