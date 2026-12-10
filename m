Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796932257;
	b=Kh3RBi9Q2H45W15xIsf6pt/CHvS92AE23qA7vHxy4hUazB527egTo8mBsNPcHyjf68Od
	 +BRjG+gdyPnchwzQiLUuVccJprnxbhWumKn9cwucFLpP2Y5x70sP45fuzEPwtw7N9MDE1
	 EtooszJrUsD6lUQFEeDHP2JKmojWDQ5nmO++tkgapjoATeLj6iMiiiPy47P24rYpupnrV
	 Nq0dkZHFfdnhgKzacHAQJOMruR6BYnQuGWPihk6iInWGUvWwIk5zz3QXxjBdkrg9PUo/M
	 LnNY/3OyJJWyFva8HefFS1cKzoqLxfwKt6GSOpzCEUwpDrDV/pEBu5gNJYBc3sas14g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932257;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=PPDeCFxopQkmfxHcbwcd5Qgws2rYCJtfoixVu8vEyvU=;
	b=aPANUGY0hM3aj7CAw1OuGlsg+WqW3GQRCGsLMOfQHXPRiKAoG2PHR7yo3mjMxqoM5Bt+
	 V00+lK2YQmemcxTbz0QEpWmXuYpVzzqbB9HWfpFUa7wZLnT0jUMZg4Oj3PB/VIw7XX8As
	 7VOSPnwxXN1wywE0CkXw8iFGQN1NpAtFN3iK4leuIbbjeQmLS4APvaK6aM/Ov1zHEPn++
	 GtJK02EkrUbf2XQnrB65Syz56Ng3TCh5n4sRxuTCSt4rJfgzkkVKuvjZWGiYwkmtgruUQ
	 hQlPB1YfhX8DCU8ObJ/hgDgcua78aQZAxV1Dbz34PJvkIIi7UGqRX83LQixlP3+QkNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UrnKom4u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BFD9606A325
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 19:50:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UrnKom4u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BAD51F00936;
	Thu, 10 Dec 2026 19:50:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796932257;
	bh=PPDeCFxopQkmfxHcbwcd5Qgws2rYCJtfoixVu8vEyvU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=UrnKom4usCFO7dsO5HJ0hGINFg8womIwASpxA8lh9T9My5HBYhQMIHUveiyn08tsV
	 wNJsU0BLA9yY7sSJ7UJjwDqUWKWCQKMgiiAziC/Pk6o3izFB/LfczWC3bHAmmgLjjU
	 nlVt064OWN19Ke85L/eq99SaMfDmx7/r9IMLcqkIUZnsH55qBJdiis7CGIrtIeJ2ol
	 rxBT2CCij83sFG3K2/QCTzw335INv/gSzxINEMRqetjbVTU2mEbannyqmoRKtL2+Zm
	 iMJ461o/sEf4MVCPWLl8s5u6yVMAMB4fT4jbtwPmnJ/VlkLMnURM39Kn8w06QgHFtw
	 APxZcDZgz2MVA==
Subject: Re: [PATCH net-next v5 2/5] net: ethernet: oa_tc6: deliver the PHY
 interrupt to phylib
From: netdev-bot+sashiko@kernel.org
To: parthiban.veerasooran@microchip.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, hkallweit1@gmail.com,
 linux@armlinux.org.uk, netdev@vger.kernel.org, UNGLinuxDriver@microchip.com
Date: Thu, 10 Dec 2026 19:50:56 +0000
Message-ID: <179693225617.3148.9352816605034005347@kernel.org>
In-Reply-To: <20261207074817.735437-3-parthiban.veerasooran@microchip.com>
References: <20261207074817.735437-3-parthiban.veerasooran@microchip.com>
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

Thank you for your contribution! Sashiko AI review found 7 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 6 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] If the INT_MASK0 unmask in oa_tc6_phy_irq_work()
  (drivers/net/ethernet/oa_tc6.c) fails, the code requeues the entire…
- [Medium] phy_irq_dispatched is a homemade in-flight flag.
- [Medium] When the SPI read or write inside
  oa_tc6_phy_irq_bus_sync_unlock() fails, the software flag…
- [Medium] net: oa_tc6: redundant SPI STATUS0 transfers per RX chunk
  during PHY_INT
- [Medium] net: oa_tc6: oa_tc6_process_extended_status() drops PHY IRQ on
  mask error
- [Medium] net: oa_tc6: IRQ mask/dispatch races across bus_sync_unlock()
  and STATUS0
