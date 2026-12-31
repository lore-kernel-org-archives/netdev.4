Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798745415;
	b=Ht76jQAtpShBLHNuXd1heM7DeBFRR9uvE8vMNL0J3GnGo6/g1I+ML1iSjXK9MymehXoH
	 yj6S9vQI4Val0bQciKPklKQvS/6KiBn6C8y09ZInA420NhOaQmL+bnJB+PZf24x6O28Xr
	 rEMrg/uc4zf3jbcsMNQR4WWHuNpD2JiegbrvcWXoANezoJuK3aRVW7o8dwqq4zqNDNOeW
	 pAKfFInqFijeSaz1FUpd3S/KzxAlyttCZpk1l8MfOIuKAYt3y2HI4MqYW4QIR/UJuE+Qi
	 s03RAN2y9WrGm5T8c4n78uz9oTa5KlXCvCKxIuMltIDSLt/UsuCvw41R167HrhyLVAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798745415;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=f85wf7ydCdTLaYx0lFzXdAAhuZGKdDVR89kzYu1uZlw=;
	b=x/DWem9qk0qc7MkGTIzXKX5XPqP0dwXwaZmWe9NVc9WINwS+tD3D0bUqTOr16DIftYAJ
	 GvJx8uf+y25UkGyM9fQQ1OJnxOouR4GW/BWJFbq9SjA/DqFlC+u7gADzXVFbOGV635WpO
	 eHps11kPKvFSXhDS3bV428CoEQYQZBAvMe7py0atXoR+7VeG+ESKM2B4R24yAldco9Rnj
	 1h1JAeHpmGdrGli7sSDczeeZs3meqaIFTJY0AEfJKEg/+1Y3vJl4bLcbsuu2nPi7uzQEU
	 /YDWwMfr6G+GlHaUlg4I31TE+ubYtATgQ06i3EJwGP8z8DYyP8jPeSTSPl8CasfZ3Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AbxxiEem;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 295A1606A696
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 19:30:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AbxxiEem
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB9DC1F000D0;
	Thu, 31 Dec 2026 19:30:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798745414;
	bh=f85wf7ydCdTLaYx0lFzXdAAhuZGKdDVR89kzYu1uZlw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=AbxxiEemw7C5Ub04Fyc7KiJ6beKfbSPnhKRnvxhVdglbwTMs017+SoFZ2X7OZ8LuA
	 vjI56kO3UyBi9S+Bp26KsoiliTBBSikllRi8fSCLExt1wVQBSof4uzlmcOho7OyDe5
	 ZE2mSk1jsPdQc+wyfch/S4MyZ3GMBp3HKWpRzzKBlXdgqfdMT/2pwEF2db53hcDCYX
	 NhEr8ZkfUUdZXaK8Hj0ABpQ4+8Fd6OK2yZIFhp0blZIoNDRMO/CgUR+rDlmF1xYnjS
	 SjV5yPoDsHDZR0SCATN0bjNIelHci1h12E8lCavMe9wmQXOZDblmcFyCfqO0Vz5ONk
	 j5Iz4n3+xubOw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B6DEA380820F;
	Thu, 31 Dec 2026 19:30:14 +0000 (UTC)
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
Subject: Re: [PATCH net] tcp: challenge ACK for SYN in SYN-RECEIVED
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179874541328.4157065.640009684109473085.git-patchwork-notify@kernel.org>
Date: Thu, 31 Dec 2026 19:30:13 +0000
References: <20261226005547.52121-1-juanagusnicco@gmail.com>
In-Reply-To: <20261226005547.52121-1-juanagusnicco@gmail.com>
To: Juan Agustin Niccolini <juanagusnicco@gmail.com>
Cc: netdev@vger.kernel.org, edumazet@kernel.org, ncardwell@google.com,
 kuniyu@google.com, davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, chia-yu.chang@nokia-bell-labs.com

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Fri, 25 Dec 2026 19:55:47 -0500 you wrote:
> TCP can queue a child without waking up the listener. If the last packet
> of the handshake is a SYN|ACK that starts at the client's initial
> sequence number and carries data or a FIN, tcp_check_req() ignores the
> SYN flag, while the child drops any packet that has it. These children
> stay in the accept queue. Once it is full, new SYNs are dropped and
> nothing wakes up the listener.
> 
> [...]

Here is the summary with links:
  - [net] tcp: challenge ACK for SYN in SYN-RECEIVED
    https://git.kernel.org/netdev/net/c/ffc7a2501b6d

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


