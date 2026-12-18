Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614580;
	b=pnwAtZTfJZ3tcn4mgdzrLXXH0qi4w/2RVBbf5nvt2l2FwCAaud/IZ7Mw/m0ge78d7lfg
	 TTYYrjOgWdTfDrYnAtnEVwhtDGNKJ6LUvLhUq/LeoxCkue/7npBY5Jr+dG8kuw8E6LzGe
	 bH7G5Yz0Axrj6WRzP0CcsiAaTAYAoCt9WvoSpba8swVA7PdGrF13PSp9raodTj5AtZl/G
	 dfRHgMMP3JMV2lSletL9VldRGC+b/ZXnSSoCAO7GjyidUTDtza6ThD7wMEoqu5c0NMrDu
	 5Hswi2MfOjTslBxZ1OSzxMfH49Uomx16DAVIKQMmY4kCjFCxVmMaEY2TGZnmWYvyw0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614580;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=qiN/OoXMU614PhRh1UHgCl+YmxMr5iRZvOADKkzWwXs=;
	b=n/6lKPYSShr7pDjpsAv1bnWLW8tlFOuOznZrmbeFvCXjxq8OH8N04SO284RR8UEQvsPZ
	 9KkitEocO+XsmtSVRSpcqqV3TpcumsaGEGoLkVx8DJLSly6xzrTOPM4ugDRibicXjrqAg
	 fi/muS9j8TSOZ7tclKSVm3Xm42LENKD9FipWFW0Xqr4c50XlZiA9ofhqa+t6BmADsnxR5
	 VZvwTaBE3FswSrbdL1kqb+EXCGtzb55cZbSjL8dVynJtMbzC+xIOo9WzjGESDzkBroaQ9
	 /y0ipZpAW2E5xPyPxXniL/SbveIwstMmMJvxLkbYeQRy8eluM5mCu5PyKRWdnYT4awg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mllvgkay;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E28F5606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 17:22:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mllvgkay
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51E221F000DD;
	Fri, 18 Dec 2026 17:22:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797614579;
	bh=qiN/OoXMU614PhRh1UHgCl+YmxMr5iRZvOADKkzWwXs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=MllvgkayY2J537Rn81nhqzTxpl8TOBufhUkp3B/LXCHfcB0dhr8G5kP5gW7WxM2OJ
	 oPGiDcKSrrPQPb+7E+ZL08/yMy1ktD7JX3Vf7bjg7oWphY/9T9/x2HPKlbS+1tF5Ju
	 I/nM0Kie9H5HP9j23du8jBbE2TsEKFL1AUUDgWoC2u4ZG7YojsFhL4p+aPlftFDtyY
	 JJUEgW9+O5LONeiqsjxJ6F7aCWCzbmLu/hvYtpOX2OcZoyNBwzcIlv2mlV5raX9oRh
	 dkKTi9Kl/tqo3EXqhvkniNdDHBltBJMVmLScTbpHPK2P/kefH0aEFh0QIFktPXjDqg
	 +eToWYHHN0Uhw==
Subject: Re: [PATCH net 3/3] dpaa2-eth: increase the timeouts for QBMan
 software portal commands
From: netdev-bot+sashiko@kernel.org
To: ioana.ciornei@nxp.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 chleroy@kernel.org, linuxppc-dev@lists.ozlabs.org
Date: Fri, 18 Dec 2026 17:22:58 +0000
Message-ID: <179761457887.3147.14850097077608134170@kernel.org>
In-Reply-To: <20261214165246.4117056-4-ioana.ciornei@nxp.com>
References: <20261214165246.4117056-4-ioana.ciornei@nxp.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 3 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message misdescribes what the
  DPAA2_ETH_SWP_BUSY_RETRIES change does.
- [Medium] The patch raises DPAA2_ETH_SWP_BUSY_RETRIES to 10000 but
  leaves its twin DPAA2_SWITCH_SWP_BUSY_RETRIES…
- [Medium] The fix is only a heuristic mitigation.
- [Low] Raising loopvar in qbman_swp_mc_complete() from 2000 to 10000
  makes the worst-case spin about 5x longer (10001 polls instead of…

--

dpaa2-eth: increase the timeouts for QBMan software portal commands

This commit raises DPAA2_ETH_SWP_BUSY_RETRIES from 1000 to 10000 and the
qbman_swp_mc_complete() poll limit from 2000 to 10000. The goal is to avoid
QBMan portal command timeouts on LX2160A, where FlexSPI reads can stall the
shared interconnect path and stop network traffic.

> - The portal operations retried by the dpaa2-eth driver while -EBUSY
>   is returned (re-arming the channel notifications, waiting for a valid
>   dequeue response, releasing and acquiring buffers) can exceed the
>   DPAA2_ETH_SWP_BUSY_RETRIES limit of 1000. The driver then gives up
>   even though the portal would have become available shortly after.

[Severity: Medium]
Is this description accurate for the rearm and acquire paths?

qbman_swp_mc_start() can't return NULL, because qbman_get_cmd() is just:

    return p->addr_cena + offset;

That makes this -EBUSY branch dead code in qbman_swp_CDAN_set(),
qbman_swp_alt_fq_state() and qbman_swp_acquire():

	p = qbman_swp_mc_start(s);
	if (!p)
		return -EBUSY;

When the command times out in qbman_swp_mc_complete(), these functions
return -EIO instead.

So the rearm loop in dpaa2_eth_poll() never runs a second time:

	} while (err == -EBUSY && retries++ < DPAA2_ETH_SWP_BUSY_RETRIES);

