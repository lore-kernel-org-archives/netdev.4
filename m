Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727498;
	b=43IrPJcNgdI4WXLM6FogEvyYyDACFjy5OuWMJq9QBLPXe5zk1M8OAP4kWeFbECMWUpad
	 W3BM4Q+m9X5Hh8KE2UVasAgnueZrOv1d1xn1a8GJ74zAs6Lt74SvccXE5Ge12AnxbMh79
	 xM0Uaz/mDZ7In2vDtS9Bx04gbp/gSI34dKExIe1wOVxwzLmUcSSnAHLHt+15mD25wZD/y
	 9tHMD7RrLzfvq4prcXPWDvKDeONDXIJhSe5Gfjsp/5OqXEuJxsC4hInad75154ASX0Iy0
	 I0xolsvlPDXdwvxXecTyltxNZCpxaXjOkpMG14+9qxcEpyJ5yAG548bREiq8XJN/ukg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727498;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=CaS51suhMyhcHLhjM//yyaalzmWejIApbCBTk9lmwLE=;
	b=zoTOWi3Yhnif7r16tUoAlCkZMMsi2cRjGwPfHmdWFA3XEf0aTudbNrt/+BjGCNA2xytV
	 ybrej0Il+t5mzO32Axn68gDbGb04kFpBE2llyvZu+YnOwcLsbj0DyHhVLDpORyBGiVTMy
	 ZBhUkFbYfU7ZNYYNI5jfWrL+ia1N0ztUwO07EDSE7hfoZiW703Ur8uh3MroIfAuwZDCUm
	 k8ZjHt+2XJ0R+sk4bhRD/ghX6zpKWIVMSUHDFmwJaJ/sXJr6LKqfkobRASKDjKz/Ri0i8
	 trJHBi8mQf7fXlTNZ0UaCMxXyziJ2mbO36SvidcmvOzyTHvKeYqHpw4p8V7asZnUIgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kXFu3yX1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C13F4606A339;
	Sun, 20 Dec 2026 00:44:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kXFu3yX1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60E1A1F000E7;
	Sun, 20 Dec 2026 00:44:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727498;
	bh=CaS51suhMyhcHLhjM//yyaalzmWejIApbCBTk9lmwLE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=kXFu3yX127uj1S3c3sowwp47rtlKcw5ro+JFs86TKK2i7s0cZZEvZ+cci+fcaQ3nc
	 kZa+0/AYAnmW0ord3VTk3AY8UHhQOpZcMI/7yxfH6sBV6I4FCGOT4BkuS56Ta4S6vB
	 xsc7nf88tDba9US2BmEMR0xaegXUQwJtPk5xCa2Qz8eOMTRQ5PK7lneggxx4ytlubk
	 v3HJm1m7I6uvOEsX/gbUQRfqey1ugv7pLgPcLBb0/NQSKVtIluBPGpNx2B/2K+nyfx
	 Tw4qVUPORKVPJXZjUtpMUHZn2Ec+XASRStXebrLir0yVmumLcvxQ4wvV5OgXYkAKvs
	 8Tt9NjxLD4/Ig==
Subject: Re: [PATCH net-next 2/4] net: pse-pd: si3474: add interrupt support
From: netdev-bot+sashiko@kernel.org
To: daniel@makrotopia.org
Cc: o.rempel@pengutronix.de, kory.maincent@bootlin.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 piotr.kubik@adtran.com, netdev@vger.kernel.org, devicetree@vger.kernel.org,
 chad.monroe@adtran.com, john@phrozen.org
Date: Sun, 20 Dec 2026 00:44:56 +0000
Message-ID: <179772749690.3147.17999959258576592915@kernel.org>
In-Reply-To: <10f29f3c198598ff918d687eccd07093872b7485.1797515533.git.daniel@makrotopia.org>
References: <10f29f3c198598ff918d687eccd07093872b7485.1797515533.git.daniel@makrotopia.org>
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

Thank you for your contribution! Sashiko AI review found 14 potential
issue(s) to consider.

Critical: 0 · High: 1 (1) · Medium: 10 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] si3474_pi_power_off() clears pending_pis (line 472) right after
  sending PB_POWER_OFF.
- [Medium] si3474_pi_hosted_init() does not switch a hosted PI to
  SEMI_AUTO if it finds the PI in AUTO.
