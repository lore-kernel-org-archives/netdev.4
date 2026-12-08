Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796697246;
	b=uJg+b0JKR+xnyWOL5Bb44/e40X01r6YrzMt6WFoMEIumQdld0i/nVf8mYWnMXYNHDaa0
	 afeBrQV7D1Aiq5dhpALNrSK/w/WIZTnRH2Fmm6SXhYopHPP3DYv1eqmlZMeqf4j1+opqF
	 M8ypAs9ar9AWprK7AW8XrbbGFF7Lye3AHgKxuEC8E0m9io5oVECrEVhL6GJFCnaVDFy79
	 hN1suIBw6c9p1eWxEeyH31jvNlp0+z7MhewyYvGkFUAJYQNB52k28hvwLG/mY4Q/VxJAA
	 7Er3NUjhgSE/QI19N9SG3b14+kRp9JUXUnvDoxpC8kST3VZxsYO72gch4nFA7egEpFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697246;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=XrPyngdjHtOKai8ajDFzNUAZst78l9EPkOPI/KtCiaw=;
	b=H0RUECrmdxqDJDXd+epZsQrV1gBQlmD4uM8u998wF69LyzLR/k2aj78G4jSdWBUHYBhN
	 xKT6YrvTTochcp4KYHO2uhqSIiqQmmQKDZ8ZGclaUDDjejNq2u2jMTjKnQuq5zXcGsMrB
	 r+IAjWXzyBYYcPncmBHeHy3v907cSotkFZ3ttKYl5zDkAHZ0SnEg+9SYpsH3gI7CvFX50
	 ZMg/tfDKAow+PTy6tEYfAnPqUGChdFxs4Ux6N/tSFslEVdNq7m8JV/4P4wu75Cr4XQZgw
	 uXhbEGULSo6DAFv4sZ5UC8YTQfGHdZ00Yf3LoD7wVs+ib1JQBXNM5G0q0ArZHMyKCnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d0Jszm9r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77834606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 02:34:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d0Jszm9r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A69EE1F00936;
	Tue,  8 Dec 2026 02:34:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796697246;
	bh=XrPyngdjHtOKai8ajDFzNUAZst78l9EPkOPI/KtCiaw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=d0Jszm9rcFHEKjdYdDMSc0jxDpnUClyIfM6HIFauYkTP03CQyvXCMx/8erAn9hvKQ
	 4aUY/P2RWBvQW3GKTTj/qtNXhb84DKEPBSOylUNb9VRFlaYFT/6LOR0oJYPHYvs7F7
	 xJ3fxU5DkItiWpFvLccjMaIVf3XgRpMuF+AIEDPTw85FItVRywzXIcOqm995MLj2uz
	 TRC2VL9x0nV3qlJpCKNhI3bQa0j/udjOBQBdyssZOi8qfKmijpijcj5deHZ9sunLtg
	 oQ/YBrmKaOhV+c4wcNcX6A8KxCcS+4y7O1jW+GpQZ20cwYbiIyKmVi+e2JBZ73AhRE
	 Rm2Otx8V7BTuw==
Subject: Re: [PATCH net-next v6 2/7] net: dsa: motorcomm: Do not block
 hairpins on standalone ports
From: netdev-bot+sashiko@kernel.org
To: mmyangfl@gmail.com
Cc: netdev@vger.kernel.org, andrew@lunn.ch, olteanv@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org
Date: Tue, 08 Dec 2026 02:34:05 +0000
Message-ID: <179669724523.3148.15508413861066987151@kernel.org>
In-Reply-To: <20261207022358.37700-3-mmyangfl@gmail.com>
References: <20261207022358.37700-3-mmyangfl@gmail.com>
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

- [Medium] In drivers/net/dsa/motorcomm/chip.c,
  yt921x_userport_standalone() now writes YT921X_PORTn_ISOLATION(port) =…

--

net: dsa: motorcomm: Do not block hairpins on standalone ports

This patch clears the port's own bit in YT921X_PORTn_ISOLATION for
standalone user ports. The goal is that port isolation no longer blocks an
ACL rule that redirects a frame back to its ingress port on a standalone
port.

> diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm/chip.c
> index c96512faeca25..6e57c9262c681 100644
> --- a/drivers/net/dsa/motorcomm/chip.c
> +++ b/drivers/net/dsa/motorcomm/chip.c
> @@ -1261,7 +1261,7 @@ static int yt921x_userport_standalone(struct yt921x_priv *priv, int port)
>  	u32 ctrl;
>  	int res;
>  
> -	ctrl = ~dsa_cpu_ports(ds);
> +	ctrl = ~(dsa_cpu_ports(ds) | BIT(port));

[Severity: Medium]
Does this turn on hairpin for all hardware-forwarded traffic on
standalone ports, and not only for ACL redirects?

yt921x_bridge() uses this same bit as its BR_HAIRPIN_MODE control:

drivers/net/dsa/motorcomm/chip.c:yt921x_bridge() {
    ...
		/* to itself when non-hairpin */
		if (!pp->hairpin)
			ctrl |= BIT(port);
		else
			ctrl &= ~BIT(port);
    ...
}

Clearing the bit in yt921x_userport_standalone() therefore looks the same
as having hairpin on for every standalone port. That includes every port
that goes through yt921x_bridge_leave()->yt921x_userport_standalone().

Broadcast looks like the main exposure. yt921x_chip_setup_dsa() traps only
unknown unicast and unknown multicast through YT921X_ACT_UNK_UCAST and
YT921X_ACT_UNK_MCAST. YT921X_FILTER_BCAST is never written, and
yt921x_bridge_flags() notes:

	/* BR_BCAST_FLOOD: we can filter bcast, but cannot trap them */

Further down in yt921x_userport_standalone(), the comment says "learning
is off and all packets are trapped". That doesn't seem to be true for
broadcast.

If the switch flood logic doesn't exclude the ingress port by itself,
would every broadcast received on a standalone port go back out the same
port to the link partner? That could cause MAC flapping on an upstream
switch and duplicate broadcasts on the segment. Any host on the link could
trigger it.

This behaviour is still there at the end of the series.
yt921x_isolation_calc() sets the following for unbridged ports:

	isolation_masks[port] = ~(BIT(port) | cpu_ports_mask);

The later patch "net: dsa: motorcomm: Reject isolated redirect targets"
already handles a blocked redirect target, including self. It traps the
rule to software, or rejects it under skip_sw.

Could the redirect-to-self case be handled there instead, so the self bit
stays blocked on standalone ports?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207022358.37700-1-mmyangfl%40gmail.com
