Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797900609;
	b=3tKSWmRnhlBwFjt3ya15AO5ZVGFQQ6wF5CpjQCBwtDDC3h2U0A9mdcjosRJ6eyuXzjLO
	 /msPkHks/ZyDVpBoG7ECG99TJQyMsZSUi9Rw4aseiy2DOBeQHNm4zOQZ7HJC1HxPVuzDd
	 LZAkUjCZg9EllPbSKLakLB7UVh9qSMVCysFIRo3MXsm06/5zkajDNNfj2UEEGs5X2bmh5
	 sXXp/C7kQ5xPLObpK1N8lebaG/5V7VW8x3CFq48dCYdyxB10XrqFk5I7zC71N+DId7YNA
	 oXnaWS4sp0oyC1xdTL0XTtw8NIeZXvxhfxVf+iYhqbbg4FnHT/Ts4CM6sUUVHnRnjpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797900609;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=IGPNViJU1oeBD68kZc6N6t5A7fpH7V4rXQt5Ysta02c=;
	b=pE6uXxPTTSrj/yjQL/dzqIaHr//QquRABo86FZSMe0HDN732r9J8a3RVC8L57Y7u4R1N
	 qlfaWV0NFY4YQQNZ2WpEbfV68sH5BxYtUKtf5KMRQ56+djKJYSNB2so8ZCb4yYiUaJ15m
	 GUTumq636UDGj8pDVuf3NurNcRpdpXQDgvwWT4k4Z8OSOYKa0VzZ2HU6YCpj3ahO6fntX
	 pS+qE7hZwX50FdkfCY4NIY65EuV2+WRrolgSqW9R0qtB1PcX/dl2KtPOMdNX0AWmrRASY
	 neAAD27MxyHlmbg9vXJ+cd0sgpJW9uNzuOFQGsrH5tM3IqroYkhA9YvSYZ7RzOUxX1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HFy6qk4S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 610DF606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 00:50:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HFy6qk4S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E9DB1F000D9;
	Tue, 22 Dec 2026 00:50:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797900609;
	bh=IGPNViJU1oeBD68kZc6N6t5A7fpH7V4rXQt5Ysta02c=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=HFy6qk4SEyFcxEDRzvfKJb8NEfBcrwzaC/Xwx1tGwblBNdX8P1Ff8cexpc37aKea3
	 YUzNPKdGm+hjhGQdSKC8r8cb52PNCamq986M1uDOf6HIxagu4GoQyV3RqlsDrsg0/U
	 p1W65cNjMuA3Ae+JnFMRvmCR/UWJ7whb0iCF9APmirLbxm6Y86Z6EVKvktDWq9pAyn
	 tdEhk5LU4nOSsdYKdxiNFgWQrloEGGuMLnQNmqcV+wSEyh7pis7prhvjJILH3dxyTf
	 BPk+9epAaqOV3q424JhdSGml79eRAMmovglVMz3m5LVzTATuOyUw5I8Eqzi4mvdA27
	 38bAXw9x2bxdw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32C553808236;
	Tue, 22 Dec 2026 00:50:09 +0000 (UTC)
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
Subject: Re: [PATCH iproute2-next 00/17] replace atoi() with validating
 parsers
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179790060800.506003.3464680041625599792.git-patchwork-notify@kernel.org>
Date: Tue, 22 Dec 2026 00:50:08 +0000
References: <20261216061203.430016-1-stephen@networkplumber.org>
In-Reply-To: <20261216061203.430016-1-stephen@networkplumber.org>
To: Stephen Hemminger <stephen@networkplumber.org>
Cc: netdev@vger.kernel.org, dsahern@kernel.org

Hello:

This series was applied to iproute2/iproute2-next.git (main)
by David Ahern <dsahern@kernel.org>:

On Tue, 15 Dec 2026 22:04:13 -0800 you wrote:
> Lots of places in iproute commands use atoi() as a quick short cut
> to convert string to a numeric value. But atoi() has no error handling
> and it stops at first non-numeric character. This leads to user
> errors like:
> 
>  $ bridge fdb show vlan 12x
> is interpreted as 12 and worse bare "x" is interpreted as 0.
> 
> [...]

Here is the summary with links:
  - [iproute2-next,01/17] rtacct: use the common generic_proc_open
    https://git.kernel.org/pub/scm/network/iproute2/iproute2-next.git/commit/?id=ed374a20dc21
  - [iproute2-next,02/17] utils: add get_vlan_id helper
    https://git.kernel.org/pub/scm/network/iproute2/iproute2-next.git/commit/?id=02a7b8208058
  - [iproute2-next,03/17] bridge: fdb: validate VLAN ID arguments
    https://git.kernel.org/pub/scm/network/iproute2/iproute2-next.git/commit/?id=eef522c8df5d
  - [iproute2-next,04/17] bridge: mdb: validate VLAN ID arguments
    https://git.kernel.org/pub/scm/network/iproute2/iproute2-next.git/commit/?id=605d17137509
  - [iproute2-next,05/17] bridge: vlan: validate VLAN ID arguments
    https://git.kernel.org/pub/scm/network/iproute2/iproute2-next.git/commit/?id=f887b11bafc5
  - [iproute2-next,06/17] bridge: link: validate numeric arguments
    https://git.kernel.org/pub/scm/network/iproute2/iproute2-next.git/commit/?id=40abdf81cb6e
  - [iproute2-next,07/17] bridge: vni: validate VNI arguments
    https://git.kernel.org/pub/scm/network/iproute2/iproute2-next.git/commit/?id=80a1553ee767
  - [iproute2-next,08/17] tipc: bearer: validate numeric arguments
    https://git.kernel.org/pub/scm/network/iproute2/iproute2-next.git/commit/?id=7d9266e2f250
  - [iproute2-next,09/17] tipc: link: validate numeric arguments
    https://git.kernel.org/pub/scm/network/iproute2/iproute2-next.git/commit/?id=3be24b7481d8
  - [iproute2-next,10/17] tipc: media: validate numeric arguments
    https://git.kernel.org/pub/scm/network/iproute2/iproute2-next.git/commit/?id=5c5345e7c673
  - [iproute2-next,11/17] tipc: node: validate numeric arguments
    https://git.kernel.org/pub/scm/network/iproute2/iproute2-next.git/commit/?id=870e6a9a4234
  - [iproute2-next,12/17] tipc: peer: validate address argument
    https://git.kernel.org/pub/scm/network/iproute2/iproute2-next.git/commit/?id=3bd35954a6b5
  - [iproute2-next,13/17] ip: validate numeric arguments
    https://git.kernel.org/pub/scm/network/iproute2/iproute2-next.git/commit/?id=02d878ae20fb
  - [iproute2-next,14/17] ifstat: validate scan interval and time constant
    https://git.kernel.org/pub/scm/network/iproute2/iproute2-next.git/commit/?id=912c6f8c9f18
  - [iproute2-next,15/17] nstat: validate scan interval and time constant
    https://git.kernel.org/pub/scm/network/iproute2/iproute2-next.git/commit/?id=4a009dcd6b41
  - [iproute2-next,16/17] rtacct: validate scan interval and time constant
    https://git.kernel.org/pub/scm/network/iproute2/iproute2-next.git/commit/?id=979c3234dc7b
  - [iproute2-next,17/17] rdma: validate numeric arguments
    https://git.kernel.org/pub/scm/network/iproute2/iproute2-next.git/commit/?id=2f3e9bbf1bcf

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


