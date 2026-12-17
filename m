Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532995;
	b=VIzCVo9+xGua3eS6OwojpLGLsVlvteauOnWrPjB0r4/QLGUc37BCfjla5SJJBk9G8/o8
	 pBFnQkxsFUnzLNFLOLEQ/1KIMFX5Ph51DVM6A9Gb/1uDGDERWzo6SUbMrTFJAeXTeq+tC
	 eDsY/jP0Z2Gvh1I0HiDa7xrfoq572p+pSMuASjJVWUKSZpnGQPAEKB+DXsKBzeiR4e46E
	 fKy480UjrAXTHOVTZ2wiDnQko6as9Gffz3IpqowC4BwkUTZgQ51Hc2u9Lbtp9avaOlMq8
	 v36WCbBQWnmDdIUjM0eJAGjgIZNsOqxbYBV6QXvoeN2XCGPS/DI8Mlc6cCHdj2PDFqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532995;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5JrAUCEE0QtqHvb2PxlsuKLnRmlLWGWRf12BYaXcgeA=;
	b=yY8cjDwrMbDrDhY8LO/16BMFzQhQM4fjY+goTijBAWBnaE3UmDiO9ex0UwmYUV0uTT6A
	 TPrI9hAjUjcqV8RyLJ+IlIwHDJ3y+gaUXrq2dgSYXJTHM9V8eXQJEWpwxnfJnu6Y0Mei3
	 DXX01JzuU8kkl52v1q3gMBD29r+SVwbCBPAIJB8Ye/VouWYGqi0ZM/PMcqh3hdJLs4g2p
	 BEVfwl0t7U5fQKOyXlS8FbieTtVATfFrmSQKwRlNR6gBcFfUKCzoEAsXJxcneRibmdV66
	 AFxHPJBYpP07Yw+yLSZ8Zi3rh4ni/fsvNLeycutpRA3J7B1k02NIbqDhcZwhiWe8CdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NXc7MVHN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9665F606A32C;
	Thu, 17 Dec 2026 18:43:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NXc7MVHN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCDBC1F000DC;
	Thu, 17 Dec 2026 18:43:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797532995;
	bh=5JrAUCEE0QtqHvb2PxlsuKLnRmlLWGWRf12BYaXcgeA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NXc7MVHNejagyo7B5PaGmeCZHbkNZrfO/bEjvOvfNs8Y2LBHu6yvsud832zVJptzD
	 qTSTP1BbHN9u+jNVgg0iMali28jm2IkL8A+++Of1Wf80NQsA5Ci/TYDeaLQQXQZ/jh
	 psCSFriR+nzJbfvFS5jmiiHf/eMQmx7ii3zyOqDftiaUIu9PYw4LcvCGBZH6tdosVo
	 4N3YZYCNNhwo8lim8NFyqfCxmOkdIFe2Xg8uHRraRp8uz5bnw/sv1OfCv7w1xvj1+C
	 FumGTmq4+X8mNwfii8VfQtXVu69uXoqXvX4M8Btc5sd+Mo7diTgtcOPonisnqOqk+l
	 TLDoLRhXY9LpA==
Date: Thu, 17 Dec 2026 12:43:12 -0600
From: Rob Herring <robh@kernel.org>
To: James Clark <jjc@jclark.com>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Richard Cochran <richardcochran@gmail.com>, netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	Nazim Amirul <muhammad.nazim.amirul.nazle.asmade@altera.com>
Subject: Re: [PATCH net-next v3 1/2] dt-bindings: net: altr,socfpga-stmmac:
 add altr,f2h-ptp-aux-trig
Message-ID: <20261217184312.GA670774-robh@kernel.org>
References: <cover.1797033254.git.jjc@jclark.com>
 <4c662383153b4c2a9045a70d50da90ea60f55743.1797033254.git.jjc@jclark.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4c662383153b4c2a9045a70d50da90ea60f55743.1797033254.git.jjc@jclark.com>

On Sat, Dec 12, 2026 at 07:29:03AM +0700, James Clark wrote:
> On Agilex 5, the trigger input that an EMAC uses for external
> timestamps, auxiliary snapshot trigger input 1, comes either from an
> HPS pin or from the FPGA fabric. The ppstrig_sel bit of the EMAC's tsn
> register in the System Manager selects which. Which one is right
> depends on the board's FPGA design. On the Terasic DE25-Nano, the
> trigger can only come from the FPGA.
> 
> Add a boolean property for an EMAC whose trigger input 1 is driven by
> the FPGA design. As the FPGA design is often loaded at run time, the
> property will usually be set by the overlay that goes with the design,
> which has to be applied before the EMAC is probed.

This is somewhat outside the scope of this binding and a problem for the 
OS, but how do you expect that to be handled? Linux has zero support for 
dealing with this and is one major reason why we've never added a 
general userspace interface for applying overlays. The only solution I 
know of is manually control the order of loading modules which isn't 
great.


Acked-by: Rob Herring (Arm) <robh@kernel.org>

> 
> Signed-off-by: James Clark <jjc@jclark.com>
> ---
>  .../devicetree/bindings/net/altr,socfpga-stmmac.yaml   | 10 ++++++++++
>  1 file changed, 10 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/net/altr,socfpga-stmmac.yaml b/Documentation/devicetree/bindings/net/altr,socfpga-stmmac.yaml
> index a6ffd7b98c1d..83128d962604 100644
> --- a/Documentation/devicetree/bindings/net/altr,socfpga-stmmac.yaml
> +++ b/Documentation/devicetree/bindings/net/altr,socfpga-stmmac.yaml
> @@ -133,6 +133,14 @@ properties:
>        Should be the phandle to the emac splitter soft IP node if DWMAC
>        controller is connected an emac splitter.
>  
> +  altr,f2h-ptp-aux-trig:
> +    type: boolean
> +    description:
> +      If present, indicates that the FPGA design drives auxiliary snapshot
> +      trigger input 1 of the EMAC (ptp_aux_ts_trig_i[1], used for external
> +      timestamps). Otherwise, the input is taken from the HPS I/O pin
> +      multiplexer.
> +
>    altr,f2h_ptp_ref_clk:
>      $ref: /schemas/types.yaml#/definitions/phandle
>      description:
> @@ -201,6 +209,8 @@ allOf:
>          interrupt-names:
>            maxItems: 1
>  
> +        altr,f2h-ptp-aux-trig: false
> +
>          dma-coherent: false
>  
>  unevaluatedProperties: false
> -- 
> 2.56.1
> 
