Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797693608;
	b=kg/+22Ammm02rI4DA6/p+p66UlB8MYPquMArVKrAZb58iNhn9pZmxbGcrtj9gz+v/rN1
	 w+ifQOTLcRbqhpA7EpodvOKVc4+7jfEDZTN7smTvGcuCN5q5VYIgyMWKEW4xTqbifujLB
	 YXs30PHRTIxwnC/HVCtRvMaxKd9UX85z7ahcFhQfibBrc8GZLSYcDMUfwJA9sPuykETYO
	 gHsPh3LxebSqfFD1zcSiOrATz89xSa3DAQ39LjCA1+5802AmNfG7pITzcvmWDQiKyYeuX
	 L5nrLkXvAe/OO6zRBUAWvmwSFN3KSUJggtqrAj6C+nM3nRvBRzshpmaYrJb3/HMvVSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797693608;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=jpL/wQO1kAGC3BEkXd1ujr8yxzndqK/NWLzv6zhtijQ=;
	b=VtfBR8cJi9fnqRqcEdBijhwsuXhAvoXOZaFr0BRnu772hXwPabxEN1G8fsqfVndFpCHM
	 5ikRsEtY2tvpfsuaz1d/8TbWvHgEkx+Jjvmq9+tou8e0xAfwjmXEVoaB4rRpvox1SlKTn
	 OzDIF28IRBTQl+clhrONCFMPDZdJhgtd5va6X29zFGQs9q+Q7ySmtIQHBFzXWn1mZS9Rn
	 qn7GF66G20GR2Sgt3B8CZB934PCui/5kq2slOVRg/amDNg0OvgYAyyXMUedZ4sZe0K5MS
	 RY0cdEwEV3HPUqPaYRyrLtJcwzs26Nql0eGIpzfhKkxcajL6MSquQkSuo/8PB3+/Rew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vn9Q71mq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D93E606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 15:20:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vn9Q71mq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95B741F000D9;
	Sat, 19 Dec 2026 15:20:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797693607;
	bh=jpL/wQO1kAGC3BEkXd1ujr8yxzndqK/NWLzv6zhtijQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Vn9Q71mqQdXDgkoP4fxFZerePmiwGjkj4qcZPjoAZywNg5yoTIpZH6FZjLTKaJcir
	 ayzlbdED+T5alR9deyGgPIxZf/iIt5c7N+aLarZjL9aj3gtzz3x0MTRmAU+UWUuLPb
	 HBcxVpWJOe1Nz6k+P/OVIw1Bj65fFF5Fi+Vf91OdcA3CCwBW0Crpi89zaF5DQfPBf4
	 0EBqhPzwaZ8FU7DMYexO3wrseWRdf8DnNoDqFPC5xaGTxznJynLwUYJBsUeXnB57NP
	 A7jOWhmpy4rWJQGGAg0QI6whX3315IaqpLEQFoOSzAWE6H8PjJd8W06YT+l1EyJpNf
	 +ZNb3Yeml7tPQ==
Date: Sat, 19 Dec 2026 07:20:06 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Paolo Abeni <pabeni@redhat.com>
Cc: Ren Wei <weir@nebusec.ai>, netdev@vger.kernel.org, dsahern@kernel.org,
 idosch@nvidia.com, davem@davemloft.net, edumazet@kernel.org,
 willemb@google.com, horms@kernel.org, vega@nebusec.ai, x24n8t@gmail.com
Subject: Re: [PATCH net 1/1] ipv6: validate prefix lengths in
 rtm_to_fib6_config()
Message-ID: <20261219072006.116a4691@kernel.org>
In-Reply-To: <a2ff251b-292b-4517-8203-c934b4c7ce7f@redhat.com>
References: <cover.1796818005.git.x24n8t@gmail.com>
	<8468be3cf8e303e39beda19b0f35e43aa40c8747.1796818005.git.x24n8t@gmail.com>
	<a2ff251b-292b-4517-8203-c934b4c7ce7f@redhat.com>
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

On Tue, 15 Dec 2026 09:48:34 +0100 Paolo Abeni wrote:
> > rtm_to_fib6_config() computes plen as (rtm->rtm_dst_len + 7) >> 3 and
> > (rtm->rtm_src_len + 7) >> 3 before validating prefix lengths. Because
> > rtm_ipv6_policy does not cap RTA_DST or RTA_SRC, an attacker-controlled
> > prefix length > 128 causes nla_memcpy() into the 16-byte struct
> > in6_addr fields (fc_dst and fc_src) to copy up to 32 bytes, triggering
> > a stack out-of-bounds write into adjacent fields of struct fib6_config.
> > In particular, rtm_src_len > 128 overwrites from fc_src into fc_prefsrc
> > regardless of whether CONFIG_IPV6_SUBTREES is enabled.
> > 
> > In addition, inet6_rtm_delroute() does not invoke
> > fib6_config_validate() at all. Reject rtm_dst_len > 128 and
> > rtm_src_len > 128 in rtm_to_fib6_config() before copying RTA_DST and
> > RTA_SRC. With this check in place, RTM_DELROUTE with a prefix length
> > over 128 returns -EINVAL early instead of -ESRCH, matching IPv4
> > rtm_to_fib_config().  
> 
> Please do not send reproducers directly to netdev.

We may want to discuss this sort of policy more between maintainers.
People started emailing us the repros off list which is super messy.
I think we can assume people are clever enough not to share exploits
for serious bugs?
