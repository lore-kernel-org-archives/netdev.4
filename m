Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797990400;
	b=qIV2noxtrGTM+56XGT4uwCHf6WtwUcrHgr6kFFhIPlH7DmUIL2JfMPkTh7xDGZcOsNRq
	 yEf6yuGUPLydPdeYOVlbpm2eaPC8lM1MPtcZ9xolOtAo9/iMpk5cF/63+ztY5UwSFSDcF
	 TkA8DuqJQEMW7zNkAt+2IiNVzsAPDmK3me0gmwRta6BBaQC7CScfngk64YhxXsJF62CvB
	 /L1sBCNtnoLaqi/AdEiosYfxfLyxcTgqKMY2Zu0MfiDySQR3B4TBcF6zVsfrjBy5hF4ED
	 FAgDltHQok5AmkLZ+kq6OOFysjYSnapBhf5eCLSTVEpmInWhRkdpwwZCoH/BHKxjwFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797990400;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=zbJ2aNjHECK6YLAD+wKqlu+JNBZQwHqjY4zwS9LfCys=;
	b=XxwbsyIRZXb0/SLADiiefaUp7hnnxOcTqtq86vCXNujx+P2yYAVG3t4x2d857LmeWQhT
	 qXNl949WtEZG6jY77XQYOD0BP1e+KcduBl5C4KlWV/nYeG5S4+en8/+2mLFq0WwwKYLA2
	 NLuGC5wquWe/a2vaoGhWt+LEzlqW4e63nspoZZNmEJ/J1eozSywqlUgdKxtvI3xZp0fGr
	 fPYV1nxVlqRFL7T9W9BD9Wms79EyOZevyHddm2bnF9KJphxz6BT5YMOHR+zJZEzJNg5Ga
	 qA9xYIStJ7vUhtTcM3opNX4mqMYuEbdN385qcSRw8OQPwp2dsJBRWaB5P73PaJwKSMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LQFaKQQs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 771AC606A333
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 01:46:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LQFaKQQs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E0061F000D9;
	Wed, 23 Dec 2026 01:46:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797990400;
	bh=zbJ2aNjHECK6YLAD+wKqlu+JNBZQwHqjY4zwS9LfCys=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=LQFaKQQsYCgIPoWrkA2eXube6/gHkotrbcM3Hf8ANxnWz/MQgIowqkc6sO+FUyaNz
	 l1JET6rzwPrUygiNOT8CeT7Fss2ZEwZqKDAz5Oixzci35n7JhsCpnSYKhIk2GNG930
	 k1ICoiACQH0YkBmHs554pR97onvuI0cQp1h65jo5KSmzZTYOCmbidWIwpzjenPnyBZ
	 Xxasqi3MwLpqhWCq9p4Wv5Ip/S5dSor3M8ERUI4wHrAYjmrvdTgtlLFchjYB8dT1G7
	 +NcjiUm22wWPuqqLe3Uglxt1IdUHqaHglmLyOy/ViRuKLD7XMNiyG6VkKM7+FqdLwn
	 ne8qk9BLXbcuw==
Subject: Re: [PATCH net] octeontx2-af: npc: Fix lock order in the read base
 steer rule handlers
From: netdev-bot+sashiko@kernel.org
To: sashal@kernel.org
Cc: sgoutham@marvell.com, rkannoth@marvell.com, gakula@marvell.com,
 sbhatta@marvell.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, hkelam@marvell.com,
 netdev@vger.kernel.org
Date: Wed, 23 Dec 2026 01:46:39 +0000
Message-ID: <179799039908.179043.11110292113084576246@kernel.org>
In-Reply-To: <20261218164823.3544575-1-sashal@kernel.org>
References: <20261218164823.3544575-1-sashal@kernel.org>
X-sashiko-severity: High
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

Critical: 0 · High: 1 · Medium: 0 (1) · Low: 0 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete.

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but in
  rvu_mbox_handler_npc_cn20k_read_base_steer_rule() (cn20k/npc.c:1551)…
- [Low] This problem wasn't introduced by this patch, but both
  read_base_steer_rule handlers use a nixlf value from nix_get_nixlf()…

--

octeontx2-af: npc: Fix lock order in the read base steer rule handlers

This patch moves the nix_get_nixlf() lookup ahead of mutex_lock(&mcam->lock)
in rvu_mbox_handler_npc_read_base_steer_rule() and its cn20k twin. The aim
is to avoid an AB-BA deadlock with rvu_detach_rsrcs(), which holds rsrc_lock
while taking mcam->lock. A lookup error is now returned only when no steering
rule targets the VF.

> diff --git a/drivers/net/ethernet/marvell/octeontx2/af/cn20k/npc.c b/drivers/net/ethernet/marvell/octeontx2/af/cn20k/npc.c
> index 6cd17ab68ee69..a7db97a3c428f 100644
> --- a/drivers/net/ethernet/marvell/octeontx2/af/cn20k/npc.c
> +++ b/drivers/net/ethernet/marvell/octeontx2/af/cn20k/npc.c

