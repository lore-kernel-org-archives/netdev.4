Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797124864;
	b=Zew4v77r+CRCM0+SgHYnYyPE/N+JMu2DeJkuWzLAUDbhW7lGferdmsl6vCd2U7W1t0ts
	 +c+OBCutqQvxItUrgReNvuf4NIqARkh/PGFXfxCaGa66WQgU+jkAYWw5NXDAPgPH0/nLG
	 2AY5fQ1Xpvo2O2pngitoqNsE259oIcIYIqC5DNgL4OU6bndM2mQerzc2DzDMiFPB0iAcI
	 5bYr/A4XL35ucqwJ76PT+TuEzzB3Zoc7JEKdhj7ljXoqrl8r5X8Ohj4E+obhCdQPahYfd
	 4Ogk3tFDvb2InVLglPMF1wQC6++IhDXphtTc1sTfIiQ+Z4MIpA04YLM2mzjIeZcwZIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797124864;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=6lfge6apwac6OlaLmzKlBIWOvniBnHQPoLtldW9o/Us=;
	b=JaZSp9hpQ+vRdprTVkPPXGq7EY37Hdo8pCcdJI5M8prFiD3EKe/gLfEHxUK6ydkDRgec
	 agvVgcfBaa76/3/FrmukVKTftN4VWDfKAXOPenWBIBaruji+fu7Kln/vF2Vf+av1e5CHd
	 7rVD8PHB86MHKdQ+ULr2cCP+4xEBu0X+EUWKtxb9qb5/EHa2jm5pQ+CnbtC+e/WRdy9Tu
	 NMflRkLCI3Qh5eidrWzTOjR46MSLKnHkfrwSARA2BVXUOCY0Z8FmXWMss37O3tl6AK0Fe
	 iosORgohKUxfGqZ/K/rf3nv9QIZZ4Sdav3h8IGo/xNZKjqPvLLc8IqClLECb7hn6yMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ayGYxsO0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34460606A329
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 01:21:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ayGYxsO0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B82C1F01562;
	Sun, 13 Dec 2026 01:21:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797124863;
	bh=6lfge6apwac6OlaLmzKlBIWOvniBnHQPoLtldW9o/Us=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ayGYxsO0U61RvU94p4qygYa+1FRXsZ1zU4KyQ7KPNJJfROuzznW/b1V6W4r5qApve
	 kpSywjnlsYG0KzLAba8SkFQSHDARH3RNhRqB87fxvKIBWNqAoXj0h13HodSsyT4BGF
	 nRFcNfk6xZSFRIFG4RIJyKPq8AQHR/aWEqBn44/QiH1X3V5tS3yRqwJxSMtD+E6q0t
	 1ZFxyN2FWAH7dKf0v496CkY8VWWlhgGQ97vG8rC+b2wx/b9B1a6Q1VatGJhmTn7QDg
	 3pSnyc/xdDG7UeQuAdoLWRlLp2+VjSlPk5DnMTkRpMUh6DoPQUxQl1QYjGSY4vW8nv
	 txbQqesUfvqvg==
Subject: Re: [PATCH net-next v8 07/15] iavf: extend iavf_configure_queues() to
 support more queues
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
Date: Sun, 13 Dec 2026 01:21:02 +0000
Message-ID: <179712486216.3136.3004147401794540480@kernel.org>
In-Reply-To: <20261211215053.87951-8-przemyslaw.kitszel@intel.com>
References: <20261211215053.87951-8-przemyslaw.kitszel@intel.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new `VIRTCHNL_OP_CONFIG_VSI_QUEUES` NACK case in
  `iavf_virtchnl_completion()`…

--

iavf: extend iavf_configure_queues() to support more queues

This commit lets iavf_configure_queues() split the queue pair
configuration into several VIRTCHNL_OP_CONFIG_VSI_QUEUES messages. It
sends one message per watchdog run and keeps IAVF_FLAG_AQ_CONFIGURE_QUEUES
set until all pairs are sent. It also adds an iavf_max_vc_entries() helper
and a NACK case in iavf_virtchnl_completion() that stops sending the
remaining pairs.

