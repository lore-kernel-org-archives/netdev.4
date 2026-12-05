Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=69.169.224.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796503773;
	b=PZcxVs5PFDm4xLvbu8h0J2fFyi0QsnYTn2SnPZ6R4Sr14WE1Q0HUT7rqfL5NprtZFcRd
	 H0B2FQI3lG/HDT4W+tbv/7gz+6mZQT/u3FrBVRNc/+PR+TUWQs7UVYiXMX8Xl/XdTibp/
	 x8O9gEBT0A/CkrfIVybtQdR7O7YwDBSo0bGBwjgFT8GyHnsCEUqzXDAtYSRBROQKXXgD/
	 hKD0x8TDq4nPPfSrHpYNBfloUtkTVa2A7Fe0O3CqRefSNNuGGcJXIbMGabWv9PBgwT8pp
	 NCA3DNeyA5giNAHy02ZXS+r708xI21qnlfxPSpWzMUCnoshQOSXxKUuzXEen8SxLQ+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796503773;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-ID:Subject:From:
	 To:Cc:Date:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 Feedback-ID:X-SES-Outgoing;
	bh=DTGuaNyKn2Lst3qXZvJyieYm6ySRuHt1MzjnlcQXoA0=;
	b=eEbzzUcnEDOpvr0d+vdqRWJ5IvQ9gGuyes5aMPXxo+yv+0T0e1T7HjwnOvayJb0QLQdi
	 X9lZoTrHwMV5W3XHKVcXrngXL99aTh5W7ON/t+c7r0ku5dMbao4XE+epbNuL2wrYd7dJA
	 NuGgESwflFxnJNtEaT/68c/u1/0YVJU72jsfldKZ88u2TPiuD0z8FSzC7lJLX3dXf1B42
	 JH9wNEEnYS/f9/362MNlcdQlxB4tB0NTiHIVll/cd9PP47RQwiW9292Ec4DMYiDqbxkKz
	 hZhGuW7+esX3dcJR4OOykYidf5fq4pEH++TI2Yr7KrEGXm2vhMDvDe3Ze/NGwEFJjvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cryptobit.ch;
	spf=pass smtp.mailfrom=amzses.cryptobit.ch;
	dkim=pass header.d=cryptobit.ch header.i=@cryptobit.ch header.a=rsa-sha256 header.s=4qxigvf6jsde6ybvnkqhb74w6giqs6eh header.b="fW2/xXS4";
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=qftdzk2dqsatjnlrq4r5brjbihpfcrsh header.b=lgrc67zL;
	arc=none smtp.remote-ip=69.169.224.7
Received: from b224-7.smtp-out.eu-central-1.amazonses.com (b224-7.smtp-out.eu-central-1.amazonses.com [69.169.224.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B3FE606A31F
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 20:49:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B3FE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cryptobit.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amzses.cryptobit.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cryptobit.ch header.i=@cryptobit.ch header.a=rsa-sha256 header.s=4qxigvf6jsde6ybvnkqhb74w6giqs6eh header.b=fW2/xXS4;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=qftdzk2dqsatjnlrq4r5brjbihpfcrsh header.b=lgrc67zL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=4qxigvf6jsde6ybvnkqhb74w6giqs6eh; d=cryptobit.ch; t=1796503771;
	h=Message-ID:Subject:From:To:Cc:Date:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=ZcaWfDEAishbLrWADuO7DJQN7e28FX/KzgvJTZq0KuU=;
	b=fW2/xXS4+bEcUnAHdxnMn1VezsJCUArgseEsyh5dAQ9AeAHhLA0hOoryv5r2xTip
	ecSdTCtG5K7EezNpWDFFGLiPPum36pq2e4EsL0eBMvWfsPfLwZ96IZyBiHuEstDZrTK
	6cCFQnp8U1V85IhS8xzHwu9wz8r6PpHRq+XB0+qw+bzTOgeSCorv89R7GkCZdNZg3Az
	OfB0f8AgZ4tIQWQq7qtb1SLhJdJYAz561uqdTnFaTJ5B5KWMlefcvUmtb6PehPoXJBd
	yM2h61YpBWHP9VwSfSA75llFlzpkKrpPcpQlsLri4KOSV0smCDBE1YG8uoFaUALA76+
	tFW2M3bqWQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=qftdzk2dqsatjnlrq4r5brjbihpfcrsh; d=amazonses.com; t=1796503771;
	h=Message-ID:Subject:From:To:Cc:Date:Content-Type:Content-Transfer-Encoding:MIME-Version:Feedback-ID;
	bh=ZcaWfDEAishbLrWADuO7DJQN7e28FX/KzgvJTZq0KuU=;
	b=lgrc67zL+8Qi0DnjyALVmMzEmF+Xu9FKB1z3di6wZrvfV1Hun5kJBswkofUJmGmJ
	Dfdya3lGHooAZ/0aLgNDUD/Q8i9M9JVGHQ+SECL/wyNIK47mj070PblFKwSD03L9Olk
	o0XVP11nTi6YWUxmQudPiASfj8fxJC447qIiKPQc=
Message-ID: <010701a247f8191c-62991c92-fc30-41b5-9657-12ad8cf037f3-000000@eu-central-1.amazonses.com>
Subject: [BUG] tcp_lp: does not back off for most connections
From: Tobias Mueller <tobi@cryptobit.ch>
To: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>
Cc: Kuniyuki Iwashima <kuniyu@google.com>, 
	"David S. Miller" <davem@davemloft.net>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, netdev@vger.kernel.org
Date: Sat, 5 Dec 2026 20:49:31 +0000
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Feedback-ID: ::1.eu-central-1.MlVfPqFabz4kNkgXsW+xuG9jhk7FC71K1eUX2YDgMZc=:AmazonSES
X-SES-Outgoing: 2026.12.05-69.169.224.7

Hi,

I am not a TCP developer, so please bear with me. While testing TCP-LP
(net/ipv4/tcp_lp.c) I had the feeling that it doesn't change the=C2=A0shape
of my traffic, so I asked my least distrusted LLM which suggested that
TCP-LP does not back off for queueing delay in most connections and then
behaves like Reno.

Likely cause, as far as my understanding of the code goes: the one-way
delay contains the random per-connection TS offset, so it can be any 32-
bit value. sowd holds the smoothed delay times 8 in a u32 (line 79 in
v7.0), so sowd >> 3 stays below 2^29. With an offset above 2^29,
sowd=C2=A0>>=C2=A03 is below owd_min, the test at lines 296-297 is always t=
rue,
and cwnd is never cut. For a uniform offset that is 7 of 8 connections;
in my runs it was 166 of 202.

Measured on an untainted v7.4-rc5 (tcp_lp.c is unchanged since v7.0),
20=C2=A0Mbit/s bottleneck with a 300 ms FIFO, 20 ms base RTT. With one flow=
,
TCP-LP gave a probe RTT of 203.8 ms (Reno 200.5 ms) and took 52.4%
against one cubic flow (Reno 51.9%). In the pr_debug() output of
tcp_lp_pkts_acked() for a connection with offset 3479389186,
LP_WITHIN_THR is set on every line after the first.

There seem to be further problems in the same code (the remote_hz
estimate, a u32 overflow in the threshold), but I cannot judge those
well. I can send the reproducer script and the traces.

Could someone who knows this code take a look?

Thanks,
  Tobias
