Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280987;
	b=tlw/97LHHu53hIfwC3IudfRuFzck+WwoKqWOTvHLt9L/GtbxtmkE0sWgQyNk625OeTFd
	 J/2Yk3s8eqhoJ0WeYqr2BBGai+eHv67KX4/kPPjkXYaHvp5ua0MbEnxwtrRqB2s9Zswkh
	 e+5VwVWMtkX77eosYxswH32rhjEu1zYygHTDQ8G0Uj47E/fcpbJMIWpQXo+/2IriAU464
	 n3LBITO6bQdD6tpkCwRT+PioRQRjpHSOcfVfDMvTmW8mGsuH2sYdbGSlekijLh7CM6WSF
	 uBwxeNb+C6d+206nuSY9EJ3yJVGmFa+SbvFMcTN8Ancizk29EZQMGlCgtw6o/WDMa5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280987;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=/+hb5ZKOEkLsrxnm62NzBcr7hTqSVK1uWuZ6ZUIcexY=;
	b=gLfF4X9iiQng/F54ry07UaZ3v0fSfNK8qxW+k2cwC2OoFY2u37DkTzyyob8e52xZ8JDY
	 FbXVJSXNjDYowIEWJv+aSE6qNCk9+x2W/plQLx7o1sgD+lbXr0p8zT+nLTh9IBJD50gFB
	 IPhLO7EgT/MKOlu2aBJ2vXdK42151UOV0c4lYzDzh0dTg4wembuzl6OJjkSncZQkuo949
	 FXG+ZOzbi82G0lU14q6wF6p7YxDobO72lFPfPfJZnFUN5jo5NJ72wG9xcU91sR0Fkxf9Q
	 7GctD7+0X2/nJyDmpgP1oQ6FiEq1fJk8TUpFvkSFBnjf/7ZdvAl0BzKcKHIGdpS3C7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ODZzmLr5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2140E606A338;
	Mon, 14 Dec 2026 20:43:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ODZzmLr5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C852E1F01564;
	Mon, 14 Dec 2026 20:43:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797280987;
	bh=/+hb5ZKOEkLsrxnm62NzBcr7hTqSVK1uWuZ6ZUIcexY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ODZzmLr5QeGMv6ksW9y4EiYMlK1Lj3pwvDoxXa+g3/uEhOT5bBFSNDwK8LT1D7v/f
	 ELDSskQLudSDfixx+gzksyR65kRSF/GobbhIZz988+J8APhkwKSXTh0RGxjx20PoS2
	 UpsTo1Hf1dwsvP+5r7g7+Y6xSten8f0/aSpj2GwdJZNSapIvkXJzxWW0Eq/JUANtbP
	 LAduYweMO5rEV+9er6dItE/cOeJUNa3E4dEjBwS8CTkr0tSdoGYdV3QNvbWKqzmxAy
	 NpTs2WDeLoR/33t1Q9jNPXdzqKOA3psfvECBsrYa+GlCRaMF3rjZ62ox4I20pSbC1I
	 PCTBDgaTxxeFA==
Subject: Re: [PATCH net-next v3 2/8] docs: networking: Document IPQ5332 as a
 supported SoC
From: netdev-bot+sashiko@kernel.org
To: mail@tk154.de
Cc: netdev@vger.kernel.org, jie.luo@oss.qualcomm.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, willemb@google.com,
 horms@kernel.org, corbet@lwn.net, skhan@linuxfoundation.org,
 rdunlap@infradead.org, quic_leiwei@quicinc.com, quic_suruchia@quicinc.com,
 quic_pavir@quicinc.com, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-doc@vger.kernel.org
Date: Mon, 14 Dec 2026 20:43:05 +0000
Message-ID: <179728098537.3136.7376742391301658339@kernel.org>
In-Reply-To: <20261210193823.1419650-3-mail@tk154.de>
References: <20261210193823.1419650-3-mail@tk154.de>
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

- [Low] docs: networking: ppe: misstated IPQ5332 MAC-to-UNIPHY topology
  in ppe.rst

--

> diff --git a/Documentation/networking/device_drivers/ethernet/qualcomm/ppe/ppe.rst b/Documentation/networking/device_drivers/ethernet/qualcomm/ppe/ppe.rst
> --- a/Documentation/networking/device_drivers/ethernet/qualcomm/ppe/ppe.rst
> +++ b/Documentation/networking/device_drivers/ethernet/qualcomm/ppe/ppe.rst
> @@ -118,6 +122,8 @@ PPE driver:
>      through the UNIPHY PCS block. Each MAC block includes the GMAC and XGMAC blocks and
>      the switch port can select to use GMAC or XMAC through a MUX selection according to
>      the external PHY's capability.
> +    IPQ5332 has two MACs (MAC0 and MAC1), connected to switch ports port1 and
> +    port2 through two UNIPHY instances.
>  - EDMA (Ethernet DMA)
>      The Ethernet DMA is used to transmit and receive Ethernet packets between the PPE
>      ports and the ARM cores.

[Severity: Low]
As written, this sentence places the two UNIPHY instances between
MAC0/MAC1 and switch ports port1/port2. That contradicts the rest of
the same MAC bullet, the UNIPHY description earlier in the document
and the overview diagram.

The MAC blocks live inside the PPE switch core and map directly onto
the switch ports (MAC0 to port1, MAC1 to port2). The UNIPHY PCS sits
outside the PPE, between the MAC and the external PHY.

It's only documentation, but readers will use this to understand the
IPQ5332 datapath, so it is worth getting right. Wording closer to the
IPQ9574 text just above would fit better. For example, MAC0 and MAC1
correspond to switch ports port1 and port2 and connect to the
external PHYs through two UNIPHY instances.

Can you reword this in the next revision?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210193823.1419650-1-mail%40tk154.de
