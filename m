Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798592749;
	b=2vAUGg48SkQCaggqeXNbQWoNzVD6WCIFNztmf7WYJnZILiaY4rfVSgfHO3G0zM3tM1iF
	 sSDMu8UV59woPHDJi+trM/k/KreR9dP2j89nvIeB8oL6775Q3+Av0QeBszIyhrjMxk/cq
	 vpKydeMlB3m8TYyi8IcDWac8l8StWMBUGmtFlzSEqxjdD2200ORU1OsMUWqKyAEmNzqhS
	 LLZyV4UobZ06QhK6uTLgcFrvGGvn0RltANmBZ4coME9318+6H4IV93H96mC4TV2IVo2P4
	 XvkyCpr0KNdeQ3xofQnnXSd4O1Uh++6FvdhfpniWw3kDk9kXYg8L9jBsKYAawABie+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798592749;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ME1u5GINvHNKNx6v+vJHqjt2djXv7BRDGqJtWu1I1ag=;
	b=URUxVlLs/stkSu1zDBBmH8evwkir9rF/5YMtrm8ezKtKMaZmlaUnM7nJMMJxkVoWD3Ed
	 vLCNzD8xvB36OQs/XKDybV/l2xj+itHT275SEJYti24N+zRQlGUfNOPlCmTDgG/7D0gkN
	 eImYy6TetjI7WepbQw21XG4UP2xZOWdjKGC2yk/1KuMRftEJMEHsUEGH+PlitaUCjIylS
	 piatt8iOE475m7sW/pP7+23AxPuvRzdw2TmVZL1wtdBcKDtJgEB58QolRCF91+0k0zAvE
	 p7j5HBheZpe0FUfr+Yr3FaRWwdCWPGaxqw2OQk8e+0zfSSqtrBi88LDKDqqYdpT3Pdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ITiCszM+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D2AE606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 01:05:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ITiCszM+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1FCD1F000DA;
	Wed, 30 Dec 2026 01:05:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798592749;
	bh=ME1u5GINvHNKNx6v+vJHqjt2djXv7BRDGqJtWu1I1ag=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ITiCszM+sGZCN4R0jtuHheJcXa/4KoLueGrH3E3xv79mTq57PHJW4PXhhtMuvCblJ
	 X+drDW7UlNDiErJ817Ce1kYtTvdoW1O3FHYgALB57W9ui6BVMTqIem4HiJZbEzRZX6
	 FGeveNwHZm4WTXcgLGOaxrlKoICi3/dA4gXz52h1q/t8I+GHoclGcnfme4uyzdOc4b
	 cjIhHn27QPC5e1dpQG3bFsD8U3VY7OyVdAayD8SivUicqwytNLqEWa4oTFD8AmEcJ3
	 PPsLnDifj7zVqh4nm7gcKZYdMNS1oxq5iPMkUvLCAnn8Syc2YtScmpryvD61zbedSW
	 +Z3U3A/V4Ww1g==
Date: Tue, 29 Dec 2026 17:05:48 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Quan Sun <m202672221@hust.edu.cn>
Cc: netdev@vger.kernel.org, sashal@kernel.org, richardcochran@gmail.com,
 horatiu.vultur@microchip.com, daniel.machon@microchip.com,
 UNGLinuxDriver@microchip.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, pabeni@redhat.com, Lei Guo <M202572300@hust.edu.cn>
Subject: Re: [PATCH] net: lan966x: fix ptp_skbs double decrement on a stale
 TX skb
Message-ID: <20261229170548.1b05fc97@kernel.org>
In-Reply-To: <20261221093024.3047258-1-m202672221@hust.edu.cn>
References: <20261221093024.3047258-1-m202672221@hust.edu.cn>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 21 Dec 2026 17:30:24 +0800 Quan Sun wrote:
> lan966x_ptp_txtstamp_old_release() reclaims the slot of skbs that have
> been queued for more than LAN966X_PTP_TIMEOUT, and it runs under
> port->tx_skbs.lock only, before lan966x_ptp_txtstamp_request() takes
> lan966x->ptp_ts_id_lock.

You have to respond to the bots.
Look like Sashiko is not convinced the fix is sufficient so please
address that and resend. Please read up on the process cause your
posting is missing a few simple tines.
-- 
pw-bot: cr
