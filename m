Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798914498;
	b=18pnGzmC917OBeADq1A4K6ZHxC3JbamHjDpuKqOVO/q2KloTG94lpyMer9JbVKojHmlJ
	 dfVjjUriZJZJAOzWorAZVg2Om1dJKcJ3cyCQuXnP01vzUKAsr1JJ14ZSnludb50fJ56RT
	 hoegrVTMXtlByG5JEGtPfFMFwmre2c96qj//b7UbLjxt1DoOZ4VfzKVHxXBKMWwPLQtA+
	 WxT07IG5IJkl4re1t7EoosFhjaRg6EhZmGhcOJqvRoMoTIf6na2vrgLNB0HslUFsHrhgR
	 dQtuZCUnuXb/N+L3LQ2TJF/32IZ6Quz1fdxlBkOXWwqIKIspFePkYdwHdZXeeDYrBUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798914498;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=y9IxWbL5FMoHuS1P1n/GksMvattrwZ3627ySxDJroxg=;
	b=IdYaDuY1rPycgGAwapdZe+w7jfqnqqn5uVksiArsHGJSgBfJ4ggR8M8Gcn55WO16KD7a
	 8r3Iz0/m9N/HTviqTc5zp7sqfxvHB+qyR8iE9LQaX0jwQ6se+8WsWJMpIqSyqepqU5OuV
	 XZqiXjtxtWOSy6F8pfCpD+h3kK/JAg/e9mASeJ52CxCqrcgDVF3qFRNPR8y0dyfCC2YpZ
	 r0HwQ/bQSV94pGhrFSuIC2gRvevkSXf2W/gz5RfZ2LL5FiRjFPEVPtPwy1OXNl26/YbPc
	 HvQ1cmQekWG1ffKE4gVafamCrnZRDnfWH1ddfSxnZZsP4j8qaSBXCsub/G1KrEyoODw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=aqzs4rEY;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C95B0606A31F;
	Sat,  2 Jan 2027 18:28:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C95B0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=aqzs4rEY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=y9IxWbL5FMoHuS1P1n/GksMvattrwZ3627ySxDJroxg=; b=aqzs4rEYMhsG5jtOTWXEHQtJNt
	cKJsj/JnFZWVBXMrGvt8ZcTLp9oO0gLsuKHspBOZei04iyUuQQ2mZZ9hSv5UCen/cYbVrfo4hv46m
	xUO7PkYwhER+II46faylo1tR6L3bAYfF53wFJ/kCNcZSnZCNN+B8BqK8yfH61ZKmIZgo=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xk3pm-0080i7-HF; Sat, 02 Jan 2027 19:28:06 +0100
Date: Sat, 2 Jan 2027 19:28:06 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Amaan Cheval <amaan.cheval@gmail.com>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net] net: recompute gso_segs of untrusted packets in
 __dev_direct_xmit()
Message-ID: <b120c282-48aa-487f-9b4e-6cc43f4f108b@lunn.ch>
References: <20270102175342.687162-1-amaan.cheval@gmail.com>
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
In-Reply-To: <20270102175342.687162-1-amaan.cheval@gmail.com>

On Sat, Jan 02, 2027 at 11:23:41PM +0530, Amaan Cheval wrote:
> A GSO packet built from a virtio-net header is marked SKB_GSO_DODGY and
> has gso_segs == 0.

> __dev_direct_xmit() skips that step.

__dev_direct_xmit() is a hot path used by most packets flowing through
the stack.

virtio-net is just one driver, with many more drivers in the stack? Do
you really want to slow down the whole Linux networks stack because of
one driver?

Please look around and see if you can find a different solution which
does not affect the hot path.

     Andrew