- [Low] Three comments added to drivers/net/ethernet/oa_tc6.c are
  inaccurate.

--

net: ethernet: oa_tc6: deliver the PHY interrupt to phylib

This commit passes the OA TC6 in-band PHY interrupt (STATUS0 bit 7) to
phylib as a nested virtual IRQ, gated by a new OA_TC6_PHY_INT quirk. A
custom irq_chip writes the INT_MASK0 PHY mask bit over SPI from
irq_bus_sync_unlock. The SPI threaded IRQ hands dispatch to a work item,
which calls handle_nested_irq() and then re-enables the hardware source.

> diff --git a/drivers/net/ethernet/oa_tc6.c b/drivers/net/ethernet/oa_tc6.c
> index 8e86cfde6d1c8..5847dea46b387 100644
> --- a/drivers/net/ethernet/oa_tc6.c
> +++ b/drivers/net/ethernet/oa_tc6.c

[ ... ]

> @@ -72,6 +74,12 @@ struct oa_tc6 {
>  	struct phy_device *phydev;
>  	struct mii_bus *mdiobus;
>  	struct spi_device *spi;
> +	struct mutex phy_irq_lock; /* Serialises irq_bus_lock/sync_unlock */
> +	bool phy_irq_masked; /* Shadow of OA_TC6_INT_MASK0_PHY_INT_MASK */

[Severity: Low]
This isn't a bug, but are these two field comments accurate?

phy_irq_masked seems to hold genirq's logical mask request, not a shadow
of INT_MASK0 bit 7. oa_tc6_phy_irq_mask_hw() sets bit 7 on every dispatch
without updating it. oa_tc6_disable_traffic() writes
OA_TC6_INT_MASK0_ALL_INTERRUPTS, which includes bit 7, and doesn't update
it either.

phy_irq_lock is also taken by oa_tc6_phy_irq_mask_hw(),
oa_tc6_phy_irq_unmask_hw() and oa_tc6_disable_traffic(). So it serialises
every INT_MASK0 read-modify-write, not just irq_bus_lock/sync_unlock.

Also, the comment in oa_tc6_phy_irq_bus_sync_unlock() says:

    This follows genirq's regmap_irq_sync_unlock() pattern

regmap_irq_sync_unlock() is in drivers/base/regmap/regmap-irq.c, though,
not in genirq.

> +	bool phy_irq_dispatched; /* Set while PHY IRQ is in flight */

[ ... ]

> @@ -531,6 +539,181 @@ int oa_tc6_mdiobus_write_c45(struct mii_bus *bus, int addr, int devnum,

[ ... ]

> +static void oa_tc6_phy_irq_work(struct work_struct *work)
> +{
> +	struct oa_tc6 *tc6 = container_of(work, struct oa_tc6, phy_irq_work);
> +	int ret;
> +
> +	/* Dispatched off the SPI chunk-processing thread so that
> +	 * phy_interrupt() taking phydev->lock and issuing synchronous SPI
> +	 * control transfers from PHY handle_interrupt() cannot stall the single
> +	 * thread pumping TX/RX data chunks.
> +	 */
> +	handle_nested_irq(tc6->phy_virq);
> +
> +	ret = oa_tc6_phy_irq_unmask_hw(tc6);
> +	WRITE_ONCE(tc6->phy_irq_dispatched, false);

[Severity: Medium]
Can a PHY event get lost between these two lines?

oa_tc6_phy_irq_unmask_hw() clears INT_MASK0 bit 7 and drops phy_irq_lock
before phy_irq_dispatched is cleared. A new PHY event can raise EXST in
that window. The SCHED_FIFO IRQ thread can then run ahead of the
normal-priority worker:

oa_tc6_macphy_threaded_irq()
  oa_tc6_process_extended_status()
    oa_tc6_read_register(tc6, OA_TC6_REG_STATUS0, &value)  <- PHY_INT set
    oa_tc6_write_register(tc6, OA_TC6_REG_STATUS0, value)  <- cleared
    READ_ONCE(tc6->phy_irq_dispatched)  <- still true, dispatch skipped

The worker then clears the flag and returns, and nothing is queued.

Suppose STATUS0.PHYINT is a latched write-1-to-clear bit. Then nothing
sets it again. phylib is in interrupt mode, so it won't poll, and link and
PLCA status tracking would stop.

Now suppose it is a pure level signal, as the commit message says. Then
the event is delivered later. Until the worker clears the flag, though,
STATUS0 gets re-read and cleared over SPI on every chunk. Masking first
was meant to avoid that.

Is a lockless flag that is set on entry and cleared on exit enough here?
Or does this need phy_irq_lock or proper ordering?

> +	if (ret) {
> +		dev_err(&tc6->spi->dev, "Failed to unmask PHY interrupt: %d\n",
> +			ret);
> +		schedule_work(&tc6->phy_irq_work);
> +	}
> +}

[Severity: Medium]
What happens here if the SPI failure is persistent?

The requeued work starts from the top and calls
handle_nested_irq(tc6->phy_virq) again. So phy_interrupt() and the PHY
driver's handle_interrupt() run again with no new PHYINT from the
hardware, even though only the hardware unmask needed a retry.

The retry has no delay, no limit and no rate limiting. With a hung
controller or a dead device, the work keeps requeueing on
system_percpu_wq and logs "Failed to unmask PHY interrupt" on every pass.
Each pass also runs lan86xx_handle_interrupt(), where the STS1 read
fails:

drivers/net/phy/microchip_t1s.c:lan86xx_handle_interrupt() {
    ...
	sts1 = lan86xx_read_clear_sts1(phydev);
	if (sts1 < 0) {
		phy_error(phydev);
		return IRQ_NONE;
	}
    ...
}

phy_error() does WARN_ON(1), so every iteration prints a backtrace. With
panic_on_warn, the first one panics.

The loop seems to end in only two ways:

- note_interrupt() disables the virq as spurious. That sets
  phy_irq_masked, so oa_tc6_phy_irq_unmask_hw() returns 0.
- cancel_work_sync() runs in oa_tc6_phy_exit().

The spurious detector needs about 100k IRQ_NONE results. Its counter
resets when unhandled events are more than HZ/10 apart, and slow SPI
transfers that time out could cause that.

Should only the unmask be retried, with some backoff?

[ ... ]

> +static void oa_tc6_phy_irq_bus_sync_unlock(struct irq_data *irqd)
> +{
> +	struct oa_tc6 *tc6 = irq_data_get_irq_chip_data(irqd);
> +	u32 regval;
> +	int ret;
> +
> +	ret = oa_tc6_read_register(tc6, OA_TC6_REG_INT_MASK0, &regval);
> +	if (ret) {
> +		dev_err(&tc6->spi->dev, "Failed to read INT_MASK0: %d\n", ret);
> +		goto unlock;
> +	}
> +
> +	if (READ_ONCE(tc6->phy_irq_masked))
> +		regval |= OA_TC6_INT_MASK0_PHY_INT_MASK;
> +	else
> +		regval &= ~OA_TC6_INT_MASK0_PHY_INT_MASK;
> +
> +	ret = oa_tc6_write_register(tc6, OA_TC6_REG_INT_MASK0, regval);
> +	if (ret) {
> +		dev_err(&tc6->spi->dev, "Failed to write INT_MASK0: %d\n", ret);
> +		/* Note: on SPI failure, mask state is undefined until next
> +		 * sync. This follows genirq's regmap_irq_sync_unlock() pattern
> +		 * since the callback returns void and has nowhere to propagate
> +		 * errors.
> +		 */
> +	}

[Severity: Medium]
Can oa_tc6_phy_irq_bus_sync_unlock() unmask the hardware while a PHY
interrupt is still in flight?

It sets or clears INT_MASK0 bit 7 from phy_irq_masked alone and never
looks at phy_irq_dispatched. One path where that matters is a PHY
event arriving across system sleep:

oa_tc6_phy_irq_work()              mdio_bus_phy_resume()
---------------------              ---------------------
handle_nested_irq()
  phy_interrupt()
    irq_suspended, so
    irq_rerun = 1 and
    disable_irq_nosync()
    no ack of the PHY
  threads_active -> 0
                                   synchronize_irq()  <- returns
                                   enable_irq()
                                     oa_tc6_phy_irq_bus_sync_unlock()
                                       <- bit 7 cleared
oa_tc6_phy_irq_unmask_hw()
phy_irq_dispatched = false

In that window the hardware is unmasked while the PHY status is still
unacked, and phy_irq_dispatched stops oa_tc6_process_extended_status()
from masking it again. Until the worker gets to run, a level PHYINT
keeps EXST set on every footer, and the SCHED_FIFO SPI thread goes
back to reading and writing STATUS0 per chunk while competing with
the normal-priority kworker that would end it.

The dispatch check has a similar problem in the other direction. It
reads phy_irq_masked and phy_irq_dispatched without phy_irq_lock, and
oa_tc6_phy_irq_mask_hw() doesn't re-check phy_irq_masked once it holds
the lock:

oa_tc6_process_extended_status()   disable_irq(phydev->irq)
--------------------------------   ------------------------
phy_irq_masked == false
phy_irq_dispatched == false
                                   phy_irq_masked = true
                                   oa_tc6_phy_irq_bus_sync_unlock()
                                     <- bit 7 set
                                   synchronize_irq()  <- returns
oa_tc6_phy_irq_mask_hw()
schedule_work()

The INT_MASK0 write in oa_tc6_phy_irq_mask_hw() is then redundant, and
the work runs handle_nested_irq() after disable_irq() has returned.
No handler runs, since irq_can_handle_actions() sees the IRQ disabled
and only sets IRQS_PENDING. That still costs SPI cycles and leaves a
pending state for the next enable_irq() to deal with.

Both races come from coordinating phy_irq_masked and phy_irq_dispatched
with lockless READ_ONCE()/WRITE_ONCE() outside phy_irq_lock. Would it
work to do the dispatch check and phy_irq_dispatched update under
phy_irq_lock, and have oa_tc6_phy_irq_bus_sync_unlock() keep bit 7
set while either phy_irq_masked or phy_irq_dispatched is true?

[Severity: Medium]
If the read or the write of INT_MASK0 fails here, phy_irq_masked and the
real INT_MASK0 bit 7 stay out of sync. Nothing retries or resyncs them,
and the dispatch check in oa_tc6_process_extended_status() only looks at
the software flag:

	if (tc6->phy_virq && !READ_ONCE(tc6->phy_irq_masked) &&

A single failed unmask looks like enough to trigger this. Two examples:

- request_threaded_irq() from phy_connect_direct()->phy_request_interrupt()
  during oa_tc6_phy_init()
- enable_irq() from mdio_bus_phy_resume()

The flag then says unmasked while the hardware stays masked. PHYINT never
raises EXST, and phylib is in interrupt mode, so it doesn't poll.

Can this leave link and PLCA events unserviced? They would stay that way
until an unrelated STATUS0 event happens to expose PHYINT and
oa_tc6_phy_irq_unmask_hw() rewrites the bit.

The opposite case is the flag saying masked while the hardware is
unmasked. A level PHYINT would then be write-cleared on every chunk
without ever being acked, and oa_tc6_macphy_threaded_irq() always returns
IRQ_HANDLED.

That case looks much harder to hit, though, and would need several
failures at once:

- oa_tc6_exit() calls disable_irq(tc6->spi->irq) before
  oa_tc6_phy_exit()->phy_disconnect().
- The disable_irq_nosync() in phy_interrupt() only runs from the worker,
  after oa_tc6_phy_irq_mask_hw() has already set bit 7.

regmap_irq_sync_unlock() also only logs on failure. Here, though, the
dispatch check relies on the software flag, and nothing resyncs it with
the hardware.

[ ... ]

> @@ -813,6 +1021,34 @@ static int oa_tc6_process_extended_status(struct oa_tc6 *tc6)
>  		return ret;
>  	}
>  
> +	/* Dispatch the PHY interrupt to phylib via the nested virtual IRQ so
> +	 * the PHY driver reads and acknowledges its status. This is deferred
> +	 * to a workqueue rather than dispatched synchronously here, since
> +	 * phy_interrupt() takes phydev->lock and PHY handle_interrupt() issues
> +	 * synchronous SPI control transfers, which would otherwise block this
> +	 * thread.
> +	 *
> +	 * Mask the hardware interrupt immediately to avoid wasting SPI cycles
> +	 * on redundant STATUS0 reads until the worker runs and phylib acks it.
> +	 * PHYINT is level triggered and stays asserted until acked, so every
> +	 * RX chunk footer would re-read STATUS0 until the worker schedules.
> +	 * Gate on phy_virq (the actual resource) rather than just the flag to
> +	 * be self-consistent if OA_TC6_BROKEN_PHY skips initialization.
> +	 */
> +	if (tc6->phy_virq && !READ_ONCE(tc6->phy_irq_masked) &&
> +	    !READ_ONCE(tc6->phy_irq_dispatched) &&
> +	    FIELD_GET(OA_TC6_STATUS0_PHY_INT, value)) {
> +		WRITE_ONCE(tc6->phy_irq_dispatched, true);
> +		ret = oa_tc6_phy_irq_mask_hw(tc6);
> +		if (ret) {
> +			dev_err(&tc6->spi->dev,
> +				"Failed to mask PHY interrupt: %d\n", ret);
> +			WRITE_ONCE(tc6->phy_irq_dispatched, false);
> +		} else {
> +			schedule_work(&tc6->phy_irq_work);
> +		}
> +	}
> +
>  	if (FIELD_GET(OA_TC6_STATUS0_RX_BUFFER_OVERFLOW_ERROR, value)) {
>  		oa_tc6_look_for_new_frame(tc6);
>  		net_err_ratelimited("%s: Receive buffer overflow error\n",

[Severity: Medium]
If oa_tc6_phy_irq_mask_hw() fails here, is the PHY event just dropped?

The error branch clears phy_irq_dispatched, skips schedule_work() and
falls through, so oa_tc6_process_extended_status() returns 0 with the
event never handed to phylib.

Take an idle link. The PHY event raises IRQn, the threaded handler
sends a single empty chunk, and its footer reports EXST. Going by the
comment in oa_tc6_macphy_isr(), the MAC-PHY doesn't raise IRQn again
for an extended status event that was already reported in a footer.
With no work queued and no traffic, oa_tc6_try_spi_transfer() just
exits. The event then sits there until unrelated traffic or another
STATUS0 event brings it back, and phylib doesn't poll in interrupt
mode.

There is a second variant. oa_tc6_write_register() can return -EPROTO
from oa_tc6_check_ctrl_write_reply() after the MAC-PHY has already
latched the write. INT_MASK0 bit 7 is then set in hardware, while
phy_irq_masked and phy_irq_dispatched are both false. The only thing
that clears the bit on this path is oa_tc6_phy_irq_unmask_hw() in the
worker, which was never queued. PHY events then no longer raise EXST,
so PHY interrupts stay dead until an unrelated STATUS0 event exposes
PHY_INT, or a disable_irq()/enable_irq() cycle rewrites INT_MASK0.

This also differs from the STATUS0 read and write failures just above.
Those return ret, so oa_tc6_macphy_threaded_irq() takes the
oa_tc6_disable_traffic() path on a persistent SPI fault. This one is
swallowed and the function returns 0.

Should the error be propagated like the STATUS0 cases? Or, since the
mask is only there to save SPI cycles, should the work be queued
anyway with phy_irq_dispatched left set? oa_tc6_phy_irq_work() would
still deliver the event and run oa_tc6_phy_irq_unmask_hw() afterwards.

[Severity: Medium]
Does masking here avoid the redundant STATUS0 traffic for the transfer
that is currently being processed?

oa_tc6_try_spi_transfer() can move up to OA_TC6_MAX_TX_CHUNKS (48)
chunks in one oa_tc6_spi_transfer() call, and
oa_tc6_process_spi_data_rx_buf() walks every footer already sitting in
spi_data_rx_buf. PHY_INT was still unmasked while that burst was
clocked in, so every footer in it has OA_TC6_DATA_FOOTER_EXTENDED_STS
set. Setting OA_TC6_INT_MASK0_PHY_INT_MASK from the first footer only
affects later transfers.

For each remaining footer, oa_tc6_process_rx_chunk_footer() calls
oa_tc6_process_extended_status() again:

oa_tc6_process_extended_status()
  oa_tc6_read_register(tc6, OA_TC6_REG_STATUS0, &value)  <- PHY_INT set
  oa_tc6_write_register(tc6, OA_TC6_REG_STATUS0, value)  <- no effect
  READ_ONCE(tc6->phy_irq_dispatched)  <- true, dispatch skipped

If PHYINT stays asserted until the PHY driver acks it, as the commit
message says, the !value early return never fires. Every remaining
chunk then costs a STATUS0 read plus a STATUS0 write that clears
nothing. A full 48-chunk burst adds over ninety synchronous control
transfers, all on the realtime thread that pumps TX/RX data.

Before this patch PHY_INT stayed masked. Once the first footer had
cleared the error bits, STATUS0 read back as 0 and the later chunks
returned after a single read.

On a busy 10BASE-T1S segment this could stall the data path for
milliseconds whenever a PLCA or link event fires, and risks RX buffer
overflows in the MAC-PHY. That is the cost the new comment says the
masking is there to avoid.

Would it make sense to handle extended status at most once per SPI
transfer? Or to skip the STATUS0 write when PHY_INT is the only bit
set and a dispatch is already pending?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207074817.735437-1-parthiban.veerasooran%40microchip.com
