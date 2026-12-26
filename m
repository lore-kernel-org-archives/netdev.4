Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798327815;
	b=aFXxgVIgrUWNhKGByagrUrZj0O52l65Zi7tB9DP7bCeTsR1tncGC8BpftETc6KOovtIY
	 UQCgBP5aNZteUUxdm0N+ToMafd520rgx3/82kAif0U36PMGjVaDeK3HkvBhCLtp0ZacHT
	 yMRNqnhItEAza/WJaZ872KtbzZl2EWfGqL1JmYm5ynz4+uySDlY95ZvZZE7JDTdev99rD
	 PMLWkKYGxRvIJiee3jaS1kBHm3+CeaesHiHZaz7vwnEMUwfz4PDu5xcfPYQekpJlTXY6X
	 7oU1c4DsR8OnhZlUdIte8tpj3GShxCoznKwG64GyaOamDZjQXP4Wvs1lVui/OIdhQaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798327815;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=uEQ0RlyMumEH4Em2P42tBPluBIWX+NYuYVd2krwf8jM=;
	b=KN5uJLKf9APAoteO+sVrIL3S7xtVj0sXCZB6dx8hesSSFzPDUr7Z+BeuS6Wu/FKQYDbh
	 yGZQljV7hjDwWoMBrzTxa5ZnUdKCHiEtWaC6aNbpHHmNtXxTs+AWUQFVy5owsfTPOpPOm
	 9/cJEvGNdeQxO42SMrMREgSHvF91TN5HhO0VBawLIUMB25f0SYeMCXxKCj4q5/nVTycGL
	 dTCEMn5gTMyXlhCM5froFlSoXtyYry7oFDAwpcPKbZpNKB17busLXx2PA2RBjo/yjgDwT
	 gydGsJkNi5eMomu3CtpYnQhFxVOjzCqnt8JMbJcdk+EllLicDtJm/Q63ae9j8GPjZKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WqZKYcU1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DECDC606A684
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 23:30:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WqZKYcU1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 829AC1F000DA;
	Sat, 26 Dec 2026 23:30:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798327815;
	bh=uEQ0RlyMumEH4Em2P42tBPluBIWX+NYuYVd2krwf8jM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=WqZKYcU1nu6F2ffXRDvDnAuw65CLGfqMVa+X+pd4XCoQfMw51yvPlcDR+t7I+9dg9
	 MVmc0jZoYD2VbbH9e1+RDTuxlKTLAk6RWISVS7sXnAT0AHl2L+M6QYlfFgBNsPKTFP
	 p4FdfcfSpzvF/n0bGdBCExJgsLhlUdhzjMkT3EIxGKGJ6qrB16iBh7DATZfMzGdcg8
	 nOCQis0sczCjAzPI3zA8GbNhIoEizU2Oj6dXFM8HQlDO2KFSgULPu7uxox/DbWhjWI
	 ycqtTvaiolBF5UIg40+mdgWcc4QIpZK+L0c81vwNeL3KYcqRMAM9lK0VkUgHlvm5EA
	 USMnup09YtZiA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 79B6E392653D;
	Sat, 26 Dec 2026 23:30:15 +0000 (UTC)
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
Subject: Re: [PATCH net 0/2][pull request] ixgbe: fix MDD handling without VFs
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179832781403.1075103.981545873844465515.git-patchwork-notify@kernel.org>
Date: Sat, 26 Dec 2026 23:30:14 +0000
References: <20261218222525.1015951-1-anthony.l.nguyen@intel.com>
In-Reply-To: <20261218222525.1015951-1-anthony.l.nguyen@intel.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>
Cc: davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 edumazet@kernel.org, andrew+netdev@lunn.ch, willemb@google.com,
 netdev@vger.kernel.org, t.lamprecht@proxmox.com, jedrzej.jagielski@intel.com,
 przemyslaw.kitszel@intel.com, horms@kernel.org, s@tyryshkin.me,
 melissa.romanus@proton.me

Hello:

This series was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Fri, 18 Dec 2026 14:25:21 -0800 you wrote:
> Thomas Lamprecht says:
> 
> Since v6.17, X550 adapters without VFs can crash the host on an MDD
> event, as reported by Melissa on netdev [0], by Viacheslav on
> intel-wired-lan [1], and by Proxmox VE users [2].
> 
> Patch 1 fixes the NULL pointer dereference, and the out-of-bounds
> vfinfo write for events on PF pools with SR-IOV enabled too. Patch 2
> stops enabling MDD without VFs, which is how such setups get MDD events
> at all. Why the hardware flags PF queues is still unclear to me, all
> reports show tx:80000.
> 
> [...]

Here is the summary with links:
  - [net,1/2] ixgbe: fix NULL pointer dereference on MDD event without VFs
    (no matching commit)
  - [net,2/2] ixgbe: do not enable MDD without VFs
    https://git.kernel.org/netdev/net/c/d5d4de7f1c2d

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


