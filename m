Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796703531;
	b=AR9a99frclYC90ciU/Ds37dOsY66uDr3dvlhyVA+FUaQbapef99hV+vzZiHZlIMOZWv7
	 UaazNCInUP5TiRTEnuF7qLxyqiWSZAJKif16/TZBjd02ko79xsG2yKqT344IiQS04gzlF
	 oXi+PTl2G8bCwwQMpz2yJr88VE+faGgFFG6312LKuZllvB42Hzf7WpRjwyB7wo3t8y/4r
	 QjjyF+OGfK3gZwqwGfDvBs4nGN2jhOMBi/NNeJmb0xpukjAQRpNw7LiJ8zmIKoIVXgjky
	 GDzG8KD47qVfGpZ2sLUA1W+lklBoFvdja9mq6CW/xLU1h6Oannc0SDmfK+nxJaS5ZYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703531;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=9h5QHV4m+/EbH+yUO2DeEJeHU+eJmIo03D1GCvPin24=;
	b=q9XOTt/Xg/8fEvz/aqFC5VEKw8JQCmDIRQyVW4ASWWQVkYWY7paDYmYf9gwhknQDzL9f
	 Ok3ThkwFxcgwSHwp7la25OzJwHvDZ5yKLqlQJx0QYp68RRf0yi9VacDnydkdMxEQijFCU
	 /jpgVI1i+DnDKIXH5cwOVQBZUzHQfs83ru8eeLBhimhL1Uz0ViWcXSa7bxQuY+Re8pFjK
	 3jzh1nXLnAIpWNhPnt5kbxrgRpmIhTDSAKeemayrdOg6Gk82oYoeEiIzVSeQClVTj4S01
	 E9UdnukIYyiREu+RlUi7AItvqzdvZq9176q7XKAel6+HKSqLAVVdK/pURfcVwrczX0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UqcIhsjr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8950606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 04:18:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UqcIhsjr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FF201F00936;
	Tue,  8 Dec 2026 04:18:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796703531;
	bh=9h5QHV4m+/EbH+yUO2DeEJeHU+eJmIo03D1GCvPin24=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=UqcIhsjr4FBp+hvzYnLzKpf4oVGHm4B5MQJ3kTqk67EabWHwQdZIkRFwJaV6sTTAs
	 BjcD9AVukNfs7YhMBJCqFT/RHClimAvCN3xLJT1lZC7xkF3bjJZI0v9DDYS8Y034Sb
	 Xxo4X0oVEHSqLcw+qTiAYWxsEI2QMDXR3mt86v/4iJmCjXY7bnq1b5APmzQeoxOr8L
	 NafUrXe3y+WnFs0/rn/V4SVTiciRzYkv6UenD+Dm+XQ9STxW6wTfhi4cQNzGHvga1S
	 0LXoxBOPoszGdZqQ+PvaIffDWCMevZR07KQpssY4VHxZunNdmyb4ulIQEtpxR2+2E7
	 7qXS7DQOwUgUQ==
Subject: Re: [PATCH v2 net-next 04/10] tcp: Call
 tcp_plb_update_state_upon_rto() after rehash in tcp_write_timeout().
From: netdev-bot+sashiko@kernel.org
To: kuniyu@google.com
Cc: edumazet@kernel.org, ncardwell@google.com, davem@davemloft.net,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 ycheng@google.com, kuni1840@gmail.com, netdev@vger.kernel.org
Date: Tue, 08 Dec 2026 04:18:50 +0000
Message-ID: <179670353060.3148.8190872190203931348@kernel.org>
In-Reply-To: <20261207031505.1813000-5-kuniyu@google.com>
References: <20261207031505.1813000-5-kuniyu@google.com>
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

- [Low] The commit fixes a real, long-standing PLB bug but has no Fixes:
  tag.

--

tcp: Call tcp_plb_update_state_upon_rto() after rehash in tcp_write_timeout().

This commit moves the tcp_plb_update_state_upon_rto() call out of the
CA_EVENT_LOSS handler in dctcp_cwnd_event(). The call now sits in
tcp_write_timeout(), right after __sk_rethink_txhash_reset_dst() has
rehashed the flow. As a result, the PLB pause and the
plb_consec_cong_rounds reset happen on every RTO rehash, even when
tcp_enter_loss() skips CA_EVENT_LOSS.

> Let's move tcp_plb_update_state_upon_rto() just after
> __sk_rethink_txhash_reset_dst() in tcp_write_timeout().
>
> Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>

[Severity: Low]
The code change looks right to me, but should this commit have a Fixes:
tag?

The call removed from dctcp_cwnd_event() was added by c30f8e0b0480 ("tcp:
add support for PLB in DCTCP"), so the missed PLB pause goes back to that
commit.

In tcp_retransmit_timer(), tcp_write_timeout() rehashes the flow before
tcp_enter_loss() runs. icsk_retransmits is only incremented later, by
tcp_update_rto_stats(). On a second or later back-to-back RTO the socket
is in TCP_CA_Loss with icsk_retransmits > 0. In that case this check
skips CA_EVENT_LOSS:

net/ipv4/tcp_input.c:tcp_enter_loss() {
    ...
	if (icsk->icsk_ca_state <= TCP_CA_Disorder ||
	    !after(tp->high_seq, tp->snd_una) ||
	    (icsk->icsk_ca_state == TCP_CA_Loss && !icsk->icsk_retransmits)) {
		...
		tcp_ca_event(sk, CA_EVENT_LOSS);
    ...
}

The same applies in CWR and Recovery. So stable kernels running DCTCP with
net.ipv4.tcp_plb_enabled=1 can still repath right after an RTO rehash,
possibly back onto the bad path.

Two earlier patches in this series fix PLB code from the same commit, and
both carry Fixes: tags:

  tcp: Return early when tcp_plb_check_rehash() does not rehash a flow.
  tcp: Don't call get_random_u32_below(0) in tcp_plb_update_state_upon_rto().

Would something like this fit here?

  Fixes: c30f8e0b0480 ("tcp: add support for PLB in DCTCP")

A backport would need some adjusting. In older trees the call still takes
&ca->plb, because the signature changed in "tcp: Move struct tcp_plb_state
to struct tcp_sock." earlier in this series.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207031505.1813000-1-kuniyu%40google.com
