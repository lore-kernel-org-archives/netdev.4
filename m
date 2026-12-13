Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797124854;
	b=gwXC68LRW780N/d7j0CGkTdN916nF3p7gj/ZdkNktX6CuzI7Da4Z8QXKfdLYP24SHnhT
	 EsrsQQqInbKRqmlj1YIXJ53qiMVe/X7pK8Rd2nWzp3vA8QjSF+vkh32EZcV7yXq7bMtfU
	 0VziLBVln3s8TOPVUkYVl2V7NdvTkkVMW8Sk3NpdmLJcCjiPFnwo8l8Q0McH2qBLW2Jdc
	 tM1l8x3ISWXuJE/LP4atNMag+OpiLctyVVvpBtunSFxn9sb8NjOBkhpaShoRqxd37v4aD
	 kA+KYl8mlc504dZaO1eejoTwWuUGqIeZgEwkoL9Y7rFTiskgLMJ4qV7CC+CLqBETzWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797124854;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=u58EaH72f6lUpA+x9UqZym4e05dQPnfwUhkXq/VZOiw=;
	b=GMefanLxKIKk7rbP2lLqoSPSEaCEPcUYfcrZCVh26X7sBdUB+JqWV8yvr3BaXz1KHMXt
	 549ulns7x4pC1FhCe2UcCPII66v7KW9QJJN/m5KXAoRQFtc35YZDSkvU6K8h2QJdy+9lQ
	 Q6c/Sy4/Nx2A9WEDSOX+bVJQvooi3k2YbdCPUnVSMlxto6VdUv+oAAbdImvn6lmMDp7hZ
	 V3uhbK8FUhizEcNyMCD2/soG9gRte9pZh7ysAS7zLfFqOTX/KwBI9amYsYow2y87vCYLO
	 a5qutscbKFATBj/f8tUGTaq3LjqCVJUeIL8zj9WQnGcmkTlc6bL96aNjWlGUGtgogjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z4jXTZ+q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 943B4606A31A
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 01:20:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z4jXTZ+q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7AD11F00936;
	Sun, 13 Dec 2026 01:20:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797124854;
	bh=u58EaH72f6lUpA+x9UqZym4e05dQPnfwUhkXq/VZOiw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Z4jXTZ+qs1bXjD11pKmUjVgSpmTwrh4/0oLvtdq2+855HpG/qIo8Bwlwdxf00sABe
	 jpeEI6duI3gwRyKKAJrALB8XSW6Xs4bNi/12HX9vuntueBD7T09dJ9We1eORVtE/Mc
	 kOAinKhxEcg1lxp8mETYhG+lNQUDUYIS7rElYl+KqIeCLvyqFSDeuTDPe1UVTk3eVx
	 YMfmort/rjZ2Uau0sE8eOjvRzEO/Plek5gLiqmjknKrxAUJT0GXbZa39BPQWxI5KEF
	 xIb+E9wzFI+lLG7Hk6/0dhEPIyWcxYUmLizbYmAyhyOrLL/FoGqhiItYmLOl0Piv7X
	 YqQc9BGibHumA==
Subject: Re: [PATCH net-next v8 01/15] iavf: keep RSS config across resets
From: netdev-bot+sashiko@kernel.org
To: przemyslaw.kitszel@intel.com
Cc: netdev@vger.kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, anthony.l.nguyen@intel.com, aleksandr.loktionov@intel.com,
 mschmidt@redhat.com, edumazet@kernel.org, horms@kernel.org,
 davem@davemloft.net, jiri@resnulli.us, corbet@lwn.net,
 skhan@linuxfoundation.org, rdunlap@infradead.org, andrew+netdev@lunn.ch,
 jacob.e.keller@intel.com, jedrzej.jagielski@intel.com, anzaki@gmail.com,
 brett.creeley@amd.com, poros@redhat.com, donald.hunter@gmail.com,
 cratiu@nvidia.com
