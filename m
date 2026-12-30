Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659607;
	b=g746GOk7xqVeBU6lnBn62w5cFFHXUvX+NPrCnOuU0+G7gQ8EV7+5kADqoEef+hJ4OqXo
	 PA3EnigHHRbCAk7vbnTVuSncYgUfuP3r/GIv9iBNPCKsfTHceNJM1QT+8Af5lmMN/lTiR
	 tzpu0kHPgp08d9bSe0glk/nv1qU0JDefg7y9xEbvybGdfaH0euPS7n4CcB8xyzvQPt//7
	 i3Z7BNXfuSJLJ8S4RQPsleE0wTYsag7F093TtRkWRNkxpCovsPZG9V6x/HhAZFDFQpPGw
	 Fegkwm33nyQu4flNVrV6fdIvyy655kYHzj8XyeHCXquInBG9ALupjyL0JF7fs/4la4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659607;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=jihTDZX69/Xm9dTJXeJMWjJSFXCp7cKp0MKuqleboBo=;
	b=PhhXsOvyA+UGfN20rYI5ECnQFyBeMzBJdHy6fitBqP947buNdRHdNI+VVCTlRToe/Cw/
	 rShb3vSufS+2R+QHSk7LyaFduwKF5n4nioH9Wf1AMpKl7L00bv3C/G1wv/oCaAuJJc8Lj
	 4Hszi/qCi0WJd6bSccdMYnjpFX5eNf+z4CF8rV9l7jYp/d8sMWlUmgt+A8lORArMYZCFM
	 Pwdd0W/qaZoBz8ZIWFZVJoFqsqK+1HkLyyDrTmRm/fc5aQLw/WrM/aFUR8fUZ0E61BQUL
	 GotqSfna04IhGr6j/5kIysOQpxBoLHqYLFUXLZa+7gRWUbBMnhNdZJHzLnY135Ag3ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CqJUuzAR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF8C6606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 19:40:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CqJUuzAR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 813BD1F000DA;
	Wed, 30 Dec 2026 19:40:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659606;
	bh=jihTDZX69/Xm9dTJXeJMWjJSFXCp7cKp0MKuqleboBo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=CqJUuzAR3ZrltWYq4keHIW6M3DcVZxF7PrveC1hF2hJDshOSo/DTiSwSIuMPFqxW2
	 WOXHAb4ARfRes2B2pgJsiRnFbR5E3gZ2DljcggN+y571fjWIT3m+IFuZdFzRKlbrnN
	 ibLMW/m1uNiFBoY6i+7mWtL8MHEK/5Gk9oLPbjYl61bEjAWPlN1tfeTPqSmVP42Zmz
	 ZZ0zUZKIirLMj50aonIsFxGnrzPzXtHPjWL11xpDHK2fSdPCa2RTl6qVIgGEkh0HH1
	 lV2U7fZGlQh6dRTiHu46E9fSD84/l6tkWJ3nU/kHNSSc8qyz0IAtiTyC3baC183i1+
	 gk+Elbl1WJJQw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 79BC9380820F;
	Wed, 30 Dec 2026 19:40:06 +0000 (UTC)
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
Subject: Re: [PATCH net v3 1/2] net/sched: pie: serialize the reset with the
 timer
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179865960529.3652058.13999607626305736661.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 19:40:05 +0000
References: <20261228113014.252835-1-omermetekaya0@gmail.com>
In-Reply-To: <20261228113014.252835-1-omermetekaya0@gmail.com>
To: =?utf-8?q?=C3=96mer_Mete_Kaya_=3Comermetekaya0=40gmail=2Ecom=3E?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org
Cc: jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, mysuryan@cisco.com, vijaynsu@cisco.com,
 victor@mojatatu.com, netdev@vger.kernel.org

Hello:

This series was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Mon, 28 Dec 2026 14:28:54 +0300 you wrote:
> pie_reset() can run without the root lock when the qdisc is destroyed,
> while the adaptation timer is only stopped later in pie_destroy(). The
> timer can run during the reset and, for example, divide by avg_dq_rate
> while it is being cleared.
> 
> Checking the refcount is not enough, as a child of a destroyed parent is
> reset while its refcount is still 1. Protect the variables with a private
> lock instead.
> 
> [...]

Here is the summary with links:
  - [net,v3,1/2] net/sched: pie: serialize the reset with the timer
    https://git.kernel.org/netdev/net/c/1c06ed73e327
  - [net,v3,2/2] net/sched: fq_pie: serialize the reset with the timer
    https://git.kernel.org/netdev/net/c/da1e4b079388

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


