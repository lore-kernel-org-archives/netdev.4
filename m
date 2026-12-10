Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796936999;
	b=u5Ll3buCfXLH80aUlZjthtWl9wYFW+9Ae7M5VLbIQAq8c1ltplKKjxNqmDYzo9ln0c4V
	 mbFfdiDzOaWZKfD6Ls0gY9PfhLo+qe2hM0o6zWajOYlM5ePXWzotOMqHneUSZaGIKZCop
	 U0NDueBeNaavV7Q7erq7O9OZoKqNIbBNiLi0+Ml+iAdlDzrQEWYD09/GYd3SZCMsrD2Hr
	 RuM+MPllgFnDOubiREDvMWP/EcrYdz9wxKM/2ms5FWmSgt9suQGsF7WLpCUg/Zyz+bA+i
	 7+fnOEVOUe1WX7miCt9YAbB9/5cc2wQbylAxLANOF/o5S3TCb4oWUFHGW2ObeykdBWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936999;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=nH6eKiorgNWF6YT3sYQezo+7D5DjZ16X7mzh5raTcco=;
	b=jVgyS/Cm+1gDHmXgsDr8FB3QUNRvssE4tVMJy5kg/v1EzpBAwBI9dWmRUxT/yZp+SZjb
	 TEtwXG+lLssshXjokvDN9MVd5UO+NnTvsiwvHKMFDTm7E4gsx1MSVVFF6hsxxuOAXVDRI
	 PKs7ffUIr7kLel3CmANAJR3jMi8rEQTM5rmVRZUwv1BanqJPNMUHNVlwzuF6WtciBIagR
	 li+8Ar6ZDqoiv4F+iiVvlLlApf3PUycNkpp6N0Aw99g25MwyNer0f2Rvo0MB5iyWKV3PM
	 3C/zeaVXHjP/OSuU89cIaIyVwG1IAHfriBP7a7e+iI+zm4wWFUMjhh6htEHhmnuysOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GcaHSdmC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5C70606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 21:09:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GcaHSdmC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDC3A1F0092B;
	Thu, 10 Dec 2026 21:09:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796936999;
	bh=nH6eKiorgNWF6YT3sYQezo+7D5DjZ16X7mzh5raTcco=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=GcaHSdmCzKbBFPF+ygNIxDuzdJ9e1kiAYiGJkWwLdSLEcfHvhIIAqrLInyrBFrIvI
	 BEctahXCDV2QVje6UvHl2Ewen3BNd/iIbMOiFHPlRCvKRK4sWnyKEuZa+z7Sht+Mnq
	 C8U64d045CJ1ztGzzoCjmGEgExxFXjbg78G5Nj7I9KnhDn9Uv+Ya7bHXDvoApt0ZVU
	 m9Lx7AAFJXogvT/XdO7DvqDFUx96PCQZmTGwxn0vCFkNV+bSHRs9D1apEugcX93qVW
	 Vj3cpoykFNEzwhxZoxDlvhvPG0t6NIDnRQSgL3a0wcmIcanV0HAmf22fPZfL7MGx4k
	 j/S+7GtVsmFKw==
Subject: Re: [PATCH v3 net-next 03/10] tcp: Move struct tcp_plb_state to
 struct tcp_sock.
From: netdev-bot+sashiko@kernel.org
To: kuniyu@google.com
Cc: edumazet@kernel.org, ncardwell@google.com, davem@davemloft.net,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 ycheng@google.com, kuni1840@gmail.com, netdev@vger.kernel.org
Date: Thu, 10 Dec 2026 21:09:58 +0000
Message-ID: <179693699828.3148.6019644205506629806@kernel.org>
In-Reply-To: <20261209030745.2198852-4-kuniyu@google.com>
References: <20261209030745.2198852-4-kuniyu@google.com>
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

- [Low] The commit message's layout rationale does not match the layout
  the patch produces.

--

tcp: Move struct tcp_plb_state to struct tcp_sock.

This patch moves the PLB per-connection state out of DCTCP's private
congestion control area and puts it directly in struct tcp_sock, as
plb_consec_cong_rounds and plb_pause_until. The tcp_plb_*() helpers now
take only the socket. dctcp_init() no longer clears plb_pause_until, and
tcp_disconnect() resets both fields.

> struct tcp_plb_state is 5 bytes and moving it to tcp_sock
> creates a hole after the struct without __packed.
>
> Let's inline consec_cong_rounds and pause_until to tcp_sock.

[ ... ]

> diff --git a/include/linux/tcp.h b/include/linux/tcp.h
> index 3d6eb6c8681dc..3f275ac8e512b 100644
> --- a/include/linux/tcp.h
> +++ b/include/linux/tcp.h
> @@ -506,6 +506,10 @@ struct tcp_sock {
>  
>  	u16 timeout_rehash;	/* Timeout-triggered rehash attempts */
>  
> +	/* State for PLB (Protective Load Balancing) for a single TCP connection. */
> +	u8	plb_consec_cong_rounds; /* consecutive congested rounds */
> +	u32	plb_pause_until; /* jiffies32 when PLB can resume rerouting */
> +
>  	u32 rcv_ooopack; /* Received out-of-order packets, for tcpinfo */
>  
>  /* TCP-specific MTU probe information. */

[Severity: Low]
Does the layout rationale in the commit message match what this hunk
produces?

The removed struct tcp_plb_state is not __packed, so sizeof() is 8, not
5. Only 5 bytes are payload.

With CONFIG_BPF=y, the fields just before the new ones already fill a
whole 4-byte word after linger2:

	int			linger2;
	u8	bpf_sock_ops_cb_flags;
	u8	bpf_chg_cc_inprogress:1;
	u16 timeout_rehash;

That means plb_consec_cong_rounds starts a new word, and 3 bytes of
padding come before plb_pause_until. An embedded struct tcp_plb_state at
this offset would have left the same hole.

With CONFIG_BPF=n, inlining does save 4 bytes compared with embedding.
The later "tcp: Introduce Generic PLB" patch also puts
plb_loss_recoveries and plb_stale_hops into 2 of those padding bytes,
leaving a 1-byte hole. So the layout at the end of the series looks
reasonable.

The commit message also doesn't say that the state moves out of
icsk_ca_priv into struct tcp_sock. As a result, every TCP socket grows by
8 bytes ahead of rcv_ooopack, whatever congestion control it uses.

Could the commit message be updated to give the real struct size, and to
mention the struct tcp_sock growth?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209030745.2198852-1-kuniyu%40google.com