Date: Sun, 13 Dec 2026 01:20:52 +0000
Message-ID: <179712485231.3136.11942023906471674210@kernel.org>
In-Reply-To: <20261211215053.87951-2-przemyslaw.kitszel@intel.com>
References: <20261211215053.87951-2-przemyslaw.kitszel@intel.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The aq_wait_count part of the fix is incomplete.
- [Medium] iavf: IAVF_FLAG_AQ_CONFIGURE_RSS queued on RSS resize is a no-
  op

--

iavf: keep RSS config across resets

This patch keeps the user-set RSS key and LUT across VF resets. It
reallocates and resizes them when the PF reports different sizes, and
reinits queues when the PF hands back fewer queue pairs. It also changes
how vf_res is handled on failure, and resets aq_wait_count during init
and on recovery from __IAVF_COMM_FAILED.

> diff --git a/drivers/net/ethernet/intel/iavf/iavf_main.c b/drivers/net/ethernet/intel/iavf/iavf_main.c
> index 4de3ea8525b3f..945b596b56907 100644
> --- a/drivers/net/ethernet/intel/iavf/iavf_main.c
> +++ b/drivers/net/ethernet/intel/iavf/iavf_main.c

[ ... ]

> @@ -2967,6 +3077,7 @@ static int iavf_watchdog_step(struct iavf_adapter *adapter)
>  			 */
>  			iavf_change_state(adapter, __IAVF_STARTUP);
>  			adapter->flags &= ~IAVF_FLAG_PF_COMMS_FAILED;
> +			adapter->aq_wait_count = 0;
>  		}
>  		adapter->aq_required = 0;
>  		adapter->current_op = VIRTCHNL_OP_UNKNOWN;
> diff --git a/drivers/net/ethernet/intel/iavf/iavf_virtchnl.c b/drivers/net/ethernet/intel/iavf/iavf_virtchnl.c
> index e6b7e8f82c7c1..503ec64aa5649 100644
> --- a/drivers/net/ethernet/intel/iavf/iavf_virtchnl.c
> +++ b/drivers/net/ethernet/intel/iavf/iavf_virtchnl.c
> @@ -2364,6 +2364,8 @@ void iavf_virtchnl_completion(struct iavf_adapter *adapter,
>  		}
>  		return;
>  	}
> +	if (adapter->state <= __IAVF_INIT_FAILED)
> +		adapter->aq_wait_count = 0;

[Severity: Medium]

The commit message says:

  Reset aq_wait_count on PF replies during init, and when init starts
  over after the PF stopped responding.

The v8 notes add "so retries count consecutive failures".

Can this reset in iavf_virtchnl_completion() run while the adapter is
in an init state?

During init, the PF replies to VERSION, GET_VF_RESOURCES and the
extended caps are read by polling. iavf_poll_virtchnl_msg() is called
from iavf_verify_api_ver(), iavf_get_vf_config() and extended caps
receivers such as iavf_get_vf_ptp_caps():

iavf_poll_virtchnl_msg() {
    ...
	while (1) {
		status = iavf_clean_arq_element(hw, event, NULL);
		...
		if (op_to_poll == received_op)
			break;
	}
    ...
}

That loop never calls iavf_virtchnl_completion().

iavf_virtchnl_completion() is called from iavf_adminq_task() and from
iavf_poll_virtchnl_response(), and the latter is only used for MAC
changes. iavf_adminq_task() is queued by iavf_msix_aq(), which needs the
misc IRQ. iavf_watchdog_task() also queues it, but only when
state >= __IAVF_DOWN.

The misc IRQ is requested in iavf_init_config_adapter() just before the
state moves to __IAVF_DOWN. Every path back to an init state frees it
first: err_mem, the register_netdevice() failure in iavf_finish_config(),
and iavf_disable_vf().

If that's right, the only reset that runs is the one in the
__IAVF_COMM_FAILED branch of iavf_watchdog_step(). Every
__IAVF_INIT_FAILED visit still increments the counter:

