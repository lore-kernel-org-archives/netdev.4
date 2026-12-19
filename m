Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797670203;
	b=l7vv+BY2sXgCNUWEDlYcoRXkWDImPpxcF//rB+aT8aRAugFYhaiEDlqWoqyCeZ34T7A+
	 2nQqlD2GPIBWKJPhiVumcqLDHIfVR2zwSaN408efQaBKByCzpIu0PxkiPfr6jg/POa8g1
	 4D8lJ+U0b0awVzed4FFSZ7/jWTVQ4LACZN1H7QYLGWk/2ynxxFn1gXRQ44aBbPNXQNVxV
	 x/YdrIwGrpdbl3KLHUgJ24ULf/IAnXL/VRwBYoW9Jfi+yi4Z7EFEmOozDBhaIpnuZeLcx
	 SmN55ltvlo9vXsyvfUenUyPG5M9XcRAAJ6Cw1gB4V/tz5wU8xv0vJolyZuPouQkPkIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797670203;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=plJeAT3jtWrzgEvGzGrMpSsMY6zqy/hG3H9lAxV+2no=;
	b=uqyKX8q6VJ1IDoVQL4lRF1RFzJnAzlCQwW75TToFRlSpVPSWLnhfTGVs0FuuzmQRx0i5
	 SSh4uLDAA5pDwUCin97Utzgv7S7tA60XvIS8Hacm6SePrNKFFBe/LZKmWYywRRw28fjyB
	 71g4WLY4DzIgYNkerMsYPHEPCKojB2eBWugjBKG3Xwhnt/ssA+iutdCiElWaAF6zT8byh
	 I7zVf4AhV/sD+2nXynzs4QU/CPpFsiluKDwiUOIXauRfKQbfjqPohvbCrEYkD6KGQzs9B
	 xzNkDa/L7zvaO8JCid9HlggajacaXcg2b4kEGAoB5N76JbrKYr18tMiuJJBClg3obzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YHLY+Ff1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84B5E606A331
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 08:50:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YHLY+Ff1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7AF31F000DB;
	Sat, 19 Dec 2026 08:50:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797670203;
	bh=plJeAT3jtWrzgEvGzGrMpSsMY6zqy/hG3H9lAxV+2no=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=YHLY+Ff1O0zO7L8HL+bRd/g+6LooNTZOTjneUlPUa4Bi4wSUN+wkxYZ2wbRsMrQtt
	 FYEQyN9CWZSTwKSElYuobyEYOPmzmEsI7RGbIhI13dg1PN3RwCc+VUvET0gBiq40/F
	 fFcpG5DEy4SQYR91sSS2IERPU6+73VwHK8FeMVO7XdS5n+nEBj2ILg6EVQw+83p1/i
	 08nH+KOJ4Rk5irWGdQT7W+4M6QOlv9j7DXqzpciodw16sa87u+zijE0v0Od3zT4EKJ
	 7IMy92aBInQPAOe/EKm9Wt0twOMpHH8I223LvncxJU70jWWcxeu3yfz5ITgScgMXDH
	 hx0R+c+tRsjxQ==
Subject: Re: [PATCH net v2 2/2] bnxt_en: Propagate MRU update errors in queue
 stop and start
From: netdev-bot+sashiko@kernel.org
To: pavan.chebbi@broadcom.com
Cc: michael.chan@broadcom.com, kuba@kernel.org, andrew+netdev@lunn.ch,
 andrew.gospodarek@broadcom.com, davem@davemloft.net, edumazet@kernel.org,
 netdev@vger.kernel.org, pabeni@redhat.com
Date: Sat, 19 Dec 2026 08:50:02 +0000
Message-ID: <179767020250.3147.15866778858415082237@kernel.org>
In-Reply-To: <20261215083039.1804054-3-pavan.chebbi@broadcom.com>
References: <20261215083039.1804054-3-pavan.chebbi@broadcom.com>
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

- [Medium] The patch adds a second cancel_work_sync(&cpr->dim.work) in
  bnxt_queue_stop() (drivers/net/ethernet/broadcom/bnxt/bnxt.c, line…

--

bnxt_en: Propagate MRU update errors in queue stop and start

This commit makes bnxt_set_vnic_mru_p5() return the VNIC_UPDATE firmware
status, restore the cached MRU on failure, and fold the driver VNIC array
and RSS context VNICs into a new bnxt_set_queue_vnics_mru() helper. Queue
stop now logs clamp failures and schedules a reset. Queue start unwinds
on failure. A second cancel of the DIM work is added after NAPI is
disabled in bnxt_queue_stop().

> diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> index dbab1cae72bc9..b41aae1013ac8 100644
> --- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> +++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c

[ ... ]

> @@ -16880,6 +16897,11 @@ static int bnxt_queue_stop(struct net_device *dev, void *qmem, int idx)
>  	 * after seeing the completion.
>  	 */
>  	napi_disable_locked(&bnapi->napi);
> +	/* The first VNIC can stay active, either because its clamp failed or
> +	 * because the queue is not in its RSS table, so NAPI may have
> +	 * scheduled the DIM work after the first cancel.
> +	 */
> +	cancel_work_sync(&cpr->dim.work);

[Severity: Medium]
If this cancel_work_sync() drops the DIM work while it is still pending,
does cpr->dim stay stuck in DIM_APPLY_NEW_PROFILE?

In net_dim(), the state is set before the work is queued, and nothing is
done while in that state:

lib/dim/net_dim.c:net_dim() {
    ...
		if (net_dim_decision(&curr_stats, dim)) {
			dim->state = DIM_APPLY_NEW_PROFILE;
			schedule_work(&dim->work);
			break;
		}
    ...
	case DIM_APPLY_NEW_PROFILE:
		break;
}

The only place that sets the state back is the work function itself:

drivers/net/ethernet/broadcom/bnxt/bnxt_dim.c:bnxt_dim_work() {
    ...
	bnxt_hwrm_set_ring_coal(bnapi->bp, bnapi);
	dim->state = DIM_START_MEASURE;
}

On restart, bnxt_queue_start() does not touch cpr->dim. In the full
open path, bnxt_enable_napi() only runs INIT_WORK() and sets dim.mode:

	if (bnapi->rx_ring) {
		INIT_WORK(&cpr->dim.work, bnxt_dim_work);
		cpr->dim.mode = DIM_CQ_PERIOD_MODE_START_FROM_EQE;
	}

The commit message describes the trigger case. vnic_info[0] keeps a
non-zero mru when its clamp failed, or when the queue is not in its RSS
table. bnxt_vnic_is_active() then still returns true, and bnxt_poll()
keeps calling net_dim():

	if ((bp->flags & BNXT_FLAG_DIM) && bnxt_vnic_is_active(bp)) {

NAPI can then queue the work between the first cancel_work_sync() and
napi_disable_locked(). Before this patch, that work would run later and
reset dim->state. With the new cancel it can be dropped instead.

After the queue is restarted, every net_dim() call for this ring would
then do nothing. Adaptive RX moderation would stay frozen at the last
profile until bnapi is reallocated.

The first cancel_work_sync() earlier in bnxt_queue_stop(), and
bnxt_cancel_dim(), already have the same gap. The added cancel makes it
reachable in the case this patch describes.

Should dim.state be reset to DIM_START_MEASURE when cancel_work_sync()
returns true? Another option is to reinitialize the DIM state in
bnxt_queue_start().

>  
>  	if (bp->tph_mode) {
>  		bnxt_hwrm_cp_ring_free(bp, rxr->rx_cpr);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215083039.1804054-1-pavan.chebbi%40broadcom.com
