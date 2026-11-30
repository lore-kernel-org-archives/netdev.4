Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796059210;
	b=1U5g17senqKvkl7ZKOjA4DvMpGwsXMh33TX/Slc0bdNdVplkPGwjos999NDrOyskaAQX
	 SJm8sn9DoDGF1w1Et7y7mK7lZGQFIKrjir5E4BjICRxrcT8Fg6I84vt0MJL7vycBb2FAu
	 eEL1Bw4DwT07EtSYe2QTDcFUosf8m6fMZonJRQJ7SQ7Qn1q/sv8YsvH+xecU6ErZztTdY
	 s2VOBAUKqmbWuOiXctNf2Y7eGWzNdMXxbxQA77s6EUFEm+VTtz14zvERwdz7ijAz7kIjP
	 VRDkkK6RJ2B/dBLuvwxuFXy5GO0Nk9X3jU5Itot/RdI+TY/0KSctcRZyyDg1+OOhKYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059210;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=+GVzLeX7HJfH+WnWYoyH2TVSYotR6LVaTjVt8BBBHi4=;
	b=UXaBD/xaln/Jg+WeCxw7H75aWeNL3TiZjAI5nhzRBbAGydhi1Z+Goc7Ol4Se5VB1LypU
	 hQ44lY89NKV2Qt5ALezTx/DuVekH4hj4+uLEuwS81YxnUEdxamJEuRpF0dZaRJFHiow9Z
	 lDq5KaCbOei9/B4jPxZls3SWLcvZuCyvtzrv6yvNjXHzKo5ejDZ1XKO3EoIxF8dGhJhOC
	 O6yHn3lXZYEny8/2j1fIQw+utxwxcQQQiNtKtfUBeujc/c0kEyQW2bqna29Ri5lAP3AZo
	 9zIFGUKXhLbNzjyVchBKwjCwktT5Cwu3gbMtRLR6kX7IzGjrshV6+miDrD+s/z/G1AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C10gub+G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7089606A684
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 17:20:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C10gub+G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F3411F000C1;
	Mon, 30 Nov 2026 17:20:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796059210;
	bh=+GVzLeX7HJfH+WnWYoyH2TVSYotR6LVaTjVt8BBBHi4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=C10gub+GfWjsXPYNepKpHCeYh7qpuPfwI69RZf9LtoAdvcD7inY5wYHOYGYQcQgNy
	 TDc2n5iU6RlBFUbYCF2NdR9oegrsvvoM0VYPF5z+WUyVQmbEFAiyKGK/TR2EqG37FB
	 nBn2iGu2zLTEcnI6T/DHcS1jNFtxnlFHC1NZ2rMN7ccVdGel+nX+lV5EcS8fZxpEXG
	 D8MhX3qOwaVHpaQ+IVt5WWs6sxgmtPRqQHzGyaysAR4uWXdr+wKNO1GhdQ93ASPTWQ
	 P9N0boMfhfnc20AD/kvQZB83hTIk0ZQ5dFWrznbS+8bYtBe1iWBwDBunffI8NDKg7E
	 6bl1BwBj9i27g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 7169F39E8A45;
	Mon, 30 Nov 2026 17:20:10 +0000 (UTC)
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
Subject: Re: [PATCH v2 1/2] ss: move to its own directory and split up ss.c
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179605920896.3446342.6448182337841713732.git-patchwork-notify@kernel.org>
Date: Mon, 30 Nov 2026 17:20:08 +0000
References: <20261125014929.338108-1-stephen@networkplumber.org>
In-Reply-To: <20261125014929.338108-1-stephen@networkplumber.org>
To: Stephen Hemminger <stephen@networkplumber.org>
Cc: netdev@vger.kernel.org, dsahern@kernel.org

Hello:

This series was applied to iproute2/iproute2-next.git (main)
by David Ahern <dsahern@kernel.org>:

On Tue, 24 Nov 2026 17:48:26 -0800 you wrote:
> The ss command has grown over time and was a single large file.
> Move it and its filter parser to ss/ with their own Makefile, and
> split ss.c by function:
> 
>   ss.h        shared types, option flags and prototypes
>   ss.c        main() and option parsing
>   output.c    column layout and buffered output
>   sock.c      output common to all socket families
>   filter.c    socket selection and filter expressions
>   users.c     socket owners and SELinux contexts from /proc
>   service.c   port to service name resolution
>   inet.c      inet_diag dumps, kill and TCPDIAG_FILE replay
>   tcp.c       TCP, TLS and MPTCP details
>   sctp.c      SCTP details
>   bpf.c       BPF socket-local storage
>   unix.c, packet.c, xdp.c, netlink.c, vsock.c, tipc.c
>               one file per socket family
>   events.c    -E event monitoring
>   summary.c   -s summary
> 
> [...]

Here is the summary with links:
  - [v2,1/2] ss: move to its own directory and split up ss.c
    https://git.kernel.org/pub/scm/network/iproute2/iproute2-next.git/commit/?id=a5c8985d90ca
  - [v2,2/2] ss: build the socket cookie with a single shift
    https://git.kernel.org/pub/scm/network/iproute2/iproute2-next.git/commit/?id=190a6d6550df

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


