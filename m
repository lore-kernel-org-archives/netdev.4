Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796347710;
	b=oW8aE8mGcTUDT/nuOLmbcL8AvxvJDIDztMHQjNnzFbhE2r857axwXIjBNcHT9P5EH2wH
	 C9HGxm47wQLKud+5/F/dYQuxuABAqwwOxtoYFINDBhmq+b7ciq/V3mj7aNSX06E0cI/jQ
	 czClYWSskdNLZZFmHcFdhOjnlFiz6m4KuZj8/F3umhz9TKk4r1qXmupCfFc0tuF800CyV
	 wUXmSJ6i7gX73R84861FO95TmN4m+0za2wOuW4Q8OGfA6ClhdalQaBRNM2aa7LlpMJyLb
	 zZ4YpQeK1ehb0TccyVtutntIio8D1gDGrc4SQqjLAGroYwJNwU3M7PvEzZznrwmHNVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796347710;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=skkQchjBfkFhXWkNWTOKoaCmpJ+4rcg1FQ6ZHHa7E4k=;
	b=df/fJ9t+fMDAT5kAMTy/gikvweCbxMYvcrnXYY6vFC9IzTaoAn5EFUJVf1TlalIyJbjQ
	 UAqd3ZcwqlkQOcR+gS8iwWTCaTBHpuwYYySHT38rnbaV25McQYbtJR80YmXnVmiZmxlLH
	 uksCcWgPNvc3CSKjRxBkIGU6ThaRDL1Hjk+KpyiqJ6Teqz7uUHdpkpvYsJm6VzrDRHLp1
	 OA4iWPz/KJFtXuSwvsb8Hs5FnGDwOuagtLNLolq+yfFOK6zo+cuk2wAPnKrnAqQqMiB7s
	 ICU+DFKL3HsmLM8Gh3yg5HtRvhndsJRK9xVO2gwNAM/F6mCVd86uNjKlPoEyr4P52fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=XVerN4l3;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15A0D606A322
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 01:28:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15A0D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=XVerN4l3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=skkQchjBfkFhXWkNWTOKoaCmpJ+4rcg1FQ6ZHHa7E4k=; b=XVerN4l3eYz0/Z9WggXAMM483e
	To8wU15rjcj/sDD4Od8LxxX+0mja1v+WrrdJUiV8LWfhOIFddiRsWGCKtRu48kmRQpL50MtyLlcy1
	vF16D6zDy/JSlfVP3hnJoSbTFCJ1lS7spHS5JW7IqQVmSuvG1j/GrZafYOdAYiUB8aD8=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xZI5y-0038I7-TP; Fri, 04 Dec 2026 02:28:18 +0100
Date: Fri, 4 Dec 2026 02:28:18 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: netdev-bot+sashiko@kernel.org
Cc: anthony.l.nguyen@intel.com, davem@davemloft.net, kuba@kernel.org,
	pabeni@redhat.com, edumazet@kernel.org, andrew+netdev@lunn.ch,
	willemb@google.com, netdev@vger.kernel.org, paweldembicki@gmail.com,
	dima.ruinskiy@intel.com, pavankumaryalagada@gmail.com,
	sx.rinitha@intel.com
Subject: Re: [PATCH net-next 1/4] igc: Support ACPI-based MAC passthrough
Message-ID: <671f03a5-8708-42fd-8ee1-2b63ed36d4a4@lunn.ch>
References: <20261203005042.348952-2-anthony.l.nguyen@intel.com>
 <179634646953.3146.945938889144604548@kernel.org>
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
In-Reply-To: <179634646953.3146.945938889144604548@kernel.org>

> igc: Support ACPI-based MAC passthrough
> 
> With this patch, igc_probe() looks for a system MAC address in the ACPI
> \_SB.AMAC or \MACA objects when the I225/I226 controller is
> Thunderbolt-attached. If it finds a valid "_AUXMAC_#...#" MAC, that MAC
> replaces the NVM MAC and the netdev is marked NET_ADDR_STOLEN.

MAC passthrough is a big can of worms with all sorts of corner cases
breaking systems. In general, don't do it. If you do do it, expect it
to get reverted at least once, maybe more times. That is what history
shows.

> > +		if (pci_is_thunderbolt_attached(pdev) &&
> > +		    igc_get_acpi_mac_passthru(hw->mac.addr)) {
> 
> [Severity: Medium]
> Can more than one interface end up with the same MAC address here?
> 
> igc_get_acpi_mac_passthru() evaluates a global ACPI object with a NULL
> handle:
> 
> 	status = acpi_evaluate_object(NULL, (char *)sources[i].name,
> 				      NULL, &buffer);
> 
> So every caller gets the same 6 bytes.
> 
> Nothing in igc_probe() ties the NIC to a specific dock. Nothing records
> that the MAC has already been claimed, and there is no way to opt out.
> 
> Every probe that passes pci_is_thunderbolt_attached() gets the same
> dev_addr. igc_reset()->igc_init_rx_addrs()->rar_set() then programs that
> address into RAR[0] on each device.
> 
> Some setups where this would happen:
> 
>   - both ports of a dual-port I225/I226 card in a Thunderbolt PCIe enclosure
>   - a generic Thunderbolt-attached I225/I226 adapter that is not an OEM dock
>   - daisy-chained docks that each contain an I225/I226
>   - an igc dock NIC next to an r8152 dock that also does passthrough

See the worms wriggling in the can...

	Andrew
