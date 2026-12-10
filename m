Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938522;
	b=uVazV5FQ6uH+1uiHGrcwt32kjQLXG1wjDKpklc16fmdZS4xSEiKX6PYsda4oOtkPCp45
	 KJh2EvFYOkTfw1JI9y+HhGIP3dmCOtpNL3EJPzKoXxeHrvTOgk6zcqWAlM3QojxEO9r8Q
	 IvG/djIZEMxrflbfA1/nDE1POYi3eyBsrnuJ2c4SVJOuyKXZyFyqrple22T+UG3H6bn+5
	 CIglTChRlxgUda6fVmb/gGxkp9VyFru9l8h6TACu+wcyD2/fhQBooVwA85Z2ClxeakNTt
	 cFg+OEg9PBQ9vKVlrxKMI3UAzNE5vrSGr8YcqRUqx+hLbN+WYoqUz07XEIXRPHfENhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938522;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=FwcdNk4F/GabWOIQrkWGSxCMJi3DEsnRAEOksatWaNc=;
	b=f/IvgBL5A3UVcQTHkWrIBS/D01OfFEKMmYdWZo+jHP38BocmfHZetHbIaN//EqH5sBm5
	 ABWYFkINFOWEK/8k73jeLwk6gk4X8yQgYRmAeaw+DeuVgSD1RJUhv92qzBPpIJaKlJ5/g
	 LUYV0vyqf+5Bc3ZuufV03LcLVMmu+6noN/sVjk71b7DuNJHMrdD3wpoO1h8VEP3g9suu9
	 7fAw/Wt6SO6Rk69oSryA83Iq9C3h/GynF2SZCYmUeDoccY33UJfRSy+x8UWfKqMVmLUxw
	 Tmle3Ll1qIBPg02vJfCqo/skpe2vSEBoy3vqKTuKkNv3ypGC6na8iYvSc1wuX6FtTZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b="U0t/CLCz";
	arc=none smtp.remote-ip=79.135.106.104
Received: from mail-106104.protonmail.ch (mail-106104.protonmail.ch [79.135.106.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3782B606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 21:35:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3782B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=U0t/CLCz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796938520; x=1797197720;
	bh=FwcdNk4F/GabWOIQrkWGSxCMJi3DEsnRAEOksatWaNc=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=U0t/CLCzoXZWlsqXfLwtFQAZa7NNaIdAy+4GrhWs2/qIb+4rWd5DskpUtrYklxOnf
	 yIwK8X2Xwl9zgfjS0sLflrLxiGLvdgag7Uk/O4Z8dG69et1DBH2bMAEYvMCOzZ2oCe
	 C9EVixnKP8YUF8eURV7hbGYOOd+nL/mRknutlGbWS34UC9QYnEF0NOns7bfWWxxbt3
	 Iz0sk58dSbiYAoCaRqyrk/pjqKF9Ei4wAInVDP0/s9s2P4n+xwwk9MIJW9E4LXesAo
	 nRA7Zv4rsOtYlLsTxwfmsr2dIN+g3BPVFFgaV7Cyu3UzkDiOOSzupuaILhfcGKiEdv
	 awrgHYeoR8zlg==
Date: Thu, 10 Dec 2026 21:35:16 +0000
To: netdev-bot+sinfo@kernel.org
From: James Sawyer <jamessawyer@protonmail.com>
Cc: James Sawyer <james@jamessawyer.co.uk>, David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, Julian Anastasov <ja@ssi.bg>, lvs-devel@vger.kernel.org
Subject: Re: [PATCH RFC net-next 0/2] ipv4/ipv6: ignore ICMP PMTU updates for local routes
Message-ID: <HEGiRrsgoh9hA4oVXtnTmBVrw_RvEsSSA6H6UbNyAkfBD0F1qbx-1xQfPrtsCe16ctVfvUL0AQhMJkIuB3MBt61HeGNUoWWAMD0QjtuDT9M=@protonmail.com>
In-Reply-To: <179691392273.3307.8255468227847552367@kernel.org>
References: <20261210-local-route-icmp-pmtu-v1-0-7ea407a05d22@jamessawyer.co.uk> <179691392273.3307.8255468227847552367@kernel.org>
Feedback-ID: 659972:user:proton
X-Pm-Message-ID: 30dc23c1a13db820f4a029eca010775303405e02
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Manual code inspection with AI assistance, then a runtime test.

I was reading the ICMP error handlers with one question in mind: what
state can an error change when nothing about it is authenticated?
ipv4_update_pmtu() and ip6_update_pmtu() look up the route for the
destination quoted inside the error and apply the MTU to it. Nothing
stops that route from being local, so an error that quotes 127.0.0.1 as
its inner destination lands on the host's own loopback route.

On stock Ubuntu 7.0.0-48, in two network namespaces over a veth, one
forged frag-needed with mtu 600 quoting 127.0.0.1 gave
"ip route get 127.0.0.1" an mtu 600 exception for 600 s. New loopback
TCP connections then used an MSS of 548. The table in the cover letter
repeats the test on net-next with and without the series.

I'll put this in the commit messages if there is a v1 proper. It's the
kind of digging I enjoy, so I'm happy to run any other cases reviewers
would like to see.

Thanks,
James




Sent from ProtonMail, encrypted email based in Switzerland.

On Thursday, 10 December 2026 at 2:45 PM, netdev-bot+sinfo@kernel.org <netd=
ev-bot+sinfo@kernel.org> wrote:

> Hi!
>=20
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>=20
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>=20
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>=20
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.
> 