iavf_watchdog_step() {
    ...
	case __IAVF_INIT_FAILED:
		...
		if (++adapter->aq_wait_count > IAVF_AQ_MAX_ERR) {
			dev_err(&adapter->pdev->dev,
				"Failed to communicate with PF; waiting before retry\n");
			adapter->flags |= IAVF_FLAG_PF_COMMS_FAILED;
			iavf_shutdown_adminq(hw);
			return 5000;
		}
    ...
}

These visits include normal "reply not here yet" retries:

- iavf_init_version_check() or iavf_init_get_resources() gets -EALREADY,
  resends, and takes goto err.
- An extended caps RECV step retries.
- iavf_parse_vf_resource_msg() returns -EAGAIN.

A successful init step doesn't clear the counter.

The early-state restart in iavf_reset_step() doesn't clear it either:

continue_reset:
	/* If we are still early in the state machine, just restart. */
	if (adapter->state <= __IAVF_INIT_FAILED) {
		iavf_shutdown_adminq(hw);
		iavf_change_state(adapter, __IAVF_STARTUP);
		iavf_startup(adapter);
		...
		return;
	}

So the count carries over across init restarts caused by PF resets.

Once the total passes IAVF_AQ_MAX_ERR, would the next wait still
set IAVF_FLAG_PF_COMMS_FAILED, shut down the adminq and restart init
after 5 seconds, even though the PF answered every request?

The rest of the series makes this more likely. The VF is reset to grant
queues, and it waits for them in __IAVF_INIT_FAILED. The same two reset
sites are still the only ones at the end of the series.

Should aq_wait_count also be cleared when an init step gets its reply,
and in the iavf_reset_step() early restart? If not, could the commit
message drop the claim about resetting on PF replies during init and
counting only consecutive failures?

