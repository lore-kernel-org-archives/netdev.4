Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897008;
	b=XZl64TNoyqQWOhK1E/gJXFjojAl37vzykyOwmQusUE/6BzFs2/440it2cwWAANu70bos
	 +Y6HzKqa0wqZ3AAWAbUKAZtPKMyHsAaw9CyE+sQIQA4cgi7rXeBp5e/wKzVqAR+eSP6zR
	 Inl9CfvdfT9hXlFR+X6Ketbb5l0DzQeRPJcte+liK7coHCfbFBDyYUCWScXq6k8wbkw68
	 8968v/ankIey7QZiV0QNS8Krn5JQ0ZWIr85uwkG9l+vhP+bkN1h5l2OHZN7sXvcoTipp5
	 oGYmZbh/8v2uDkEgiuFQ/C/Tg/zk2VR7N/dBzCg9IbgstpV1VPiUWqGERCEqw/c/sGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897008;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ad+Ry4uOiy57zglYLnrCF7TDhUhBSXgNfXQXJTi7lsg=;
	b=xH5oHmVlypw+fs7BTK22UTJN3/UsF0C3BLZOYlG6EVe7eCb/kV8UlajEf1eJGhM+Jove
	 msB2HwrHwhs+K1m8o0FQJqt2s1C/Co02ec10sccm+qsOrvhn3ANYAGXgauuwbDnMvthHr
	 TCO/PqXphRR4oMMz4xdUeNJK32WM3ODLxLF+hxcGhPI/FkQEBlafWFnfUC3FO6mix/UMk
	 nqW+r/Prr4M5zhPpP/K2Xqtpn2vAuTXgeeI2auy+CcpRnVwU3sy7Gjc/SatyHCba1bQJ2
	 fSMfwfQ4NvbxVQoXsj8+xdos5dL63XAvtTzSLkzgPXlsUxfzPIxedHVVy/LPxp4N3Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZVhuGkdR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8C0E606A6B3
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 10:03:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZVhuGkdR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1904D1F00936;
	Thu, 10 Dec 2026 10:03:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796897007;
	bh=ad+Ry4uOiy57zglYLnrCF7TDhUhBSXgNfXQXJTi7lsg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ZVhuGkdRYRlm7Mx6zsOEzXNWOlE329Mnomd6lR1XqRPzxn+sX44k3vbCfhtLZCXZ5
	 46hJTpMNtxQt93q4jYT6UViKjGcrVS8FglmhmRIBMsybimbZn9IDDdbmXKSFzeFJFK
	 4vA58LTncAOlNz7Tt+5qD4FY4qcMoF4BSrSj1XhyG1LQwnRE91VIlKdy8ZzK5SNVYD
	 XlmROYPhCllrXb/6ctaQosKgDsJAea09OJmYYG3Kyfh3nei62W/wBfjy9+uU/ca+CI
	 3YjatLjGm/B5CHGndmE8SwCDnpgxMqvwtVZlWNVkOQefbjiCsCWohd0vUZcRmjz6Ls
	 YvbeqhP2W2/ZQ==
Subject: Re: [PATCH net] udp: avoid creating duplicate reuseport groups
From: netdev-bot+sashiko@kernel.org
To: ahacigu.linux@gmail.com
Cc: willemdebruijn.kernel@gmail.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, fred.cc@alibaba-inc.com,
 cambda@linux.alibaba.com, lulie@linux.alibaba.com,
 yubing.qiuyubing@alibaba-inc.com, netdev@vger.kernel.org
Date: Thu, 10 Dec 2026 10:03:26 +0000
Message-ID: <179689700660.3148.13588326488873993285@kernel.org>
In-Reply-To: <20261207220307.67956-1-ahacigu.linux@gmail.com>
References: <20261207220307.67956-1-ahacigu.linux@gmail.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The Fixes: tag and the commit message tie the duplicate-
  reuseport-group bug only to udp_lib_hash4() (78c91ae2c6de, v6.13), but…

--

udp: avoid creating duplicate reuseport groups

This patch changes udp_reuseport_add_sock() so that, when several bound
sockets match, it prefers one that already belongs to a reuseport group.
Before, it used the first match. This stops a socket that was detached
from its group on connect() from starting a second group that takes all
unconnected traffic away from the existing one.

> When a UDP socket bound to a specific address connects,
> udp_lib_hash4() calls reuseport_detach_sock(), removing it from its
> reuseport group. The socket remains in the port hash chain, though.

[ ... ]

> Fixes: 78c91ae2c6de ("ipv4/udp: Add 4-tuple hash for connected socket")

[Severity: Medium]
Is udp_lib_hash4() the only way to reach this state? An older path seems
to leave a socket in the same condition: sk_reuseport set, still in the
port hash, and no sk_reuseport_cb.

Since e32ea7e74727 ("soreuseport: fast reuseport UDP socket selection"),
udp_lib_rehash() detaches any socket that has a reuseport group:

net/ipv4/udp.c:udp_lib_rehash() {
    ...
		if (hslot2 != nhslot2 ||
		    rcu_access_pointer(sk->sk_reuseport_cb)) {
			/* we must lock primary chain too */
			spin_lock_bh(&hslot->lock);
			if (rcu_access_pointer(sk->sk_reuseport_cb))
				reuseport_detach_sock(sk);
    ...
}

__ip4_datagram_connect() calls rehash when the socket was bound to the
wildcard address:

net/ipv4/datagram.c:__ip4_datagram_connect() {
    ...
	if (!inet->inet_rcv_saddr) {
		WRITE_ONCE(inet->inet_rcv_saddr, fl4->saddr);
		if (sk->sk_prot->rehash)
			sk->sk_prot->rehash(sk);
	}
    ...
}

IPv6 does the same through ip6_datagram_connect().

Here is one possible sequence that does not involve hash4:

  group G is bound to 10.0.0.1:P with SO_REUSEPORT

  socket X binds 0.0.0.0:P with SO_REUSEPORT and the same uid
    (udp_lib_lport_inuse() allows this because
     inet_rcv_saddr_equal(..., false) does not match G's members)

  X calls connect(), and its rcv_saddr becomes 10.0.0.1
    __ip4_datagram_connect()->udp_lib_rehash()->reuseport_detach_sock()

  X stays in the primary port hslot ahead of G's members, since
  udp_lib_get_port() inserts with sk_add_node_rcu()

  socket Y binds 10.0.0.1:P
    the old udp_reuseport_add_sock() picks X first
    reuseport_add_sock(Y, X)->reuseport_alloc(X) creates group {X, Y}

Y sits at the head of hslot2. In udp4_lib_lookup2() it wins reuseport
selection. Because has_conns is 0 for the new group, Y is returned
immediately, and G gets no unconnected traffic.

That is the symptom described in the commit message. It can happen on
kernels that predate 78c91ae2c6de (v6.13).

The new code checks sk_reuseport_cb rather than hash4 state, so it also
fixes this case. With only the 78c91ae2c6de tag, though, stable trees
older than v6.13 (6.12, 6.6, 6.1, 5.15, ...) won't pick up the fix
through the Fixes: tag.

Could the commit message mention the udp_lib_rehash() detach path? And
could the Fixes: tag point at e32ea7e74727, or could a second Fixes: tag
be added?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207220307.67956-1-ahacigu.linux%40gmail.com
