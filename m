Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536347;
	b=tKLdbwsbv22c1qDDFOiNGseiHR4Ihct7U7b/rRpGMHOgskFPx1u4w2b+pSDWlqEMXJT/
	 u37RihHXWmJtgSY8ti0+Abpk/k9cmGyyxuqiu81TMyuuAxJXGmxolJBx8wd1Pr64QTL0U
	 jkkdm2vCNS4iXc5IZZTAXbplQKqbSWEXfJhrUPxBgxF+qSuCnOvFcjHDaS9dhf7W+fyf1
	 qn21qGZKjrSPULMdIDtT6hGu1zClRZnSsUOPJLCOS5V4YZftmyZKWLqyuU/tt+mouPwsh
	 qBOTzmPt/zvOaj6cztqweoo6FzqV6IiYkJRLcn3Ov3CZaif6Hkk3wKuN5xtYKbXOTfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536347;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=/gDEAqRFzT+eucB0PwAJgfDuwxGF82USwEC7qzJ7KrI=;
	b=dCrvU9TrrwxtxMsJEbOWhJzPto5F5iVZgI3dEtUhHIBcGqAzCrz1YrSPdXTmxYir0NfL
	 lUcL3ZpWdA9l77nzd/sUdULjmRRdTyA1XIc+ObiBHT5kH0ledQi9DGDls0TV7/DuWHvN/
	 W+rS41VliqJhY3fddgWvb/5Aj8TSROvGVQOxO6UmdAACY/pkMBxQDPPhPGgZjJf1FgvmF
	 RCRDufrJj/fbRty+oJfsiJg+ktRZfnzT7ERFyfeUF9cD9EIhuWRTv8GaEUe7cLjy/Vu4K
	 n74MsHcawrSOyGP/tU4jrkgyXkGUJjwcm4N/XuHRqlyBG4UTpLg+EKxkj1SO/Tm/5BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=3hvNWqWX;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 121FE606A323
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 19:39:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 121FE606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=3hvNWqWX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=/gDEAqRFzT+eucB0PwAJgfDuwxGF82USwEC7qzJ7KrI=; b=3hvNWqWXjQJqAmNDPD1ULgIGFa
	7VnSGkzYUPiYhycvO1mmdDxAr8X9wd5tkYc/tpAu6batxH1sUpjv5fylnDU2zFDva2KSfhtYPLzks
	wfTB+feAtyWy1kBurUnoAK1Ja+Joy4PqjToANxMi3tiyVTtj3445ldX/xjpUc4nQRq5A=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xeHJQ-005kSj-R5; Thu, 17 Dec 2026 20:38:48 +0100
Date: Thu, 17 Dec 2026 20:38:48 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Tobias Klauser <tklauser@distanz.ch>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Subject: Re: [PATCH net-next] liquidio: omit unnecessary memset of netdev
 private data
Message-ID: <a684bad8-1eaf-447f-8782-d61f6bebacb7@lunn.ch>
References: <20261217105015.30630-1-tklauser@distanz.ch>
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
In-Reply-To: <20261217105015.30630-1-tklauser@distanz.ch>

On Thu, Dec 17, 2026 at 11:50:15AM +0100, Tobias Klauser wrote:
> alloc_etherdev() already zeroes the private data, so there is no need to
> clear it again in lio_vf_rep_create().
> 
> Signed-off-by: Tobias Klauser <tklauser@distanz.ch>

Reviewed-by: Andrew Lunn <andrew@lunn.ch>

    Andrew
