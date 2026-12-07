Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644207;
	b=3XvKbnteDiNh01pOwrakuu07ePdxVM0yJ60kC/rZF/w1k3cEPvc0K/SwQM76ztC5Vyiy
	 ihNxsfBsinzcmxkcnqDFHD+CvcPH+8ws5ijhHPEMkj6Q7igLKHEWBFRhIhk7sScxf+Pjn
	 nlFWBPuCHRfdYFuL1c9xIOghHp5IGkCDD/Yh4JrIguuusGa+4HY1s53RxIUmzrL8B8GoU
	 enyBbd8OQt5DB7E5Rtd2FIE0Z2j2mLWz3XbuHezv15Hpf+s9yH8DUF0fylVV2nPN62Gub
	 Q5ulAvKqT8TCilzWQ+VnG7NGjtlXSD4fuq5QaLla8BLobg3AcPq5XJiBFnZqOB+DlNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644207;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Dfrcbz32cKFEELe9pPwMOa38HWQxtkYUWrIyioCZiNQ=;
	b=mAAs7vQXQljUUItXJezmKK+kuc2Hf4UGoNUKNK4ONUgSvkano53L7P8109Pe04qvUdsc
	 0MLPNxThAhpga+gXl86QpIw4bMhBnLkmEXdBwKrMm8mbIsjo/O5aoQHDpuPj76GYPfwPk
	 2ToIhtUPYX2elsrcdAv4pKXia5oWKxndXWC/CszThx3oWdbXGf8McrONyVntiTL4tX+7W
	 jUp09qwEeui+y0HMUHijzbuF1ByVgg/0JSuaswagK6KldA+U31zyWlmyIm2SyJoHwTeXl
	 YcvMvh8z/BaCBunnS4y0+eGTdEBGwUyc7s9rTMBknK93Oc+wfSObNjZiIXEI9rktaNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HsQiDF5H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47A9B606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 11:50:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HsQiDF5H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFF5F1F00A07;
	Mon,  7 Dec 2026 11:50:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796644206;
	bh=Dfrcbz32cKFEELe9pPwMOa38HWQxtkYUWrIyioCZiNQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=HsQiDF5H3LETuEYphketRos9EG3Wdc12u+3pVH14CHgGLwYvPU8JycLz8Myob2MXj
	 e2jDsa/7Rn/TZWznZzpPui5nAkUgPy9XrPmPhn01m4DrMPXLvYLeNxKZOWNGlXb8o4
	 PQ02j6yNMxoNN/0I4HV5WmNfj0HKuDi9CJ56igjWYUm7NxmyhoFtZA1VbnqJyR3VS3
	 1YhdtM//ykyi1UMVLoSBQ9QK3nqmXdv/F9/Yekh4pDCkIapYyQe4s4D+tqVu6dS96b
	 LPmYxe5tGYtp2t2sNxvTYpfq/rR5mZQHjA1o2w1+211OM17fSF1Hnhs8XiF7i+DGqc
	 zUKZa/l+lrsSQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3C963808236;
	Mon,  7 Dec 2026 11:50:06 +0000 (UTC)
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
Subject: Re: [PATCH net 0/2] tun, tap: fix use-after-free of the socket's file
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179664420565.3601518.17987004038519103005.git-patchwork-notify@kernel.org>
Date: Mon, 07 Dec 2026 11:50:05 +0000
References: <20261128174844.53113-1-juanagusnicco@gmail.com>
In-Reply-To: <20261128174844.53113-1-juanagusnicco@gmail.com>
To: Juan Agustin Niccolini <juanagusnicco@gmail.com>
Cc: willemdebruijn.kernel@gmail.com, jasowangio@gmail.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 simon.schippers@tu-dortmund.de, mst@redhat.com, dongli.zhang@oracle.com,
 ycheng@google.com, viro@ZenIV.linux.org.uk, skinsbursky@parallels.com,
 sri@us.ibm.com, arnd@arndb.de

Hello:

This series was applied to netdev/net.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Sat, 28 Nov 2026 12:48:42 -0500 you wrote:
> tun and tap store the opened file in a socket embedded in their own
> object, and never clear the pointer. A packet written to the fd keeps
> the socket alive, so the socket can outlive the file, and code that
> follows sk->sk_socket->file for a packet still in the stack after
> close() reads a freed struct file, a use-after-free.
> 
> With tun, an unprivileged user can reach this from a user namespace and
> turn it into an arbitrary kernel memory read via nfnetlink_queue, which
> reports the uid and gid it reads through the freed file's f_cred.
> 
> [...]

Here is the summary with links:
  - [net,1/2] tun: clear the socket file pointer on release to fix a struct file UAF
    https://git.kernel.org/netdev/net/c/14eed1b19c66
  - [net,2/2] tap: clear the socket file pointer on release to fix a struct file UAF
    https://git.kernel.org/netdev/net/c/602cf8a57e5b

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


