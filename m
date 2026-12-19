Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797696923;
	b=H1VOb+M+OQJAEMUvU7VyrLTqL+BfZlTW99N27hInuNfa5HsOtqF6mjwNjMMzD7Be50+x
	 DY/zG54y3EZPu1aLTWAPi61xbP/BPuGJUeBVDrQcha3TL+AihTLk8A8oO7TxXLBrrDboO
	 IveKn4u+W+zLzmSl4JdfmvcfN8+eOW41+Iv4m25JaOEJqWzB7jsgYGB9T6h5IJ+6abdya
	 BIeJXJG7bS3moRL8jUeGrwxgbw+DkM0sDEUxm1OYFjwe6KjlJn7J3YOTnzn3Xo8PCjcvC
	 ku19xGN+quVG8xIT21pXm2UG1O+7oLcSOlbipdf59o7mZLcVbeZN/6wIBZ1hEhNnSfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797696923;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2aFXEN9c2oBvS36BCZGwV/uUa+SrVfoQOx0rAm31mo0=;
	b=KJ6s+1OCJNz6Kdb983mB6X5wp8ERJufBCRrA6eJm4Rym6sINpNBTRsy7+SdkuAKCfbKV
	 gAfBdORKBwd42T3dtJsowYgKoix6k0nb00lnbR0PXVU3nkA+yv6a+mOclWKyxnRTfHjo5
	 Cm+Aez76IkVawFvhHLjfKo85rKnOb4YTzAEsviCdObboxlhnryiBrg4ulRL5qGZbJgCCV
	 VfOSC5qqD3A5V4Kg/Wawtm9ubbm01MjfCfCOd4ktIBW3Ooc52ECSJ6mfiuXa8yy8Xseky
	 v+zkUOFO9YrPZPUJBwdETbCSbkDYhialAXRkCsFgcqhYt8hRJ0gNugQ36w+ijaCqwow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lnyYp+X2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35A9F606A332
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 16:15:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lnyYp+X2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DCA51F000D9;
	Sat, 19 Dec 2026 16:15:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797696922;
	bh=2aFXEN9c2oBvS36BCZGwV/uUa+SrVfoQOx0rAm31mo0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=lnyYp+X25y47t0CxUV0q67WquRzAEm7XPPl18ejuXpLaA4yz3lxOqP80aawgg5I5p
	 L3fbT7Ydfqf4Mm4OglBkRK5qXOsMcYH19FY97MO4cPgxSmOWv1/wbVaHbyATKL2Oog
	 +fY0ZSwu0M0BvpcC9tIPE/IvbEQLFVWoAT4UMRLB8UC9Iyive2+QshUz+4GHq2omhX
	 F64ZVwTyPjqpJrZ2NG6+sLq7YU3P26Gap7k0j0/fAZvRXL0V1Clq+SPg8tZ8Y1Ztc8
	 ymXbE86ddZphAmo3YWdbqrdZ5GTtiK2bLyJrgg4LJhoAQ9cLWc19SjidHdJmuJH+Rj
	 3DdpfuOvhE5Ig==
Date: Sat, 19 Dec 2026 08:15:21 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: netdev@vger.kernel.org, pabeni@redhat.com, willemb@google.com, Tony
 Nguyen <anthony.l.nguyen@intel.com>, Aleksandr Loktionov
 <aleksandr.loktionov@intel.com>, Michal Schmidt <mschmidt@redhat.com>,
 edumazet@kernel.org, horms@kernel.org, davem@davemloft.net, Jiri Pirko
 <jiri@resnulli.us>, Jonathan Corbet <corbet@lwn.net>,
 skhan@linuxfoundation.org, rdunlap@infradead.org, andrew+netdev@lunn.ch,
 jacob.e.keller@intel.com, jedrzej.jagielski@intel.com, anzaki@gmail.com,
 brett.creeley@amd.com, Petr Oros <poros@redhat.com>, Donald Hunter
 <donald.hunter@gmail.com>, cratiu@nvidia.com
Subject: Re: [PATCH net-next v8 12/15] devlink: add cmode to resources
Message-ID: <20261219081521.4cc0803e@kernel.org>
In-Reply-To: <20261211215053.87951-13-przemyslaw.kitszel@intel.com>
References: <20261211215053.87951-1-przemyslaw.kitszel@intel.com>
	<20261211215053.87951-13-przemyslaw.kitszel@intel.com>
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

On Fri, 11 Dec 2026 22:46:20 +0100 Przemek Kitszel wrote:
> The size of a devlink resource set by the user takes effect only on
> the next reload, until then it is reported as size_new. That does not
> fit resources that the driver could change right away, like the RSS
> lookup tables, which ice hands out to its PFs and VFs.
> 
> Add a configuration mode (cmode) to resources, reusing the values of
> enum devlink_param_cmode. Existing resources are "driverinit". A driver
> may make a resource "runtime" with devl_resource_runtime_register(),
> then DEVLINK_CMD_RESOURCE_SET calls its .size_set() callback with the
> validated size, which applies the change synchronously, or fails it
> with nothing changed. As for runtime params, the driver owns the value:
> .size_get() reports the size, so it stays correct also when the driver
> changes it on its own, e.g. when a device reset restores the default.

"driver reset restores it default"? That sounds like a odd thing
to support. If it's something you expect to happen routinely the
user config should presumably be kept. If you don't expect it - 
re-register the resource on reset.

The size AFAIU is user config, we shouldn't lose it, and if we do
there should at least be a notification. Odd stuff.

> There is no size_new for runtime resources, and occ is still the
> current use. A runtime resource must have no parent and no children,
> as the sizes in a resource tree are validated with size_new.
> 
> Report the new DEVLINK_ATTR_RESOURCE_CMODE for every device resource,
> like params report the cmode of each value. Port resources can't be set,
> so they don't report it.

>  typedef u64 devlink_resource_occ_get_t(void *priv);
> +typedef u64 devlink_resource_size_get_t(void *priv);
> +typedef int devlink_resource_size_set_t(u64 size,
> +					struct netlink_ext_ack *extack,
> +					void *priv);

The priv should presumably go first? I guess these callbacks don't
get a devlink back pointer because the resource may be owned by a port.
But still, priv is the owning object most likely, should be first.

Since we're adding 2 more callbacks it may also be the time
to create an ops struct..
