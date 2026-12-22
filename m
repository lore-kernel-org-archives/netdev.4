Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983407;
	b=QP6/qcWNKi4It8PJ9ihITeYIR/sDz/73rk5zneT+2dEuIxvlnM/Pjp8e2LEgBRTJfELj
	 ND6wKO3xjK1cVugP1YUAuXy1LWFDW+jTwvaGjDJexP0v/TB4h1vZez0MHF65FijrMFU1C
	 9CA4C/vX90v1YvtpYv8TN0uBPjXzSe0ScixDAcAmHpkLSH1vnTsq50x+vGvV7pZCsvOb8
	 D+kyoz5AVr2RGjzAesWz4VOliKqEafl1lvdjLvqjAteIoTeVI6+cgAPg9YiCLbpd0tjWL
	 Y68ce54ql8T1ye7MtCtKgrQRBF5z3MbMKOhR0wszwwUmFB3uY1pt0jPmNLAuEpD0L3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983407;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=dv3HMd4kMR9EsQURBo0omJsHdjBhTCcyXSo5GgIv2ks=;
	b=rrFIOnCDdhJYEXiWooTYAwPiKxO7h1wlPbdJanCsFIt9Qjcnjiyi1eAhSOJiZCoeUUmB
	 /x2V1338WqJp9Jb1C7AvUZwK9JDOFPJdcWlVPQ6QpPWA6OXzsrQs1CvS8ikCxkklE+OHv
	 kMbxOC6N3+rev7EfkdDXJ0+nl5xkL4TRvtm6ARycbm+YWe11QxQH171RPDpLhZd+n/6CR
	 gJAuEwwEPZNmTnuHTss3DcEWQu1OQVVRCNmJVy2mQIsKRNDebzzlxf0qIhc5Xdc69nC+Y
	 Q1ERhwWEHNgqqdKHkZfew0IK6vUstGBxOKr7WLv+sbVXwFR93apsY9egh3YB9m5xuHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P8uDxd52;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ACA7606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 23:50:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P8uDxd52
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0100D1F000DA;
	Tue, 22 Dec 2026 23:50:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797983407;
	bh=dv3HMd4kMR9EsQURBo0omJsHdjBhTCcyXSo5GgIv2ks=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=P8uDxd52f9PiIJ++CFX4/GiPYkzG1bJ0Sas4fEvxVRTqp/BlFjPN/4bTwXf8sWDCD
	 J8MjebTvNB2QSFh1lVyYSboJ7FAedrvF1307tUwsiEhDnjK3aF33uVIUzUpsSeLtkJ
	 texzhsKD5m5giNlHnXp4WR5S+JCdTmU+3imvGoprdloHSuIxKCqpeGfZ44Ve5hBH1O
	 2h+oYhZZzfO/iDFmnYf9bdC+004hkA0potG/QZWNfVhoP0ef65aX7fdX/cljYqSRH6
	 U9NfCKOilJm/QYAvXSZKlqvaZ53QE0sfQpmRfOo2S1SdbgG8PNl/4/5xHnPxqz6EHt
	 p0NfmW3Kr6KlQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9D883808236;
	Tue, 22 Dec 2026 23:50:06 +0000 (UTC)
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
Subject: Re: [PATCH net] tcp: roccet: do not grow cwnd when entering RTT probe
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179798340575.1351173.5966296671638682802.git-patchwork-notify@kernel.org>
Date: Tue, 22 Dec 2026 23:50:05 +0000
References: <20261217093819.667451-1-zhangminghui01@kylinos.cn>
In-Reply-To: <20261217093819.667451-1-zhangminghui01@kylinos.cn>
To: Minghui Zhang <zhangminghui01@kylinos.cn>
Cc: netdev@vger.kernel.org, edumazet@kernel.org, ncardwell@google.com,
 kuniyu@google.com, davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, t.fuechsel@gmx.de,
 lukas.prause@ikt.uni-hannover.de

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Thu, 17 Dec 2026 17:38:19 +0800 you wrote:
> roccet_enter_min_rtt_probe() sets probe_cwnd to max(cwnd / 2,
> TCP_INIT_CWND) or max(cwnd / 3, TCP_INIT_CWND). cwnd can drop below
> TCP_INIT_CWND after loss or ECN. Then the probe raises cwnd to 10.
> For example, cwnd = 5 becomes 10, so the probe sends more than
> before. With the larger window, the new min RTT can be larger and
> srRTT smaller.
> 
> [...]

Here is the summary with links:
  - [net] tcp: roccet: do not grow cwnd when entering RTT probe
    https://git.kernel.org/netdev/net/c/e3450d315362

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


