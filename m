Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698206;
	b=lzymDC9QajBauiaJ+1fTYzUXbvw7QLXKJWe+TRnBIoqmLVOOXu01cQqneExWQnJfTfjH
	 S+crLBW56myM6P+Sv2VQA58KhmJZTe3nDNeWPf8Wz8MNDy1nNmjIoky6CK9o8NE7yntiX
	 BoaixrxmSRkUL7FTSpEksqWz7Sa7Xs0jFRld/nQy36+z4/2XEy1MTGqA6tmq7eSfDsgVs
	 Y4sFzwKjiulaQ2ymRo14+LS3Rp/V4rx0UJFvSMMXidTzYJBeB/uZr28jmLXlTXEOZvQl6
	 IcezbBxsyrioX+v1vMH9pGEtYZ1o6NhmkvDzvwObobloGEfkJno0Qllvhoc13VFI1cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698206;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=B5GDk2+qdBjmVZ+1qZkfAqpSSN6Xg9Cihc9iGHhbjsQ=;
	b=NWy1uI9cjlBVjVmwPwuWYh58bcKChKLzxXk7SqjE/eB6wxiufdYvH/cxIeEIOdtznOzw
	 VscVcHjMn6sJHvb61SiYNGh5SYUWehs+jh3sFwDP9swQAcWHIlvzjmFrc0ea3DHTpmZVO
	 D80ryDpRIxcYVbg195dAVsqkttgC/dc3rP6Lyo3j1CImTY3DvsRbyL2BVJ1HXN0viTzVa
	 2NG5OB3Clj8F0F2+83uKgkwCUe6QGOaQYXBqzWjcpsyBwSGXpa14O7jkLSD3wHfhbRXkW
	 FkRRXK/j0sGK5Yz/khYNgxS3SG/xoKqMXQ6Y9jx4qOkYiRmMJ5zn4G+Hbwpv8K8IrKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KrDuzVtD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B3CB606A680
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 02:50:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KrDuzVtD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A97E51F00A22;
	Tue,  8 Dec 2026 02:50:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796698205;
	bh=B5GDk2+qdBjmVZ+1qZkfAqpSSN6Xg9Cihc9iGHhbjsQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=KrDuzVtD+b8HSXERUqczDC74VisojSBEpL7Iy7ezecfy9z6mcrttKiPEO2ZNvQbzy
	 V9ugyL3WtxVf7+loalIsQ/ycdh2U+D7KnlSXPOQ1YeOij8Mhetx+TEMhqrB3BtoA8o
	 rlzkgnCdSMmFw7dcD/DOaMMbaVdYu56X+MC7tPqMrphkVCD5oWtR5mOQ1e89vLAVZh
	 K+/1mDdnCR7muqoFCh6ykAFD3FJ0waIxgY3rmMUOs1ybNN5Z6F3vWOf6TX6kTGRrlp
	 Gcvvi2oeWdjQPLUQllgHC3MkXXsPL4AOpjGyyY2ANpJfMh/l3QyFSgZFRCr8TkjsS1
	 p3BTPytmKwPVw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96B053924A6A;
	Tue,  8 Dec 2026 02:50:05 +0000 (UTC)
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
Subject: Re: [PATCH net v2] tls: avoid recursion in tls_rx_rec_wait()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179669820440.427128.14021210535958349882.git-patchwork-notify@kernel.org>
Date: Tue, 08 Dec 2026 02:50:04 +0000
References: <20261201-ktls-recwait-v2-1-12d374acc0ae@certik.com>
In-Reply-To: <20261201-ktls-recwait-v2-1-12d374acc0ae@certik.com>
To: Dickson Wu <dickson.wu@certik.com>
Cc: netdev@vger.kernel.org, john.fastabend@gmail.com, kuba@kernel.org,
 sd@queasysnail.net, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, security@kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue, 01 Dec 2026 20:37:45 +0000 you wrote:
> From: Dickson Wu <dickson.wu@certik.com>
> 
> When a ready record disappears from the TCP receive queue while the
> socket lock is released, tls_strp_msg_load() returns false and
> tls_rx_rec_wait() retries by calling itself.
> 
> The wait-queue helpers receive a pointer to a wait entry on this
> function's stack. The compiler cannot tell whether they still have
> that pointer after the entry is removed, so it keeps the stack frame
> when the function calls itself again. GCC 14.2.0 and 15.3.0 and Clang
> 19.1.7 and 20.1.8 all emit a call on x86_64 defconfig with CONFIG_TLS=y,
> both with and without KASAN. Each retry adds 128 to 288 bytes to the
> kernel stack.
> 
> [...]

Here is the summary with links:
  - [net,v2] tls: avoid recursion in tls_rx_rec_wait()
    https://git.kernel.org/netdev/net/c/fa381479d45d

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


