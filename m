Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796932258;
	b=oNEegpKIzmL/6h0b+EYD3b+dVLHj6mckOaA+oLw786T809pKzJYfZaCzP53G8UK24gtz
	 8n67xF9HIN77i9XChy0cTQgI+NSB0Yz7eMFY8onP1TZkqOUtbEEWy8FJ1eYgQI4YrZhjR
	 lsbIqCyy68R57Z8NOQl9glzBeqrf234ov9lWcvd/ai7lyVJKkuoC3ih2Yly+Or6cZPZY1
	 VQeBBpgrb9hZM2m0RgC3sPhMsci+0+O9Gkt27pC1FFHK6l3kRDRCw7aInpumCVI+XTBAo
	 fXatYjzd/uTc8gMHPQSqMAlSXUS+NvdYwEMueWo32r/VGXjU6RSTwZqeYny+WX79GpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932258;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=WuZOO1zuAX5kpUjUN+gwpjMjVruuTJUVNrRs5JPCuV0=;
	b=0Y7/eNRzLD8wUhtcSM8vysJ4BvH5wg2Gc4q8TiDGHwS1+UfM6XEp04DMaYj3ZKSQcZ7s
	 jrbkziSiW2DLAsgFTtEtWWrpMQ3cilmWvZ164QGndcjJqwhwUzqSku8otI1c5WvbzjaRg
	 noKNh/MPU5Twj7IegdVrlXgAFUrBkv5AOzx2UPNIF34MV50URdVCQUeT8YFmLKzVqxNG9
	 DSs/ALS+IF01W01tevnTrrB2k3MR0LQA7/DKtPyDSvrbBJElmWXqFDN8RvSFq/sI/cbYU
	 +HYP4JSoMzhQAPsNMKw1uDXg70vFaURinXPDAonZ7BLw1SNJR4/jsXJQABbmBwaDGIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BsGF+DNA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C879A606A33C
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 19:50:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BsGF+DNA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBE911F0092B;
	Thu, 10 Dec 2026 19:50:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796932258;
	bh=WuZOO1zuAX5kpUjUN+gwpjMjVruuTJUVNrRs5JPCuV0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=BsGF+DNAjrM2rceCoM+t+f6M/MXFZJVIMTX5dRMXZY5TaCnMSkYClb9YsXGcu4FlI
	 mqQOiehAzVgYyaCD3wTl1V/61cqPActHvBVRjNc2xuTaYuOMghdzN6R38uTnAxJp9j
	 CI90LIMBKK2zAPlRLjX8jInRgZZtFk0TXuXODb1PosGPzExYnjfmVQitvmtMq/gQkN
	 7078m0cMZdG/fR2jeHmaz0PItD5boNPocVok0jOkhUx5w1oRlWXhyWyjy2aznOgF6i
	 2rYaGeeW4gCDEnYKqb78C7m+lwr2cRcSleBpPcdzk6KYBavfav9nuQJVA3nsb4k86B
	 PKmqQ/sbi8e3w==
Subject: Re: [PATCH net-next v5 3/5] microchip: lan865x: enable PHY interrupt
 via virtual IRQ
From: netdev-bot+sashiko@kernel.org
To: parthiban.veerasooran@microchip.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, hkallweit1@gmail.com,
 linux@armlinux.org.uk, netdev@vger.kernel.org, UNGLinuxDriver@microchip.com
Date: Thu, 10 Dec 2026 19:50:57 +0000
Message-ID: <179693225740.3148.6055555188518596840@kernel.org>
In-Reply-To: <20261207074817.735437-4-parthiban.veerasooran@microchip.com>
References: <20261207074817.735437-4-parthiban.veerasooran@microchip.com>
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

- [Medium] oa_tc6_phy_irq_work() retries without bound once LAN865X turns
  on OA_TC6_PHY_INT.
- [Medium] A PHY interrupt can be dropped because phy_irq_dispatched is
  cleared after the hardware is unmasked.
- [Medium] The LAN865X internal PHY's interrupt sources are never fully
  initialised before the PHY interrupt is enabled.
- [Medium] net: oa_tc6: redundant SPI STATUS0 transfers per chunk on
  PHY_INT
- [Medium] net: oa_tc6: oa_tc6_disable_traffic() lets phy_irq_work re-
  unmask PHY_INT
