Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427835;
	b=0d8HcD1PBo+lPCb3UZSHCC397plcUWMvOL/ee2CSGtwHF9TOCyPRFQMF+W4YUEMpYkqj
	 G7CNJXMP7XwPbVHpFExQdBmYwQUea/gVtRKQ1hvjorkZefvm/x+XJa0MiPZ2SXQzeKTUC
	 fsHGkYr69uC/7/NpPwWolE9A0IaxnMfyq9wdIVrdcRV3n68Sr5ty5rjs/txyO7XUA7i5u
	 pWzZCkCWx8V6TYAt9HXjM3tmsOHlXSemiRcpKymdsS4182exmLVCv89vBziL89vpvld1s
	 lw9zUU6WHa9Ag1ViTfdYKK1jOR4WLMx8ne7rGScc0eFl7qgaSNsN6okVT3opAixISLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fJ/Vu9p1LdryT4UXmPv77b1LveIocnBdRIhNwoWel2A=;
	b=4LHxF98ZAWMtnavB7kFwqLYQCCcJzHbaSTGTppOrd+l3gOJEpwrJhatQa+j56CtZgscd
	 B32lo1fR7Y7Y18zPVGl+yIjcBtyRud+OGTEYYukxQfzgN4YdnmSTSR6W3BvB8ESanrjlN
	 NeRAbcMEGOyhP1ArnRoOxxSFQoMUmCMQjoF4jOPSXkUtnfQYyYDALKKl/T7Tu1Xa4VLVI
	 9jilOpWqgWx0sEYBQ0GjddaQek4BCrwPsk1pmR4ATBd88qmFlrHUTorcVldi7K9pQEhIg
	 Ihk4owbDyY7D6BvkPQwOE7LC5zRYYrrROVPbbX6ga+Ynk2F19QphoZjpC0Ex2RTM+6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=OzM6kwYh;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCE72606A6A6
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 13:30:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCE72606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=OzM6kwYh
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f037bc348dso14543355ad.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 05:30:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1797427834; x=1798032634; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fJ/Vu9p1LdryT4UXmPv77b1LveIocnBdRIhNwoWel2A=;
        b=OzM6kwYhfY2mhyr40lrmrMbtOJR56Fef2piMCzfZqcivdUbSWhc+JmNMVe/Asu8Xdf
         dRSiz5THizttlCp5RCA7bKxxIwi4aofiVQ96AFGvTeRmaaVJUAzUCksYDAPobGJqjPEU
         FiFKhGCVWIpNokDoJLHmwI5I+geUD6J2Wbgih2vcStgc7BjGVjCceBDVxn+rpVoTZ4s1
         IHM5YJLUpoK4WssgZ7f4fw8ujAMlVaT673vtignCYWgkJ/T9pAAsMtMSYA2YCaFgPnez
         8EV4v643lH5OtNR/D1/x7x/y66GtoScqTPQuUP5ltJ8kNv09oE4xwemt/dERUZ1CUjpw
         j5ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797427834; x=1798032634;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fJ/Vu9p1LdryT4UXmPv77b1LveIocnBdRIhNwoWel2A=;
        b=WF4EjOA7noZvxgHmeHm7cW42hCM/7MbxT+1g0E1prgAPbCNz9KujNW3svcKXjdG9pE
         3pwq4o8xsxbJPnbUevwD4mM2IYap83bXTuSig4jQSrMBgZ9SFlezrR+XopUCu7hW+gic
         szyDRx2JIWWHgudeJW5lGyaKYQQfP4VM5OITrLhcy+ETizPRwnzzI1VcVBZR93OB+rcO
         REH3Df7rhl6gSEK2ULkBhAjXES/KgTlYfTchJTb/7VdzVFKhKU3bXITh7a9d2V9VF6Rh
         xtUFGsbV18bwxEqrZ5NLoGnr3QpUrT95N3AnKbvumNoUrry89qMiOrq4BCC6FlICSbwt
         uGTQ==
X-Forwarded-Encrypted: i=1; AL+hErFmjfZIbx8u0Q1nzVK+GsUXGbI9hj9hVQzIDu37Hwt2OdZfp2cYGLnKu0dHKuepvU44lvj+X2A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcN6GBhHzvXk9O6B58WZlgyn9W8qqXcNqDXLa3N0b0fk213jjf
	DtgzaqHREizeRdXKKm/1nHpVc89PhY+NRAqzR+rtvydTDded3+j2XPCOlDOWj3f4Ug==
