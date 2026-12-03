Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796280342;
	b=DUjb2uwkVXGX3Y98NuUCyyNGocl54rMf2iN16RH2YO5XnsuHaW01RC2AxC547B/ln4NG
	 yqnd+osMZMNw1UZCqKi2jhAHliF2/rLoFYqvfSMYOEKVL6PCQyBGhTBG5iBsRJFtvlFnI
	 5F+JCfwY+oQ9b9cDL4cltiGNOftb4t0FOMtnLEoBqys5zULuXiu1DloYqms/dwN9FyLAT
	 ZGHC1RvT25Fr4mePFLxJ+DM9363YDOQtsSVtjylJYsWJsJYU1vS9G3S2mcOrxqDDynpX9
	 0HBd1wgU9eqX/0TCAtAM0goeKEutnCoSr3WxinIn7pgNRtrrObwqoYMNZBzBdq/y61A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280342;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=47WezL4QEZeAy/ql/ReMP3VoH2LaauLqI6n+h+f2enY=;
	b=4U9I5X8Buuucee7DKIIj2fBfEzKLHluQT/g4nOUTewgI9O1qytxlcZvsho4ib0Lsv63J
	 OcdgYJK5NP3ZgEJ2ljWni5rrirEE52ID9/UvAErg4PhY1X3hobV63IvaPTx04mBgmGwdf
	 8Og5j1qr7QDqwUC4KJ6oNnVLKVTLSjVjNJ8aWpv6fXouFd4wBIjbClUhUxpyQ+4OHIpCX
	 H6nkN1ej+lnJmq2Ar1f90etGxGcjSE1OeMcx27iu0dcJ+d7KmBfN4+D+6gm+OC6h4tsWZ
	 +zGhxWoq2SEm/OTUI76d637qg1MfNUtTNWh669yAefLGOSg3Q24IFU2jxrtJwBFS9eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CYqGQ8Yj;
	arc=none smtp.remote-ip=95.215.58.111
Received: from mta1.migadu.com (out-111.mta1.migadu.com [95.215.58.111])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2194606A322
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 06:45:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2194606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CYqGQ8Yj
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=QcvWlidVayr4cO9KCdJDdHlqYVW62IxiGCws50mtWSs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796280339; v=1; x=1796885139;
 b=CYqGQ8YjddEZupMZ0raRS+906Y6OQnGuvBHPsQjf3K/Oe1IWdBBLCrBwLZg3mCE8bF33lyBd
 D29jUAojx22jZxdepRRK98exxrSGR098LPSprnw294urSo8RqFdnna1HxGbR4saBuLCArg1S92F
 r1jzVrW5Gahd0Bx3Yredbim4=
X-Envelope-To: netdev@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 2dde8d002b5bbb30;
	Thu, 03 Dec 2026 06:45:30 +0000
X-Mizu-Trace-ID: 2dde8d002b5bbb30
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 14:45:17 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Lin Jiapeng <ljp1205831794@gmail.com>
Cc: jv@jvosburgh.net, andrew+netdev@lunn.ch, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	sfeldma@cumulusnetworks.com, netdev@vger.kernel.org,
	Lin Jiapeng <jiapenglin@tencent.com>,
	TencentOS Corvus AI <corvus@tencent.com>
Subject: Re: [PATCH net v4] bonding: unbind 802.3ad slaves on enslave failure
Message-ID: <axEP_fe-Sa5NL4EM@fedora>
References: <20261202111120.99494-1-ljp1205831794@gmail.com>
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
In-Reply-To: <20261202111120.99494-1-ljp1205831794@gmail.com>

Hi Jiapeng,
On Wed, Dec 02, 2026 at 07:10:42PM +0800, Lin Jiapeng wrote:
> From: Lin Jiapeng <jiapenglin@tencent.com>
> 
> The 802.3ad enslave path initializes each slave's LACP port while
> assembling the bond. TencentOS Corvus AI found that an injected enslave
> failure can leave the port attached after its slave is freed, causing a

This is an injected enslave failure, and I see you are using a kretprobe
for testing, which means it's very hard to reproduce and not observed in
real-world use. Perhaps we should target this patch to net-next?