- [Medium] net: oa_tc6: mask_hw() -EPROTO leaves PHY_INT permanently
  masked
- [Low] The Fixes: tag cannot be backported as written, and the series'
  stable tags disagree with each other.

--

microchip: lan865x: enable PHY interrupt via virtual IRQ

This patch makes lan865x_probe() pass the OA_TC6_PHY_INT quirk flag to
oa_tc6_init(). The LAN865X internal PHY interrupt then reaches phylib
through the oa_tc6 virtual IRQ instead of being polled. CDEN is resynced
from lan86xx_handle_interrupt() on each PLCA status change rather than
from the read_status() poll.

> Fixes: 78341049fbcd ("net: phy: microchip_t1s: configure collision detection based on PLCA mode")

[Severity: Low]
Can this be backported to the trees that this Fixes: tag points at?

78341049fbcd is from 2024-10, but this patch depends on several newer
pieces:

  struct oa_tc6_quirks, enum oa_tc6_quirk_flag and the three-argument
  oa_tc6_init(), added in 1d030cdd52ee (2026-07)

  OA_TC6_PHY_INT, added in "net: ethernet: oa_tc6: deliver the PHY
  interrupt to phylib"

A stable tree can have 78341049fbcd without 1d030cdd52ee. There
oa_tc6_init() takes two arguments, so the hunk replacing
oa_tc6_init(spi, netdev, NULL) won't apply or build. The commit message
doesn't list any dependency.

The stable tags across the series also look inconsistent. Only the oa_tc6
infrastructure commit carries "Cc: stable # Prerequisite for LAN865X CDEN
fix", and its note doesn't mention 1d030cdd52ee. That commit does nothing
unless this patch sets the flag. Yet this patch, the only user of
OA_TC6_PHY_INT, has no Cc: stable.

The parent fix already resyncs CDEN in read_status() on every poll. What
remains here is a latency improvement of up to about 1 s.

Should the stable intent be stated with an explicit dependency list, or
dropped?

> diff --git a/drivers/net/ethernet/microchip/lan865x/lan865x.c b/drivers/net/ethernet/microchip/lan865x/lan865x.c
> index d7e5dfc22396f..bd670c1c5d472 100644
> --- a/drivers/net/ethernet/microchip/lan865x/lan865x.c
> +++ b/drivers/net/ethernet/microchip/lan865x/lan865x.c

[ ... ]

> @@ -348,7 +349,8 @@ static int lan865x_probe(struct spi_device *spi)
>  
>  	netdev->netdev_ops = &lan865x_netdev_ops;
>  
> -	priv->tc6 = oa_tc6_init(spi, netdev, NULL);
> +	tc6_quirks.quirk_flags = OA_TC6_PHY_INT;
> +	priv->tc6 = oa_tc6_init(spi, netdev, &tc6_quirks);

[Severity: Medium]
What happens if oa_tc6_phy_irq_mask_hw() reports an error after the
INT_MASK0 write has already reached the device?

drivers/net/ethernet/oa_tc6.c:oa_tc6_process_extended_status() {
    ...
	ret = oa_tc6_phy_irq_mask_hw(tc6);
	if (ret) {
		dev_err(...);
		WRITE_ONCE(tc6->phy_irq_dispatched, false);
	} else {
		schedule_work(&tc6->phy_irq_work);
	}
    ...
}

The write goes out through oa_tc6_perform_ctrl(). That function
clocks the whole control transaction before
oa_tc6_check_ctrl_write_reply() compares the echo:

	if (memcmp(tx_buf, rx_buf, size - OA_TC6_CTRL_IGNORED_SIZE))
		return -EPROTO;

A bit error on MISO alone therefore gives -EPROTO, even though the
MAC-PHY has already latched OA_TC6_INT_MASK0_PHY_INT_MASK = 1. In
that case:

  PHYINT is masked in hardware, so neither IRQ# nor the footer EXST
  bit will report it again

  phy_irq_dispatched is cleared, but phy_irq_work is not scheduled

  phy_irq_masked stays false, but nothing ever calls
  oa_tc6_phy_irq_unmask_hw()

  oa_tc6_phy_irq_bus_sync_unlock() only runs on genirq request,
  enable or disable

PHY interrupts then stay dead until the interface is cycled or the
driver is rebound.