X-Gm-Gg: AZFdTZda407YybwRmQ9rWFer9O3PPNakqzX4Bmxxr1AbUsBmQCRxoeS1JZ5WMyQxlKj
	sBstRpF3VXMhNmfV1XkBumgK+LfKzDaW8ivntbtJYVYxWpQwfPuSN7SRdX0mWz/OLeKSdF9xSGj
	3sXQFd/nZQj0OyZd8aSUj1xza3EIAvN8UDJ/7Ea6Eck/OMY9Sl8Iy6mricH6aku+UvKrt1WhOpA
	FN5EGpNOmvq3PrZI9DyKlaXm1Eh7bH9ORkrhlj+AUnxEuUPoSc2K69/g4eCElIIP0wCVkW9YBy9
	ikX8thHrO8S74mXMWfvrna1PdP/w077X3ftHPK/zOUajRYH8RQdMSueDdAG1++UbOekWHbvTT1p
	8R/HgCZ/OkY6EIou6cotCPFHl4eGJYb5NHso/Ggt+45KnftDJo92ddvoLxLrHoO/lHN0Vw9vmBu
	qeCoZHDgaodaPgBFSsm68+RoWFU4mB2HloktVCkQTTdX/yNXukCViAJKga37sFDGR8jWCc2f2cC
	9o6JqxrnzEnyEUD3N2VhUlA2Hq9UAxKZdq1LG1U2QJ+yBbDkZFDUzzo3YRyylYR9PZAlcGNP68Y
	K8cm8UZ3joifKP06+zsddviWmYODeELRq+Iaj1VOS6CYuKoG7+xrNh1Ky6SGIpZLlPpYFxe8WN5
	o6UdOivtb3TUVDz/Rv02JhgyqVs648Ky4Jpwh7U1G
X-Received: by 2002:a17:902:c94f:b0:2ef:da10:bea3 with SMTP id d9443c01a7336-2f51ff5c44fmr27412515ad.11.1797427833993;
        Wed, 16 Dec 2026 05:30:33 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a58521sm46737425ad.36.2026.12.16.05.30.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:30:32 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: netdev-bot+sashiko@kernel.org
Cc: maxime.chevallier@bootlin.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com,
	richardcochran@gmail.com,
	dinguyen@kernel.org,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	muhammad.nazim.amirul.nazle.asmade@altera.com
Subject: Re: [PATCH net-next] net: stmmac: dwmac-socfpga: fix FPGA PTP clock select on Arria 10 and later
Date: Wed, 16 Dec 2026 20:30:26 +0700
Message-ID: <20261216133026.1425597-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179742360103.3136.12560598498853229820@kernel.org>
References: <20261213131847.1084001-1-jjc@jclark.com> <179742360103.3136.12560598498853229820@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> [Severity: Medium]
> ptp_clk_sel switches the PTP reference clock for all three EMACs. What
> happens when only some of the enabled EMACs have altr,f2h_ptp_ref_clk in
> the DT?
>
> In socfpga_gen10_set_phy_mode(), the write depends only on this EMAC's
> property, and the bit is never cleared. So an EMAC without the property
> still gets moved to the FPGA clock.
...
> Could a sibling EMAC that has already probed, with its timestamp counter
> running, have its reference clock switched with no reset and no
> re-programming?
>
> The rule that "the property belongs on every enabled EMAC" is only in the
> commit message. The binding doesn't state it. The driver doesn't check it
> or warn when EMACs on the same System Manager disagree.
>
> Would it make sense to check this, or at least warn when the instances
> don't match?

In hardware, ptp_clk_sel is a single mux bit shared by all three EMACs,
so one EMAC cannot use the FPGA PTP clock while another uses the Clock
Manager clock. A DT that sets altr,f2h_ptp_ref_clk on only some enabled
EMACs is asking for something the hardware cannot do.

With a consistent DT where every enabled EMAC has the property, a
running sibling cannot have its clock switched underneath it: the first
EMAC to probe (or resume) sets ptp_clk_sel while in reset, and
subsequent EMACs call regmap_set_bits(), which does not write the
register when the bit is already set.

Because dwmac-socfpga is a per-EMAC platform driver, checking sibling
nodes for consistency would require walking the DT for other enabled
EMAC nodes sharing the same altr,sysmgr-syscon phandle (or maintaining
global state across probes, which still depends on probe order). It does
not seem to me a good idea for the driver to do this.

> [Severity: Low]
> The binding in
> Documentation/devicetree/bindings/net/altr,socfpga-stmmac.yaml describes
> this property as a phandle to the clock:
>
>   altr,f2h_ptp_ref_clk:
>     $ref: /schemas/types.yaml#/definitions/phandle
>     description:
>       Phandle to Precision Time Protocol reference clock. This clock is
>       common to gmac instances and defaults to osc1.
>
> However, socfpga_dwmac_parse_data() reads it only as a boolean and
> ignores the clock it points to:
...
> Should the binding be updated to describe how the driver uses this
> property?

Yes, the binding should be updated, but that is a pre-existing bug and
is separate from this patch.

The driver has always interpreted altr,f2h_ptp_ref_clk as a boolean flag
via of_property_read_bool(), while taking the clock rate from ptp_ref
(which the binding already describes as being used to program the
Timestamp Addend Register). The phandle type in the binding was
introduced when it was converted to YAML, and does not match how the
driver has ever used the property.

This patch only fixes how the driver implements that flag on Arria 10
and later (writing ptp_clk_sel in emac_global instead of bit 8 of the
per-EMAC register). Correcting the binding schema is a separate issue
that belongs in its own patch.

James
