Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727892;
	b=xrYFB181t/8eaJBulkjpZ3F0mrqA8jyoI7lOT1sagnnj+w7ontzjz7LfQq62eeq4P8Xc
	 kV8BLzttOonOeF3T3mV1okWjkvZv30ChEoKbVwiZ84H3q2xmn6blNiIhssp81XvQQTF3Z
	 4BUSInp2ToOSaZIEWmDRnPXlNeCqpU3ngtkT+1QeN0ehDoTF5K7vTIvPKdCCBi6m2xvvR
	 NAdNykl5Dsg3R7J5sAficbCU/kzWqCs03I/4RzameYOWHReKrEEIxMF2D9NXdDUxO/amB
	 5Fzo4sWrDF46WCbcBLT1CWjvdumv0oTz5dSo0DPNNTcEk/BB8qqyjnt4dFscVGexd1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727892;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=X+2CpUGKWhnXDcXzrphvsagNmXMeVUvnoiPK8oPnQcQ=;
	b=2Ps4QjEBog7N79MFYntb/RTCtZ3K/LZFmXitWZrc+pxkOgjHEUXwmL0G+VYXPYudsoby
	 aOpGb94bDETCCvwUPhpOTiahzA5xA+svMxuXLR2HgHWAJjY7mdhLxfM9XXXvF3pQ80eNQ
	 GX5OOfVMsh7O0vIAObEJeGttI+Tg1t3g4F9xy6RUsPUU8ec71jUsN3D/AxFmL+cu17o8R
	 7QzS1mrv7Ewl5usxvIcUyTnIhtHusfSHnAeWSH3ab7cDk7Bt4ZJ9b1Iw3cXZnoMGcpQEP
	 9iWjeXn5t/oL6ltV21vVXl9HywMXgYE+rpgJ0cCqJqyY3uKaacyXQ9LwanegKj67iAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WcHCOXrq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 599DC606A32F
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:51:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WcHCOXrq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5BE71F000D9;
	Sun, 20 Dec 2026 00:51:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727891;
	bh=X+2CpUGKWhnXDcXzrphvsagNmXMeVUvnoiPK8oPnQcQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=WcHCOXrqnlBOfRAEgCdC0XVjV1btMC1nojilPqqblLrPQeTv8kr+7h7EoYoTvdY/B
	 GLzvDqVs2JaY9u17R+pveG7hA+AnMI9YdDW04slhYdcZc8T0sLORME2/xY2JsRaCIk
	 DL1NIZlQwzkZ1gsu1A+dtmAK6AfDpAqbLjPNWAou7EU1ewfOrY3w/0hSZhHqoxhPTf
	 HX/SFUIMZf9hv8j0X+i4a87WgEoH2m6w8Z2Ou7ud6Doq2yjuYhkLGqOXkNvUYa1B7U
	 ynfo4Y4R3zCgsZKsU340P+m5HU7njKWM7B+t4iCH2LarQnB4ozdd+9Hs9Up8rnaIXq
	 THXohmr2Qjuwg==
Date: Sat, 19 Dec 2026 16:51:31 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Phil Sutter <phil@nwl.cc>
Cc: Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org, Hangbin Liu
 <hangbin.liu@linux.dev>
Subject: Re: [net-next PATCH v2] vlan: netlink: Reject unsupported NIC
 changes
Message-ID: <20261219165131.1f13288c@kernel.org>
In-Reply-To: <20261218114220.4080339-1-phil@nwl.cc>
References: <20261218114220.4080339-1-phil@nwl.cc>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 18 Dec 2026 12:42:08 +0100 Phil Sutter wrote:
> -static int vlan_changelink(struct net_device *dev, struct nlattr *tb[],
> +static int __vlan_changelink(struct net_device *dev, struct nlattr *tb[],
>  			   struct nlattr *data[],
>  			   struct netlink_ext_ack *extack)

nit: pls realign the arguments

> @@ -135,6 +135,28 @@ static int vlan_changelink(struct net_device *dev, struct nlattr *tb[],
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
> +	    nla_get_u16(data[IFLA_VLAN_ID]) != vlan->vlan_id) {
> +		NL_SET_ERR_MSG_MOD(extack, "Changing VLAN ID not supported");

this string is not adding any information
just point extack at the BAD_ATTR and return EOPNOTSUPP
same for the other attr

> +		return -EOPNOTSUPP;
> +	}

Please note that net-next is now closed.
-- 
pw-bot: cr
