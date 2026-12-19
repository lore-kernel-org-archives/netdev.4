Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720454;
	b=CpJELUEodmmcG5XIyyngtBz1PI4B6TMAVq86InqXqaC8amc9u1nm+bzMGwktKdNUItG7
	 0lJcSDo2TWWkedccJ3ovVl270sSxcYpZq2ta3PmtSvZrBlIINr1q1rADMzBv9yQDqnU8W
	 Z4YB0S6+r2TeCWXJaKtmaQ+kDUjgrScrgbK4PMQLtLRb4RdfiyAfC0RNZQ7pYA390HEc0
	 QqtLWeNwErhF3cbCESGQJktBQhQ55Hti3uSCrwttYhy0WeR7ZI8NLWf0HsG3Dr6RWPgQB
	 TpPJ0015hKVx4fokJtcIZVC5uS4XYWJU6Kf1N2WqiIShN6WkU6SnjmVspQzpyHdM/Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720454;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=o/F7bfF7x8EdkjG7fNS84OGPdVXyOzqVrWEdQIL8MVs=;
	b=ETnDHdI/4I8yPu1uvCW56iUScXoJyGfDgTB05l498gjy7jbI9JA887KIzGkHQgVrMijI
	 4Rb9sqE12v8qmSZSJxgCqOPQgk2o1isQgJJRAD705AM9CD+nAWe1FprwAOkkGiqdVPe/l
	 bHhzppx7n5PMW3L/RN9UuFQshjJITRapdISnXv0wvErJjtuqwRu9+2X9xc0ZomXNpfpNi
	 DQ9jfdFPoQTjF4oLkQhAGiyHFG6AUE/W0V4TOmNXkeCS3zpY5aIcmpq1eQTv9Wo+kiHLl
	 xbo1PQbCrE0olF51/MR5HW5FVWFRyDZ8p9S7qstzi1yz8wCzHADtMSkgmXnKX+HfSnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X1gL1V3H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F71A606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 22:47:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X1gL1V3H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BFD31F000D9;
	Sat, 19 Dec 2026 22:47:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797720453;
	bh=o/F7bfF7x8EdkjG7fNS84OGPdVXyOzqVrWEdQIL8MVs=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=X1gL1V3HqVepJ1IGmXiiT244+CuPp8N/fUPThWz6qaJBQUfMoXbaLtOcfQEBCXgVq
	 S7GVK0O3myvfLKYxZEFG3Hcx3ez7OFvvMamsOf9G7A6fn7f/BaR1+DL0vZ25G2Noey
	 RzNR+xQ7R6o/aoT7A7+u9SOkecNEqT6uzGNPMaF4rBdB/jk1UDFa58iCUHx17VxiTZ
	 R3OzpmuHKMs2OfcwBfW7nFh8RjEpqcILP2lh8zAJCo3xHSH3FMtE2JpukmSgoRhXhC
	 +RkqvY+sCc53e728t/TjOjfmAcDp1E9u1YbfrtNwIdWV8MTWiAyCccm99fZAA3ni2u
	 336pROFotrqNQ==
Date: Sat, 19 Dec 2026 14:47:32 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: carina.deaconu@ens-lyon.fr
Cc: netdev@vger.kernel.org, thomas.begin@ens-lyon.fr, jhs@mojatatu.com,
 jiri@resnulli.us, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org
Subject: Re: [PATCH net-next v3] net/sched: fq_codel: choose random fat flow
 to drop from, if multiple are equal
Message-ID: <20261219144732.46f001e0@kernel.org>
In-Reply-To: <20261215165728.2151-1-carina.deaconu@ens-lyon.fr>
References: <20261215165728.2151-1-carina.deaconu@ens-lyon.fr>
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

On Tue, 15 Dec 2026 17:57:28 +0100 carina.deaconu@ens-lyon.fr wrote:
> Original bias: When the FQ Codel queue capacity is reached and we proceed
> in fq_codel_drop() to drop packets from the "fat flow" (the flow with
> the biggest size), if there are two or more equal "fat flows", we always
> drop from the first flow found (the flow with the lowest index).
> 
> Fix: When searching for the "fat flow", keep a candidate count and, if
> there is more than one candidate, choose a random one to drop from.

It'd be great to get more data about the impact of this bias 
in realistic setups. At a glance the original analysis was using
limit of 1 which is good for trivial testing but tells us little.

If we do see impact on realistic parameters we should probably explore
a cheaper way of adding noise to the selection than crypto-quality
get random ?

Since the current release is closing I need to drop this from PW
please wait until after Jan 4th with any posts of net-next material.
-- 
pw-bot: cr
