Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028829;
	b=ljD8ji06pL/SbCkUBX/COyhFkQJ0CCpVCW3DTQKzUVN1vPjrdaZYdcTcFlqSS42byi7k
	 Fw8N8BTvbVgS3H0w3skYYtVTbvX7a/K43C2cX3IJ3NyIwhVCRjQfuNAr7iK9Y18c1dpeb
	 7bKd9io+/4EbhrBPh1VDaSxObf0tEzS7r7pjNzupXYC9e3q8troyZWFfJISvD6wJj6/nS
	 a2kTiUSrOBiI7fbZgbGrzh8mtBiSbIAuFRg65AoiiYzZnDno0+PgxqBQ20tOL/ehu/VKe
	 Cp1Pslh3l3vMUSYWw19Sg0a+F4QEsQsMhCABmf/SsIYpzLi5AfVLXQpwI1RTvroQemQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028829;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=rHndUPDKUBuhfKB0QwHVHILJWw/6Jblw8CDGaf//cIc=;
	b=ZBPqKVwvnLidX+m2Z3l2JeCj8CDVDWWSznE/+ZN5Kf/OfyjUYb6w5yCVY5BnnXqB+RF3
	 PTNaGtgJ7oOd3QiskghzCqZF+DUv5aT4Z318GoVPspUqItmejVGDmd1rsv8UCOKJ0BD42
	 oIYYUix7EY3LZdn78GZyKltSd48o5qBBltV+/JDGTpNAaytp6/Uj85MUh/3UpwyN/h+mX
	 3JX/vukugIvonLU7e7M/uW0RQSu9N4Sya6pJqAxuFDj25JRqcuHacy+62LxcSj6LRa3mu
	 O6QKexwqPNEagKpOqtVvSYN0Xg1YPIGrnboOfRNXBCw0M28nGdpQxbprYErZZkhvC4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="G/qMin8i";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95038606A337
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 12:27:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G/qMin8i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FCB81F000DE;
	Wed, 23 Dec 2026 12:27:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798028829;
	bh=rHndUPDKUBuhfKB0QwHVHILJWw/6Jblw8CDGaf//cIc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=G/qMin8iK+dqPoXZJqc3fR0xlmmGFBQbWTkx3nFx9fAkkue2R1/LZPTcyO3toJ1Qu
	 xoSStsmnRSuadrvI/TPOahKmuUZ0783NCvDKkmZA+MoVSXKGjemDRyeOLOhoGJ9TgP
	 UZyb4bfD4vl2rgvfevlQhMHq0A8Lbfh/O2XP7Ji0IAXGfo2dVRLsVnZM/BXLNSHkaY
	 ys7BMIhbw+PZSqfFXf2iDDDJ11TjWBIL8Shy4AW+7lHK3YnKLuFqgY40rrhbomrcsh
	 c7N0mfzXLQkb+EeJNu8fcUEaXRKYGxPd0cw7N0YY38480PUQpOYoCT4Xen/z/a6chh
	 UJFSICE62AzHA==
Subject: Re: [PATCH net] tcp: fix nasty UAF when listen() fails on a
 previously connected socket
From: netdev-bot+sashiko@kernel.org
To: juanagusnicco@gmail.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, ncardwell@google.com, kuniyu@google.com,
 willemb@google.com, horms@kernel.org, dtatulea@nvidia.com,
 netdev@vger.kernel.org
Date: Wed, 23 Dec 2026 12:27:08 +0000
Message-ID: <179802882815.179043.10484280577660925498@kernel.org>
In-Reply-To: <20261219162112.25733-1-juanagusnicco@gmail.com>
References: <20261219162112.25733-1-juanagusnicco@gmail.com>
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

- [Medium] The stable annotation and commit message leave out a
  prerequisite that the fix depends on.

--

tcp: fix nasty UAF when listen() fails on a previously connected socket

This patch adds a check to inet_csk_listen_start(). If unhashed_state
shows the socket was previously in ehash as a non-listener, listen() now
fails before TCP_LISTEN is set. This closes the window where tcp_v4_rcv()
and tcp_v6_rcv() could treat a formerly connected socket as a listener.
The patch also records unhashed_state in __inet_hash_connect() when the
bind2 bucket allocation fails.

> The check relies on unhashed_state, which inet_unhash() records when a
> socket leaves ehash. __inet_hash_connect() also takes a socket out of
> ehash, when it cannot allocate a bind2 bucket, without recording it, so
> record it there too.
>
> Fixes: e994b2f0fb92 ("tcp: do not lock listener to process SYN packets")
> Cc: <stable@vger.kernel.org> # 8cc3aef0cb19: tcp: Do not allow buggy transitions between ehash and lhash2.

[Severity: Medium]
Should the stable prerequisite list also include commit 404381b4f105
("tcp: Set unhashed_state in inet_twsk_hashdance_schedule().")?

In this tree, the new check depends on a third place that writes
unhashed_state:

net/ipv4/inet_timewait_sock.c:inet_twsk_hashdance_schedule() {
    ...
	icsk->unhashed_state = sk->sk_state;
    ...
}

That line was added by 404381b4f105. That commit has Fixes: 8cc3aef0cb19
but no Cc: stable tag, and it is not part of 8cc3aef0cb19.

Without that line, inet_twsk_hashdance_schedule() takes the socket out of
ehash when it goes through tcp_time_wait(). The later call chain
tcp_done()->tcp_set_state(TCP_CLOSE)->inet_unhash() then returns early,
before unhashed_state is recorded:

net/ipv4/inet_hashtables.c:inet_unhash() {
    ...
	if (sk_unhashed(sk))
		return;

	sock_rps_delete_flow(sk);

	inet_csk(sk)->unhashed_state = sk->sk_state;
    ...
}

Take a stable tree that has only 8cc3aef0cb19 plus this patch. A socket
the user still holds after FIN_WAIT2/TIME_WAIT keeps unhashed_state == 0.
One way to get there is shutdown(SHUT_WR) followed by the peer's FIN.

Would listen() then pass the new check in inet_csk_listen_start()? It
would set TCP_LISTEN before get_port() and hash() run, which reopens the
lockless TCP_LISTEN window in tcp_v4_rcv() and tcp_v6_rcv().

With SOCK_BINDPORT_LOCK and no SO_REUSEADDR, get_port() can still fail
with EADDRINUSE, because the timewait socket owns the port. A later
connect() is still allowed, since __inet_hash_connect() only rejects
unhashed_state == TCP_LISTEN. This matches the failed listen() followed
by reconnect that the commit message describes for the UAF.

The text after the --- line says the patch applies to 7.3, 6.18, 6.12,
6.6 and 6.1 with a 3-way merge. Unless stable also picks up 404381b4f105
from its Fixes: tag, a backport that follows only the listed
prerequisite could ship an incomplete fix.

Could the Cc: stable line also name 404381b4f105? Could the commit
message list inet_twsk_hashdance_schedule() as one of the places that
record unhashed_state?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261219162112.25733-1-juanagusnicco%40gmail.com
