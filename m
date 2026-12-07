Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617810;
	b=Vg8jHv83JXE5PbnYUf+eqUNBqSzCVEU4enyDhPRBFtywI49y9K9+6dx/Qpk6qMnCI91Q
	 VbUHVnzq66W657jYVZcSxOj5CICVxajsqt1cnKq0I3cfwpRnD8UfKJq4gwlecnHuGI+N7
	 ULS9q36vCTDaty79snJ0ieDey7nndwA5s2dBllIEgxX6wN5+kx3+fsuB9Ymfu8dbnMGqk
	 W6HXlyyliInele9IyZ9imKan/Q+GQYrFJJH/9G6JuTX8ocQE/asvEjZhjQyvhopS9qdvd
	 PwpL0Hz+Ds42hHJ9cEuAl2z/FOSK1DgwOBCodMwl2SeQP/yalWebSi427sZh0y1VsUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617810;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=/7Wmxd+GlfBcP3qewHpUv9jWY3Mh6AQX2r6Oj99C7IA=;
	b=oKa36dsq1Xx5RzUxb0I6kJkIs5bwNk2kjJSgfcrD9VX6MLmqdHXZxqTK5uzDQaW928/e
	 6jWdjP3nJ5nN+2rVNaAeCwly9WTrPsmi/9tKOkP528Mww0zvLf4AK8fDUF7W2NhDRaHmp
	 OHyKGcwpSsPxyEUBjIlkxSLfEkTSHmbXDH9CJ3X9jKzat+zghE1Qc/wdIjio9zuAHZtVE
	 qdsUA2BV6zLHtIHZ/SALfNBj5lWXxxxp+EwRVluhKNWyPVwGDL0PhACbqpGXcMVrhCecl
	 cyzjsoBU3deAlHNzHQUP6OlFnXBHym+pwJREIbGNqtBDURCWVj7XpzrGW4kSI4YjzSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QvPV1Iij;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCAEE606A33B
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 04:30:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QvPV1Iij
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FFD21F0093B;
	Mon,  7 Dec 2026 04:30:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796617810;
	bh=/7Wmxd+GlfBcP3qewHpUv9jWY3Mh6AQX2r6Oj99C7IA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=QvPV1IijXqpgm+dcGiKkhqd86m2GuHnFEbWeKtwiyFtqpOAGnBa3jIu0MH27clKTW
	 na3uJE4CF3BmEsgcj7a+3HFBHkqljncisfLwv/eJjnTqnZeXVjoafNtl7PsQACIG8R
	 1dvtWfEUQz7DJW2QXpvY0Ee9biQFKYB1gGH26AX7uCOpHDUn+bWmNfww5XrM1jRS4O
	 oubD62aeG6aZz4zh9RK/xKko1+qrdqnqCTgNUcOMOIRVNFF0aE70t12SOKTbqdppLm
	 oE4ZlXkWPDvyb3ZGZr8IQpMbZ60kg9NVn0NE6kjBIQL5NJyaBOhHO5TC1hwp3+AoM/
	 uE7UA8W/epurQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96C5D3808236;
	Mon,  7 Dec 2026 04:30:10 +0000 (UTC)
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
Subject: Re: [PATCH net 0/3] ipv6: validate flowlabel ownership after cmsg
 override
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179661780939.3387864.5427505064479024126.git-patchwork-notify@kernel.org>
Date: Mon, 07 Dec 2026 04:30:09 +0000
References: <cover.1795693858.git.caoruide123@gmail.com>
In-Reply-To: <cover.1795693858.git.caoruide123@gmail.com>
To: Ren Wei <weir@nebusec.ai>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 celston@katalix.com, jchapman@katalix.com, willemdebruijn.kernel@gmail.com,
 joe@dama.to, kuniyu@google.com, leitao@debian.org, jiayuan.chen@linux.dev,
 lirongqing@baidu.com, n0ps1edzz@gmail.com, vega@nebusec.ai,
 caoruide123@gmail.com

Hello:

This series was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 30 Nov 2026 11:02:19 +0800 you wrote:
> From: Ruide Cao <caoruide123@gmail.com>
> 
> Hi Linux kernel maintainers,
> 
> This bug is tracked at: https://bugtracker.nebusec.ai/f/12090
> 
> We found an issue in net/l2tp/l2tp_ip6.c (l2tp_ip6_sendmsg()), and the
> same pattern in net/ipv6/udp.c (udpv6_sendmsg()) and net/ipv6/raw.c
> (rawv6_sendmsg()).
> 
> [...]

Here is the summary with links:
  - [net,1/3] l2tp: revalidate IPv6 flowlabel after ancillary data
    (no matching commit)
  - [net,2/3] ipv6: udp: revalidate flowlabel after ancillary data
    https://git.kernel.org/netdev/net/c/3a2fdc77a688
  - [net,3/3] ipv6: raw: revalidate flowlabel after ancillary data
    https://git.kernel.org/netdev/net/c/0240cf9464ce

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


