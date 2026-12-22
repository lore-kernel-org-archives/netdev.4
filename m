Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797903607;
	b=VvFEryk7+OXUFbqb6nnD6QnLn4C97VL1Jz3nHOsLhxZq+o3Irqbi7cn3VGJwYEVl2MQA
	 L5okUnOSd1YINO/WrzVsaxbfYjXfVkLL+TDWMmd5C887M77h+asO1I3KNvuRtOBQCxkGU
	 eUeaBpcUiNgE8KrOiu9mw1eeCiaNQ9VaiyNTKP5Pfv08m8YgWz4Jm1f6Cl2C1GzQ7ELL6
	 d+2gc2ZkOBS5Ao2l8uVomZt+J3yMHh89PhVxdB7Bo9LaCXt1S6CbVg8nuEx8KVRi7NEtL
	 MTdMFRzp/CGntAbTQuosdHsmah5nruqc6/GwLGIo0kRwhvT4UQaF0YYUO+RnawzmBWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797903607;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=kyhL4G7wa1cLNCFB9+dLweeM5sFGTozeid9tj/Ukucs=;
	b=PEFaqLeGFtI0UPGuD4MHTyuDwa7ziB5lm9POB8UhhNp4bY7wAbBOrX1wbNKZdzvM6NKt
	 Tt4ZAmKqmZQsYlQ6uJ65VZll63ArSaL/p0mPkK/7/TRRQWfC9YaywNE6DPcHVqPeLprvH
	 1XfbQkNQzmqwCf2uow4WDOxvzaYzRHgip0/4Eog+fUFj8ORNkHLiqBPUdQl8NymL+s4J6
	 vd13vvL95S9C50nyAy2teFY6bas63VeF6L/JKsrNDSGw/QVMes04M1wDOBuxGttPLne+4
	 QFh/dgzY1j86Edn4yOyu8qBhbHaltRK70QkbbN68r2To1t98zfSDLzkYpzS6jMguKCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xloi6FaH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18D25606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 01:40:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xloi6FaH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 829171F000D9;
	Tue, 22 Dec 2026 01:40:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797903606;
	bh=kyhL4G7wa1cLNCFB9+dLweeM5sFGTozeid9tj/Ukucs=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Xloi6FaHC2XNmXKC+ucg5XnpJeOh1M2h4CUheM2G2NFIPCuE/e3BJ61ZvKdgSVMW0
	 AMe3yEwxO6Mqbh8KBJBsh+oMV716dDMhtABuNd0ZQG9xZABvxC8AtkfbNOKKVahp7E
	 lJMG/mbnq8cCWERtmOdUzkmI5S8wyuJcyOthL4shkKl9ZqgFz9tJN7K/jKKk1aAgs9
	 kAD1VG1o7Ax7kSXUVbJDbDgTbgy/txw2ytE4PuNczbocLdgclctDSxwhgO+bd3eo4p
	 RTBVNIHv85oy1zBwec3jk3XQyCYfYUY43KVKCZ88+t7FrpjXpQWPlev4FPxFuuwTct
	 cYc+oc0FVme7w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FCA43808236;
	Tue, 22 Dec 2026 01:40:06 +0000 (UTC)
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
Subject: Re: [PATCH iproute2-next] tc: JSON output for ematch expressions
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179790360525.524085.6174237212417762955.git-patchwork-notify@kernel.org>
Date: Tue, 22 Dec 2026 01:40:05 +0000
References: <20261217185436.461457-1-stephen@networkplumber.org>
In-Reply-To: <20261217185436.461457-1-stephen@networkplumber.org>
To: Stephen Hemminger <stephen@networkplumber.org>
Cc: netdev@vger.kernel.org, dsahern@kernel.org

Hello:

This patch was applied to iproute2/iproute2-next.git (main)
by David Ahern <dsahern@kernel.org>:

On Thu, 17 Dec 2026 10:54:36 -0800 you wrote:
> The tc ematch printers never got converted to JSON output.  They wrote
> straight to the stream while their callers were already using print_*,
> so -j produced bare text in the middle of the object:
> 
>           "handle": "1",
>           "flowid": "1:"
>     meta(nf_mark eq 5)
>     AND cmp(u8 at 0 layer 2 eq 1)
> 
> [...]

Here is the summary with links:
  - [iproute2-next] tc: JSON output for ematch expressions
    https://git.kernel.org/pub/scm/network/iproute2/iproute2-next.git/commit/?id=9285eceb15d0

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


