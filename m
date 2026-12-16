Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401210;
	b=KNVy1nvxiilbI8vQIobVFoHTLhrfK0elHpJ2YUewFzHN94UjJSNZ3xDVaZxEsqoxUqxo
	 kuaziwlFYsl8IkwZs2dlwbWCMqMDaKuKH9WRZ187f72jBmrWbXhT5ucz9CpndNpsWacFR
	 nzYp8lfa1vUWYhQmxpPv6QQnFnUe+y0xYvIjJFz3BehgpXFxL2s3+1KyKr8WpntWKeqDx
	 bVW+Ci9Xcu9Vhb8qCENtsXyQpwsa5cNWjs6YbeEx9rgKZJlB+WQRXSjPsa9B2DX5xRKo1
	 ZUynWdNvDwa2g2NQ8YlTsVg9+IcxZYVtjV2eGgmkcjHtdPCjfPxOXnuOtQWged4YINA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401210;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=0gBF1fpNqPN5FbJyH7/wYUoDoVPfAMfbHj1ErMxZ3qU=;
	b=tnIYdaVhIs7DhCl5iOYNGcnVhfTZYIk1hA/L+furhXqe10dJQKazXAF9JzuSzilXflFN
	 Qmfy4vyLfHaRPK0Xu4M/aJRBzXDfiA9wmlrSiQJDp3wyxXDiaut/lhvhs+LUU5N20DK9o
	 cCgGSkCZqaHsvP/0J1jg8D9y9MaIg/C+dcpc/cU3tFyRjNMtblE9lyWgUxIJiCdkA5Llt
	 TLclWwVdyhh+gsurahkqBZOV/kNpq3/ku0Ze2WLW5epxJnXPA9Chn6v41Lzhxb+Vsek0d
	 Tc9i42VeXUSEnL9y642AU4Lu93pLxHZDOTok0GplHC36JA55sNn3+lEYedWITM6kw8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PWCOOPMd;
	arc=none smtp.remote-ip=91.218.175.37
Received: from mta0.migadu.com (out-37.mta0.migadu.com [91.218.175.37])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9809606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 06:06:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9809606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PWCOOPMd
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=vFgMCw48k/81YwKmKFHC2C5cjbcPRGktd3tFSP6yNFM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797401206; v=1; x=1798006006;
 b=PWCOOPMdVQl8OJBRxKgf0uWEKisWg7dArgFnnR9J5Bzx3wowKYOUHcwW+6NBA+1A4+O8za7+
 7WrzpfzwSTWl5rD+CiBAcyUdO0aJ8GxWLX+UznmJkzHuZLc/VlcBeE2WJER/qeAViEaivguzvzN
 u6wdxoqwJzoadhXiwRIYBWAE=
X-Envelope-To: netdev@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id f19dac69067533d2;
	Wed, 16 Dec 2026 06:06:46 +0000
X-Mizu-Trace-ID: f19dac69067533d2
X-Migadu-Flow: FLOW_OUT
Date: Wed, 16 Dec 2026 14:06:36 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Phil Sutter <phil@nwl.cc>
Cc: Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org
Subject: Re: [net-next PATCH] vlan: netlink: Reject unsupported NIC changes
Message-ID: <ayIqbJKBo746Op4s@fedora>
References: <20261215163139.3625340-1-phil@nwl.cc>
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
In-Reply-To: <20261215163139.3625340-1-phil@nwl.cc>

Hi Phil,
On Tue, Dec 15, 2026 at 05:31:39PM +0100, Phil Sutter wrote:
> The driver's changelink RTNL callback simply ignored attributes it
> wasn't interested in, returning 0 even if no other action happened.
> 
> Return EOPNOTSUPP if unhandled attributes are present and their value
> differs from the old one.
> 
> Signed-off-by: Phil Sutter <phil@nwl.cc>
> ---
>  net/8021q/vlan_netlink.c | 21 +++++++++++++++++++--
>  1 file changed, 19 insertions(+), 2 deletions(-)
> 
> diff --git a/net/8021q/vlan_netlink.c b/net/8021q/vlan_netlink.c
> index 8c0c33cff453..5dd5081c88d0 100644
> --- a/net/8021q/vlan_netlink.c
> +++ b/net/8021q/vlan_netlink.c
> @@ -101,7 +101,7 @@ static int vlan_validate(struct nlattr *tb[], struct nlattr *data[],
>  	return 0;
>  }
>  
> -static int vlan_changelink(struct net_device *dev, struct nlattr *tb[],
> +static int __vlan_changelink(struct net_device *dev, struct nlattr *tb[],
>  			   struct nlattr *data[],
>  			   struct netlink_ext_ack *extack)
>  {
> @@ -135,6 +135,23 @@ static int vlan_changelink(struct net_device *dev, struct nlattr *tb[],
>  	return 0;
>  }
>  
> +static int vlan_changelink(struct net_device *dev, struct nlattr *tb[],
> +			   struct nlattr *data[],
> +			   struct netlink_ext_ack *extack)
> +{
> +	struct vlan_dev_priv *vlan = vlan_dev_priv(dev);
> +
> +	if (data[IFLA_VLAN_ID] &&
> +	    nla_get_u16(data[IFLA_VLAN_ID]) != vlan->vlan_id)
> +		return -EOPNOTSUPP;
> +
> +	if (data[IFLA_VLAN_PROTOCOL] &&
> +	    nla_get_be16(data[IFLA_VLAN_PROTOCOL]) != vlan->vlan_proto)
> +		return -EOPNOTSUPP;

Maybe -EINVAL for invalid vlan id and proto?

The extack also could be updated.

Thanks
Hangbin
