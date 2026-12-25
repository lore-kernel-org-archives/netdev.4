Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798189948;
	b=M7vo/0Oy1RnO0zTTNH6I5Vv3/5Lh65ZGG1l4miNMT1iZ3NQqv0FAHoASNeST/p3lVrLl
	 Kem7x4yrLnjItJuizOn4gMnbS/aFwLOgCSHu/k9jmlgu3KFAbp2g0pIPjrIs51uBkjfuP
	 aUo5Fa0vfNm5t4AUJyrsCYOn9qmfb5+eMNrxlqiF8jUTGAHKq0UXHzQKNweW4cyfMFNke
	 c5KsqhduJEZPyndbeL4gFfDi+RaTTidgR4I2yLis1D/AMZUJ5Tww9VYh+NB/AgKhTEUI/
	 zhUeUeFyBkQQFQAhSuAw3SdSSQjIlv2civUdRRWPTfvtEcCQRDnO3eiOY1Iv9AB9X/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798189948;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=OPKcNHzapi8BdbkGTtajzudCFlteh7g7NgpVcPl4gK8=;
	b=MOVwnVScJyTMzbJ8d5mqI3nTuNpxdAzAjKnWpQyLBR8Eclpu2sPikSCmpirsl0TcmLCt
	 CW+QBwD0P95IeFSxC9Zfcmu23QGTHbGuq9Ut8tWopQJcS2pF+PNqyONkZQPI3DYJZksfs
	 VcQe/h/3zkjzL9rKZqKLlNJYK5vfVGLTiuLH9t+XOB9sMwD5fVVVf42uYV2ca/mkcBNhC
	 YjYrPBHpNGGKF1iwHQIT5uMlV414mmFvCahmzBKFfSt+OEl7cTyLLmwvICo1gDVVTREl2
	 euW8A1P7Ftvwh1Jfgn39toTHVmglP8aiYRYNhFxUGWwop8ET1Rzz0/OVCVgE7EEJhUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=lZynRuXO;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A412606A31A
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 09:12:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A412606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=lZynRuXO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=OPKcNHzapi8BdbkGTtajzudCFlteh7g7NgpVcPl4gK8=; b=lZynRuXOIV5nXleXur65wLOFr/
	B7+GhfZcgS5VCwDmq88YfnRsFjalxsgAaLxWU7eq5NrWhbeR+JvYlNwoCO4/rRaRvCS63rtBha5I8
	EJb/zvb41f8aekyGlXoYNia4DJXdgSsGrj+3D2bhTHeok19DFXNQ0F2C9fBo/xUNS1AM=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xh1LX-0071pl-P5; Fri, 25 Dec 2026 10:12:19 +0100
Date: Fri, 25 Dec 2026 10:12:19 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Jakub Kicinski <kuba@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Subject: Re: [RFC net-next 3/4] net: phylink: check has_c45_regs for SerDes
 mode switching
Message-ID: <9896a7c0-a025-42a1-9f5b-a34d5988947a@lunn.ch>
References: <20261225035510.1254120-1-shengchao.guo@oss.qualcomm.com>
 <20261225035510.1254120-4-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261225035510.1254120-4-shengchao.guo@oss.qualcomm.com>

On Fri, Dec 25, 2026 at 11:55:09AM +0800, Shawn Guo wrote:
> phylink_validate_phy() assumes that a Clause 45 PHY without rate
> matching may switch its SerDes interface with the link speed, and
> validates the PHY against all interface modes. That depends on what the
> PHY is, not on how its registers are accessed, but is_c45 is false for
> a Clause 45 PHY found via Clause 22, so such a PHY is validated against
> the current interface only.

I would be very pedantic in the commit message.

   but is_c45 is false for PHY with Clause 45 registers found via Clause
   22 bus transfers.

We are trying to cleanly separate the concepts of bus transfers from
register spaces. So the commit messages should reinforce this.

	 Andrew
