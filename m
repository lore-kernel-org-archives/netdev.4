Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798501663;
	b=mh4zEEcKKpdxqWLp+o0UJQVXUJRYgQO6oI8aVz8QYG9w4B+hUoq0nzerDmsJIdJnE5jD
	 SpNeJ9A/e+ZeEw7VWKZ9GF2Ri5TNTh4qVaOa13QSQXF7f477mqd6ZthA/iQwoYZb6Ifk8
	 /j1yLxnl2d7ebu9VGuFvjhkx90CWOkz2BlJ4c6uoFX6L/JaY13CS+FCuYqd7UKuEeEPqa
	 si+u5Hdk/2kzFpjt8RTlBabLMSNkxPUseur5eakCoyPG4rDtqzwEqOG4LMEoENn3Qe50O
	 /abMDxQ5NhDN60Dv4ALhqtLIFSKV3GBvh40AHnbQCZdMEEiiRMlezWh3z3Zl6PyCBvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798501663;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2HsqwYfe2KmdaDREeBW6LLT750nWXsK4avpuus8nZUk=;
	b=j6Nchtxm94mQ9xL1eeCmDON+ltsjuDYgfSuBiQp1rkcO+47XNMCv7vJ95bDaeSWLDY4H
	 q9syrphrPQrS0QgQUEL/kbKAnB5IxRdWzEKc2cllNVQf41IRGx3VTRuMZZEa8TlLouQyH
	 zXkuQhbDDHkGYj7RN9Jx6FNcPexcYvPdcmsmJq72AOXsDcV6p13mLgJ+6xM4E9YtldwsH
	 udaLGhGXbIM5/gUjmP7R60xARnze85HBFvKiY4GG8F9CtFwV9bvh94G4T2gvsyTm+TqTa
	 +LqYZLXk3Db46ao1SB8mF8gf3dZ5cwiq8enA0Dvq9+AiDY3QgY75BG4wvVnySSgxD8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qe5pF97u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 699BA606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 23:47:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qe5pF97u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACEA11F000D9;
	Mon, 28 Dec 2026 23:47:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798501663;
	bh=2HsqwYfe2KmdaDREeBW6LLT750nWXsK4avpuus8nZUk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Qe5pF97u8iWQjsTHqhTgJepqrF9FaH2i6rE4D50feTI7IEZSXsCIUCbUl/h7cgZnR
	 Ie0Xft8zYLGJxvFDKaATG5eNMsYT6JmTLk7tLQw3ez7KiTZnBfKR/FImaHSDds8Tp9
	 3K1N07RSidl9ys7F8y5puWE/W55Cs79DsTiuG9s6OFCg17SespkL1jXCd9GVHZUlci
	 wl44XpdmyN2Xv5dJDl1fUKi1cQYvM0LRl3D8Jlg81aLd4ZwJHNOYs5fddEP1V2n0Gg
	 HqcEXIc3atrvAEGIf3KOMuNlTmgCb4ycqHvpT1rT3ADYUKd0VzRL+KZwSH7N/Dx85s
	 WgIdMyrGjwVXQ==
Date: Mon, 28 Dec 2026 15:47:42 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: zhuorao yang <alex000young@gmail.com>
Cc: Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn
 <willemb@google.com>, Simon Horman <horms@kernel.org>,
 netdev@vger.kernel.org
Subject: Re: [PATCH net v2] net/sched: cls_u32: balance hnode reference in
 u32_change
Message-ID: <20261228154742.0c13c874@kernel.org>
In-Reply-To: <35c80f3904444a06a38170d715c25878@kernelpatch.local>
References: <35c80f3904444a06a38170d715c25878@kernelpatch.local>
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

On Tue, 15 Dec 2026 01:58:44 +0000 zhuorao yang wrote:
> From e8b3b2cb7b9bc7c3fab6bc112354327d394a9807 Mon Sep 17 00:00:00 2001
> From: zhuorao yang <alex000young@gmail.com>
> Date: Mon, 7 Dec 2026 10:33:49 +0800
> Subject: [PATCH net v2] net/sched: cls_u32: balance hnode reference in u32_change

Posting seems to include duplicated email headers?

> u32_change() may drop RTNL while loading an action module. A non-root
> hash node can then be removed by a concurrent RTM_DELTFILTER, leaving
> the error cleanup with a stale pointer. Pin non-root hash nodes before
> any path that jumps to erridr, and drop the pin on both success and
> failure. Root hash nodes remain protected by their owning tcf_proto and
> cannot be removed through u32_delete().

Please refute or address the AI feedback withing a day or two.

looks like at least a commit message update will be needed here
-- 
pw-bot: cr
