Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798585501;
	b=1DI8jwDKeDKqv1UDn3qBLWvUwPbsffsmbu2v5brac8JunmApctZgxgNOfU1/UI1rOBpT
	 puUjmOimK+YWjRfK94/F0l9hluMWXIMxRCchK1bo904Si+Qy/h76Q2jkF2ahthPw18ugZ
	 NtsWPr1fFmSAogCeVi5Fk09WVj9JYb0VCRFXP6osk1XA3/mQ8VsNlwU72HeaCuLCKasPO
	 uMVfm6BoDBZNfan6O5Spt1kswNN5Y5yXpqIRrMMPdHf2c+7T+Wp7R7KdRTPkQQn9dtbNN
	 /O3QAaiyK7AfUhQjap4KVCN4BorJGc5k85QVW7tr9qjupcp6OqkDuHNcaKS7zS/usCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798585501;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=NGiRFJ4EvDKDdrLhTILC9ycZS5sJHpazyBEsOvCYMYs=;
	b=pZBIQiQkC9zF7J1KTyQosGdAHkOgJH0GOrr+B2tZpwwdixaCF6hdOyBCAz5xcM3QReCH
	 OFCe8cJRGvnSdtAz5DGBCQ7kxzUjftNzXBcrTbGqiRQFfcPJhg7G5NyTY+JCBNtJBiIhv
	 zze+uw/IxxUo37sP5Kts0omn6I5+rsuBd7eiIkBblJF4pGuYBbKuZXL9aF6PkSA0mr57S
	 fENpWL6Xav2Nc+n/v36wL41vhABPZ+OOD2ZaGjSvzyPOpL9JChsfTZunlbz5C64/GA+Ue
	 HTs4cjAfgYnqoTQqu6AKMccpTw+jfxOyGdC9NDaMUSUbvvBP+1R88MfSanyrUNR3YNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ntK525sP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 995D2606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 23:05:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ntK525sP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3BD21F000DC;
	Tue, 29 Dec 2026 23:05:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798585501;
	bh=NGiRFJ4EvDKDdrLhTILC9ycZS5sJHpazyBEsOvCYMYs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ntK525sPzV1n0fwXdzc8VcX60b8k21OTFjyHl7l1MC29xDQzKzvvH71k9ZRVNF5Ba
	 o5a/gjAZeRgjZFCz/U2dAU3g7iKNuXP/vDEhnj0L2qXWOLrEjx6N5qZVA8tqE/kDw1
	 1PI27KhV2XMDHqFf4gLJVlW9isVAqy+XUY+rnNt/KJ1/s6ms05z2OXKdxgoeqYzv+0
	 x5IDuMIOjvlGzUs/Zkejgztz5UsKdjfAn9EkYgRuun+ep/9NBK8ZCF4TVZvwzkfYFd
	 nsXRXyIeiAdN6cF4k/kTV8uxsvLXhFlJ/mRMcA9e+8Hn2/irGweEQK0xUIX/FUVt7m
	 3EzkxvOgqFeRA==
Subject: Re: [PATCH net 1/3] net: dsa: mv88e6xxx: use the default CPU port as
 the CPU destination
From: netdev-bot+sashiko@kernel.org
To: rosenp@gmail.com
Cc: andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 vivien.didelot@gmail.com, tobias@waldekranz.com, netdev@vger.kernel.org
Date: Tue, 29 Dec 2026 23:05:00 +0000
Message-ID: <179858550016.2435140.6901501484422555127@kernel.org>
In-Reply-To: <20261225225030.435296-2-rosenp@gmail.com>
References: <20261225225030.435296-2-rosenp@gmail.com>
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

- [Low] The comment added in mv88e6xxx_setup_upstream_port()
  (drivers/net/dsa/mv88e6xxx/chip.c:3351-3355) says "Trapped and…

--

net: dsa: mv88e6xxx: use the default CPU port as the CPU destination

This commit changes mv88e6xxx_setup_upstream_port() so that the switch wide
CPU, ingress monitor and egress monitor destinations are only programmed from
the CPU port that the user ports use by default. Previously every CPU port
programmed them, so on switches with several CPU ports the last one set up
won, and trapped frames were dropped if its conduit was down.

> diff --git a/drivers/net/dsa/mv88e6xxx/chip.c b/drivers/net/dsa/mv88e6xxx/chip.c
> index 2af7ae7ecd467..d7c6457231141 100644
> --- a/drivers/net/dsa/mv88e6xxx/chip.c
> +++ b/drivers/net/dsa/mv88e6xxx/chip.c
> @@ -3348,7 +3348,12 @@ static int mv88e6xxx_setup_upstream_port(struct mv88e6xxx_chip *chip, int port)
>  			return err;
>  	}
>  
> -	if (port == upstream_port) {
> +	/* Trapped and mirrored frames go to a single, switch wide
> +	 * destination. Every CPU port is its own upstream port, so with
> +	 * several of them, only program the one the user ports use by
> +	 * default rather than whichever CPU port is set up last.
> +	 */

[Severity: Low]
This isn't a runtime bug, but is the first sentence of this comment in
mv88e6xxx_setup_upstream_port() accurate for all chips?

On the 6393X family (88E6191X, 88E6193X, 88E6361 and 88E6393X), trapped
frames don't appear to have a switch wide destination. Both mv88e6191x_ops
and mv88e6393x_ops in drivers/net/dsa/mv88e6xxx/chip.c say:

	/* .set_cpu_port is missing because this family does not support a global
	 * CPU port, only per port CPU port which is set via
	 * .port_set_upstream_port method.
	 */

For these chips the trap destination is written for each port by the
port_set_upstream_port() call just above this comment, outside the new
condition:

drivers/net/dsa/mv88e6xxx/port.c:mv88e6393x_port_set_upstream_port() {
	u16 ptr = MV88E6393X_PORT_POLICY_MGMT_CTL_PTR_CPU_DEST;
	...
	return mv88e6393x_port_policy_write(chip, port, ptr, data);
}

So on that family the new condition only affects the monitor destinations.

Also, do trapped and mirrored frames really share a single destination? The
CPU, ingress monitor and egress monitor destinations are separate settings
that this function initializes to the same port.

mv88e6xxx_port_mirror_add() can later redirect one mirror direction without
changing the other direction or the CPU destination:

		err = mv88e6xxx_set_egress_port(chip, direction,
						mirror->to_local_port);

Would something like this be more precise?

	The ingress and egress monitor destinations and, on most families,
	the CPU destination for trapped frames are configured switch wide.
	Initialize each of them to the default upstream port. The 6393X
	family uses the per-port CPU destination set above.

> +	if (port == upstream_port && port == dsa_switch_upstream_port(ds)) {
>  		if (chip->info->ops->set_cpu_port) {
>  			err = chip->info->ops->set_cpu_port(chip,
>  							    upstream_port);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261225225030.435296-1-rosenp%40gmail.com
