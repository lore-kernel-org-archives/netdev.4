Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796596733;
	b=UsVTJYPDRdR6toX75A57mbC1zIbC03Q1H21q6KjMoBDWeLnE4KfwuLsVkA4feuUB3k9b
	 66xPjUYbZMyEBgKb/HHxTeEvV2rD4OxWyqRS2yLA6tW7Xsiw51v23c6kt/t7CtbH+Vabj
	 Tt/wNib0f5a9BIuw37jdaMaa9yieKpBYwXd/CQ8W+0kvNQ9tK/zVd/mJO3XnLZu3+mtS8
	 7WSt+0KSMiGTvswiIYN/yT9aL+/tJyjInez9b9c5899w93t8lTbCxFHWhfqc0uBUxo4xL
	 p2xOcrdXP3EsqhshyCW9OqMk/gvgjyKMFKZu9eh+g65/nFj1vCBC89qBT9PJhvTrzkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796596733;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=pfwGKr5+M2W3GDWn4SmX/3hZvbB1JTzzfM/IYSMHsuw=;
	b=qQD6MWNoXXkS/k7FQhIpquqprH4D54sAXpLgrH/x5PaINXOLUBY12+Eg27becUSKUIIc
	 dE4mQGU+7j9FgAP2yH7q9TbpxnwWIBy+yy5nbp9V9qx+v2sqFpH3ven9wSBxojTSEWzwg
	 m1aWP/bwxEWxhaGNZH/lYhyhTtMcMdYsziwyFp+kpnOdDVy1/0RfUwc0fbym3ZZsFQxHA
	 SFtk/Z/RxEZ+XK+CGuhY5VQwCiBRLtGLv/i+clbQ3EexlzSTMeC9uJE2PbZ26dXaoLC6g
	 S/ZRkCva+HFJcP6RQvUGoK9yVhu9Wh9ttpVUZcE+C73DHvbna3VDZqYWrqy8hUKDahg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=z1KjtU4i;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D9FC606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 22:38:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D9FC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=z1KjtU4i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=pfwGKr5+M2W3GDWn4SmX/3hZvbB1JTzzfM/IYSMHsuw=; b=z1KjtU4ibrJbfbECoZHAuTdHih
	UygC4B1WGL42gE6Xooqkko0AuRysos9XoqQWn6DG5fHzY1e9NP4LcBeBTRatodrs1XyNfM0hN8HAQ
	ylaHsSkQ2DXxHgVySMiiAw+7YVqNUviikWenTf7NSKzFdWRkwPJa5MEHrwfh3leKREVI=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xaKsQ-003Zr0-I9; Sun, 06 Dec 2026 23:38:38 +0100
Date: Sun, 6 Dec 2026 23:38:38 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: "Ruinskiy, Dima" <dima.ruinskiy@intel.com>
Cc: netdev-bot+sashiko@kernel.org,
	"Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>,
	Narpat Mali <narpat.mali@dell.com>,
	Jose Ignacio Tornos Martinez <jtornosm@redhat.com>,
	anthony.l.nguyen@intel.com, davem@davemloft.net, kuba@kernel.org,
	pabeni@redhat.com, edumazet@kernel.org, andrew+netdev@lunn.ch,
	willemb@google.com, netdev@vger.kernel.org, paweldembicki@gmail.com,
	pavankumaryalagada@gmail.com, sx.rinitha@intel.com
Subject: Re: [PATCH net-next 1/4] igc: Support ACPI-based MAC passthrough
Message-ID: <a848a83b-68dd-4304-8bea-d9e8ea2a2490@lunn.ch>
References: <20261203005042.348952-2-anthony.l.nguyen@intel.com>
 <179634646953.3146.945938889144604548@kernel.org>
 <671f03a5-8708-42fd-8ee1-2b63ed36d4a4@lunn.ch>
 <f39721e8-5944-4c90-95fe-9ce0c03636ac@intel.com>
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
In-Reply-To: <f39721e8-5944-4c90-95fe-9ce0c03636ac@intel.com>

> Indeed, my experience also shows that MAC passthrough is difficult to get to
> work smoothly. That is because it tries to balance ease-of-use and
> "seamlessness" with generality and "not breaking systems".

> After trying many approaches, we narrowed down to this particular
> implementation as one that balances these requirements in a way that seems,
> to me, near-optimal.

This is wrong. You are not trying to balance "not breaking stuff"
against new features. Linux has a long history of, no regressions. If
a regressions happen, it needs to be fixed or the code reverted. In
the past, nearly all mac pass through implementations have caused
regressions, and have been reverted.

The LLM has pointed out how such regressions are going to happen
here. So all we need to do it wait form somebody to report such a
regression. And then the code will get reversed, unless you can fix
it.

> The can of worms you refer to is indeed real. It was spotted by the AI at
> every step of the review. :) Having considered it, I have still decided to
> go forward (with the appropriate limitation of checking Thunderbolt docks),
> mostly because of point 2 above. I just don't see a way to protect against
> every possible corner case, without making the feature worthless.

It is actually quite easy. When you add support for a new device, add
mac pass through in the first patch series for the device. If the
device was not supported before, you cannot cause regressions.

Just don't try retrofitting mac pass through to an existing device.

	Andrew