>  	if (v_retval) {
>  		switch (v_opcode) {
>  		case VIRTCHNL_OP_ADD_VLAN:

[ ... ]

> @@ -2486,19 +2547,64 @@ int iavf_parse_vf_resource_msg(struct iavf_adapter *adapter)
>  
>  		return -EAGAIN;
>  	}
> +	/* PF could cut our queues on reset, e.g. when RSS LUT got smaller */
> +	if (adapter->state != __IAVF_INIT_GET_RESOURCES &&
> +	    adapter->num_active_queues > adapter->vsi_res->num_queue_pairs) {
> +		adapter->flags |= IAVF_FLAG_REINIT_MSIX_NEEDED;
> +		adapter->num_req_queues = adapter->vsi_res->num_queue_pairs;
> +		iavf_schedule_reset(adapter, IAVF_FLAG_RESET_NEEDED);
> +
> +		return -EAGAIN;
> +	}
>  	adapter->num_req_queues = 0;
>  	adapter->vsi.id = adapter->vsi_res->vsi_id;
>  
>  	adapter->vsi.back = adapter;
>  	adapter->vsi.base_vector = 1;
>  	vsi->netdev = adapter->netdev;
>  	vsi->qs_handle = adapter->vsi_res->qset_handle;
>  	if (adapter->vf_res->vf_cap_flags & VIRTCHNL_VF_OFFLOAD_RSS_PF) {
> -		adapter->rss_key_size = adapter->vf_res->rss_key_size;
> -		adapter->rss_lut_size = adapter->vf_res->rss_lut_size;
> +		key_size = adapter->vf_res->rss_key_size;
> +		lut_size = adapter->vf_res->rss_lut_size;
> +	} else {
> +		key_size = IAVF_HKEY_ARRAY_SIZE;
> +		lut_size = IAVF_HLUT_ARRAY_SIZE;
> +	}
> +
> +	if ((adapter->rss_key && adapter->rss_key_size != key_size) ||
> +	    (adapter->rss_lut && adapter->rss_lut_size != lut_size)) {
> +		u8 *rss_key, *rss_lut;
> +
> +		rss_key = kzalloc(key_size, GFP_KERNEL);
> +		rss_lut = kzalloc(lut_size, GFP_KERNEL);
> +		if (!rss_lut || !rss_key ||
> +		    iavf_rss_lut_resize(adapter, rss_lut, lut_size)) {
> +			kfree(rss_key);
> +			kfree(rss_lut);
> +			/* old buffers and sizes are kept, retry via reset */
> +			iavf_schedule_reset(adapter, IAVF_FLAG_RESET_NEEDED);
> +			return -ENOMEM;
> +		}
> +
> +		if (adapter->rss_key_size == key_size)
> +			memcpy(rss_key, adapter->rss_key, key_size);
> +		else
> +			netdev_rss_key_fill(rss_key, key_size);
> +
> +		kfree(adapter->rss_key);
> +		kfree(adapter->rss_lut);
> +		adapter->rss_key = rss_key;
> +		adapter->rss_lut = rss_lut;
> +		adapter->rss_key_size = key_size;
> +		adapter->rss_lut_size = lut_size;
> +		/* no queues yet on init, iavf_init_config_adapter() sets RSS */
> +		if (RSS_AQ(adapter))
> +			adapter->aq_required |= IAVF_FLAG_AQ_CONFIGURE_RSS;
> +		else if (adapter->state != __IAVF_INIT_GET_RESOURCES)
> +			iavf_init_rss(adapter);
>  	} else {
> -		adapter->rss_key_size = IAVF_HKEY_ARRAY_SIZE;
> -		adapter->rss_lut_size = IAVF_HLUT_ARRAY_SIZE;
> +		adapter->rss_key_size = key_size;
> +		adapter->rss_lut_size = lut_size;
>  	}
>  
>  	return 0;

[Severity: Medium]
When the PF reports a new key or LUT size, this branch allocates fresh
zeroed rss_key and rss_lut buffers. On an RSS_AQ VF it then only sets
IAVF_FLAG_AQ_CONFIGURE_RSS.

Does anything act on that flag? As far as I can tell,
iavf_process_aq_command() only clears it:

	if (adapter->aq_required & IAVF_FLAG_AQ_CONFIGURE_RSS) {
		/* This message goes straight to the firmware, not the
		 * PF, so we don't have to set current_op as we will
		 * not get a response through the ARQ.
		 */
		adapter->aq_required &= ~IAVF_FLAG_AQ_CONFIGURE_RSS;
		return 0;
	}

There is no iavf_init_rss() call there, so neither iavf_fill_rss_lut()
nor iavf_config_rss_aq() runs after the resize.

If that's right, the user LUT is not kept when there is no user LUT,
or when iavf_rss_lut_resize() could not fold it. In that case
adapter->rss_lut stays the zeroed buffer. iavf_get_rxfh() would then
report every entry as queue 0, and the new key and LUT would never be
written to the device.

The lost notification has the same problem. On a resize failure,
iavf_rss_lut_resize() calls iavf_rss_lut_lost(), which queues
iavf_finish_config(). On a reset the state is already >= __IAVF_DOWN,
so ethtool_rxfh_indir_lost() can fire while rss_lut is still all
zeros, before anything refills it.

The v8 notes say "queue RSS_AQ reconfiguration while another virtchnl
operation runs", so this branch seems to rely on the flag doing the
reconfiguration. iavf_init_config_adapter() depends on the flag in the
same way.

Should IAVF_FLAG_AQ_CONFIGURE_RSS handling in iavf_process_aq_command()
call iavf_init_rss() again? Or should this branch fill the LUT itself
before queuing the flag?

A smaller question about the order of the checks. iavf_config_rss()
prefers RSS_PF over RSS_AQ, and the comment above RSS_PF() in iavf.h
says the same. Here RSS_AQ is tested first, so a PF that advertises
both would take the AQ branch instead of calling iavf_init_rss(). Is
that intended?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211215053.87951-1-przemyslaw.kitszel%40intel.com