> KASAN use-after-free in ad_agg_selection_logic().
> 
> The bind precedes upper-device publication. During NETDEV_CHANGEUPPER or
> a later fallible step such as bond_sysfs_slave_add(), the periodic state
> machine can link the port into a LAG. The error unwind then unlinks the
> slave and frees ad_slave_info without unbinding the port, so later LAG
> processing dereferences freed memory. KASAN reports:
>     BUG: KASAN: slab-use-after-free in ad_agg_selection_logic+0x1a0d/0x1fa0
>     Read of size 1 by task kworker/u16:0/13
>     Freed by task 110: kfree, slave_kobj_release, kobject_put, bond_enslave
>     Call Trace:
>       ad_agg_selection_logic+0x1a0d/0x1fa0
>       bond_3ad_state_machine_handler+0x116d/0x5250
> Adding only a late unbind is insufficient because a failed upper-link
> notification has already unlisted the slave, leaving an unlisted-but-bound
> interval before that unbind runs.
> 
> Bind the port only after upper-link success. On later failures, drain the
> RX handler, unbind while the slave is still listed, unlink it, re-evaluate
> the carrier, and rebuild the slave array after aggregator changes.
> Upper-link failures never bind the port, so they neither race with an
> unlisted bound port nor emit a spurious LACPDU. Earlier unpublished
> failures keep their previous behaviour.
> 
> With CONFIG_BONDING, CONFIG_VETH, CONFIG_USER_NS and CONFIG_NET_NS enabled,
> an unprivileged user enters user and network namespaces, creates an 802.3ad
> bond and a veth pair, and attempts to enslave the peer. A root-loaded,
> test-only kretprobe makes bond_sysfs_slave_add() return -ENOMEM. Repeating
> the attempt lets the 802.3ad worker select the port before rollback; the
> unfixed kernel reports the above KASAN use-after-free, while the fixed
> kernel returns -ENOMEM without it and a later normal enslave/release
> succeeds.
> 
> Fixes: 07699f9a7c8d ("bonding: add sysfs /slave dir for bond slave devices.")
> Reported-by: TencentOS Corvus AI <corvus@tencent.com>
> Signed-off-by: Lin Jiapeng <jiapenglin@tencent.com>
> ---
> v3 -> v4:
>  - Rebase onto current net/main. No functional change.
>  - Revise the commit message to document the configuration and steps needed
>    to reproduce the bug.
> 
> v3: https://lore.kernel.org/netdev/20261126082257.46411-1-ljp1205831794@gmail.com/
> v2: https://lore.kernel.org/netdev/20261124024319.52145-1-ljp1205831794@gmail.com/
> v1: https://lore.kernel.org/netdev/20261113130454.63032-1-ljp1205831794@gmail.com/
>  drivers/net/bonding/bond_main.c | 46 +++++++++++++++++++++------------
>  1 file changed, 29 insertions(+), 17 deletions(-)
> 
> diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_main.c
> index 042d7c75548f..950c04af762a 100644
> --- a/drivers/net/bonding/bond_main.c
> +++ b/drivers/net/bonding/bond_main.c
> @@ -1892,6 +1892,7 @@ int bond_enslave(struct net_device *bond_dev, struct net_device *slave_dev,
>  	const struct net_device_ops *slave_ops = slave_dev->netdev_ops;
>  	struct slave *new_slave = NULL, *prev_slave;
>  	struct sockaddr_storage ss;
> +	bool upper_linked = false;
>  	int res = 0, i;
>  
>  	if (slave_dev->type == ARPHRD_CAN ||
> @@ -2185,19 +2186,6 @@ int bond_enslave(struct net_device *bond_dev, struct net_device *slave_dev,
>  		 * aggregator
>  		 */
>  		bond_set_slave_inactive_flags(new_slave, BOND_SLAVE_NOTIFY_NOW);

Here the ACTIVEBACKUP and 8023AD both only have the flag setting. Maybe just 

	case BOND_MODE_ACTIVEBACKUP:
	case BOND_MODE_8023AD:
  		bond_set_slave_inactive_flags(new_slave, BOND_SLAVE_NOTIFY_NOW);


> -		/* if this is the first slave */
> -		if (!prev_slave) {
> -			SLAVE_AD_INFO(new_slave)->id = 1;
> -			/* Initialize AD with the number of times that the AD timer is called in 1 second
> -			 * can be called only after the mac address of the bond is set
> -			 */
> -			bond_3ad_initialize(bond);
> -		} else {
> -			SLAVE_AD_INFO(new_slave)->id =
> -				SLAVE_AD_INFO(prev_slave)->id + 1;
> -		}
> -
> -		bond_3ad_bind_slave(new_slave);
>  		break;
>  	case BOND_MODE_TLB:
>  	case BOND_MODE_ALB:
> @@ -2246,13 +2234,30 @@ int bond_enslave(struct net_device *bond_dev, struct net_device *slave_dev,
>  		slave_dbg(bond_dev, slave_dev, "Error %d calling bond_master_upper_dev_link\n", res);
>  		goto err_unregister;
>  	}
> +	upper_linked = true;
>  
>  	bond_lower_state_changed(new_slave);
>  
> +	if (BOND_MODE(bond) == BOND_MODE_8023AD) {
> +		if (!prev_slave) {
> +			SLAVE_AD_INFO(new_slave)->id = 1;
> +			/* Initialize AD with the number of times that the AD
> +			 * timer is called in 1 second; can be called only after
> +			 * the mac address of the bond is set
> +			 */
> +			bond_3ad_initialize(bond);
> +		} else {
> +			SLAVE_AD_INFO(new_slave)->id =
> +				SLAVE_AD_INFO(prev_slave)->id + 1;
> +		}
> +
> +		bond_3ad_bind_slave(new_slave);
> +	}
> +
>  	res = bond_sysfs_slave_add(new_slave);
>  	if (res) {
>  		slave_dbg(bond_dev, slave_dev, "Error %d calling bond_sysfs_slave_add\n", res);
> -		goto err_upper_unlink;
> +		goto err_unregister;
>  	}
>  
>  	/* If the mode uses primary, then the following is handled by
> @@ -2357,11 +2362,18 @@ int bond_enslave(struct net_device *bond_dev, struct net_device *slave_dev,
>  err_sysfs_del:
>  	bond_sysfs_slave_del(new_slave);
>  
> -err_upper_unlink:
> -	bond_upper_dev_unlink(bond, new_slave);
> -
>  err_unregister:
>  	netdev_rx_handler_unregister(slave_dev);
> +	if (upper_linked) {
> +		if (BOND_MODE(bond) == BOND_MODE_8023AD)
> +			bond_3ad_unbind_slave(new_slave);
> +		bond_upper_dev_unlink(bond, new_slave);
> +		if (BOND_MODE(bond) == BOND_MODE_8023AD) {
> +			bond_set_carrier(bond);
> +			if (bond_update_slave_arr(bond, new_slave))
> +				bond_slave_arr_work_rearm(bond, 0);
> +		}

Do we need to update slave array here? The slave_cnt hasn't changed yet, no?

Thanks
Hangbin
