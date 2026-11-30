Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796007200;
	b=2NJS+7I4HN2tiDXXuRFp8LyJ2hETtuzJM8wsLMbiRLUs9rBX8NggVay186axX91rF9rz
	 xvX3j+tBlCCggGj2wmqWfs3ZiMxqakPUx7SNGrVSX1sgcoHfdLdMjQl9g/L+07DaS2e6E
	 36le47rszmMnPiXUwe1B8QQC3q7+t1p1fy8rHquPSVzaaA69QSYD/TICnuVuaeL9WSSWo
	 DQV9oQ094cAJtzVCDGk2N5C8iC3QE4BHE9OYt4vMWU3LaGSX0oGR9/Oy1sz1H2SnD3DPi
	 i/M7LwA1OHkJF7efP2LPcYaVO1KW9T6z+NddawYwumn0UJcA/FCnWfkx4Gh2f9QvwEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796007200;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=feD6ot6/US0JmShXLI0aeaTGOhoAbp9zK9vjFtgIgI4=;
	b=dG6bcqhbwZvVxU7BeSttWSc4mXlDN9YH9uKBMoci295oj23wj1ZD+MSTIRY3nX+v31G7
	 i9otiey372310z7Zxexb3cF86czJzoBeshK0xbFqk41UQYNSitv6TBPNKDFqz2sKCpb+B
	 zuLnK8YachP23QUIQqscuxbYCVlgfkzc49AcCA1F09jsnFH0y/F994FV9f51NSXPwT6JP
	 rxnyVEJbe9NSk64pi0P/AO8wRxxCmyC0lxHZZhVr9jhjBUV6vNn3mUzQML1EKJzO5+GpV
	 hdnbThijVpD0YU9Hh0A2CEMxymB5k/RwYXpfokTeGpWsPy2afq5X3O5+u99td3EvnKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=zHKPHaCH;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94FDB606A325
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 02:53:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94FDB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=zHKPHaCH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=feD6ot6/US0JmShXLI0aeaTGOhoAbp9zK9vjFtgIgI4=; b=zHKPHaCHnzOCWgEEPBW2L2b1PS
	Nagn+bTIaSqOCbP3bjAIX7VR7RLCa8Y6XLnP/wN/0nRyguEVdJRv1DYJWbodIMNRjmGZUaclWfufn
	oHQT/XyPqfN++4HovhmG4UyiIi3ECcrT+ispCPwKiQm7Xbw8kac+Tfqp8/nJ3viuXmII=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xXrVx-002GSZ-5P; Mon, 30 Nov 2026 03:53:13 +0100
Date: Mon, 30 Nov 2026 03:53:13 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Cc: Christian Marangi <ansuelsmth@gmail.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	kernel@collabora.com, netdev@vger.kernel.org
Subject: Re: [PATCH net 07/14] net: phy: as21xxx: Write IPC payload under
 ipc_lock
Message-ID: <a606fc71-0c68-4f69-8a43-b6193b16bff8@lunn.ch>
References: <20261130-as21xxx-fixes-v1-0-1bd2eae6ccbc@collabora.com>
 <20261130-as21xxx-fixes-v1-7-1bd2eae6ccbc@collabora.com>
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
In-Reply-To: <20261130-as21xxx-fixes-v1-7-1bd2eae6ccbc@collabora.com>

On Mon, Nov 30, 2026 at 02:55:14AM +0200, Cristian Ciocaltea wrote:
> aeon_ipc_send_msg() writes the message payload to the shared
> VEND1_IPC_DATA registers before taking ipc_lock.  Two concurrent
> senders may interleave, so that one overwrites the payload of the
> other before the corresponding command is issued.  The firmware would
> then execute a command with the wrong arguments.
> 
> Take ipc_lock before writing the payload, so that filling the data
> registers and issuing the command happen atomically with respect to
> other IPC users.  The argument checks remain outside the lock.

How theoretical is this? phylib operations are protected by the phylib
mutex. That should include LEDs.

What is outside of phylib is things like hwmon devices. Does this
driver have any paths which don't take the phydev mutex?

The patch seems theoretically valid, but does it actually bother
anybody? If not, net-next.

	 Andrew
