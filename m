Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727496;
	b=ixlRxNH3jAGAFeRUUva/sDhvljFurA/W6v6T75PEXvOKqhUd5F4doqMLpmySH5i8lPcr
	 4CnUlPLej6ngfwBtp0oUap4g9QRSVT1h1MydpnYdVDuMk+vCq3y0KDilm0qYtM0DL8P3R
	 //h7wTeb+xsV1MhoIZmF2UNgAEvdJ+NuctUUzEdh3ZvYkuauJLlPGqJ2ZwDDESFoCO+VQ
	 JdjZJLQcq/9Q4R10pMQwb5GSzXvV0nO1iQCLF++Bl6ZLTBjEWwRrBRv/+sP+B2Ch0o1qo
	 340pRbOv5w9fhlr66VKj/F/N0Po6zTY/6G5q0JtEu8HzEI7IbUTZ79xyUPyNJH/bbjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727496;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=wavm7ZkWUg6qoTsY4a4q+9lHJ9E2XDKkC4aQIevSgfw=;
	b=dBeEOPTUeqQdSnJx04mHoTP72aXsxZqAka0nFn0XIgh8tXZC3f3Ratr/Lv0ldriavNGx
	 5t5Gq0QtIsBcE48OEGtd4Pc5uWNf0z/eEu+XaJywv+/g5ZmN4syM3t9BdGhuyg7tHQGQ5
	 WYTtDU+DcEg0uBlr1+/3Jtge1XQSi40WTGHW9FaCsgyAqN851y4EuKYfYI13ApQqRSvnf
	 T+nZKF+DEP+Qkq9FZjcDbuds52B56zWowuwY9CpQ7EHxcy4SEc7paH1W+fKhGWhu5oPZN
	 +9HHMyldQgRHxjzQQ5SNO4yIkqGgVF+BVyjIK1tfGEEVxP/FbF7un6npDpOWozs0v4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VuTSDy5W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7E93606A32F;
	Sun, 20 Dec 2026 00:44:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VuTSDy5W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8A4C1F000DB;
	Sun, 20 Dec 2026 00:44:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727496;
	bh=wavm7ZkWUg6qoTsY4a4q+9lHJ9E2XDKkC4aQIevSgfw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=VuTSDy5WlK7diG4qeY0OGbCs8WKPbyUuE9G+Goo89PuBThnKYxUkXaKb26KaJ3R8T
	 IVhOsHvlDOraZvm9MQdxBzVHFoa9EyUGHlCs9z/aCrMKhyAtxfqCHDiWX3yjIzbJ7a
	 74M6MvJYj3REsjNi9gkhhoryW8Hu5xO3aZpMjgoA6vdGISMrm6eYHIF+YUjVuDp7R5
	 2KL6sxHXDqoKEeyzcPq8n6dSO/IdRZwSTiWcX5tE6zbB8ehXTVoIYaGFoGTR2eNh17
	 xEWLFXX+darVBW5ckqAVreieR+3CovRacRKMXfUak3J4He0wxWMeX5vPggMfUIpONo
	 wi2WUgXFxdFUw==
Subject: Re: [PATCH net-next 1/4] dt-bindings: net: pse-pd: skyworks,si3474:
 add interrupts
From: netdev-bot+sashiko@kernel.org
To: daniel@makrotopia.org
Cc: o.rempel@pengutronix.de, kory.maincent@bootlin.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 piotr.kubik@adtran.com, netdev@vger.kernel.org, devicetree@vger.kernel.org,
 chad.monroe@adtran.com, john@phrozen.org
Date: Sun, 20 Dec 2026 00:44:55 +0000
Message-ID: <179772749542.3147.16264184960671380674@kernel.org>
In-Reply-To: <a19ffa423789977f8ab22a425a39d30970f95a5b.1797515533.git.daniel@makrotopia.org>
References: <a19ffa423789977f8ab22a425a39d30970f95a5b.1797515533.git.daniel@makrotopia.org>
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

- [Low] The new `interrupts` property description in
  Documentation/devicetree/bindings/net/pse-pd/skyworks,si3474.yaml says…

--

dt-bindings: net: pse-pd: skyworks,si3474: add interrupts

This commit adds an interrupts property to the Si3474 PSE controller
binding. The property describes the single open-drain INTb output, which
signals events from either of the chip's two quads.

> diff --git a/Documentation/devicetree/bindings/net/pse-pd/skyworks,si3474.yaml b/Documentation/devicetree/bindings/net/pse-pd/skyworks,si3474.yaml
> index edd36a43a387c..fb74732b3acda 100644
> --- a/Documentation/devicetree/bindings/net/pse-pd/skyworks,si3474.yaml
> +++ b/Documentation/devicetree/bindings/net/pse-pd/skyworks,si3474.yaml
> @@ -25,6 +25,11 @@ properties:
>        - const: main
>        - const: secondary
>  
> +  interrupts:
> +    maxItems: 1
> +    description: INTb output, asserted low by an unserved event in either
> +      quad.

[Severity: Low]
This isn't a bug, but could the wording here be more precise?

"Unserved" isn't standard wording for this pin. The description also
doesn't say that INTb is only asserted for unmasked events.

The mask matters here because si3474_setup_irq() in
drivers/net/pse-pd/si3474.c sets the per-quad interrupt mask before
the IRQ helper is registered:

    ret = i2c_smbus_write_byte_data(priv->client[quad], INTERRUPT_MASK_REG, SI3474_INT_MASK);

That write decides which events drive the pin. The sentence is the same
at the end of the series, including after the later reset-gpios binding
patch.

Would something like this work instead?

    Active-low, open-drain INTb output, asserted while an unmasked
    event is pending in either quad.

> +
>    channels:
>      description: The Si3474 is a single-chip PoE PSE controller managing
>        8 physical power delivery channels. Internally, it's structured

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797515533.git.daniel%40makrotopia.org
