Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796865290;
	b=QjYMAgqQjSFDFhO6dTBF9+Uo/7YddITSyOxgL4a7Z6ucU71OJughpcbq+WksnKPt7Jnr
	 YZFQKszFjFEcZ04CEYWl4nWQorfsXP9vnjHR8KEFD30or83EMI3vQvXVLipfUBsqdTOpo
	 5UaLRVganPpfzuLElWie+BazVTX1MQ6sFYZPAwCJzP9Ye3JMfw3GhfousXgiO/oIDVvCj
	 0rGLBkEF48NReRRaQznv5vz3My0GBvqMjHW/n6GjWyjhfQGH+s8bJuRCtKt7u86WMDqz3
	 mJxgwFlSYAkNDOYzbp1JKE4LoRtNQ2JVnFblXEoRjEQs0e3hXk/9AeRg/7GQ1V6T9rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796865290;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=mvQX19EdgCMLJybzdckHUFqI24wxLR+S1I4/AlL7Q8g=;
	b=SFutbYjYaiQP95HWF+kiEgnnRatMpBgrRDIfLqLEGk+rokV8XR9H1G81dLcHG9h05YR6
	 ITZJf2PeDvjMzr8PDziYkMF9+0gIcX++AmfMcaUMcRzr6fLyTqS6GkQNrS3Jk5DPau9gZ
	 gXcWY48S4ohr6Tb620XckpNQ1Wo8lKuHm/smn204B3AL7VtHwX5NohSO4xrN2Mugw9D5W
	 s1oeNnvjhy0d6dLaifqgwreBiQbALlDWTrsMNdp/nMYZOi5YsjTQI/55KsVeVLnzscNnS
	 tReH00a2/h6ozV0/ve/MZrLYu85k9wBkMBLELq66Yehnb8TUJEmDG1QD3Nl8LylC5AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KcamfGEi;
	arc=none smtp.remote-ip=209.85.219.71
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DE9A606A31D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 01:14:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DE9A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KcamfGEi
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-91256a7b7b3so1475096d6.2
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 17:14:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796865289; x=1797470089; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mvQX19EdgCMLJybzdckHUFqI24wxLR+S1I4/AlL7Q8g=;
        b=KcamfGEi7B+yGQMSXdGw6qUNoRBQQufa6Nx3sGPo7GWH/5qWWy5wKjL+7WJpDg6sFX
         a/rumzJ53gGq25WLpuNi8PPkJA0rL0ZnfB26XvYzuFM3jt059xljdkvC956IwEzxNv9W
         a1pprVpHzDYqNrlgnyMvOoRWA3FX7mp2qxghHMumE4yFimTl/QLINEsoUjs+V+r+w9mV
         Ci2BXxNIm94ORlaMvo8vFyCkLzbV0KGt5v6Dge/WFAY1R2KxpD1V7qsEBRvzuIpgRWgC
         pJJtzBtfIz4OPXiBthZtYybgw+q3EaMAcNzN+GPfUEs49Mj1kdnJAjCPB4hzIVg2m5zI
         bVZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796865289; x=1797470089;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mvQX19EdgCMLJybzdckHUFqI24wxLR+S1I4/AlL7Q8g=;
        b=klK1kgs+Kt4hQx5Y4uRhntOriFrMx2qbASBoxTutvfiW0ETOPqqlcMKwlBkIsu7f/7
         GhcZwbVn9X96jNYcOYf8cEr7HPn/UDcXCm09x+XS4J0j01cRLLgEu+UP1HOAGxZ0UAXq
         GjK2xllvQd24fVTnePt7jIl8CfNGkGvT+WYIQrzCKo/VBxNvgsf+8dTHB9v8Jl5/ores
         /JEIwOnpfxBFJW0hQbwaDgsEyqBPfRcEJvYyiZHkEm1z7i7xOhqLcgLJlj/DlFVNavPJ
         f2CMoxAtfnZgUsTqtru1aHKY3FCb5TeQhmfV5mi9AOo1TGKBGXOwG/ImCCgzr1PVyNYv
         /2Xg==
X-Forwarded-Encrypted: i=1; AL+hErHy+nYmQ6yBjWwZjkx0UAqmU2V9h4ORdy4iK/jHivBxJE6t0DeJLH5K2Qx/Z4lsG8dxuGCx2IM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/W7eQf79ui5pUTw1qaqpxSdikjFAw0UZyiQ3oNbFYxtaR+ObC
	WBcqHD/0Pmxqp3wSzhkrg3B4ddmyNTRKn3fu/2w2xED/nM9RcJx0TFhnaXVfFn+XqyfO+/+I1RP
	uxwJJnU4Rgw==
