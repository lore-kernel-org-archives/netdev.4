Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797711011;
	b=b7LlYZSj7VP09raMlSbX1vGqEO24HRCxkFByXTeZwuOko9wG3q2BfBxORedtXCkqm+Zn
	 hDBL7JZ1ObhZrdmob1vg9g4X775IpgRe234g+T+V3y6Gan1R3K++o9rjajjPBVkuZCex1
	 qrWHd6ysngxE7J7XzTt3FewbTkrn5XxRCaWmFRZwOSvNdc1eLX3tIRDUNJe/8gJ6s5Q++
	 kpPcLCKanq/Vdg+HwpGKSE2H/DTZvATHISlq13sYPJFRWll1JCVMsWJUUy/xjiJRU2ugv
	 g3XIg321wybF15mdFJ+7VMakDuLHoLQDaiCa79b3U53lAUUXjPxwnwQ9AB24RsvBbFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797711011;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=U+R3RAdaQuGMqKbrwIWEF5zaWz5S1tiHgkdY2j3PDCo=;
	b=rxFcaTGa9ofvoZNmJdbnb0SC/RV8wKKa/7awJoTN/OSlP3XsHekWgB6EX3Ad5VO/Wi4E
	 k8XwpdR3b2ZMvI8WkRfcOFUchmUOpCfNyaIpvyWIp0xpCE3LrH5o4APOmDgo4UbXVJS1D
	 2rJUF+G31uqrNgq7Wzpnm9j+cIMcNdgzwm2ZT7ypByS5NsyeaHd9MsH3beDYNpvK8jXxq
	 mTUXnlU4eBfAO6Fblx47nIYV3ibn+dZmTLRWE17ObACukOlg6pDxeNSshrqbnZaVmWySw
	 5wkNKTnohl5aX+8ERfJKtu9OPj1nW4N6QKpXI0TUJF1+efbVm8Iz+MBus5k7Lz0AtIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O24Ip3FK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE34F606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 20:10:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O24Ip3FK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F5191F000D9;
	Sat, 19 Dec 2026 20:10:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797711011;
	bh=U+R3RAdaQuGMqKbrwIWEF5zaWz5S1tiHgkdY2j3PDCo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=O24Ip3FKJsCOaCr3Ele73h6Njmdu87u1CL8lRjKfxjGmlOctHt7LjUyicIoZwFBHz
	 qYw8OSNc2ZpI8nLmBvCaFkhjxJirj7vnT+tXgpVvVu2NXnhg2HiJJEtogY7rqalg9a
	 g+Bt4cfVDW7Nqa6AtJgUehsYSC/Nuo1ev2w5feZQ2TipsNNYU7mwCFBM4m3GVy+4Ss
	 k2b6FlJD80AyxEQsBzlYtr/uTHV7zKtkxdkYsOdSnbM2UvZDZp4caRrPHhy69tExDO
	 2ItCsvwoSUtJeO6XjH4bARWi2dKG0SSY9fMJe35FCKoUWSXXEUw8DKQ+XhFn1aR5uS
	 /BTKd3CkRStuw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32CC839D0C9C;
	Sat, 19 Dec 2026 20:10:11 +0000 (UTC)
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
Subject: Re: [PATCH net-next v3] net: openvswitch: keep the CT limit RCU
 pointer
 type
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179771100999.2458928.7492089655482656345.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 20:10:09 +0000
References: <20261214134531.279131-1-xuyuqiabc@gmail.com>
In-Reply-To: <20261214134531.279131-1-xuyuqiabc@gmail.com>
To: Yuqi Xu <xuyuqiabc@gmail.com>
Cc: netdev@vger.kernel.org, dev@openvswitch.org, aconole@ovn.org,
 echaudron@ovn.org, i.maximets@ovn.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, vega@nebusec.ai, weir@nebusec.ai, xuyq21@lenovo.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Mon, 14 Dec 2026 13:45:31 +0800 you wrote:
> rcu_replace_pointer() types its temporary from the replacement argument:
> 
>     typeof(ptr) __tmp = rcu_dereference_protected((rcu_ptr), (c));
> 
> Passing a bare NULL makes __tmp a void *, while the value read from the
> __rcu pointer is a struct ovs_ct_limit_info *.  The sparse build from the
> report (v0.6.5-rc1-94-g0d159c10) says:
> 
> [...]

Here is the summary with links:
  - [net-next,v3] net: openvswitch: keep the CT limit RCU pointer type
    https://git.kernel.org/netdev/net-next/c/35fe01cf05c2

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


