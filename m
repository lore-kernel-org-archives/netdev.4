Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797467958;
	b=gAjK+R6x7J2alsnXHzhF7wJ5NTVxnDz93Q1kvn3DovyvP1kxo7SrLFK98pseWchwhs3N
	 Kytp41PRGD+JqKxP+q+tI+eSejr2WMp25JO/y8OvafsupQYKsKsljK0wkTG7frsgVbWBm
	 tzBwzW/NBFFnVeLRCVy+0hEzbfYR3KqhECb1fDDux/noGkMGZwbf6MSlcuWlPp3ZRqg9z
	 eM9trNUMLKIS97zVGmlWDRLLXHyey1DRAS4XJdjKUNcu0k09twlzeTRf1kUzDst39Rp0d
	 6HWjxWZJKcOlhf1YRY8VhjOLEijrysp4MwiQROAZqPhO73vzGnOv46kGsDR318Nzaxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797467958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=DnDsKCLXKxkJk9ZodiRd+CDL/lJVQlUMYbWNcLFdTc8=;
	b=EAYckh7bAzZmItWGBadddn+oFzmLjLc/lV22UtTeMUzPBiZsU+VsOWHrdob39pRsciEQ
	 PimzHfRbv/HtGECqSXLAFdxOMDSIicj7bQWxngRIwbSa1DaWdt0Ib/MIF+uFilAB3jWHN
	 W/i9qQiY81cu6X2jkuQBx9fwVq8StZdrkXXnvaKewGd9rLGNjuNyNMEXK+n6faHCEfmnB
	 +2N5EsUNyDtuiypqpm469Muc5eACniQfRK2ybcp7ClDWA4o9pLLRRo5qwkUAJ/XwTkIsD
	 hIijH3qlLAiqqQ3cN35Px8Lbb/msIjatYGDEmcyji3pNTMa1MEICWQufAAUcjvUINIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TpOnkZul;
	arc=none smtp.remote-ip=209.85.222.199
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEE46606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 00:39:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEE46606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TpOnkZul
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93909014c85so57320185a.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 16:39:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797467957; x=1798072757; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DnDsKCLXKxkJk9ZodiRd+CDL/lJVQlUMYbWNcLFdTc8=;
        b=TpOnkZul0VEmBs8/K7EyoeQxPBL6keIzw+kYFKvuNdez9d1f/+IUPhEbOSRDijKKs6
         sp+JO5ByOaO/B3PsyQmm7e5f6fDjR2d1F5Fe7UUHElt6E3RrmHHgeUyNBNDZ1HtqzvPw
         54zGVMwAwRWkj8bZwHLMUylnnCh8Vs3gmCi778aX56+7NnzcwvTlIVXqDglFfTKkctPD
         wdnQun3wXVf36aoLfPJZYMrNnZ75D06O2FVdbpuqVPX77EcvWb39VOyzIEfcHyOOc9DG
         cZvTzOOXFsi/VPVbH4CjVFY2Vx1CDcxdxI6xnAAFpzjzk3sGpyg46HQhP0EkPppKdnAO
         pyRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797467957; x=1798072757;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DnDsKCLXKxkJk9ZodiRd+CDL/lJVQlUMYbWNcLFdTc8=;
        b=zZmnF4x+Iiadnh1GIjMhnuJMbKoef/esGEVGPfDwHOixHl5R7WWl2yF4LLO4BDK9Pf
         K/Oz2n5qSGsEquinuNP7gzqF41c7I5UPnRliu2w32fqIx6JSK7rl19OqJq2NLOnWuUQ6
         /B7fCt4CM7LKDQmSDZ6xXfyw+DK41ZZ7sgW09qGbd6qhJ/avz9e8EYPOEOBu57oslzr9
         7ZaqrCBF2kLJBf/5Poyobg4ZhAl1k0L0QN9w9LmOVYZdaqeR0CZEOLq9xPaRP6GDsjXR
         SQ+WOfyQKyjoVXvcuNxdG8Zj+1iIbE1yhLCnZJWUo7Mv210vCyiKkCIjCFXijaHUuO62
         mZAQ==
X-Forwarded-Encrypted: i=1; AL+hErE80VtpSOJJprxYNFgxC+YtKuHaF4vaweQBbkhhAMOSdSS0zgFW75Eo+vg4mDjnYfgVfj9WVB4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGP2nqHG+z7ekCqSCoTDiMX4D0TOX9+bGmJGVhha9/4IzMDNqgI
	FLAtfWoq7mCG+k4MYgQuW4QyYb2DAYAh2lKCSu3kVOG8fTGg1Q8FlC9HyFRQwpL45F2FR0IpwPI
	DpxEQLrMdfg==
X-Received: from qkbbp37.prod.google.com ([2002:a05:620a:45a5:b0:93f:6448:7e42])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:a8ce:20b0:949:743e:9149
 with SMTP id af79cd13be357-94f0f41e4fdmr12883685a.6.1797467956500; Wed, 16
 Dec 2026 16:39:16 -0800 (PST)
Date: Wed, 16 Dec 2026 19:39:15 -0500
In-Reply-To: <20261210104933.232032-2-przemyslaw.kitszel@intel.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261210104933.232032-1-przemyslaw.kitszel@intel.com> <20261210104933.232032-2-przemyslaw.kitszel@intel.com>
Message-ID: <willemb.27e5509c9c16d@google.com>
Subject: Re: [net-next 1/2] ice: clear stale rate_node pointers in ice_tear_down_devlink_rate_tree()
From: Willem de Bruijn <willemb@google.com>
To: Przemek Kitszel <przemyslaw.kitszel@intel.com>, netdev@vger.kernel.org, pabeni@redhat.com, 
	willemb@google.com
