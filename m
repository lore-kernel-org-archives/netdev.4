Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582009;
	b=asrrwEYdyGtz8RCpT6BmA36NLcHCO0vPk4WBj/O1i7SbLnk5bMkeGArMvomqPkTUvyH4
	 lGtgrtCqvhnRmGd2oHK4d7WaA8Gnho+JIblP0ne1QJHEU+xcUpKnOVxVYxauHHFBx4KW8
	 CeDFEHq7v1aHh/jq3sTjjgqc/kVjJidg0eG9r+PYfF5KHEZj5gqbh/l6PZlWc5LfKPLrS
	 NfH1SyrYx2BsDkjXAXqs5jkCCEskmcSm5G5SBcC/hjw85Vm6Jzgzb/5ndpBpyrIuPDXbx
	 blH2Yrd0pQtoQWTG2I7MGDyt8S2XkeANpmNedDnW51lrs48j8YxPYGB7cz81Shv3itw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582009;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=093kWle10Tx3Vn+QnU/jU8tuCQ3t46OKEE22NYpzRjk=;
	b=OOqH83EuTg/2+FLK1uLuCxd6+jSTlj0hDPV7T1Q8B9oaB231/lLeKlNEACawiKAMgquL
	 Vpa6gVxyn8wgNZVHLwuxX4f5DzF+nnd2Yiu6Xhr96KcczhN5co88J63nYPzRPJ711Z4CH
	 3x/btc/nOhHyQ5D+pTTitlkqTGr+AAxijNn7WiiopwjCxPqTg8zsLhnUNlnw78JeRuW0c
	 0p0y7ooP76jVbQROxHYE1Gq8P975DLhjJ6urEyqwBCDRC+OoyDUSnmUv79DO60PewPYm5
	 QjjO/L0SWV7oVrdGTNpPdwhMu82rB558dZtGZ+rvTgLwitIl5s4BuDmekgbIXkAMbgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K8xSjoDz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 268AA606A33F;
	Fri, 18 Dec 2026 08:20:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K8xSjoDz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B86D61F000DA;
	Fri, 18 Dec 2026 08:20:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797582008;
	bh=093kWle10Tx3Vn+QnU/jU8tuCQ3t46OKEE22NYpzRjk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=K8xSjoDzX8vIyzeqgORMJ/iQWBOjYuwdxNJZKP0E4f71jfL8e/pIDAiHqt23FfSGX
	 f4bDp6XScEH/F6+qNmGWtZprrUOveJOSAcR09s5V0GhkMeRIQ4tWspUlLfbsszUTLb
	 O5wf+D0iRl5V5xso7CsFVCFHokU2l7VDIj0YtpGEt5oGrUKJDFgsxCjIgOcrwbLAWI
	 /JHnr02s8uo6464prsXZAs/A/kAceokU/yZT5suWVjzCC4oglP3BHriItjLQs/CpB5
	 nVDCRopGQEagGiI4edurA4A62caQ+brCvBTda7Zf3nEsufv0/1WK8OEuVaPWLwf/cf
	 R9VZtcFx+yqCQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACDB2380823D;
	Fri, 18 Dec 2026 08:20:08 +0000 (UTC)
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
Subject: Re: [PATCH ipsec v2] xfrm: iptfs: restart the seq read at 0 in
 __input_process_payload()
From: patchwork-bot+ipsec@kernel.org
Message-Id: 
 <179758200724.993820.7482242444033549873.git-patchwork-notify@kernel.org>
Date: Fri, 18 Dec 2026 08:20:07 +0000
References: <20261211131737.729870-1-da@citrus-it.co.uk>
In-Reply-To: <20261211131737.729870-1-da@citrus-it.co.uk>
To: Duncan Austin <da@citrus-it.co.uk>
Cc: steffen.klassert@secunet.com, herbert@gondor.apana.org.au,
 davem@davemloft.net, chopps@labn.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, netdev@vger.kernel.org,
 ipsec@lists.linux.dev

Hello:

This patch was applied to klassert/ipsec.git (master)
by Steffen Klassert <steffen.klassert@secunet.com>:

On Fri, 11 Dec 2026 13:17:37 +0000 you wrote:
> When __input_process_payload() finds that the seq read has stepped
> past the start of its data (skbseq->stepped_offset), it restarts it
> with skb_prepare_seq_read(save, data, tail, skbseq). skb_seq_read()
> adds that start offset to every offset it is given, but the code that
> follows keeps passing absolute offsets (data). The next reads therefore
> go to about twice the intended offset. Past the end of the packet,
> iptfs_pskb_extract_seq() or iptfs_pskb_add_frags() fails
> (XfrmInError), the next header read fails (XfrmInBufferError), and the
> rest of the outer packet is dropped; still inside it, the wrong bytes
> would be copied into the inner packet.
> 
> [...]

Here is the summary with links:
  - [v2] xfrm: iptfs: restart the seq read at 0 in __input_process_payload()
    https://git.kernel.org/klassert/ipsec/c/5d300bc352bc

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