With this patch phylib treats the LAN865X PHY as interrupt driven.
lan86xx_read_status() is no longer polled, so its CDEN resync
fallback is gone too. lan86xx_update_cden() would stop following
PLCA transitions, which is exactly what this patch is meant to fix.

A transient echo error on this one write should be rare. When it
hits, though, the result is permanent.

Could the failure path still schedule phy_irq_work, or retry the
unmask some other way, so that INT_MASK0 is always brought back in
line? If the mask write never took effect, running the work anyway
looks harmless: it would clear STS1 and unmask again.

[Severity: Medium]
Can an already queued phy_irq_work undo the interrupt masking done by
oa_tc6_disable_traffic()?

oa_tc6_process_extended_status() schedules tc6->phy_irq_work before
it checks the fatal STATUS0 error bits. oa_tc6_process_rx_chunk_footer()
only checks RXD_HEADER_BAD and !CONFIG_SYNC after that call returns.

A PHYINT that arrives together with one of those errors is therefore
dispatched first. Then -ENODEV reaches oa_tc6_macphy_threaded_irq(),
which calls disable_irq_nosync() and oa_tc6_disable_traffic():

drivers/net/ethernet/oa_tc6.c:oa_tc6_disable_traffic() {
    ...
	mutex_lock(&tc6->phy_irq_lock);
	oa_tc6_write_register(tc6, OA_TC6_REG_INT_MASK0, regval);
	mutex_unlock(&tc6->phy_irq_lock);
}

This sets disable_traffic and writes OA_TC6_INT_MASK0_ALL_INTERRUPTS.
It leaves tc6->phy_irq_masked false and doesn't cancel phy_irq_work.
When the work runs, oa_tc6_phy_irq_unmask_hw() only checks
phy_irq_masked:

drivers/net/ethernet/oa_tc6.c:oa_tc6_phy_irq_unmask_hw() {
    ...
	if (READ_ONCE(tc6->phy_irq_masked)) {
		ret = 0;
		goto unlock;
	}

	ret = oa_tc6_read_register(tc6, OA_TC6_REG_INT_MASK0, &regval);
	...
	regval &= ~OA_TC6_INT_MASK0_PHY_INT_MASK;
	ret = oa_tc6_write_register(tc6, OA_TC6_REG_INT_MASK0, regval);
    ...
}

IRQ thread                           kworker
oa_tc6_process_extended_status()
  schedule_work(&tc6->phy_irq_work)
  fatal STATUS0 bit -> -ENODEV
disable_irq_nosync(tc6->spi->irq)
oa_tc6_disable_traffic()
  disable_traffic = true
  INT_MASK0 = ALL_INTERRUPTS
                                     oa_tc6_phy_irq_work()
                                       handle_nested_irq()
                                       oa_tc6_phy_irq_unmask_hw()
                                         phy_irq_masked is false
                                         PHY_INT_MASK cleared

The device was shut down for a fatal error, but PHYINT is now unmasked
again and can keep asserting IRQ#. disable_irq_nosync() has disabled
the host line, so on a non-shared line the damage is contained.
Still, the hardware no longer matches what oa_tc6_disable_traffic()
set up.

If the fatal error was really an SPI failure, the unmask fails too.
oa_tc6_phy_irq_work() then reschedules itself without limit.

Should oa_tc6_phy_irq_unmask_hw() bail out when tc6->disable_traffic
is set? Or should oa_tc6_disable_traffic() set phy_irq_masked, or
otherwise stop phy_irq_work, while holding phy_irq_lock?

[Severity: Medium]
With OA_TC6_PHY_INT set, can one PHY interrupt during a data burst
turn into a long run of redundant STATUS0 control transfers?

oa_tc6_try_spi_transfer() clocks up to OA_TC6_MAX_TX_CHUNKS (48)
chunks into tc6->spi_data_rx_buf in one transfer. Only afterwards does
oa_tc6_process_spi_data_rx_buf() walk the footers:

