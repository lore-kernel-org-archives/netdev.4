Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937001;
	b=DRqYEqjrLB1Oid0GSP4kUUQVUH6CRYYy5kLmIVSutJlmwtrjQZ5e4DH8JMGP1oxZF8Co
	 Xi+XPSnUwvtraBRzQCS94jC/XUyCngXJz42NgYrpIszVy5TJ1D5aULM9cqiLBwNzG/oJr
	 PmScaXvRp4T7BVDpGaYHXgHEZKyQGHMHxC3OF5CiueMiZOZttoP0fgsHWfwEtpzB9B5Ob
	 uYSAre9zs1YZhfjKSM1Bds5p8tF8bTPFJiQDjsAytJzo5XO33q4gfJDBIy8h3cYJ2D8zS
	 exZ9tE7haTplEjEZVXXtqqSjQE3j5HXBmlE2zvHKPms8Lgj3NlLwDgnxlqEN8kjiE5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937001;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=QV1AmtxGORHuoGFuh48XFLog2zBCLfEbGGf0/uTjY5g=;
	b=JvBIFZXNk2s2B+1D09RuMEryDcNeYZTGjKVov0W6kfRab1Fx45NIuiS1A0sPgBuDD+/q
	 cVL+koj37HHoZEhorC2Evi8+c/jXYxTdFPziNzdcPtejd++Lk+2gSx+97BsyP0R9CPqt5
	 cj/032dPTdE/ARCZvGQLLdJUELlQUNl6IsTAIcfTIhS9mChSOrql7sVhljYQFg1srW4mt
	 f390hhsoPzsRlUUC+91MU2EP/mJNdl0Eb6WAFSjDlqzEHvgg89MgbP0o5fcGuOnxxsbY5
	 TX3ZSADvjg5XVMgzE1X2BrW9NDHIQArh3KaoJtswhnoNztLYiPRoXkVahiw5HEQifbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jlEFVGqz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02E72606A335
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 21:10:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jlEFVGqz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CB591F0092B;
	Thu, 10 Dec 2026 21:09:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796937000;
	bh=QV1AmtxGORHuoGFuh48XFLog2zBCLfEbGGf0/uTjY5g=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=jlEFVGqzY/j7EWH2WkyIjqg4ZY3KxOEs2xzmqyqinUzMJKdq7q5j926d9V7Hm1ziV
	 2q53sA7Hrqlj7MrIq2AEFhZy8vJOe0gkZWDSD61Lh+7gDesWIIEGLmfqP2VrPeYy8e
	 xkVJzJb5L9x7JCt8GMModqcVPjlus5iegfxZxp/nJaYklY3LpknX8gExclDVVrzqud
	 bj60Y0+R50R9glC1nR39nY6B00bVJ//CaZn9ZoflPICxkOLWYL/X4UhhnqKZFFdij1
	 ZZrVlCYEl8otVtnab39AuVgr2TpZvjqfkpDmUVQwknYyFMuDibhtvLbuMChQCAdqS6
	 gi95s4uWZBtgQ==
Subject: Re: [PATCH v3 net-next 04/10] tcp: Call
 tcp_plb_update_state_upon_rto() after rehash in tcp_write_timeout().
From: netdev-bot+sashiko@kernel.org
To: kuniyu@google.com
Cc: edumazet@kernel.org, ncardwell@google.com, davem@davemloft.net,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 ycheng@google.com, kuni1840@gmail.com, netdev@vger.kernel.org
Date: Thu, 10 Dec 2026 21:09:59 +0000
Message-ID: <179693699957.3148.10222408968054797807@kernel.org>
In-Reply-To: <20261209030745.2198852-5-kuniyu@google.com>
References: <20261209030745.2198852-5-kuniyu@google.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The patch rewords only half of the tcp_plb_suspend_rto_sec entry
  in Documentation/networking/ip-sysctl.rst.

--

tcp: Call tcp_plb_update_state_upon_rto() after rehash in tcp_write_timeout().

This moves tcp_plb_update_state_upon_rto() out of dctcp_cwnd_event()
(CA_EVENT_LOSS) and calls it in tcp_write_timeout(), right after
__sk_rethink_txhash_reset_dst() succeeds. PLB is now paused only when an
RTO actually rehashes the flow. The ip-sysctl documentation for
tcp_plb_suspend_rto_sec is reworded to match.

> diff --git a/Documentation/networking/ip-sysctl.rst b/Documentation/networking/ip-sysctl.rst
> index 671011c74e14c..55e7c723d1e66 100644
> --- a/Documentation/networking/ip-sysctl.rst
> +++ b/Documentation/networking/ip-sysctl.rst
> @@ -1410,11 +1410,11 @@ tcp_plb_rehash_rounds - INTEGER
>
>  tcp_plb_suspend_rto_sec - INTEGER
>  	Time, in seconds, to suspend PLB in event of an RTO. In order to avoid
>  	^^^^

[Severity: Low]
This isn't a bug, but the first sentence of this entry still says PLB is
suspended "in event of an RTO". The sentence reworded below says it only
happens "after an RTO triggers a rehash".

After this patch, the suspension only happens inside the rehash branch
of tcp_write_timeout():

net/ipv4/tcp_timer.c:tcp_write_timeout() {
    ...
	if (__sk_rethink_txhash_reset_dst(sk)) {
		tcp_plb_update_state_upon_rto(sk);
    ...
}

__sk_rethink_txhash_reset_dst() depends on sk_rethink_txhash(). That
requires sk->sk_txhash to be non-zero and sk->sk_txrehash to be
SOCK_TXREHASH_ENABLED.

So some RTOs no longer suspend PLB:

  - RTOs with txrehash disabled
  - zero-window RTOs in tcp_retransmit_timer(), which never call
    tcp_write_timeout()
  - tcp_fastopen_synack_timer() timeouts
  - RTOs where tcp_write_timeout() returns 1 early

Could the first sentence be updated too, so both sentences in this entry
describe the same condition? The first sentence is also still unchanged
at the end of the series.

>
> -	having PLB repath onto a connectivity "black hole", after an RTO a TCP
> -	connection suspends PLB repathing for a random duration between 1x and
> -	2x of this parameter. Randomness is added to avoid concurrent rehashing
> -	of multiple TCP connections. This should be set corresponding to the
> -	amount of time it takes to repair a failed link.
> +	having PLB repath onto a connectivity "black hole", after an RTO triggers
> +	a rehash, a TCP connection suspends PLB repathing for a random duration
> +	between 1x and 2x of this parameter. Randomness is added to avoid
> +	concurrent rehashing of multiple TCP connections. This should be set
> +	corresponding to the amount of time it takes to repair a failed link.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209030745.2198852-1-kuniyu%40google.com