> diff --git a/drivers/net/ethernet/intel/iavf/iavf_virtchnl.c b/drivers/net/ethernet/intel/iavf/iavf_virtchnl.c
> index 503ec64aa5649..78fde97a39c65 100644
> --- a/drivers/net/ethernet/intel/iavf/iavf_virtchnl.c
> +++ b/drivers/net/ethernet/intel/iavf/iavf_virtchnl.c

[ ... ]

> @@ -2553,6 +2560,13 @@ void iavf_virtchnl_completion(struct iavf_adapter *adapter,
>  			dev_warn(&adapter->pdev->dev, "Failed to Config Queue BW, error %s\n",
>  				 iavf_stat_str(&adapter->hw, v_retval));
>  			break;
> +		case VIRTCHNL_OP_CONFIG_VSI_QUEUES:
> +			dev_err(&adapter->pdev->dev, "Failed to configure queues, error %s\n",
> +				iavf_stat_str(&adapter->hw, v_retval));
> +			/* don't send the remaining queue pairs */
> +			adapter->aq_required &= ~(IAVF_FLAG_AQ_CONFIGURE_QUEUES |
> +						   IAVF_FLAG_AQ_ENABLE_QUEUES);
> +			break;

[Severity: Medium]
Can this leave the VF in __IAVF_RUNNING with no enabled queues and nothing
scheduled to recover it?

By the time any CONFIG_VSI_QUEUES reply arrives, iavf_open() or
iavf_reset_task() has already called iavf_configure() and then
iavf_up_complete():

iavf_up_complete() {
	iavf_change_state(adapter, __IAVF_RUNNING);
	...
	iavf_napi_enable_all(adapter);

	iavf_schedule_aq_request(adapter, IAVF_FLAG_AQ_ENABLE_QUEUES);
}

iavf_process_aq_command() handles CONFIGURE_QUEUES before ENABLE_QUEUES, so
ENABLE_QUEUES is still pending when the NACK arrives. This new case drops
it. It does not schedule a reset, send DISABLE_QUEUES, or set
IAVF_FLAG_QUEUES_DISABLED.

What happens to chunks the PF has already accepted? Suppose chunk 0
(queues 0..61) is ACKed and chunk 1 is NACKed. On ice, ice_vc_cfg_qs_msg()
has already programmed the chunk 0 TX and RX queues with the VF's DMA ring
addresses. Its rollback only walks the failing message:

ice_vc_cfg_qs_msg() {
    ...
error_param:
	/* disable whatever we can */
	for (; last_valid >= 0; last_valid--) {
		q_idx = qci->qpair[last_valid].rxq.queue_id;
    ...
}

So those earlier queues stay programmed on the PF side.

On ice, the PF sends its link-state notification right after it handles
ENABLE_QUEUES. Without that message, carrier stays off on the iavf_open()
path and nothing triggers a reset. The interface stays admin-up with no
datapath, and the only trace is the "Failed to configure queues" message.

If the physical link changes later, the LINK_CHANGE handler only suppresses
link-up when the state is not __IAVF_RUNNING or IAVF_FLAG_QUEUES_DISABLED
is set:

	if (adapter->state != __IAVF_RUNNING)
		break;
	...
	if (adapter->flags &
	    IAVF_FLAG_QUEUES_DISABLED)
		break;

Neither condition holds here. The handler therefore calls
netif_tx_start_all_queues() and netif_carrier_on() over queues that were
never enabled.

Would only a TX timeout then force a reset, which could hit the same NACK
again? Should this path schedule a reset, or mark the queues disabled and
undo the accepted chunks, rather than only clearing the flags?

The commit message only says:

    Stop sending on a PF NACK.

Dropping the already scheduled ENABLE_QUEUES is mentioned only in the v8
changelog below the --- line. It also changes behavior for the
single-message case. Could the commit message describe this?

The partially applied multi-chunk state needs more than 62 queues per VF.
That becomes possible later in the series, in "ice: support up to 256 VF
queues", and this handler is still unchanged there.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211215053.87951-1-przemyslaw.kitszel%40intel.com
