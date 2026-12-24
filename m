Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798098734;
	b=u7hJBOkF3uL4iQsvcIU0WQuH68qLAVVFqV+6KuUVdoOQfchFrllZx/XiRgynG6DXojUU
	 g3C/U17H8HWceC0//1E4gSMhsFF7j23ZEe9B4EIEtsN5oy1WUmLzg7Bu5PeBVpGmCZs+8
	 16++1Q3LtZGVkjY3bNsDrTsKLbH1FGGFmtoc3biwDGOVD1aC9ag7wytcRNbHJiQq2oZ9q
	 50bZsAoURvTZAowlMoe8WtvfZwanpvIJnfosWPMx+qRTJGoCqee2meOanSuQjOc+3kY2U
	 lR0jFZVsIje8nfa73molrs5ZD3izcspy5/S2r6hxYQzafsPuLVwU1dIMblkHjeftR8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798098734;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=0alzm0D14eouUSK2y0z3zw3636108HARP7sXHb+96NU=;
	b=fsiIyCovU4E/heGJa2YmUtS7ieHmQvOJnbS1vOwEQqYT5XXTkqKq7SfMJmk7DuAgI/Wg
	 3e+ARwHm3nkCWtrndGrFFQt6n5upz7lQ5ro3CNa6NGuiZrwzt1EeygE6Ta+/upw3cY9yg
	 +0JBj79LKF+V8r9z6axuJ5wwMhYXRr3MKMyiL1M6bKM1PRsplBmQD5mg7Ey1A/oemNeMG
	 ZGzO2/RltqFNMhCwFQQ7+nsIcnZ4uGftAawCOg31Vw6cdPoHHRCRu6I99df3/Y4xN73Za
	 xVcMVOU8bUIcag2JJuw5Bif0oXOZHHhOg12bLaHNu/bIz6k0b8HfQm4LrFhMqOhF7aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lXzUyG8n;
	arc=none smtp.remote-ip=95.215.58.102
Received: from out-102.mta1.migadu.com (out-102.mta1.migadu.com [95.215.58.102])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C96E9606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 07:52:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C96E9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lXzUyG8n
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=8L8AV+fE46x0wn06Iook4TOsLy0JJ29HoWDx9S9JpVE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798098730; v=1; x=1798703530;
 b=lXzUyG8nyhSyoEubcFDj+TuWHLf413X0KJh5Pdb9CWj2qYD368PNCmmzWK5YRN98XaTYHX58
 FU3nB5KPLEpe60RqzFhIMgmt3KXEZy42dDIbf8tWjKGF9QXW3jGBm3K7uw/XcAcVOQQNsaIMw7a
 Le4a3edjQVye2g/TjYyCuz3Y=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9970cf9d233e5a80;
	Thu, 24 Dec 2026 07:52:09 +0000
X-Mizu-Trace-ID: 9970cf9d233e5a80
X-Migadu-Flow: FLOW_OUT
Message-ID: <0a6b2bdb-0b5d-4979-8d9b-c4a29708a787@linux.dev>
Date: Thu, 24 Dec 2026 16:51:59 +0900
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2] ipv6: ip6mr: remove redundant SOCK_RCU_FREE in
 ip6mr_sk_init()
To: Zizhen Liu <pointerliu@126.com>
Cc: Simon Horman <horms@kernel.org>, Kirill Tkhai <tkhai@ya.ru>,
 netdev@vger.kernel.org, David Ahern <dsahern@kernel.org>,
 Ido Schimmel <idosch@nvidia.com>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>
References: <20261224011540.1569653-1-pointerliu@126.com>
From: Xuanqiang Luo <xuanqiang.luo@linux.dev>
In-Reply-To: <20261224011540.1569653-1-pointerliu@126.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 2026/12/24 at 10:15 Zizhen Liu wrote:
> Updates to sk->sk_flags via sock_set_flag() / sock_reset_flag() use
> non-atomic __set_bit() / __clear_bit() operations and must be serialized
> under lock_sock(sk).
> 
> Currently, ipv6_setsockopt() dispatches ip6_mroute_setsockopt(MRT6_INIT)
> before acquiring lock_sock(sk), and ip6mr_sk_init() calls
> sock_set_flag(sk, SOCK_RCU_FREE) under rtnl_lock() and mrt_lock without
> holding lock_sock(sk). Although raw_hash_sk() already sets SOCK_RCU_FREE
> at socket creation since commit 0daf07e527095 ("raw: convert raw sockets
> to RCU"), the unlocked __set_bit() in ip6mr_sk_init() still performs a
> non-atomic read-modify-write on sk->sk_flags. Concurrent setsockopt()
> calls that hold lock_sock(sk) (such as SO_TIMESTAMPNS, which sets
> SOCK_RCVTSTAMPNS and SOCK_TIMESTAMP before calling net_enable_timestamp())
> can therefore have their newly set sk_flags bits overwritten, losing
> socket timestamp flags and leaving netstamp_needed_key imbalanced when
> __sk_destruct() later skips net_disable_timestamp().
> 
> Remove the redundant sock_set_flag(sk, SOCK_RCU_FREE) call.
> 
> Discovered by an LLM-driven Linux kernel vulnerability discovery tool
> developed for academic research, and verified before and after the fix
> in QEMU on mainline v7.4-rc6 (concurrent MRT6_INIT and SO_TIMESTAMPNS
> reproduced lost SOCK_RCVTSTAMPNS and SOCK_TIMESTAMP bits within 8
> iterations before the fix vs 0 losses in 16,384 iterations after).
> 
> Fixes: a366e300ae9f ("ip6mr: remove synchronize_rcu() in favor of SOCK_RCU_FREE")
> Cc: stable@vger.kernel.org # v6.0+
> Suggested-by: Ido Schimmel <idosch@nvidia.com>
> Signed-off-by: Zizhen Liu <pointerliu@126.com>
Reviewed-by: Xuanqiang Luo <luoxuanqiang@kylinos.cn>

Thanks!
Xuanqiang
