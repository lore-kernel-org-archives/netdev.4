Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798765206;
	b=dUrfZVL0IOv2loHJnpgGJ+PTif0qIB5axzyb47it8CxwQIaUsVvoFqaha0gXTKCabGJj
	 qM3lSDh14vno/Bx3Ikf7tdwWPUzgfjkN4kf9vBzxlyJb0C1YBMVRWHpgXiUEye/Ah+gPy
	 3PtdRynQb4Q/o+/n/DIV26xDrUhWWVKG+5LX9C4RgjmDSeDX6+ni2sNNrLUew2stwenuw
	 XlKXZtyksYukePUN0Codo2wcamhF+TYVqysOVTLatr+PxpNNUj/EvZ4QV17H2Oo+sKMsA
	 Z5TLmLWLAuPpTfWCsFEvXMBdDEvkwLW+55fliT35eCOF3kTe/lXXSkI4jdaU5g7CvyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798765206;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=amwxzncXB0HUchXBcooOYxNM9ghcN5MOaVD4mFMClDk=;
	b=0/7dD+OaWYBslhDkJ/LXRHoOgR6aw6NLorCYJxVTOzz1x7JkgAYPg65onWnzkElzBAMg
	 vv+YeuNKrbaS7V0kgkTGVV1dM7jdy4d8rETcnnjcTyP6r7Qqd7S2WdRIledvSEfUGRUsC
	 YM8roURpeLRTBLIQV86RVrImSuU3Hu2WPUmAo9WzzbtVnJjbLMn+i0Mxuhwqm4NYQ5flC
	 yeWZTBIKzZZP+ry5WZGZi7BoCfgshoIfH3QiY/TBkX4qOP05z1tHp2kopvY7JtzZtGfXl
	 EXauLIyXMgW3Bi2rivSdzIcOQASrFxantHxLpK1G7yMYq+bDckzM+Xcn6LGudvBRU1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oUKIxoqg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83EFE606A68D
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 01:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oUKIxoqg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0524F1F000D0;
	Fri,  1 Jan 2027 01:00:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798765206;
	bh=amwxzncXB0HUchXBcooOYxNM9ghcN5MOaVD4mFMClDk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=oUKIxoqg+Eb0ixSdGO7yOkPpEbnPVn408Dit/Y1st8AOEWc2SzG/9XSZEAGdVelO0
	 Ku2GrSnS8JIW3STYba4MryIT9Imp8Umuy7XksTttE2nkxyZpanNE5odR38w3q7FGrK
	 v0453UCVzXW7W/ijZ2mYYnFNJOgbG2AYGNNzWTVG/mXU2BnEtiDSOF2oeOn5l9hRLq
	 6vWU8N0hMIw3mwO65hIl/r+1JsxD2tpHOrXUTXZY0w1KdfGQCUmCaIolwgNFTathbM
	 N7zOPRC8gLB6GwDW7p0BN+ymgYWAJvyl2+3IKa84twfz+/GYW8L8PRaAOPkQExGnpC
	 veSXsi8cwLrFg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id F3D1F380820F;
	Fri,  1 Jan 2027 01:00:05 +0000 (UTC)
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
Subject: Re: [PATCH net] tcp: leave the old reuseport group on listen()
 without
 SO_REUSEPORT
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179876520454.114942.17793808490043031556.git-patchwork-notify@kernel.org>
Date: Fri, 01 Jan 2027 01:00:04 +0000
References: <20261228204023.2319-1-juanagusnicco@gmail.com>
In-Reply-To: <20261228204023.2319-1-juanagusnicco@gmail.com>
To: Juan Agustin Niccolini <juanagusnicco@gmail.com>
Cc: edumazet@kernel.org, ncardwell@google.com, davem@davemloft.net,
 kuba@kernel.org, pabeni@redhat.com, kuniyu@google.com, willemb@google.com,
 horms@kernel.org, fmancera@suse.de, daniel@iogearbox.net,
 martin.lau@linux.dev, netdev@vger.kernel.org, norbert@doyensec.com,
 jiapenglin@tencent.com

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 28 Dec 2026 15:40:23 -0500 you wrote:
> When request migration is enabled, a TCP socket that stops listening
> stays in its reuseport group: reuseport_stop_listen_sock() moves it to
> the closed section of reuse->socks[].
> 
> If SO_REUSEPORT is cleared before the socket listens again, inet_hash()
> skips the reuseport code and leaves it in the closed section. But
> inet_unhash() only checks sk_reuseport_cb, so the next time the socket
> stops listening it is added to the closed section again.
> 
> [...]

Here is the summary with links:
  - [net] tcp: leave the old reuseport group on listen() without SO_REUSEPORT
    https://git.kernel.org/netdev/net/c/a3aa9c4fb370

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