[ ... ]

> @@ -1535,9 +1538,9 @@ int rvu_mbox_handler_npc_cn20k_read_base_steer_rule(struct rvu *rvu,
>  			goto read_entry;
>  	}
>  
> -	rc = nix_get_nixlf(rvu, pcifunc, &nixlf, NULL);
> -	if (rc < 0) {
> +	if (lf_rc < 0) {
>  		mutex_unlock(&mcam->lock);
> +		rc = lf_rc;
>  		goto out;
>  	}
>  

[Severity: Medium]
This is a pre-existing issue, but a little further down in
rvu_mbox_handler_npc_cn20k_read_base_steer_rule(), the index < 0 path
returns with rc still 0:

	index = npc_get_nixlf_mcam_index(mcam, pcifunc, nixlf, rl_type);
	if (index < 0) {
		mutex_unlock(&mcam->lock);
		goto out;
	}

Would the VF then treat an rsp->entry that was never filled in as a valid
base rule?

The non-cn20k rvu_mbox_handler_npc_read_base_steer_rule() sets
rc = NIX_AF_ERR_AF_LF_INVALID for the same condition. On cn20k this path
seems reachable when npc_cn20k_dft_rules_idx_get() finds no default rule
registered for the VF.

> diff --git a/drivers/net/ethernet/marvell/octeontx2/af/rvu_npc.c b/drivers/net/ethernet/marvell/octeontx2/af/rvu_npc.c
> index 7fadd0e1329cb..1285928ec96e4 100644
> --- a/drivers/net/ethernet/marvell/octeontx2/af/rvu_npc.c
> +++ b/drivers/net/ethernet/marvell/octeontx2/af/rvu_npc.c

[ ... ]

> @@ -4352,6 +4353,9 @@ int rvu_mbox_handler_npc_read_base_steer_rule(struct rvu *rvu,
>  		goto out;
>  	}
>  
> +	/* nix_get_nixlf() takes rsrc_lock, which nests outside mcam->lock */

[Severity: High]
Does the rest of the driver follow this ordering? The NPC MCAM write path
still seems to take rsrc_lock while it holds mcam->lock:

rvu_mbox_handler_npc_mcam_write_entry()
  mutex_lock(&mcam->lock)
  npc_config_mcam_entry()
    npc_fixup_vf_rule()
      npc_get_default_entry_action()
        nix_get_nixlf()
          rvu_get_lf()
            mutex_lock(&rvu->rsrc_lock)

rvu_mbox_handler_npc_mcam_alloc_and_write_entry() reaches the same chain
through npc_config_mcam_entry().

npc_fixup_vf_rule() calls npc_get_default_entry_action() when the owner is
a PF, the target is a non-LBK VF, the entry is not a user ntuple rule, and
the action op is NIX_RX_ACTION_DEFAULT:

	/* AF modifies given action iff PF/VF has requested for it */
	if ((entry->action & 0xFULL) != NIX_RX_ACTION_DEFAULT)
		return;

	/* copy VF default entry action to the VF mcam entry */
	rx_action = npc_get_default_entry_action(rvu, mcam, blkaddr,
						 target_func);

rvu_detach_rsrcs() takes the locks in the opposite order. It holds rsrc_lock
while rvu_detach_block()->rvu_npc_clear_ucast_entry() or
npc_cn20k_dft_rules_free() takes mcam->lock.

Suppose a PF sends NPC_MCAM_WRITE_ENTRY with a DEFAULT action for one of its
VFs while any function is being detached or FLR'd. Can that still deadlock
the AF in the way the commit message describes? The mbox work and the FLR
work run on separate workqueues, so the two can run at the same time.

Would a complete fix also need to cover
npc_fixup_vf_rule()->npc_get_default_entry_action(), or remove the
rsrc_lock -> mcam->lock edge from the detach path?

> +	lf_rc = nix_get_nixlf(rvu, pcifunc, &nixlf, NULL);

[Severity: Low]
This isn't a bug introduced by this patch, but nixlf comes from
rvu_get_lf(), and rvu_get_lf() drops rsrc_lock before it returns:

	mutex_lock(&rvu->rsrc_lock);
	for (lf = 0; lf < block->lf.max; lf++) {
		if (block->fn_map[lf] == pcifunc) {
			if (slot == match) {
				mutex_unlock(&rvu->rsrc_lock);
				return lf;

nixlf is then used under mcam->lock to compute the reserved ucast index
through npc_get_nixlf_mcam_index(). mcam->lock does not stop the NIX LF
from being detached and given to another function.

If the requesting VF's LF is detached (for example by FLR) and another
function attaches it in that window, could the VF read back the other
function's default unicast entry?

The cn20k handler and rvu_mbox_handler_npc_read_default_rule() use the same
lookup-then-use pattern.

>  	/* Find the pkt steering rule installed by PF to this VF */
>  	mutex_lock(&mcam->lock);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218164823.3544575-1-sashal%40kernel.org