The same is true of the acquire retry loop in dpaa2_eth_drain_bufs(). Raising
the constant doesn't change how either loop behaves.

DPAA2_ETH_SWP_BUSY_RETRIES only matters for dpaa2_io_service_release() (RCR
full), dpaa2_io_service_pull_channel() (VDQ busy) and the wait for a valid
dequeue response. For the traffic stop caused by a failed rearm, only the
loopvar change in qbman-portal.h seems to have any effect.

Could the commit message say which hunk fixes which failure? Otherwise a
backport could pick up only the dpaa2-eth.h part and miss the rearm fix.

> diff --git a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.h b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.h
> index 3e0acd15549e9..8f6db8f69d431 100644
> --- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.h
> +++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.h
> @@ -371,7 +371,7 @@ static inline struct dpaa2_faead *dpaa2_get_faead(void *buf_addr, bool swa)
>   * hardware becomes unresponsive, but not give up too easily if
>   * the portal really is busy for valid reasons
>   */
> -#define DPAA2_ETH_SWP_BUSY_RETRIES	1000
> +#define DPAA2_ETH_SWP_BUSY_RETRIES	10000

[Severity: Medium]
Should DPAA2_SWITCH_SWP_BUSY_RETRIES in dpaa2-switch.h be raised too? It has
the same comment and is still 1000:

#define DPAA2_SWITCH_SWP_BUSY_RETRIES		1000

dpaa2-switch also runs on LX2160A, and it uses this constant to bound the same
kinds of portal retries:

  - the dpaa2_io_service_release() -EBUSY loop in dpaa2_switch_add_bufs()
  - the dpaa2_io_service_pull_fq() -EBUSY loop in dpaa2_switch_pull_fq()
  - the valid dequeue response wait in dpaa2_switch_store_consume()

Under the FlexSPI contention described in the commit message, the switch
driver can still give up after 1000 tries. When it does, one of these happens:

  - a failed release frees the buffers instead of adding them to the pool
  - a pull dequeue fails
  - dpaa2_switch_store_consume() returns -ETIMEDOUT

The rearm loop in dpaa2_switch_poll() has the same problem as the eth one,
because qbman_swp_alt_fq_state() never returns -EBUSY. In both drivers, only
the shared qbman_swp_mc_complete() change helps the rearm path.

>  
>  /* Driver statistics, other than those in struct rtnl_link_stats64.
>   * These are usually collected per-CPU and aggregated by ethtool.
> diff --git a/drivers/soc/fsl/dpio/qbman-portal.h b/drivers/soc/fsl/dpio/qbman-portal.h
> index b23883dd2725f..7af5bd00c2a40 100644
> --- a/drivers/soc/fsl/dpio/qbman-portal.h
> +++ b/drivers/soc/fsl/dpio/qbman-portal.h
> @@ -539,7 +539,7 @@ static inline int qbman_swp_CDAN_set_context_enable(struct qbman_swp *s,
>  static inline void *qbman_swp_mc_complete(struct qbman_swp *swp, void *cmd,
>  					  u8 cmd_verb)
>  {
> -	int loopvar = 2000;
> +	int loopvar = 10000;

[Severity: Medium]
Will a larger iteration count be enough to stop the traffic stop from coming
back?

qbman_swp_mc_complete() is still a busy-poll bounded only by an iteration
count, with no time limit:

	do {
		cmd = qbman_swp_mc_result(swp);
	} while (!cmd && loopvar--);

According to the commit message, FlexSPI traffic can stall each of these
polls. So 10000 iterations is not a fixed amount of time, and a longer or
heavier FlexSPI read could still run past it.

If that happens, there is still no recovery:

dpaa2_eth_poll()
  napi_complete_done()
  dpaa2_io_service_rearm()
    qbman_swp_CDAN_enable()
      qbman_swp_CDAN_set()
        qbman_swp_mc_complete()   <- returns NULL
      returns -EIO

The rearm loop in dpaa2_eth_poll() only retries on -EBUSY, so it exits with
WARN_ONCE. CDAN for that channel then stays disabled, and the channel is never
serviced again.

Could a timed-out rearm be made recoverable, for example by retrying or
rescheduling on -EIO? Another option is to bound the poll by time, the way
read_poll_timeout_atomic() does. Because of the Fixes: tags, stable kernels
would otherwise get only this mitigation.

[Severity: Low]
This poll runs with local interrupts disabled. dpaa2_io_service_rearm(),
dpaa2_io_service_acquire() and the query helpers all reach it under:

	spin_lock_irqsave(&d->lock_mgmt_cmd, irqflags);

Going from 2000 to 10000 makes the worst-case IRQs-off spin about 5x longer.
That worst case happens under the FlexSPI stalls this patch targets, and
dpaa2_io_service_rearm() runs on every NAPI completion.

Is the longer IRQs-off time acceptable here? If it is, could the commit
message mention the tradeoff?

>  
>  	qbman_swp_mc_submit(swp, cmd, cmd_verb);
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214165246.4117056-1-ioana.ciornei%40nxp.com
