Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.183
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797469801;
	b=QOG4vcCNTBfr+3/mHf7Oj72LoU5PQBKpDWKpWURZS+rC2aNXkAdLNsJeJOs0gwNe20+5
	 zrnBnjeYG7iVv62TGbiumDJc1gOmUYSTZ7XYMdWq42I+XAfmCPOEU5FaLAulLEAb3H4Me
	 yxtzV08oFob4sCas1BkBQc17+sKoPOE+J609atH1vT3VnsCJibWZ4BkeGQlaVr+o2+kd/
	 +huHMzeBGFJZ6V0Y6p5XeU3ptuR1Q4K4RjO6sXtNUGrnFh0o78cY8NplWcT+DznLcADRR
	 wd3cH4GARCXlzVgrQMuHgfiajch6owktQ39YvN2e+reA0dE6F87Ta/2KOHdm+gL817w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797469801;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=h5EI6+wjyEQtXw1cio9z3Xh3+WOGoKKZZoFMloM5hP8=;
	b=a5vwwlYCyjqvcqmQvkm0TQkx+jUlfmKBv8ZpXzF4IeQ4C9WCqeryjwJArfztOrkFd8b+
	 zazLgpaebuPU0D3uW3txoamyVUCNjW4X3Z5QcwCbGpvTJnTYmmnGsCovOVkViAv2yOJx6
	 rHhRHQY1KpHopAayHfBBJi1akW8hvg1H/ZLAVxq0TI/aVw3i3pF/ezEOPtzgQJ+etzs1s
	 8tERMJB8kKOfQI989WIpRaJVg5FBgx9QpPluimTgnvCOVyoFBwOH4Jsl7aP+B13yA09Kz
	 FffgiX0A/1b7j5X0SCCcx9jflb0U5CNa06Uoc5NfnuA/stzssmf9MiUFJE/mwDBcJjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BlG9hwKW;
	arc=none smtp.remote-ip=95.215.58.183
Received: from mta1.migadu.com (out-183.mta1.migadu.com [95.215.58.183])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCC61606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 01:10:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCC61606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BlG9hwKW
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=XpElgxke+wHy/t2VeG95q7SE9w3YvkEpfBTAHlKL0/c=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797469799; v=1; x=1798074599;
 b=BlG9hwKWQ21rgBlS4rL4oARAc3hM0orZHNjlwuyRrL90IG0+QZqUIe7Vbjh5//wxZLk3nVJe
 uoYVBqMrlzoH83RQKuaLv8DJSJpAMuqR5qbc7uHseh0ovnO7EFRfWvmKN9MWAwZmlTgka7ZjbFw
 sUwVo45OpAqjxf8QWZBDtz7I=
X-Envelope-To: netdev@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id a1e1f208b394d4ce;
	Thu, 17 Dec 2026 01:09:58 +0000
X-Mizu-Trace-ID: a1e1f208b394d4ce
X-Migadu-Flow: FLOW_OUT
Date: Thu, 17 Dec 2026 09:09:49 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: phil@nwl.cc
Cc: Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org
Subject: Re: [net-next PATCH] vlan: netlink: Reject unsupported NIC changes
Message-ID: <ayM2XU7jYJ0UUOqT@fedora>
References: <20261215163139.3625340-1-phil@nwl.cc>
 <ayIqbJKBo746Op4s@fedora>
 <ayKLTMqBeM9aXR6E@tia.vnet>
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
In-Reply-To: <ayKLTMqBeM9aXR6E@tia.vnet>

On Wed, Dec 16, 2026 at 01:59:56PM +0100, phil@nwl.cc wrote:
> Hi Hangbin,
> 
> On Wed, Dec 16, 2026 at 02:06:36PM +0800, Hangbin Liu wrote:
> > On Tue, Dec 15, 2026 at 05:31:39PM +0100, Phil Sutter wrote:
> > > The driver's changelink RTNL callback simply ignored attributes it
> > > wasn't interested in, returning 0 even if no other action happened.
> > > 
> > > Return EOPNOTSUPP if unhandled attributes are present and their value
> > > differs from the old one.
> > > 
> > > Signed-off-by: Phil Sutter <phil@nwl.cc>
> > > ---
> > >  net/8021q/vlan_netlink.c | 21 +++++++++++++++++++--
> > >  1 file changed, 19 insertions(+), 2 deletions(-)
> > > 
> > > diff --git a/net/8021q/vlan_netlink.c b/net/8021q/vlan_netlink.c
> > > index 8c0c33cff453..5dd5081c88d0 100644
> > > --- a/net/8021q/vlan_netlink.c
> > > +++ b/net/8021q/vlan_netlink.c
> > > @@ -101,7 +101,7 @@ static int vlan_validate(struct nlattr *tb[], struct nlattr *data[],
> > >  	return 0;
> > >  }
> > >  
> > > -static int vlan_changelink(struct net_device *dev, struct nlattr *tb[],
> > > +static int __vlan_changelink(struct net_device *dev, struct nlattr *tb[],
> > >  			   struct nlattr *data[],
> > >  			   struct netlink_ext_ack *extack)
> > >  {
> > > @@ -135,6 +135,23 @@ static int vlan_changelink(struct net_device *dev, struct nlattr *tb[],
> > >  	return 0;
> > >  }
> > >  
> > > +static int vlan_changelink(struct net_device *dev, struct nlattr *tb[],
> > > +			   struct nlattr *data[],
> > > +			   struct netlink_ext_ack *extack)
> > > +{
> > > +	struct vlan_dev_priv *vlan = vlan_dev_priv(dev);
> > > +
> > > +	if (data[IFLA_VLAN_ID] &&
> > > +	    nla_get_u16(data[IFLA_VLAN_ID]) != vlan->vlan_id)
> > > +		return -EOPNOTSUPP;
> > > +
> > > +	if (data[IFLA_VLAN_PROTOCOL] &&
> > > +	    nla_get_be16(data[IFLA_VLAN_PROTOCOL]) != vlan->vlan_proto)
> > > +		return -EOPNOTSUPP;
> > 
> > Maybe -EINVAL for invalid vlan id and proto?
> 
> The provided values may be entirely valid, the driver just doesn't
> support changing them. So I find EOPNOTSUPP more appropriate, aside from
> the fact that excessive use of EINVAL led to extack introduction in the
> first place.

OK, make sense to me.

> 
> > The extack also could be updated.
> 
> That's right, though IMO there's not much more to communicate to user
> space other than "operation not supported". OK, it may allow users to
> distinguish between accidental change of VID vs. protocol, I'll send a
> v2.

Yes, a reminder that changing the VID or protocol is unsupported would let
users understand what is failing.

Thanks
Hangbin
