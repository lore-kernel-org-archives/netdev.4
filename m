Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343589;
	b=UVsq3tO/KUKnR345t8MHAXgbPHpXHvQYmBc5PNjx2Rfhc6Gnfs4K2iIWmxpUPGkuMjgA
	 aUEkM3uxMej6HHbvMdIPr4rEz/vVoCjlwQlRqXNpD+lSELXeDqZwrrqTz6tkTQkq1Bj/I
	 4iG8plCE0J7O5aAYD6E6IK2SXS1Mm3Q4tAascaa1yqC7l/JRzftKi8CCWlbEGxU4HbscD
	 mb9NbxHmDNFzn4Pt6v9yfP3FccrfbDnH0LHqCB78Tr1waqyardWwI78guUH+kdwtqGG45
	 1fdUd36RdU0CmltGn2aHJ0qXiqRA5BvN6fF4CtC5HwpeUEauj6k4QaGWRhV0+E+oJHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343589;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=xqdBu4+F4SrTQYaFAg1VU04+8YBFOOE+VUP42Iz8364=;
	b=2gjZS7vZJhEN7QOXxK10DkmhMD5fmvjt9D4vBL/l/pAP2B9mQP7xufihqLNf/B1wi5tz
	 I2ZEDTO2ivoV1IoGRBAjxtTQyKL3DwToTeP4jtU/9DYRY4ZwavMDuyE2hMH1b24GtYSCr
	 lGMM/Ce2nWGx3m1nAkOJtRBinvGuXslvPj38vbFT7qqSb2/SJXGIFj0P9UfPb4m8kwnev
	 8UkkxPXgYZludICIJ1s1FR54eNPRQWzQsPWBNH9+A7xCsRiWjE3mEnTE8BmjuMGj6vsuy
	 ssnMhuaURLVz2wdgNN7L6IKLnP7J8plhxvyVnqXcjztWWztCYumagGC+ti3xw3xFcKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=aWTLmDrM;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CF55606A31F
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 14:06:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CF55606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=aWTLmDrM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=xqdBu4+F4SrTQYaFAg1VU04+8YBFOOE+VUP42Iz8364=; b=aWTLmDrMfNMs0C/CGbtdnb69RW
	lyfQazPQuQojSf8tIl82vgRlhO2kXMEBfXl8eDX0DlZXb1IqGlq3H6nweFYIq04/y7Jh4ur3FcYU4
	O/IM0oRfJQ0RgP6y8pMAndGpGf9aV0YaRkeCX8VbwontU8jZ5T/Isyn9Npp+UX2kXABk=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xdTAd-005IYh-9H; Tue, 15 Dec 2026 15:06:23 +0100
Date: Tue, 15 Dec 2026 15:06:23 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: "Wang, Crag" <Crag.Wang@dell.com>
Cc: "dima.ruinskiy@intel.com" <dima.ruinskiy@intel.com>,
	"acelan.kao@canonical.com" <acelan.kao@canonical.com>,
	"andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>,
	"anthony.l.nguyen@intel.com" <anthony.l.nguyen@intel.com>,
	"davem@davemloft.net" <davem@davemloft.net>,
	"edumazet@kernel.org" <edumazet@kernel.org>,
	"jtornosm@redhat.com" <jtornosm@redhat.com>,
	"kuba@kernel.org" <kuba@kernel.org>,
	"Mali, Narpat" <Narpat.Mali@dell.com>,
	"netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"pabeni@redhat.com" <pabeni@redhat.com>,
	"pavankumaryalagada@gmail.com" <pavankumaryalagada@gmail.com>,
	"paweldembicki@gmail.com" <paweldembicki@gmail.com>,
	"sx.rinitha@intel.com" <sx.rinitha@intel.com>,
	"willemb@google.com" <willemb@google.com>,
	Dell Client Kernel <Dell.Client.Kernel@dell.com>
Subject: Re: [PATCH net-next 1/4] igc: Support ACPI-based MAC passthrough
Message-ID: <1f1080be-b3c4-4f0c-82ca-4f5f54627af8@lunn.ch>
References: <DS0PR19MB464661A78933773596359A935F925F2@DS0PR19MB464661.namprd19.prod.outlook.com>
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
In-Reply-To: <DS0PR19MB464661A78933773596359A935F925F2@DS0PR19MB464661.namprd19.prod.outlook.com>

On Tue, Dec 15, 2026 at 06:34:23AM +0000, Wang, Crag wrote:

> The use case is to have MAC address preconfigured at the system
> level by the machine owner or corporate administrator to enforce a
> managed MAC address within the corporate network. We do not expect
> users to easily opt-out of this configuration, which is why the
> implementation is at the kernel level.

The use case itself is not the problem. It is all the regressions it
cases for users who don't want it. They suddenly find their MAC
address has changed, they no longer get an IP address from their DHCP
server because the MAC address magically changed. They previously had
two different IP address on there two interfaces, now they suddenly
get the same IP address on both interfaces, and warnings about some
other host on the network using its IP address, or one interface not
getting an IP address because it has already been allocated to the
other interface etc.

You need to ensure the feature does not cause regressions.

    Andrew