Cc: andrew+netdev@lunn.ch, anthony.l.nguyen@intel.com, davem@davemloft.net, 
	edumazet@kernel.org, horms@kernel.org, jacob.e.keller@intel.com, 
	kuba@kernel.org, poros@redhat.com, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>
Content-Type: text/plain; charset="utf-8"

Przemek Kitszel wrote:
> ice_tear_down_devlink_rate_tree() frees the devlink rate nodes with
> devl_rate_nodes_destroy(), but leaves ice_sched_node::rate_node pointing at
> them. The pointers are only reset when the last representor goes away, in
> ice_eswitch_detach().
> 
> If DCB is turned on and off again while representors exist, the next
> ice_devlink_rate_init_tx_topology() (e.g. on adding an SF port) sees the
> stale pointers as already exported nodes and passes one of them as the
> parent to devl_rate_leaf_create(), which writes to freed memory.
> 
> Clear the pointers before destroying the nodes, as ice_eswitch_detach() does.
> 
> dcbnl ops can call ice_tear_down_devlink_rate_tree() while a reset is in
> flight, or after a failed one, when the Tx scheduler tree is gone. Make
> ice_devlink_rate_clear_tx_topology() skip the clearing then, as other Tx
> scheduler helpers do when the port is not ready.
> 
> Reproducer:
>   PF=eth3
>   BDF=$(basename $(readlink /sys/class/net/$PF/device))
>   ethtool --set-priv-flags $PF fw-lldp-agent off
>   devlink dev eswitch set pci/$BDF mode switchdev
>   echo 1 > /sys/class/net/$PF/device/sriov_numvfs
>   dcb ets set dev $PF tc-tsa all:ets tc-bw all:0 0:50 1:50 prio-tc all:0 4:1
>   dcb ets set dev $PF tc-tsa all:ets tc-bw all:0 0:100 prio-tc all:0
>   devlink port add pci/$BDF flavour pcisf pfnum 0 sfnum 1
> 
>   BUG: KASAN: slab-use-after-free in devl_rate_leaf_create+0x109/0x390
> 
> Fixes: 86197ad5800b ("ice: set Tx topology every time new repr is added")
> Signed-off-by: Przemek Kitszel <przemyslaw.kitszel@intel.com>
> ---
>  drivers/net/ethernet/intel/ice/devlink/devlink.c | 5 +++++
>  1 file changed, 5 insertions(+)
> 
> diff --git a/drivers/net/ethernet/intel/ice/devlink/devlink.c b/drivers/net/ethernet/intel/ice/devlink/devlink.c
> index 5a69f0f8a7bc..80c79d167c95 100644
> --- a/drivers/net/ethernet/intel/ice/devlink/devlink.c
> +++ b/drivers/net/ethernet/intel/ice/devlink/devlink.c
> @@ -705,6 +705,7 @@ void ice_tear_down_devlink_rate_tree(struct ice_pf *pf)
>  	}
>  	mutex_unlock(&pf->vfs.table_lock);
>  
> +	ice_devlink_rate_clear_tx_topology(ice_get_main_vsi(pf));
>  	devl_rate_nodes_destroy(devlink);
>  	devl_unlock(devlink);

Apparently clashiko was unable to test. I'll share two offline review
comments (only sharing the high ones). Let me know if they hold water
and this needs a respin.

Skipping ice_devlink_rate_clear_tx_topology() when the Tx scheduler tree
is gone during or after a failed reset is not enough to make this path
safe: if devlink->rate_list is non-empty (i.e. a rate tree was exported
before the reset, since ice_prepare_for_reset() clears pi->root via
ice_sched_clear_port() without destroying devlink rate nodes), the very
next call to devl_rate_nodes_destroy(devlink) crashes with a NULL pointer
dereference.

Specifically, devl_rate_nodes_destroy() invokes
ops->rate_{leaf,node}_parent_set(..., NULL) -> ice_devlink_set_parent()
and ops->rate_node_del(..., NULL) -> ice_devlink_rate_node_del(). Both
callbacks unconditionally execute `tc_node = pi->root->children[0]`
(devlink.c:1197 and devlink.c:1045) *before* checking `if (!extack)
return 0;`.

This hits deterministically with Patch 1 alone (and via
ice_eswitch_detach() after a failed reset), and remains reachable with
Patch 2 if a reset clears pi->root between
ice_devlink_rate_tree_is_exported() and devl_rate_nodes_destroy().
Checking `if (!extack) return 0;` before dereferencing `pi->root` in both
callbacks fixes all of these cleanly.


>  }
> @@ -842,6 +843,10 @@ void ice_devlink_rate_clear_tx_topology(struct ice_vsi *vsi)
>  {
>  	struct ice_port_info *pi = vsi->port_info;
>  
> +	/* the Tx scheduler tree is gone during a reset */
> +	if (pi->port_state != ICE_SCHED_PORT_STATE_READY)
> +		return;
> +
>  	mutex_lock(&pi->sched_lock);
>  	ice_clear_rate_nodes(pi->root->children[0]);
>  	mutex_unlock(&pi->sched_lock);
> -- 
> 2.54.0
> 