drivers/net/ethernet/oa_tc6.c:oa_tc6_process_spi_data_rx_buf() {
    ...
	for (int i = 0; i < no_of_rx_chunks; i++) {
		...
		ret = oa_tc6_process_rx_chunk_footer(tc6, footer);
    ...
}

If PHYINT asserts while the burst is in flight, every footer after
that point already has OA_TC6_DATA_FOOTER_EXTENDED_STS set. For the
first such chunk, oa_tc6_process_extended_status() masks
OA_TC6_INT_MASK0_PHY_INT_MASK and schedules phy_irq_work. That mask
only affects later bursts.

Writing STATUS0 back also doesn't clear OA_TC6_STATUS0_PHY_INT. That
bit stays asserted until phy_irq_work has cleared STS1 on the PHY
side. The work can't run yet, because the SCHED_FIFO IRQ thread is
still walking this buffer.

So each remaining chunk does:

  oa_tc6_read_register(STATUS0)     -> PHYINT still set
  !value early return not taken
  phy_irq_dispatched already true   -> dispatch skipped
  oa_tc6_write_register(STATUS0, value)

That is up to 47 * 2 = 94 extra spi_sync() control transfers for a
single PLCA status change.

Before this patch PHYINT was masked on LAN865X. The only EXST sources
were W1C error bits, which the first chunk cleared, so later chunks
returned early on !value.

oa_tc6_macphy_threaded_irq() is the only context draining RX and
pushing TX. A stall of several milliseconds there on a loaded
10BASE-T1S segment could overflow the MAC-PHY RX buffer and drop
frames. It also seems to defeat the comment in
oa_tc6_process_extended_status() about avoiding wasted SPI cycles on
redundant STATUS0 reads.

Could the extended status be handled once per burst? Alternatively,
could the STATUS0 read and write be skipped for the later chunks of a
burst once it has already been processed?

[Severity: Medium]
Setting OA_TC6_PHY_INT for LAN865X makes oa_tc6_phy_irq_work() reachable.
If SPI control transfers keep failing, can that worker re-queue itself
forever?

drivers/net/ethernet/oa_tc6.c:oa_tc6_phy_irq_work() {
    ...
	handle_nested_irq(tc6->phy_virq);

	ret = oa_tc6_phy_irq_unmask_hw(tc6);
	WRITE_ONCE(tc6->phy_irq_dispatched, false);
	if (ret) {
		dev_err(&tc6->spi->dev, "Failed to unmask PHY interrupt: %d\n",
			ret);
		schedule_work(&tc6->phy_irq_work);
	}
}

The retry has no limit, no backoff and no tc6->disable_traffic check.
Each rerun calls handle_nested_irq() again, which goes through
phy_interrupt()->lan86xx_handle_interrupt():

drivers/net/phy/microchip_t1s.c:lan86xx_handle_interrupt() {
    ...
	sts1 = lan86xx_read_clear_sts1(phydev);
	if (sts1 < 0) {
		phy_error(phydev);
		return IRQ_NONE;
	}
    ...
}

Failures like this can come from a hung, reset or unpowered MAC-PHY, or
from SPI controller errors. Each iteration then does:

  lan86xx_read_clear_sts1() fails
    phy_error() -> WARN_ON(1) with a full backtrace
  return IRQ_NONE
  oa_tc6_phy_irq_unmask_hw() fails -> unratelimited dev_err()
  schedule_work(&tc6->phy_irq_work)

Nothing in phylib disables the virq here. The LAN865X PHY driver has no
.suspend, so phy_suspend() returns early. phy_irq_masked stays false, and
oa_tc6_phy_irq_unmask_hw() keeps trying the SPI write.

The loop stops only in two cases:

  cancel_work_sync() in oa_tc6_phy_exit()

  note_interrupt() spurious-disabling the virq

note_interrupt() needs 99900 of 100000 calls unhandled, each within HZ/10
of the previous one. Slow console output for each WARN_ON() backtrace can
stretch that gap and reset the count. With panic_on_warn=1 the first
iteration panics the machine.

Could the retry be bounded or backed off, or skipped once traffic has
been disabled?

[Severity: Medium]
Can a PHY interrupt be dropped here?

With OA_TC6_PHY_INT set, phylib puts this PHY in interrupt mode, so
lan86xx_read_status() and its CDEN resync no longer run periodically. In
oa_tc6_phy_irq_work(), the hardware unmask happens before
phy_irq_dispatched is cleared:

	handle_nested_irq(tc6->phy_virq);

	ret = oa_tc6_phy_irq_unmask_hw(tc6);
	WRITE_ONCE(tc6->phy_irq_dispatched, false);

The SPI IRQ thread checks the flag without a lock in
oa_tc6_process_extended_status():

	if (tc6->phy_virq && !READ_ONCE(tc6->phy_irq_masked) &&
	    !READ_ONCE(tc6->phy_irq_dispatched) &&
	    FIELD_GET(OA_TC6_STATUS0_PHY_INT, value)) {

Suppose a PLCA status change latches after handle_nested_irq() has
already read and cleared STS1:

kworker                                SPI IRQ thread (SCHED_FIFO)
oa_tc6_phy_irq_work()
  handle_nested_irq()
    STS1 read and cleared
                                       (new PSTC event latches)
  oa_tc6_phy_irq_unmask_hw()
    INT_MASK0 write lands, IRQ# asserts
  <preempted>
                                       oa_tc6_process_extended_status()
                                         STATUS0 has PHYINT set
                                         phy_irq_dispatched still true,
                                         dispatch skipped
                                         STATUS0 W1C-cleared
  WRITE_ONCE(phy_irq_dispatched, false)

The IRQ thread called schedule_work(), so the kworker usually runs on the
same CPU. If the SPI transfers are polled and don't sleep, the FIFO
thread can run this whole sequence before the kworker resumes.

IRQ# isn't raised again for EXST that was already reported in a footer,
and the thread loop exits when there is no TX or RX. The PSTC event then
waits for unrelated SPI data traffic. If PHYINT is latched, the W1C clear
loses the event for good.

In the meantime nothing else corrects COL_DET_CTRL0.CDEN. That seems at
odds with the commit message's "ensuring CDEN is updated promptly on each
PLCA transition".

phy_irq_dispatched is also a flag set on entry and cleared on exit to
block concurrent dispatch, rather than a real lock.

Could phy_irq_dispatched be cleared under phy_irq_lock before the
INT_MASK0 unmask write? Alternatively, STATUS0 could be re-read after
unmasking.

A duplicate dispatch would be harmless, because
lan86xx_handle_interrupt() returns IRQ_NONE when PSTC isn't set.

[Severity: Medium]
Are all of the LAN865X internal PHY interrupt sources in a known state
before PHYINT is unmasked?

Once phylib requests the virq, oa_tc6_phy_irq_bus_sync_unlock() clears
OA_TC6_INT_MASK0_PHY_INT_MASK. From then on, any asserted internal PHY
source drives STATUS0.PHYINT.

On the PHY side, lan86xx_config_intr() only touches the PSTC bit of
IMSK1:

		return lan86xx_set_intr_mask(phydev,
					     LAN86XX_STS1_PLCA_STS_CHANGED,
					     true);

The other IMSK1 bits and all of IMSK2 (VEND2 0x001D) keep their silicon
reset defaults. lan86xx_handle_interrupt() only reads and clears STS1,
and returns IRQ_NONE unless PSTC is set.

Nothing on the LAN865X path reads STS2; LAN865X_REG_STS2 is defined but
unused. The LAN867x config_init path, by contrast, reads STS2 through
lan867x_check_reset_complete().

Suppose an IMSK2 source is unmasked at reset and latched in STS2, such as
reset-complete after the MAC-PHY SWRESET. Would PHYINT ever deassert?

Each work cycle would then be:

oa_tc6_phy_irq_mask_hw()
oa_tc6_phy_irq_work()
  handle_nested_irq()
    lan86xx_handle_interrupt() -> IRQ_NONE
  oa_tc6_phy_irq_unmask_hw()
PHYINT fires again

Each of these iterations costs several SPI control transfers. Any
non-PSTC STS1 sources unmasked by default would also be counted as
IRQ_NONE.

In either case, note_interrupt() could eventually disable the virq. That
sets phy_irq_masked, so oa_tc6_phy_irq_unmask_hw() leaves PHYINT masked
for good.

phylib stays in interrupt mode and never polls read_status() again, so
CDEN would stop following PLCA/CSMA-CD transitions. Before this patch,
LAN865X ran in PHY_POLL mode and couldn't hit this.

Should lan86xx_config_intr() mask the remaining IMSK1/IMSK2 sources and
clear STS2 for LAN865X before PSTC is enabled?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207074817.735437-1-parthiban.veerasooran%40microchip.com