- [Medium] si3474_pi_map_event() drops repeated classifications using
  class_pis (`if (classification && test_and_set_bit(id,…
- [Medium] pse_isr() (pse_core.c:1346-1349) returns IRQ_NONE whenever
  map_event leaves notifs_mask empty.
- [Medium] If si3474_pi_power_on() fails when called from the ISR path
  (pse_set_config_isr() -> _pse_pi_delivery_power_sw_pw_ctrl() ->…
- [Medium] Both quads drive the single wired INTb output, but
  si3474_map_event() does only one pass.
- [Medium] si3474_setup_irq() runs after devm_pse_controller_register()
  has already exposed the PIs to the core.
- [Medium] si3474_pi_power_off() sends PB_POWER_OFF and then, with no
  delay, calls si3474_pi_semi_auto() to re-arm DETECT_CLASS_ENABLE.
- [Medium] SUPPLY_SHUTDOWN is documented as the 'SUPPLY_EVENT bits that
  power off all ports of the quad', but it includes SUPPLY_VDD_UVLO_WARN…
- [Medium] net: pse-pd: si3474: si3474_pi_map_event() queues zero-event
  notifications
- [Medium] pse-pd: si3474: si3474_pi_map_event() conflict fallback sticks
  port off
- [Low] The patch changes si3474_pi_get_admin_state() for every
  configuration, not only when an IRQ is present.
- [Low] si3474_setup_irq() writes SI3474_INT_MASK to INTERRUPT_MASK_REG
  on both quads before calling devm_pse_irq_helper().
- [Low] net: pse-pd: si3474: stale fault_pis on non-hosted AUTO-mode PIs

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but this patch
  makes it reachable for si3474.

--

net: pse-pd: si3474: add interrupt support

This commit services the Si3474 INTb output. It reads the clear-on-read
event registers of both quads and reports over-current, over-temperature,
classification and disconnection events to the PSE core. PIs in a power
domain are moved to SEMI_AUTO mode and switched with the pushbutton
commands, and bitmaps track state so a PI gets only one power-on request
at a time.

> diff --git a/drivers/net/pse-pd/si3474.c b/drivers/net/pse-pd/si3474.c
> index c18df3c2ceb6e..966a47cd026e2 100644
> --- a/drivers/net/pse-pd/si3474.c
> +++ b/drivers/net/pse-pd/si3474.c

[ ... ]

> @@ -104,10 +106,44 @@
>  #define FIRMWARE_REVISION_REG 0x41
>  #define CHIP_REVISION_REG 0x43
>  

[ ... ]

> +/* SUPPLY_EVENT bits that power off all ports of the quad */
> +#define SUPPLY_OVER_TEMP BIT(7)
> +#define SUPPLY_VDD_UVLO_FAIL BIT(6)
> +#define SUPPLY_VDD_UVLO_WARN BIT(5)
> +#define SUPPLY_VPWR_UVLO BIT(4)
> +#define SUPPLY_SHUTDOWN                                         \
> +	(SUPPLY_OVER_TEMP | SUPPLY_VDD_UVLO_FAIL |              \
> +	 SUPPLY_VDD_UVLO_WARN | SUPPLY_VPWR_UVLO)

[Severity: Medium]
Should SUPPLY_VDD_UVLO_WARN be part of SUPPLY_SHUTDOWN? Its name says it
is a warning. In the TPS2386x/Si347x register family only thermal
shutdown and VPWR UVLO turn the ports off.

si3474_pi_map_event() treats any SUPPLY_SHUTDOWN bit as supply_off. It
then clears class_pis and pending_pis for every PI in the quad:

    if (over_current || disconnection || power_on_fault || supply_off) {
        clear_bit(id, &priv->class_pis);
        clear_bit(id, &priv->pending_pis);
    }

Suppose a PB_POWER_ON sequence is still running on that quad when a
warning-only event arrives. Can the next re-reported classification make
the core call si3474_pi_power_on() again, and send the second PB_POWER_ON
that trips ILIM?

Also, a real VDD UVLO may reset the quad's registers. Is anything meant
to reprogram INTERRUPT_MASK_REG, SEMI_AUTO mode and
DETECT_CLASS_ENABLE_REG after that? Only the bookkeeping bits are cleared
here.

[ ... ]

> @@ -159,32 +214,93 @@ static void si3474_get_channels(struct si3474_priv *priv, int id,

[ ... ]

>  static int si3474_pi_get_admin_state(struct pse_controller_dev *pcdev, int id,
>  				     struct pse_admin_state *admin_state)
>  {

[ ... ]

> -	ret = i2c_smbus_read_byte_data(client, PORT_MODE_REG);
> +	ret = si3474_pi_enabled(priv, chan0, chan1);
>  	if (ret < 0) {
>  		admin_state->c33_admin_state =
>  			ETHTOOL_C33_PSE_ADMIN_STATE_UNKNOWN;
>  		return ret;
>  	}
>  
> -	is_enabled = ret & (CHAN_MASK(chan0) | CHAN_MASK(chan1));
> +	is_enabled = ret;

[Severity: Low]
This changes si3474_pi_get_admin_state() for every configuration, not
only when an IRQ is present. Before, any PORT_MODE value other than
shutdown read as ENABLED. Now ENABLED needs AUTO mode or a set power
enable bit in POWER_STATUS_REG.

Without an IRQ the core calls this directly from three places:

- pse_pi_is_hw_enabled()
- the admin_state_enabled initialisation in pse_control_get_internal()
- the ethtool status

A PI can be left unpowered in MANUAL or SEMI_AUTO mode by the bootloader,
or by an earlier IRQ-enabled bind, since nothing restores the mode on
unbind. Such a PI now reads as disabled. si3474_pi_get_pw_status() can
now also report FAULT.

Could the commit message mention this change for non-IRQ boards? It only
describes the interrupt path, although the new value is arguably more
accurate.

[ ... ]

> @@ -295,6 +415,68 @@ static int si3474_setup_pi_matrix(struct pse_controller_dev *pcdev)
>  	return ret;
>  }
>  
> +static int si3474_pi_power_on(struct si3474_priv *priv, int id)
> +{

[ ... ]

> +	set_bit(id, &priv->power_pis);
> +	clear_bit(id, &priv->fault_pis);
> +
> +	/* A second PB_POWER_ON during the power-up sequence trips ILIM */
> +	if (ret || test_bit(id, &priv->pending_pis))
> +		return 0;
> +
> +	ret = si3474_pi_semi_auto(priv, chan0, chan1);
> +	if (ret)
> +		return ret;
> +
> +	ret = i2c_smbus_write_byte_data(client, PB_POWER_ENABLE_REG,
> +					CHAN_BIT(chan0) | CHAN_BIT(chan1));
> +	if (ret)
> +		return ret;

[Severity: Medium]
What happens if this write, or the si3474_pi_semi_auto() call above it,
fails on the ISR path?

pse_set_config_isr()
  _pse_pi_delivery_power_sw_pw_ctrl()
    ops->pi_enable()
      si3474_pi_power_on()

At that point power_pis is set, no PB_POWER_ON was sent, and pending_pis
is clear. The core only adds ETHTOOL_PSE_EVENT_SW_PW_CONTROL_ERROR to the
notification.

The CLASS_DONE that led to this call has already set class_pis in
si3474_pi_map_event():

    if (classification && test_and_set_bit(id, &priv->class_pis))
        classification = false;

So the later SEMI_AUTO class probes are dropped, and pi_enable is never
called again. class_pis is only cleared on over-current, disconnection,
power_on_fault, supply_off or power off. None of these happens while a
classified PD sits on an unpowered port.

Does the PD then stay unpowered until it is replugged or the admin state
is toggled?

Separately, si3474_pi_fet_change() clears pending_pis and then ignores
errors from si3474_pi_enabled() and from the corrective
si3474_pi_power_off(). Can a failed corrective power-off be lost there
without any report?

> +
> +	set_bit(id, &priv->pending_pis);
> +
> +	return 0;
> +}
> +
> +static int si3474_pi_power_off(struct si3474_priv *priv, int id)
> +{

[ ... ]

> +	ret = i2c_smbus_write_byte_data(client, PB_POWER_ENABLE_REG,
> +					CHAN_UPPER_BIT(chan0) |
> +					CHAN_UPPER_BIT(chan1));
> +	if (ret)
> +		return ret;
> +
> +	clear_bit(id, &priv->power_pis);
> +	clear_bit(id, &priv->pending_pis);

[Severity: High]
Is it safe to clear pending_pis here? si3474_pi_fet_change() says that
"PB_POWER_OFF does not cancel a PB_POWER_ON still in progress", so the
hardware may still be running the earlier power-on.

The commit message says "a PI gets one request at a time". Consider this
sequence on a hosted PI:

CLASSIFICATION
  si3474_pi_power_on()
    PB_POWER_ON sent, pending_pis set

admin disable before the FET comes on
  pse_pi_disable()
    _pse_pi_disable()
      si3474_pi_power_off()
        PB_POWER_OFF sent, pending_pis and power_pis cleared
      pse_pw_d_retry_power_delivery()

At this point admin_state_enabled is still 1, because pse_pi_disable()
clears it only after _pse_pi_disable() returns. isr_pd_detected is also
still set.

si3474_pi_enabled() returns 0, because the PI is in SEMI_AUTO and the FET
is not on yet. ops->pi_enable() therefore calls si3474_pi_power_on()
again, which now passes this check:

    if (ret || test_bit(id, &priv->pending_pis))
        return 0;

It then sends a second PB_POWER_ON during the power-up and sets power_pis
again.

Doesn't this end in one of two ways? Either the ILIM trip that this guard
is meant to prevent, or, once the FET comes on, si3474_pi_fet_change()
sees power_pis set and leaves the PD powered while the core has
admin_state_enabled=0.

A fast enable, disable, enable from userspace seems to reach the same
path even without the core retry.

> +	clear_bit(id, &priv->fault_pis);
> +	clear_bit(id, &priv->class_pis);
> +
> +	/* PB_POWER_OFF also clears DETECT_CLASS_ENABLE */
> +	return si3474_pi_semi_auto(priv, chan0, chan1);
> +}

[Severity: Medium]
Can this re-arm run before the firmware has finished handling
PB_POWER_OFF? The Si3474 handles pushbutton commands in on-chip firmware.
The DETECT_CLASS_ENABLE clear that the comment mentions may therefore
happen after the I2C write completes. tps23881 waits after PWOFF for this
reason:

	/* PWOFF command resets lots of register which need to be
	 * configured again. According to the datasheet "It may take upwards
	 * of 5ms after PWOFFn command for all register values to be updated"
	 */
	mdelay(5);

si3474_reg_update() also skips the write when the value it reads already
matches:

	if ((ret & mask) == val)
		return 0;

If the read still sees the old detect/class bits set, nothing is written,
and the firmware then clears them.

Would that leave the PI in SEMI_AUTO with detection and classification
off? CLASS_DONE would then never fire again, and the core would never
power the PI after a disconnect or admin disable.

[ ... ]

> @@ -345,6 +532,9 @@ static int si3474_pi_disable(struct pse_controller_dev *pcdev, int id)
>  	s32 ret;
>  	u8 val;
>  
> +	if (test_bit(id, &priv->hosted_pis))
> +		return si3474_pi_power_off(priv, id);
> +

[Severity: High]
This is a pre-existing issue in the PSE core and was not introduced by
this patch, but this patch makes it reachable for si3474.

_pse_pi_disable() runs pse_pw_d_retry_power_delivery() before its callers
clear their state:

- pse_pi_disable() sets admin_state_enabled=0 only after _pse_pi_disable()
  returns.
- On DISCONNECTION, pse_set_config_isr() clears isr_pd_detected only
  after _pse_pi_disable():

	ret = _pse_pi_disable(pcdev, id);
	pcdev->pi[id].isr_pd_detected = false;

So pse_pi_is_admin_enable_pending() still sees the PI being disabled as
enabled with a PD present, and asks pse_pi_is_hw_enabled(). For hosted
PIs, si3474_pi_enabled() now returns 0 for a SEMI_AUTO port with the FET
off. The core then calls ops->pi_enable() on the same PI right away.

On DISCONNECTION, isn't this deterministic? It would send PB_POWER_ON to
an empty port and leave power_pis and pending_pis stale.

Now take an admin disable of a powered PI. If POWER_STATUS_REG already
shows the PB_POWER_OFF when the retry reads it, can the PD be powered
again while the core records admin_state_enabled=0?
si3474_pi_fet_change() would not undo this, since power_pis is set again.

Could si3474_pi_power_on() refuse to power a PI whose disable is in
progress?

[ ... ]

> @@ -361,6 +551,8 @@ static int si3474_pi_disable(struct pse_controller_dev *pcdev, int id)
>  	if (ret)
>  		return ret;
>  
> +	clear_bit(id, &priv->fault_pis);
> +
>  	return 0;
>  }

[Severity: Medium]
Should this non-hosted disable path also clear class_pis?
si3474_pi_map_event() drops repeated classifications for every 4-pair PI,
hosted or not:

	if (classification && test_and_set_bit(id, &priv->class_pis))
		classification = false;

Only the hosted si3474_pi_power_off() clears class_pis. Non-hosted PIs
have no pw_d. A port shutdown is not a DC disconnect, so no DISCONNECTION
event clears the bit either.

After an admin disable and enable with the PD still plugged in, is the
new CLASS_DONE dropped? If so, the CLASSIFICATION notification never
reaches userspace.

Hosted PIs have a related gap. The detect interrupt (INTERRUPT bit 3) is
not in SI3474_INT_MASK, and an unpowered port does not raise DISCONNECT.
Unplugging a PD from an unpowered SEMI_AUTO PI, for example an
admin-disabled one, leaves class_pis set, and the core keeps
isr_pd_detected set.

Would a later admin enable then send PB_POWER_ON to an empty port, and
the next PD's classification be dropped?

[ ... ]

> @@ -468,6 +660,273 @@ static int si3474_pi_get_actual_pw(struct pse_controller_dev *pcdev, int id)

[ ... ]

> +static int si3474_map_event(int irq, struct pse_controller_dev *pcdev,
> +			    unsigned long *notifs, unsigned long *notifs_mask)
> +{
> +	struct si3474_priv *priv = to_si3474_priv(pcdev);
> +	struct si3474_events ev[2] = {};
> +	int quad, id, ret = 0, err;
> +
> +	/* Events of a quad that was read are consumed even if the other fails */
> +	for (quad = 0; quad < 2; quad++) {
> +		err = si3474_events_read(priv->client[quad], &ev[quad]);
> +		if (err)
> +			ret = err;
> +	}

[Severity: Medium]
Both quads drive the single INTb output, but this makes only one pass.
Each quad's INTERRUPT_REG and COR registers are read once, and nothing
checks that INTb has deasserted before returning.

si3474_setup_irq() passes no trigger flags:

	return devm_pse_irq_helper(&priv->pcdev, irq, 0, &irq_desc);

The trigger type therefore comes only from DT, and the binding does not
require a level trigger.

Suppose the line is edge-triggered and an event latches in a quad after
that quad's INTERRUPT_REG read. INTb then stays low and no new edge
arrives. Would event delivery stop for good, including DISCONNECTION and
over-current? tps23881 loops in its handler for this reason:

	/* Read interrupt register until it frees the interruption pin. */

> +
> +	for (id = 0; id < SI3474_MAX_CHANS; id++)
> +		si3474_pi_map_event(priv, id, ev, notifs, notifs_mask);
> +
> +	return bitmap_empty(notifs_mask, pcdev->nr_lines) ? ret : 0;
> +}

[Severity: Medium]
Can this return 0 with an empty notifs_mask after the device has been
serviced? pse_isr() turns an empty mask into IRQ_NONE:

	if (ret || bitmap_empty(h->notifs_mask, pcdev->nr_lines)) {
		mutex_unlock(&pcdev->lock);
		return IRQ_NONE;

si3474_map_event() always consumes the clear-on-read registers once
INTERRUPT_REG shows an event. The mask can still be empty in these cases:

- A repeated CLASS_DONE that the class_pis check suppresses. The comment
  there says "SEMI_AUTO repeats the class probe for as long as the PI is
  off". A PD on an admin-disabled or faulted hosted PI then raises a
  steady stream of serviced interrupts, all reported as IRQ_NONE.

- Events on channels outside any 4-pair PI. These are dropped by the
  !priv->pi[id].is_4p early return in si3474_pi_map_event(), for example
  supply events on a quad with no PIs.

- POWER_ON_FAULT-only events, which set no mask bit.

If these interrupts come less than HZ/10 apart, can note_interrupt()
eventually disable the line with "nobody cared"? That would stop all PSE
event handling, including the classification that hosted PIs need before
they get power.

The power_change case already sets a mask bit with notifs==0. Could these
cases do the same?

> +
> +static int si3474_pi_hosted_init(struct si3474_priv *priv, int id)
> +{

[ ... ]

> +	ret = i2c_smbus_read_byte_data(client, PORT_MODE_REG);
> +	if (ret < 0)
> +		return ret;
> +
> +	if (si3474_chans_auto(ret, chan0, chan1)) {
> +		set_bit(id, &priv->power_pis);
> +		return 0;
> +	}

[Severity: Medium]
Should a hosted PI found in AUTO mode be switched to SEMI_AUTO here too?
The early return skips si3474_pi_semi_auto(). The commit message says the
core enables a PI only once its PD is classified, and that such PIs run
in SEMI_AUTO and are switched with the pushbutton commands.

For a PI left in AUTO, si3474_pi_power_on() does nothing, because
si3474_pi_enabled() returns 1, and the chip keeps powering any PD by
itself. The PI only leaves AUTO through si3474_pi_power_off(). That
happens on an admin disable, or on a DISCONNECTION that the core tracked
with isr_pd_detected already set.

Several earlier states can leave a PI in AUTO:

- the AUTO pin strap
- the bootloader
- an earlier non-IRQ bind, since the chip keeps its configuration across
  a host reboot
- the non-hosted si3474_pi_enable() writing AUTO between
  devm_pse_controller_register() and si3474_setup_irq() in
  si3474_i2c_probe()

The later "net: pse-pd: si3474: support reset-gpios" change only helps on
boards that have a reset GPIO.

Doesn't this mean the same board can run in either mode depending on how
it booted? In AUTO, the regulator state can report disabled while power
flows.

> +
> +	ret = si3474_pi_enabled(priv, chan0, chan1);
> +	if (ret < 0)
> +		return ret;
> +
> +	if (ret)
> +		set_bit(id, &priv->power_pis);
> +
> +	return si3474_pi_semi_auto(priv, chan0, chan1);
> +}
> +
> +static int si3474_setup_irq(struct si3474_priv *priv, int irq)
> +{
> +	struct pse_irq_desc irq_desc = {
> +		.name = "si3474-irq",
> +		.map_event = si3474_map_event,
> +	};
> +	int quad, id, ret;
> +
> +	/* The core only controls the power of a PI in a power domain */
> +	for (id = 0; id < SI3474_MAX_CHANS; id++) {
> +		if (!priv->pi[id].is_4p || !priv->pcdev.pi[id].pw_d)
> +			continue;
> +
> +		ret = si3474_pi_hosted_init(priv, id);
> +		if (ret)
> +			return ret;
> +
> +		set_bit(id, &priv->hosted_pis);
> +	}

[Severity: Medium]
Is this safe without holding pcdev->lock? si3474_setup_irq() runs after
devm_pse_controller_register() has exposed the PIs to the core.
si3474_pi_hosted_init() does read-modify-write cycles on PORT_MODE_REG and
DETECT_CLASS_ENABLE_REG through si3474_pi_semi_auto() and
si3474_reg_update(), and both PIs of a quad share these registers.

The core paths into the driver (pse_pi_enable(), pse_pi_disable(),
pse_isr()) hold pcdev->lock. si3474_pi_enable() and si3474_pi_disable()
test hosted_pis and modify the same registers. For example:

CPU1: si3474_setup_irq()->si3474_pi_hosted_init() for PI A
    si3474_reg_update() reads PORT_MODE_REG

CPU2: locked si3474_pi_enable() for non-hosted PI B
    writes AUTO for B to PORT_MODE_REG

CPU1: si3474_reg_update() writes PORT_MODE_REG back,
    clearing B's AUTO bits

This would leave B shut down while the core has admin_state_enabled=1.

hosted_pis has a similar window. pi_enable can take the AUTO path while
si3474_pi_hosted_init() is switching the same PI to SEMI_AUTO.

> +
> +	/* Latched events stay pending to sync the PIs already powered */
> +	for (quad = 0; quad < 2; quad++) {
> +		ret = i2c_smbus_write_byte_data(priv->client[quad],
> +						INTERRUPT_MASK_REG,
> +						SI3474_INT_MASK);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	return devm_pse_irq_helper(&priv->pcdev, irq, 0, &irq_desc);
> +}

[Severity: Low]
Does anything disarm these interrupt sources again? SI3474_INT_MASK is
written to INTERRUPT_MASK_REG on both quads before devm_pse_irq_helper().
If the IRQ request fails, or the driver is unbound, the mask is never
cleared, because no devm action or remove path handles it.

The chip would then keep INTb asserted for every latched event, with no
handler reading the COR registers. On boards where the open-drain INTb is
wire-ORed with, or shares a line with, another device's interrupt, that
line stays active.

Hosted PIs are also left in SEMI_AUTO with nothing issuing pushbutton
commands.

[ ... ]

> @@ -468,6 +660,273 @@ static int si3474_pi_get_actual_pw(struct pse_controller_dev *pcdev, int id)
>  	return DIV_ROUND_CLOSEST_ULL(tmp_64, 1000000000);
>  }
>  
> +static int si3474_events_read(struct i2c_client *client,
> +			      struct si3474_events *ev)
> +{
> +	s32 ret;
> +
> +	ret = i2c_smbus_read_byte_data(client, INTERRUPT_REG);
> +	if (ret < 0)
> +		return ret;
> +
> +	if (!(ret & SI3474_INT_MASK))
> +		return 0;
> +
> +	ret = i2c_smbus_read_byte_data(client, POWER_EVENT_COR_REG);
> +	if (ret < 0)
> +		return ret;
> +	ev->power = ret;
> +
> +	ret = i2c_smbus_read_byte_data(client, CLASS_DETECT_EVENT_COR_REG);
> +	if (ret < 0)
> +		return ret;
> +	ev->class_detect = ret;
> +
> +	ret = i2c_smbus_read_byte_data(client, DISCONNECT_PCUT_FAULT_COR_REG);
> +	if (ret < 0)
> +		return ret;
> +	ev->pcut = ret;
> +
> +	ret = i2c_smbus_read_byte_data(client, ILIM_START_FAULT_COR_REG);
> +	if (ret < 0)
> +		return ret;
> +	ev->ilim_start = ret;
> +
> +	ret = i2c_smbus_read_byte_data(client, SUPPLY_EVENT_COR_REG);
> +	if (ret < 0)
> +		return ret;
> +	ev->supply = ret;
> +
> +	/* START_EVENT stays set until POWER_ON_FAULT is read as well */
> +	ret = i2c_smbus_read_byte_data(client, POWER_ON_FAULT_COR_REG);
> +	if (ret < 0)
> +		return ret;
> +	ev->power_on_fault = ret;
> +
> +	return 0;
> +}
> +
> +static bool si3474_chan_over_current(const struct si3474_events *ev, u8 chan)
> +{
> +	return (ev->pcut & CHAN_BIT(chan)) ||
> +	       (ev->ilim_start & (CHAN_BIT(chan) | CHAN_UPPER_BIT(chan))) ||
> +	       (ev->supply & CHAN_PCUT_FAULT_4P_BIT(chan));
> +}
> +
> +static int si3474_pgood(struct si3474_priv *priv, u8 chan,
> +			u8 upper_chan_bits)
> +{
> +	struct i2c_client *client = si3474_get_chan_client(priv, chan);
> +	s32 ret;
> +
> +	ret = i2c_smbus_read_byte_data(client, POWER_STATUS_REG);
> +	if (ret < 0)
> +		return ret;
> +
> +	return !!(ret & upper_chan_bits);
> +}
> +
> +static int si3474_chan_pgood(struct si3474_priv *priv, u8 chan)
> +{
> +	return si3474_pgood(priv, chan, CHAN_UPPER_BIT(chan));
> +}
> +
> +/* The two channels of a 4-pair PI form a channel pair, so they share a quad
> + * and a single POWER_STATUS register.  The PD is considered present if either
> + * channel is power good.
> + */
> +static int si3474_pi_pgood(struct si3474_priv *priv, u8 chan0, u8 chan1)
> +{
> +	return si3474_pgood(priv, chan0, CHAN_UPPER_BIT(chan0) |
> +			   CHAN_UPPER_BIT(chan1));
> +}
> +
> +static void si3474_pi_fet_change(struct si3474_priv *priv, int id,
> +				 u8 chan0, u8 chan1)
> +{
> +	clear_bit(id, &priv->pending_pis);
> +
> +	if (!test_bit(id, &priv->hosted_pis) ||
> +	    test_bit(id, &priv->power_pis))
> +		return;
> +
> +	/* PB_POWER_OFF does not cancel a PB_POWER_ON still in progress */
> +	if (si3474_pi_enabled(priv, chan0, chan1) > 0)
> +		si3474_pi_power_off(priv, id);
> +}
> +
> +static void si3474_pi_map_event(struct si3474_priv *priv, int id,
> +				const struct si3474_events *ev,
> +				unsigned long *notifs,
> +				unsigned long *notifs_mask)
> +{
> +	bool over_current = false, power_change = false;
> +	bool classification = false, disconnection = false;
> +	bool power_on_fault = false, fet_change = false;
> +	bool over_temp = false, supply_off = false;
> +	const struct si3474_events *quad_ev;
> +	u8 chan[2];
> +	int i;
> +
> +	if (!priv->pi[id].is_4p)
> +		return;
> +
> +	si3474_get_channels(priv, id, &chan[0], &chan[1]);
> +
> +	for (i = 0; i < 2; i++) {
> +		bool chan_class, chan_dis;
> +
> +		quad_ev = &ev[si3474_chan_quad(chan[i])];
> +		over_current |= si3474_chan_over_current(quad_ev, chan[i]);
> +		power_change |= quad_ev->power &
> +				(CHAN_BIT(chan[i]) | CHAN_UPPER_BIT(chan[i]));
> +		fet_change |= quad_ev->power & CHAN_BIT(chan[i]);
> +		power_on_fault |= quad_ev->power_on_fault & CHAN_MASK(chan[i]);
> +		over_temp |= quad_ev->supply & SUPPLY_OVER_TEMP;
> +		supply_off |= quad_ev->supply & SUPPLY_SHUTDOWN;
> +		chan_class = quad_ev->class_detect & CHAN_UPPER_BIT(chan[i]);
> +		chan_dis = quad_ev->pcut & CHAN_UPPER_BIT(chan[i]);
> +
> +		/* CLASS_DONE and DISCONNECTION latch independently, so both
> +		 * can be set if the PD was unplugged and replugged before the
> +		 * events were read.  The power good state resolves the
> +		 * conflict, which the core rejects for a single PI.  Keep the
> +		 * classification on a status read error, as a stuck-off port
> +		 * is worse than a ghost delivery.
> +		 */
> +		if (chan_class && chan_dis) {

[Severity: Medium]
Doesn't the read error fallback here defeat its own purpose?

Take a hosted PI that is powered, so class_pis is still set from the
classification that powered it. The PD is unplugged and replugged
before the COR registers are read. CLASS_DONE and DISCONNECTION are
then both latched, and the FET is already off.

If si3474_chan_pgood() fails, chan_dis is cleared and chan_class is
kept, as the comment intends. The same happens with si3474_pi_pgood()
in the PI-level fallback below.

With disconnection now false, the clear_bit() of class_pis further
down is skipped. The test_and_set_bit() on class_pis then finds the
bit still set and drops the classification as well.

So neither CLASSIFICATION nor DISCONNECTION reaches the core, and the
core still believes the PI is powered. si3474_pi_fet_change() returns
early because power_pis is still set. Every later SEMI_AUTO class
probe is dropped by class_pis.

Wouldn't the PI then stay unpowered until the admin state is toggled?
That is the stuck-off port the comment wants to avoid.

Would it be safer to report the DISCONNECTION on a read error? The
core would then release the PI, and the next class probe would power
it again. Or is there a reason to keep the classification here?

> +			if (!si3474_chan_pgood(priv, chan[i]))
> +				chan_class = false;
> +			else
> +				chan_dis = false;
> +		}
> +		classification |= chan_class;
> +		disconnection |= chan_dis;
> +	}
> +
> +	/* The per-channel resolution above assumes the two channels of a
> +	 * 4-pair PI reflect the same PD.  If they disagreed, the PI can still
> +	 * carry both CLASSIFICATION and DISCONNECTION, which the core rejects
> +	 * for a single PI.  Fall back to the PI power good state, keeping the
> +	 * classification on a status read error.
> +	 */
> +	if (classification && disconnection) {
> +		if (!si3474_pi_pgood(priv, chan[0], chan[1]))
> +			classification = false;
> +		else
> +			disconnection = false;
> +	}
> +
> +	/* A refused PB_POWER_ON only shows in POWER_ON_FAULT, without INTb */
> +	if (over_current || disconnection || power_on_fault || supply_off) {
> +		clear_bit(id, &priv->class_pis);
> +		clear_bit(id, &priv->pending_pis);
> +	}
> +
> +	if (fet_change)
> +		si3474_pi_fet_change(priv, id, chan[0], chan[1]);
> +
> +	/* SEMI_AUTO repeats the class probe for as long as the PI is off */
> +	if (classification && test_and_set_bit(id, &priv->class_pis))
> +		classification = false;
> +
> +	if (over_current) {
> +		set_bit(id, &priv->fault_pis);

[Severity: Low]
fault_pis is set here for every 4-pair PI. That includes the
non-hosted ones, which run in AUTO mode.

For those PIs, pse_isr() does not call pse_set_config_isr(), so
si3474_pi_enable() and si3474_pi_disable() are not called on plug or
unplug. The only other place that clears the bit is
si3474_pi_get_pw_status(), and only if it runs while the port is
delivering.

In AUTO mode the chip keeps detecting on its own after an over-current
trip. Suppose the port powers a PD again, and that PD is unplugged
before anyone runs ethtool --show-pse. The next status read then sees
no power good with fault_pis still set. It reports FAULT for an empty,
healthy port, right after a DISCONNECTION was sent to userspace. It
keeps reporting FAULT until the admin state is toggled.

Could si3474_pi_map_event() clear fault_pis when it sees a power good
or disconnection event for the PI? That would not depend on a status
read happening at the right moment.

> +		notifs[id] |= ETHTOOL_PSE_EVENT_OVER_CURRENT;
> +	}
> +
> +	if (over_temp)
> +		notifs[id] |= ETHTOOL_PSE_EVENT_OVER_TEMP;
> +	if (classification)
> +		notifs[id] |= ETHTOOL_C33_PSE_EVENT_CLASSIFICATION;
> +	if (disconnection)
> +		notifs[id] |= ETHTOOL_C33_PSE_EVENT_DISCONNECTION;
> +
> +	if (over_current || over_temp || classification || disconnection ||
> +	    power_change)
> +		set_bit(id, notifs_mask);
> +}
> +
> +static int si3474_map_event(int irq, struct pse_controller_dev *pcdev,
> +			    unsigned long *notifs, unsigned long *notifs_mask)
> +{
> +	struct si3474_priv *priv = to_si3474_priv(pcdev);
> +	struct si3474_events ev[2] = {};
> +	int quad, id, ret = 0, err;
> +
> +	/* Events of a quad that was read are consumed even if the other fails */
> +	for (quad = 0; quad < 2; quad++) {
> +		err = si3474_events_read(priv->client[quad], &ev[quad]);
> +		if (err)
> +			ret = err;
> +	}
> +
> +	for (id = 0; id < SI3474_MAX_CHANS; id++)
> +		si3474_pi_map_event(priv, id, ev, notifs, notifs_mask);
> +
> +	return bitmap_empty(notifs_mask, pcdev->nr_lines) ? ret : 0;
> +}
> +
> +static int si3474_pi_hosted_init(struct si3474_priv *priv, int id)
> +{
> +	struct i2c_client *client;
> +	u8 chan0, chan1;
> +	s32 ret;
> +
> +	si3474_get_channels(priv, id, &chan0, &chan1);
> +	client = si3474_get_chan_client(priv, chan0);
> +
> +	ret = i2c_smbus_read_byte_data(client, PORT_MODE_REG);
> +	if (ret < 0)
> +		return ret;
> +
> +	if (si3474_chans_auto(ret, chan0, chan1)) {
> +		set_bit(id, &priv->power_pis);
> +		return 0;
> +	}
> +
> +	ret = si3474_pi_enabled(priv, chan0, chan1);
> +	if (ret < 0)
> +		return ret;
> +
> +	if (ret)
> +		set_bit(id, &priv->power_pis);
> +
> +	return si3474_pi_semi_auto(priv, chan0, chan1);
> +}
> +
> +static int si3474_setup_irq(struct si3474_priv *priv, int irq)
> +{
> +	struct pse_irq_desc irq_desc = {
> +		.name = "si3474-irq",
> +		.map_event = si3474_map_event,
> +	};
> +	int quad, id, ret;
> +
> +	/* The core only controls the power of a PI in a power domain */
> +	for (id = 0; id < SI3474_MAX_CHANS; id++) {
> +		if (!priv->pi[id].is_4p || !priv->pcdev.pi[id].pw_d)
> +			continue;
> +
> +		ret = si3474_pi_hosted_init(priv, id);
> +		if (ret)
> +			return ret;
> +
> +		set_bit(id, &priv->hosted_pis);
> +	}
> +
> +	/* Latched events stay pending to sync the PIs already powered */
> +	for (quad = 0; quad < 2; quad++) {
> +		ret = i2c_smbus_write_byte_data(priv->client[quad],
> +						INTERRUPT_MASK_REG,
> +						SI3474_INT_MASK);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	return devm_pse_irq_helper(&priv->pcdev, irq, 0, &irq_desc);
> +}
> +
>  static const struct pse_controller_ops si3474_ops = {
>  	.setup_pi_matrix = si3474_setup_pi_matrix,
>  	.pi_enable = si3474_pi_enable,

[Severity: Medium]
When only power_change is set, none of the notifs[id] bits above are
set, but the PI is still added to notifs_mask. pse_isr() handles such a
bit like any other event. It pushes a struct pse_ntf with notifs == 0
into pcdev->ntf_fifo, schedules ntf_work, and calls
regulator_notifier_call_chain() with no event.

ethnl_pse_send_ntf() drops entries with notifs == 0. It only does so
after pse_send_ntf_worker() has taken rtnl_lock() and pse_list_mutex
for each of them.

The fifo holds max(nr_lines, 2) entries, so 8 for this chip.
kfifo_in_spinlocked() silently drops entries once the fifo is full.
Every pushbutton power on or off can raise POWER_ENABLE_CHANGE and
POWER_GOOD_CHANGE. Suppose several PIs switch while ntf_work is
waiting for rtnl_lock(). Can these empty entries fill the fifo? A later
OVER_CURRENT or DISCONNECTION notification would then be lost.

Is the mask bit for power_change needed for anything else? It may only
be there so that pse_isr() does not return IRQ_NONE for a serviced
interrupt. If so, that looks like something to fix in the core rather
than by queueing empty notifications.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797515533.git.daniel%40makrotopia.org
