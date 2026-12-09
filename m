Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831743;
	b=s23c3S5admOyl2DWbCGjR8bDDLHARByQJWnkzHnNLiVPWueLLIYXA4Vk21YENh4+v7GZ
	 3NgBPKcpN/KcpjR6a8wAG1RH+W9v2O0gJA9837X1i8zXtBGVnA5KlE9XjReC+GngWL9B1
	 0fnsWIWWyU3TgUyaNn7TgwwxEzU69qN8SXDBsQzu2avWLXSgBQ8yb+9L1lbEoqu7e6GmL
	 plsKyADCjo05F7YSAd4hKacoYTZycnSuBqJxHJs5HaiDW7AxA4NmS5QOJxQR4PQJj+XIy
	 luf7u0+DAdsvwkDRaZ1Mvaf+buy23DH2+NHjv4eX/fGF3fFTA4DDU1JOW/SUY8GJ0qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831743;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=ISmTXoGRi7Vz5EFQ+4oXsJNf9+1l8T4Vv5wUPmHRpw4=;
	b=tL9/eXWLjY8kdY+2uXgH9ChiBLFTAIPdjP8TGPu3dxVQAv7kLzo7g48akyE4q36iZ39I
	 PFWEoMFfxvj3FWh5SJwfu8pHpt1oeI/fWyTegIONhQUSIe2np2uxnbTKi5s/U3w4IQAmq
	 YdPlNK5k9zX1F5qNGJLgiasTP6egNu83CIGH/O/IiYwyRnd0j4jVhoOV124IXaMXnn7tl
	 9wQGTHjrI83qu/ywqOxe/Fu32osMgW8CrfqsUUtwM+uD/hJPWyUspquYSDamzJj/DgT4X
	 kQP/iRgnO/zRdoIQQ9oYx32gSZv+Rnj6f8WdyfuW8KT4js7I3LgG9Bvl8Az8Si9eB+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=qrzS7IUo;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 288E2606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 15:55:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 288E2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=qrzS7IUo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=ISmTXoGRi7Vz5EFQ+4oXsJNf9+1l8T4Vv5wUPmHRpw4=; b=qrzS7IUofABSGc/DRCJ8PUiy8m
	fYSdavJILssuWqVR4O9mRceot5uZlo/vs1TtZ6rZepeHYJFL7DWlqZvudR7xC35SkXk4eed8F1LX9
	QM5B53A7WIYtCFqgNKkSI2shk/Txlor1Jqj5CP5hdexPHD0Xp/VTDWCflNaETLlwY5To=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xbK10-0049yP-7J; Wed, 09 Dec 2026 16:55:34 +0100
Date: Wed, 9 Dec 2026 16:55:34 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Cc: Christian Marangi <ansuelsmth@gmail.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	kernel@collabora.com, netdev@vger.kernel.org
Subject: Re: [PATCH net v2 02/11] net: phy: as21xxx: handle odd firmware on
 loading
Message-ID: <75fe1235-cd5c-4ea7-8269-9bcf1a3852ed@lunn.ch>
References: <20261209-as21xxx-fixes-v2-0-a867366a7806@collabora.com>
 <20261209-as21xxx-fixes-v2-2-a867366a7806@collabora.com>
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
In-Reply-To: <20261209-as21xxx-fixes-v2-2-a867366a7806@collabora.com>

On Wed, Dec 09, 2026 at 05:22:48AM +0200, Cristian Ciocaltea wrote:
> From: Christian Marangi <ansuelsmth@gmail.com>
> 
> Even if firmware for AS21xxx should be always u16 aligned, we can't assume
> this will be the same forever. Better address this by simply validate the
> index before reading out of bound from the data buffer.
> 
> A zero padded buffer will be passed to the AS21xxx mailbox in such case.
> 
> Fixes: 830877d89edc ("net: phy: Add support for Aeonsemi AS21xxx PHYs")
> Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
> Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

Reviewed-by: Andrew Lunn <andrew@lunn.ch>

    Andrew