X-Received: from qvbiw9.prod.google.com ([2002:a05:6214:f29:b0:921:3237:5413])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:ad4:5ae9:0:b0:921:d456:2999
 with SMTP id 6a1803df08f44-923c36e5799mr74119986d6.11.1796865288989; Wed, 09
 Dec 2026 17:14:48 -0800 (PST)
Date: Wed, 09 Dec 2026 20:14:47 -0500
In-Reply-To: <20261203160717.GA811382@bhelgaas>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261201-s2p-d103-v1-1-4304d05f8af8@mbzuai.ac.ae> <20261203160717.GA811382@bhelgaas>
Message-ID: <willemb.3659193a1ced8@google.com>
Subject: Re: [PATCH net] net: stmmac: intel: Do not call pcim_enable_device()
 on resume
From: Willem de Bruijn <willemb@google.com>
To: Bjorn Helgaas <helgaas@kernel.org>, arina.kharlamova@mbzuai.ac.ae
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Bjorn Helgaas <bhelgaas@google.com>, 
	"=?UTF-8?B?S3J6eXN6dG9mIFdpbGN6ecWEc2tp?=" <kwilczynski@kernel.org>, Philipp Stanner <phasta@kernel.org>, netdev@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, 
	linux-arm-kernel@lists.infradead.org, linux-pci@vger.kernel.org, 
	Vaibhav Gupta <vaibhavgupta40@gmail.com>
Content-Type: text/plain; charset="utf-8"

Bjorn Helgaas wrote:
> [+cc Vaibhav]
> 
> On Tue, Dec 01, 2026 at 11:14:13PM +0400, Arina Kharlamova via B4 Relay wrote:
> > From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> > 
> > intel_eth_pci_resume() calls pcim_enable_device() although the device
> > is enabled in probe and intel_eth_pci_suspend() does not disable it.
> > Since commit 77f79ac8de0f ("PCI: Remove struct pci_devres.enabled
> > status bit") each call raises the enable count. Since commit
> > f748a07a0b64 ("PCI: Remove legacy pcim_release()") each call also adds
> > a pcim_disable_device() devres action. Both pile up with every
> > suspend and resume until the device is unbound. The call does not
> > touch the hardware, because the enable count is already above zero
> > there.
> > 
> > The device stays enabled across suspend, so drop the call.
> > 
> > Fixes: 77f79ac8de0f ("PCI: Remove struct pci_devres.enabled status bit")
> > Fixes: f748a07a0b64 ("PCI: Remove legacy pcim_release()")
> > Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> > ---
> > I found this while checking the other drivers that call
> > pcim_enable_device() again on resume, after the discussion of the t7xx
> > fix:
> > https://lore.kernel.org/all/20261201-s2p-d64-v1-1-c9147b2eedb0@mbzuai.ac.ae/
> > 
> > With the help of an AI coding assistant (Claude); I reviewed the
> > analysis and the fix. Not triggered at runtime. Compile-tested only,
> > not tested on hardware.
> > ---
> >  drivers/net/ethernet/stmicro/stmmac/dwmac-intel.c | 6 ------
> >  1 file changed, 6 deletions(-)
> > 
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-intel.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-intel.c
> > index fcd8008545c2..d624f61a35d9 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-intel.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-intel.c
> > @@ -1269,15 +1269,9 @@ static int intel_eth_pci_suspend(struct device *dev, void *bsp_priv)
> >  static int intel_eth_pci_resume(struct device *dev, void *bsp_priv)
> >  {
> >  	struct pci_dev *pdev = to_pci_dev(dev);
> > -	int ret;
> >  
> >  	pci_restore_state(pdev);
> >  	pci_set_power_state(pdev, PCI_D0);
> > -
> > -	ret = pcim_enable_device(pdev);
> > -	if (ret)
> > -		return ret;
> > -
> >  	pci_set_master(pdev);
> >  
> >  	return 0;
> 
> This looks like another candidate for simplification.
> intel_eth_pci_driver already uses generic power management via
> stmmac_simple_pm_ops, but that ends up in intel_eth_pci_suspend() and
> intel_eth_pci_resume().  Both of those look like they're probably
> redundant and could be completely removed because the PCI core power
> management should take care of what they do.

Arina, is that a better approach and skip the current fix entirely?

This late in the cycle, either is net-next material.
