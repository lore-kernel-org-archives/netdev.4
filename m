Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797954539;
	b=yIj0Fe0rQ/js/GJkMS/zePsPKsWKwwXQ+1Ncd2BR/SEQ1FT8IoeVL6oDgzo1AKKbkcJN
	 is9K5pJYjJZtl4JLrTSKnpxx6PHQB/xrbG3JRr8j2GqgKSBZVFy+TpOvu4O2cKDpKK9Sh
	 lmH/qUhHw2vRGkR4Gz8FixdL70tKcfn2ij3/Q/xL4IskKjjPeJeO7TGRdondp47d2fh7O
	 IYr850QN99JaH9vtonk9dFRIvk5t4tLM6AewENKl/zToZeChx5JGcukOEHAWNugMjpn7c
	 +FBcyDlV46KPPMDJb1COrbIZ17ccWWeM+yKq0C5Rq3kgqYcB3hbEHvF4ACK0rws0AEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797954539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=F04hGE2cSo3lhOEYoq6lzbWq+rX3WVDOk7uNqOM+8uo=;
	b=FvveLdvwch4C9eHrbA84WieIVEcAExiryNG1NRZtWMPHkpTQ0xT4jRIbUHWQmk6Jx8nm
	 UeLBYQABSHBhjVucbTJV4ULbxkEzmMjH/GRKdERBUPIU+OeFMbv4YiA7qS+EaSO69Beus
	 ZvxTc88iB/n/6vJWTEkwtqh0Meg8hQKSwftA/y5ghrtpQ3duJPwXAL2YOOJL/Fdwd/eF5
	 v1XJz2D4BWuIklNYfmW7O17EkLmIapwf/dS2FgkGsSA9XDVGuHBfL+v3yZ555iHDhhRlN
	 AYD4YMamlvIqWog5Y+kEHe40V1hIW/W9BnJGE//RfSwrJA2L3x4n5oS4EBbOuQuqBag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KpnH7udB;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88BF7606A333
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 15:48:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88BF7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KpnH7udB
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f7607efdb3so7492775ad.3
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 07:48:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1797954538; x=1798559338; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F04hGE2cSo3lhOEYoq6lzbWq+rX3WVDOk7uNqOM+8uo=;
        b=KpnH7udBdmlr41Jw2mG5AXT7/Dy7ObdEtkYkBz3Fowu8Yn/eoz4chcm8aVvAN4MrYB
         o1zNB+jTeGQj1oOYMqMM6FSCgVMYf2GuhKUJCDSLHLuW/F/FU0pHRZyiiTTrWedNs3xr
         6rJjgZU8PNsRv0OxRxXmss3KsPCoCRVV3ywmPMxwLBirmT03Ce79FPh1zyytvptP21BK
         +txw+IYNhjgAgM2or9Oi9VouYGAlbwdaKJQxLKhKvI6uMbU15u45zVNRnj47aU8wx6Br
         rXEgP6FTaNNt4Bixeq2emhVs1IUYxSdaDb9lAYNoDH4RctNLk5GwtnSZx+x6qhteXQn+
         P75A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797954538; x=1798559338;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=F04hGE2cSo3lhOEYoq6lzbWq+rX3WVDOk7uNqOM+8uo=;
        b=ADK2tUaHkTwdOUbotzS7wt8vsFfq2iAm1D1cLzWk9xt7SVdlWqqPnTOYvO7vWpAC83
         R4tfMJ5N81ZN642SGCpCee270JR3v3xK1KjSJpOmh9WFDWMnx+6bOEwfoFimNhgfeYTE
         IAhNV9RBxJUKNnHm3vfzRi4/G9NBU6JFJFly6ewOvQlEk1C7ulOMRSEMHdXChJYLPpwL
         H7oQ9QJZ4cgaoTumUP+MKZRbKT/BOSxAcbv4au29Kce2QfW+v9z0mL1rW51AyNXvkEWC
         JF+qqXKso8L2aZoFqB5Dn4tu+MgEiSwEnJs1G4Li+JSffws546cS4losY2epNhsUnZUp
         fmhw==
