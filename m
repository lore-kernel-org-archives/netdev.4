Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698213;
	b=NkP8Yo5WKGdstviP9rU195O9oQ8VaS+rF70DvxKP09+9kvEsl/0RwQhF6t6/Kyq2MU2d
	 jn4+q/NYk2J90UCDbTQM6A0GKeYBm3BBQfQFEhQyneCFJ3F1WuBhYRJSuHylyKDusS7Xk
	 4MBmZvPWW4aq+OGS8qA03MydixJ9BQQkFPIY53dH/MWImGl6bwS7/+GjNCeT+LZ1XJZai
	 LiojwBHdXkYWJLrXk7+QAc5bObtwmNz7TKqzSMk85sVQPzY43KBdqk+wPFAZVUmrjvzsy
	 tpe0At3T2vYoPiwCbiqQ6M9RXzoqYDCLvdZITSa/2jW2BNQrwS4CpuBld6/taSmj/ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698213;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=BEeEpgrs4mlqqC9FLrzQk8W4ffNtHAu9OAOueXErHOo=;
	b=Fxp1epWfPGIvV5ChFRtixlAQNoU1UFmWKfWEomi2S6evp8kzAeNGUpB+klxc3Txp6Aub
	 tVRefoV/hh3rnsCU5LkBduk1VdNLMSthG6WKsnqeFkoE6FFRHgYuq8PQ+LGOSuvAiNi6/
	 Q/x5a+gEiCJ51BvTCgFbmQ2g15dBEBagh90N89CxL/t1gKIQmh9obDQJkywUiNf5HBR/j
	 voahA5PScoukG8VKYAeC2zQEusU3X8Wt8zShzeq3T9tXK8N6pfV+StchZ4DcPVEGAOJLw
	 QF9jOGGmatl4QV70o2DlSbIiSu8Dkef9gcxxWKG6HuQxQFM6RA4i2GDD5gqrzsk8jCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ECnOjmim;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C306606A32F
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 02:50:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ECnOjmim
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBF3A1F00A04;
	Tue,  8 Dec 2026 02:50:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796698212;
	bh=BEeEpgrs4mlqqC9FLrzQk8W4ffNtHAu9OAOueXErHOo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ECnOjmimUbuWrvOSd3BeQTEqFecd6uTnbb8j8YnLjupU21Kt0DM23j/J5MPigJeZw
	 ZfAyTqDb9lNGLXh7hvMacnYxAo22NBDCHYqOeSCjwWjqEyPwSq0X8/2E21oTRmkp1r
	 1L9XQOKZKkWpTZGi2xcA+FTVlcyM2AEVnvyk5KdeRBJUV9tlQGKJNawM6GqcFDjKFI
	 EW4pcQYdB2uadCoXDjvh9bwAcXbefu3XRSxOStDGT0c2VeysdkgIPp2/CUBSjwmnwM
	 PhM1Yk5psWoJ3gCEsQy1XJ0GwLV2NEil40a48AHVile0lQqMJRHzB4y/XZUfsgh6TJ
	 oRHvia1aM9YjQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3BE03924A6A;
	Tue,  8 Dec 2026 02:50:12 +0000 (UTC)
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
Subject: Re: [PATCH net] net: dsa: bcm_sf2: raise BCM4908 egress queue flow
 control thresholds
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179669821139.427128.1002090930587852917.git-patchwork-notify@kernel.org>
Date: Tue, 08 Dec 2026 02:50:11 +0000
References: <20261202095725.157121-1-kudzo51@gmail.com>
In-Reply-To: <20261202095725.157121-1-kudzo51@gmail.com>
To: Kordian Chmielewski <kudzo51@gmail.com>
Cc: netdev@vger.kernel.org, florian.fainelli@broadcom.com,
 f.fainelli@gmail.com, jonas.gorski@gmail.com, andrew@lunn.ch,
 olteanv@gmail.com, rafal@milecki.pl, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed,  2 Dec 2026 10:57:25 +0100 you wrote:
> bcm_sf2_port_setup() writes a pause threshold of 32 pages to
> CORE_TXQ_THD_PAUSE_QN_PORT(port). On the BCM4908 switch these registers
> of flow control page 0x0B hold per egress queue thresholds that all ports
> share, so the write for each user port lands on the queue with the same
> number. On a TP-Link Archer AX6000 v1, whose user ports are 0-3 and 7,
> the switch reads back 32 pages for queues 0-3 and 7, and queue 0 carries
> the traffic to the CPU. The frames that the CPU sends are accounted in
> another set of thresholds, page 0x0D, which the driver does not touch
> (pause thresholds of 199-255 pages there).
> 
> [...]

Here is the summary with links:
  - [net] net: dsa: bcm_sf2: raise BCM4908 egress queue flow control thresholds
    https://git.kernel.org/netdev/net-next/c/78e8eea860cc

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


