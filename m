Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=151.80.46.58
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426006;
	b=l6osCXXu5FTjRwhujfIFhxhTO+ynd2m4PW1YJrJkxdXcARSqbiP/FhSEQg696KYaR6bH
	 wSy2yngC2OtTtllGlEuOaiuUxECv5f9uo8dCiHiODr9gI64GhBsfZP20XoId4wUAi3OvU
	 woz9Cms0K6aNXAg7VHFE5z19B9wu1/0a7XyahflDrq24RSA2QIBakmJ4JsEsvoS88ZEx/
	 vT+kcP31JoEPGiipg6CZlrH6Qnl2/9GW8jxNJyjhYaaZYytcUCmfTlDx85T/sTABaiDnW
	 /lTkrnoP5HNjcPQDTMQpFabJJaJzSZSTdVPWCG/Dkxj7B7i4SoBaJF9HskjkYo2qLLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426006;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=zN6mIMrscNn717cZu9/e9+P11vcwiubFwQJ79ehPEXM=;
	b=ushn0LCqv2lwraVRfoeABunI5tVW5Yi2o6OUfPvGFdoQVnzPTAX5W2InWafY1DeDQYKP
	 xZgMbin98MtFChNvwwU9Zb8Q2M1lkR12USG8KPw2Gm8VxWCh5aEw1+MMRWVzCMNt8dK7B
	 KFs5S4G0JA2Gt40xwcJqKt9aH0wsIcSotS9qANRDsjzDUOxzBxbobGnIPTNcj8BFJDIRO
	 Lev+iG1/TvPOr1skIz31h1fBdVD+i25xr2YmdccAZmmWv6ihIq3hZwSIVg1KqNFGrJ2jn
	 tHieausklp+/ksAL23ZMAsf/1B7gvwmIR/ToknKRKh3fwzS8in+NGB8Z+y5F9Lk/Hnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=nwl.cc;
	spf=pass smtp.mailfrom=nwl.cc;
	dkim=pass header.d=nwl.cc header.i=@nwl.cc header.a=rsa-sha256 header.s=mail2022 header.b=Jhex67yv;
	arc=none smtp.remote-ip=151.80.46.58
Received: from orbyte.nwl.cc (orbyte.nwl.cc [151.80.46.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0FA8606A324
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 13:00:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0FA8606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=nwl.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nwl.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nwl.cc header.i=@nwl.cc header.a=rsa-sha256 header.s=mail2022 header.b=Jhex67yv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nwl.cc;
	s=mail2022; h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=zN6mIMrscNn717cZu9/e9+P11vcwiubFwQJ79ehPEXM=; b=Jhex67yvcv8arZi+18iVGrL9OS
	cWgle2tAuF5xgB7rMPa0x4GJstMCY8nedb7qJtH/KKvocnHHRw02xQyLuAzuhcUwU0DZnDzRw7jc6
	2lu2kHk1MFN0qiTWdfJYAMeNjdlq7r/kOvUXRzI831fT9kZekS4p6lNgq6+kqUBYGhbB2MdHqNV+5
	/HC9Z8JU3060CLMA2fGgLWX48Oa4fFYePb4fu/5fpxiQ4RqwkVXihJsnmnjLN8rulU2VeMAtq5T/Z
	IaUrW2+7FHVNQtmsXSjSrKXJmpTOs5v17lqHyqZVuSuwlaPjMuCpVM78C54II/Z3yJJ50p8s8CBdu
	Ny2fhDvw==;
Authentication-Results: mail.nwl.cc;
	iprev=pass (localhost) smtp.remote-ip=::1
Received: from localhost ([::1] helo=tia)
	by orbyte.nwl.cc with esmtp (Exim 4.100.2)
	(envelope-from <phil@nwl.cc>)
	id 1xdobx-00000001XO2-2EX1;
	Wed, 16 Dec 2026 14:00:01 +0100
Date: Wed, 16 Dec 2026 13:59:56 +0100
From: phil@nwl.cc
To: Hangbin Liu <hangbin.liu@linux.dev>
Cc: Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org
Subject: Re: [net-next PATCH] vlan: netlink: Reject unsupported NIC changes
Message-ID: <ayKLTMqBeM9aXR6E@tia.vnet>
References: <20261215163139.3625340-1-phil@nwl.cc>
 <ayIqbJKBo746Op4s@fedora>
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
In-Reply-To: <ayIqbJKBo746Op4s@fedora>

Hi Hangbin,

On Wed, Dec 16, 2026 at 02:06:36PM +0800, Hangbin Liu wrote:
> On Tue, Dec 15, 2026 at 05:31:39PM +0100, Phil Sutter wrote:
> > The driver's changelink RTNL callback simply ignored attributes it
> > wasn't interested in, returning 0 even if no other action happened.
> > 
> > Return EOPNOTSUPP if unhandled attributes are present and their value
> > differs from the old one.
> > 
> > Signed-off-by: Phil Sutter <phil@nwl.cc>
> > ---
> >  net/8021q/vlan_netlink.c | 21 +++++++++++++++++++--
> >  1 file changed, 19 insertions(+), 2 deletions(-)
> > 
> > diff --git a/net/8021q/vlan_netlink.c b/net/8021q/vlan_netlink.c
> > index 8c0c33cff453..5dd5081c88d0 100644
> > --- a/net/8021q/vlan_netlink.c
> > +++ b/net/8021q/vlan_netlink.c
> > @@ -101,7 +101,7 @@ static int vlan_validate(struct nlattr *tb[], struct nlattr *data[],
> >  	return 0;
> >  }
> >  
> > -static int vlan_changelink(struct net_device *dev, struct nlattr *tb[],
> > +static int __vlan_changelink(struct net_device *dev, struct nlattr *tb[],
> >  			   struct nlattr *data[],
> >  			   struct netlink_ext_ack *extack)
> >  {
> > @@ -135,6 +135,23 @@ static int vlan_changelink(struct net_device *dev, struct nlattr *tb[],
> >  	return 0;
> >  }
> >  
> > +static int vlan_changelink(struct net_device *dev, struct nlattr *tb[],
> > +			   struct nlattr *data[],
> > +			   struct netlink_ext_ack *extack)
> > +{
> > +	struct vlan_dev_priv *vlan = vlan_dev_priv(dev);
> > +
> > +	if (data[IFLA_VLAN_ID] &&
> > +	    nla_get_u16(data[IFLA_VLAN_ID]) != vlan->vlan_id)
> > +		return -EOPNOTSUPP;
> > +
> > +	if (data[IFLA_VLAN_PROTOCOL] &&
> > +	    nla_get_be16(data[IFLA_VLAN_PROTOCOL]) != vlan->vlan_proto)
> > +		return -EOPNOTSUPP;
> 
> Maybe -EINVAL for invalid vlan id and proto?

The provided values may be entirely valid, the driver just doesn't
support changing them. So I find EOPNOTSUPP more appropriate, aside from
the fact that excessive use of EINVAL led to extack introduction in the
first place.

> The extack also could be updated.

That's right, though IMO there's not much more to communicate to user
space other than "operation not supported". OK, it may allow users to
distinguish between accidental change of VID vs. protocol, I'll send a
v2.

Thanks, Phil