X-Forwarded-Encrypted: i=1; AL+hErGJc53bGgmtBC0koXw/8r2Q9ZLrd+nPoKbjSCJs+UTvDthsOJpfu/0gnicZKXZg2wxTG7koR6w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRHoBXTqfO/qe/vyuFYo3NEyIfCFvEbSXn3IPvA9ZxCdM+OBmZ
	1YgPeqE7JMLDtB65iCDnSzvFnmDxwRfRG7ma11Ce4aQJcCzS8edMi5hPNjsMxYhAkRE=
X-Gm-Gg: AZFdTZdF3gWi6OMGzeFHOZROHgj0Yo+xA8OyRxYgUz1N22ou1vSAX/21Yj34DLSsulF
	kkrzGNtcQGlcq48RztCHuNAvYn2kUcFONocSJH4Bs2DtgdZZpw2uM6s8I3sMt6MEksCY/cZ3JQ8
	RFYo8ydsoI2yl3UKT62uLR9VXt5JMVL77ivRNQ4wfC0MEQjzRb8AIhreC/xiYkEBJ8u01mmjfKZ
	uS6fd+DAP1Q4dOtYLTJ5A5DLR4Nczp1yZgBqQZiM3c0N0E9SufbhggVRaTWr+QQMUlyQBTgdMcW
	JMH1qKR5E7T2BZ1h46LrUTFGfDzZi4O8uGVo6WE7b2Ltc6gY82hCgVnv2tTo6AkycUULC5VU4nN
	6+mP62yo6/0HPwGcVV179Z8mfAY9HKWwkplxafM7V7K9Qrvhn5uxWiFsjMn9eCh9oWxE6f8fcNj
	+uPpbq8cYRcoLfRIbdrs59dA9aOtf2CuqRYxx5eGELUHTWL7WoOR1kSmzQhtwS0YLFelsMCaH9m
	SgXP16PiOuwBzIztniga+yenebLygDcyiYIe3AZFE6ha/k+2QxDYqweklNc/wdcFk10so7DjpRz
	I1VE/tF0J8G/HtX5O4VPIsn+vwqpL0mzf1GEI5Pe/QgAbApRJMUIYq9D9DCsm72R
X-Received: by 2002:a17:902:e54d:b0:2f7:5d3d:43c6 with SMTP id d9443c01a7336-2f77210a41emr24703785ad.4.1797954537821;
        Tue, 22 Dec 2026 07:48:57 -0800 (PST)
Received: from localhost ([2a03:2880:2ff:52::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a19de81sm71965275ad.5.2026.12.22.07.48.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:48:56 -0800 (PST)
Date: Tue, 22 Dec 2026 07:48:55 -0800
From: Joe Damato <joe@dama.to>
To: Lorenz Barta <lorenz.b.barta@gmail.com>
Cc: Tariq Toukan <tariqt@nvidia.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org, linux-rdma@vger.kernel.org
Subject: Re: [PATCH net-next] net/mlx4_core: remove unneeded local variable
 err
Message-ID: <ayqb598CmJwS+IUZ@devvm20253.cco0.facebook.com>
Mail-Followup-To: Joe Damato <joe@dama.to>,
	Lorenz Barta <lorenz.b.barta@gmail.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org, linux-rdma@vger.kernel.org
References: <20261222131815.49288-1-lorenz.b.barta@gmail.com>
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
In-Reply-To: <20261222131815.49288-1-lorenz.b.barta@gmail.com>

On Tue, Dec 22, 2026 at 02:18:15PM +0100, Lorenz Barta wrote:
> Remove the unnecessary local variable 'err' in
> mlx4_SET_MCAST_FLTR_wrapper() and mlx4_SET_VLAN_FLTR_wrapper() and
> return 0 directly, matching mlx4_DUMP_ETH_STATS_wrapper().
> 
> Found by Coccinelle (returnvar.cocci).
> 
> Signed-off-by: Lorenz Barta <lorenz.b.barta@gmail.com>
> ---
>  drivers/net/ethernet/mellanox/mlx4/port.c | 8 ++------
>  1 file changed, 2 insertions(+), 6 deletions(-)
 
net-next is closed so you gotta resend when it reopens, but you can add:

Reviewed-by: Joe Damato <joe@dama.to>
