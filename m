Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869832;
	b=YmmijjRzuWpPgUkWD5Eq2u49AQCFaiYMQBl+xfkS235LEsw9kv3DyMqfBiWVbmw2+2l5
	 x7YJ5EoBOCTodxqSTRVkE5zY+k/bfY/yBxO93T3OHHOibzaoBZSjnWmmGEawnv0KT4iPl
	 RfDObvDkge/2pMdCQrfIWQySMung4cEySxpQPDsw8ejF3iMLNYJQQ8iqneTRsnS9xEKEA
	 +WnldNjvstrhs4ShF2iULYJaJzpETEfOuChoAwmz5mCsyVkkamGxMmiC762OG7oGBYCHv
	 qCFhH++ig+1/mhr98CASLCtObPtNtYMTt8KIzJYbmSkXKMx+vyNfZlQ5eXX1ADTrPXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869832;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=fv2vY4muuXzaqRLUJ6gFIyFB+SGvNVMhO6lFMKY12pY=;
	b=TVLoNIXgwDFPwh5JZOfHEInPE6dai4/Xoc2r+ojI83DwO7pABl0lCyo5J5BWqgtJF+oF
	 H6bZmssK0RLGgHDFIDofZLOGP6jMJSYZybl8mlSLEzfSZBusvVuswA2Mm7PwUUxO0J5Lb
	 3VDx17Ec4V2+cpovt56ZQWFf0e1fR6CXEx04Kj3NtNmfMU4lc1k5etY3F8xJyZxODD813
	 jQx7Na2tnWXHetgVWtIkZEz+PGSThIeZ+zI1btKUFgn69qOieB+kN19CF2E4p0O2iFSDz
	 e1R9dt6ObC0upbMXih2uOGjlWOxyBhJAgnykt/bJj7qpLI9PnMXCM8/d40nDdqQ2zcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G3Zt1mFK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B0A2606A6B1
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 02:30:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G3Zt1mFK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A25941F00A10;
	Thu, 10 Dec 2026 02:30:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796869831;
	bh=fv2vY4muuXzaqRLUJ6gFIyFB+SGvNVMhO6lFMKY12pY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=G3Zt1mFKU63cWui4vtcNR4Z1fLeYeJMl3URk4eK/yQOGxKg3QyhTREXe9npumCq+m
	 O8NhRLSyr2QYj+kIWq2A0M+epPpOyPIkqm73DnAtCKHKFMZLOhfHXip1SiU/WOhm8l
	 y2cTuYfDh+hRGSThvf6v3fZzhIaq6mdd1jC9ZOLVX2gT8ovLaNZQNiLcFpJDOHNRFd
	 +Mer+Pw8UqguEba2qhv6EZ6LZX+phG3sgFywk96iqqRjNGNjdlUPXxfqRnxz9IwfCF
	 0K4W6lcmOAK5dtEhQNYTD18wDZbqoiVi/zG2Mmd6HBIfl9q9tea1zd8ARo/ZzTqUwB
	 NUGZ3ZfHAKJ3A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96B18380AA5D;
	Thu, 10 Dec 2026 02:30:31 +0000 (UTC)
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
Subject: Re: [PATCH net-next v2] net: use RCU_INIT_POINTER() to clear
 sk->sk_wq in
 sock_orphan()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179686983015.2773679.14720572258045041431.git-patchwork-notify@kernel.org>
Date: Thu, 10 Dec 2026 02:30:30 +0000
References: <20261204054709.1889367-1-zhangjiayi1014@gmail.com>
In-Reply-To: <20261204054709.1889367-1-zhangjiayi1014@gmail.com>
To: Jiayi Zhang <zhangjiayi1014@gmail.com>
Cc: edumazet@kernel.org, kuniyu@google.com, pabeni@redhat.com,
 willemb@google.com, davem@davemloft.net, kuba@kernel.org, horms@kernel.org,
 netdev@vger.kernel.org,
 syzbot+c2e012bd497ee37068b0@syzkaller.appspotmail.com,
 syzkaller-bugs@googlegroups.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri,  4 Dec 2026 05:47:09 +0000 you wrote:
> sk->sk_wq is an RCU pointer: sock_graft() sets it with
> rcu_assign_pointer() and readers such as unix_write_space() load it with
> rcu_dereference(), possibly while the socket is being closed. When an
> AF_UNIX socket is closed while its peer frees skbs charged to it,
> sock_orphan() clears the pointer with a plain store and KCSAN reports
> (found by syzbot):
> 
> [...]

Here is the summary with links:
  - [net-next,v2] net: use RCU_INIT_POINTER() to clear sk->sk_wq in sock_orphan()
    https://git.kernel.org/netdev/net-next/c/bb83216a2ba4

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


