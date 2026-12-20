Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797794648;
	b=f45yB+fcFqT8Hz4CZskDAjLDLExm5IA1DNQzQ7sPLnfyG+0sRraWtUVcbBb2hDqnhSyB
	 nGpOr+x/pfZzsMj4DhwDVEylHGGDI0EijLCr6LEgstRiObPd4HN5dPypew19UprS9jzFL
	 83DtpofZZ+r4dTy1X2HiCSgh3yYGL6MA36vPUgsSqG0ww2atXYSxxCbsV+QFTluZy+i36
	 V/acu8hwSKxKtYf6Ro+HdTSs9uzp2x+rs8dFrCF0vrtYOMCvVK0pg6lUSAM6nrXiroclc
	 04AOJZ9GE3VE5NgNKsxV3zMmS0JkwjkGHQQzfBpgYdeJJvo8ZffnOFUQT5awo4pNqNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797794648;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=X7qR/XNdguxeLQMVulhZLYhGL58J30ilfZYetIA+UPs=;
	b=sNs7x/YPaVvugzQ3GLIZOHNPuYNqjGqjsBIt+UvPLT6gUfeTXrRpQbjDKzwOA90DR7Wk
	 5EPnWBGFlRkghjv5HA0wnLewmafkh3MnQ7AWhbKrIeVMSW8B9bk/2znqzlxC4Wze+1QPu
	 iXrdVzn7SsYDfl4GIH59SWCsjwLEqOlX8gnYwrerklerumePwRnp6zRFCFBWJht45Niok
	 +jrFI6JOJihbwu+IF2i1ccTE/N/z52JMgrThCjJdp3YY7eVdr4yG0ez+aKjVaAJxmbJzM
	 EROhzlbpc3nzJ+wT10H+Y8dSB+Ojc7g7cQparfrkqgn4WjTszJqTnY6EdjyFFvuhMXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mhNZwjsU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC8D2606A69C
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 19:24:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mhNZwjsU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61ECD1F000DE;
	Sun, 20 Dec 2026 19:24:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797794648;
	bh=X7qR/XNdguxeLQMVulhZLYhGL58J30ilfZYetIA+UPs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=mhNZwjsUIRXDIqwHA9Xc0MrWGURCWMO3DewQM7dssEwCJocRSroZvgccfofoVTPER
	 DEZi6VPwtlSI5BySGSiBkqWUEVuNMD892mclu0LpjS8l+Q8ONherDzmTp+G37+PQlh
	 fm+EsQigCN7rwLy93x7BDimFSsi9ees8A6OLtN7TWmVfw6oM5YzzA2jxy5bcaKrOWH
	 BwZjMDYrukQv771pXqMHjR39ZGlCR4kq2Gk2tFSRxmJu8oawVKKUw4pe0z3dJm3Arp
	 +vqlI4YAvuM7iqW6zQqIA/liC1LNq6dYeV/oJlVBjIS2KVcyZ4E6BqTehv8DtzSewM
	 GyYsf9Eex+lnQ==
Subject:
 Re: [PATCH net 6/6] net: mctp: serial: add KUnit tests for tx write handling
From: netdev-bot+sashiko@kernel.org
To: ndokutovich@gmail.com
Cc: jk@codeconstruct.com.au, matt@codeconstruct.com.au, netdev@vger.kernel.org,
 kuba@kernel.org
Date: Sun, 20 Dec 2026 19:24:07 +0000
Message-ID: <179779464797.3147.2160127210803560821@kernel.org>
In-Reply-To: <20261216183007.55-7-ndokutovich@gmail.com>
References: <20261216183007.55-7-ndokutovich@gmail.com>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] net: mctp: serial: live netdev TX race with unlocked mock
  state in KUnit tests
- [Low] mock_tty_write() (drivers/net/mctp/mctp-serial.c, line 601) calls
  KUNIT_FAIL() from inside the tty write callback, and that callback…

--

net: mctp: serial: add KUnit tests for tx write handling

This adds mock tty KUnit tests for the mctp-serial transmit state machine.
They cover short, zero and negative tty write results: a partial header
write, a partial escaped byte, a zero-length escape retry with FCS
accounting, and recovery to idle after a write error.

> diff --git a/drivers/net/mctp/mctp-serial.c b/drivers/net/mctp/mctp-serial.c
> index 02a6469205e0a..c3b49f93c1470 100644
> --- a/drivers/net/mctp/mctp-serial.c
> +++ b/drivers/net/mctp/mctp-serial.c

[ ... ]

> +static ssize_t mock_tty_write(struct tty_struct *tty, const u8 *buf, size_t count)
> +{
> +	struct mock_tty *m = container_of(tty, struct mock_tty, tty);
> +	ssize_t ret;
> +
> +	if (m->idx < m->nret)
> +		ret = m->ret[m->idx++];
> +	else
> +		ret = count;
> +
> +	if (ret > (ssize_t)count)
> +		ret = count;
> +	if (ret < 0)
> +		return ret;
> +
> +	if ((size_t)ret > sizeof(m->out) - m->outlen) {
> +		KUNIT_FAIL(m->test, "mock tty output buffer overflow");

[Severity: Low]
Is it safe to call KUNIT_FAIL() from here? mock_tty_write() is reached
through write_chunk() while mctp_serial_tx_work() holds dev->lock with
IRQs disabled:

mctp_serial_tx_work()
    spin_lock_irqsave(&dev->lock, flags);
    ...
    write_chunk()
        dev->tty->ops->write(dev->tty, buf, len);
            mock_tty_write()
                KUNIT_FAIL()

KUNIT_FAIL() goes through kunit_do_failed_assertion() to kunit_fail() in
lib/kunit/test.c. That function does:

    stream = kunit_alloc_string_stream(test, GFP_KERNEL);

The string_stream helpers then make more GFP_KERNEL allocations to
format the message.

With CONFIG_DEBUG_ATOMIC_SLEEP this would give a "sleeping function
called from invalid context" splat. If the allocation enters reclaim,
the task could really sleep with the spinlock held. This branch is only
reached when the state machine under test is broken, for example when
txpos goes past 3 in the header or trailer state and 3 - dev->txpos
wraps around. That is the case where a clean failure report matters
most.

KUnit's own helper in include/kunit/run-in-irq-context.h handles this
by recording a boolean (hardirq_func_reported_failure) in atomic context
and checking it later from task context.

Could the mock set something like m->overflow = true here, return
-ENOSPC, and have the test cases check KUNIT_EXPECT_FALSE(test,
m->overflow) after mctp_serial_tx_work() returns?

> +		return -ENOSPC;
> +	}
> +	memcpy(m->out + m->outlen, buf, ret);
> +	m->outlen += ret;
> +	return ret;
> +}

[ ... ]

> @@ -572,6 +572,295 @@ static void test_next_chunk_len(struct kunit *test)
>  	KUNIT_FAIL_AND_ABORT(test, "Ran out of chunks");
>  }
>  
> +struct mock_tty {
> +	struct tty_struct tty;
> +	struct kunit *test;
> +	ssize_t ret[16];
> +	int nret;
> +	int idx;
> +	u8 out[256];
> +	size_t outlen;
> +};
> +
> +static ssize_t mock_tty_write(struct tty_struct *tty, const u8 *buf, size_t count)
> +{
> +	struct mock_tty *m = container_of(tty, struct mock_tty, tty);
> +	ssize_t ret;
> +
> +	if (m->idx < m->nret)
> +		ret = m->ret[m->idx++];
> +	else
> +		ret = count;
> +
> +	if (ret > (ssize_t)count)
> +		ret = count;
> +	if (ret < 0)
> +		return ret;
> +
> +	if ((size_t)ret > sizeof(m->out) - m->outlen) {
> +		KUNIT_FAIL(m->test, "mock tty output buffer overflow");
> +		return -ENOSPC;
> +	}
> +	memcpy(m->out + m->outlen, buf, ret);
> +	m->outlen += ret;
> +	return ret;
> +}
> +
> +static const struct tty_operations mock_tty_ops = {
> +	.write = mock_tty_write,
> +};
> +
> +static void mock_tty_ndev_release(void *data)
> +{
> +	struct net_device *ndev = data;
> +
> +	unregister_netdev(ndev);
> +}
> +
> +static struct mctp_serial *mock_tty_dev(struct kunit *test,
> +					struct mock_tty **mp)
> +{
> +	struct net_device *ndev;
> +	struct mctp_serial *dev;
> +	struct mock_tty *m;
> +	int rc;
> +
> +	m = kunit_kzalloc(test, sizeof(*m), GFP_KERNEL);
> +	if (!m)
> +		return NULL;
> +	m->test = test;
> +	m->tty.ops = &mock_tty_ops;
> +
> +	ndev = alloc_netdev(sizeof(struct mctp_serial), "mctptest%d",
> +			    NET_NAME_ENUM, mctp_serial_setup);
> +	if (!ndev)
> +		return NULL;
> +
> +	dev = netdev_priv(ndev);
> +	dev->netdev = ndev;
> +	dev->tty = &m->tty;
> +	dev->txstate = STATE_IDLE;
> +	spin_lock_init(&dev->lock);
> +	INIT_WORK(&dev->tx_work, mctp_serial_tx_work);
> +
> +	rc = register_netdev(ndev);
> +	if (rc) {
> +		free_netdev(ndev);
> +		return NULL;
> +	}
> +
> +	rc = kunit_add_action_or_reset(test, mock_tty_ndev_release, ndev);
> +	if (rc)
> +		return NULL;
> +
> +	*mp = m;
> +	return dev;
> +}
> +
> +static void mock_set_frame(struct mctp_serial *dev, const u8 *payload,
> +			   size_t len)
> +{
> +	dev->txstate = STATE_START;
> +	dev->txpos = 0;
> +	dev->txlen = len;
> +	memcpy(dev->txbuf, payload, len);
> +	set_bit(TTY_DO_WRITE_WAKEUP, &dev->tty->flags);
> +	netif_stop_queue(dev->netdev);
> +}
> +
> +static size_t mock_expected(const u8 *payload, size_t len, u8 *out)
> +{
> +	u8 raw[2 + MCTP_SERIAL_MTU];
> +	size_t n = 0;
> +	u16 fcs;
> +
> +	raw[0] = MCTP_SERIAL_VERSION;
> +	raw[1] = len;
> +	memcpy(raw + 2, payload, len);
> +	fcs = crc_ccitt(FCS_INIT, raw, len + 2);
> +
> +	out[n++] = BYTE_FRAME;
> +	out[n++] = raw[0];
> +	out[n++] = raw[1];
> +	for (size_t i = 0; i < len; i++) {
> +		u8 c = payload[i];
> +
> +		if (needs_escape(c)) {
> +			out[n++] = BYTE_ESC;
> +			out[n++] = c & ~0x20;
> +		} else {
> +			out[n++] = c;
> +		}
> +	}
> +	out[n++] = fcs >> 8;
> +	out[n++] = fcs & 0xff;
> +	out[n++] = BYTE_FRAME;
> +	return n;
> +}
> +
> +static void test_tx_partial_header(struct kunit *test)
> +{
> +	const u8 payload[] = { 0x11, 0x22 };
> +	struct mctp_serial *dev;
> +	struct mock_tty *m;
> +	u8 expected[64];
> +	size_t elen;
> +
> +	dev = mock_tty_dev(test, &m);
> +	KUNIT_ASSERT_NOT_NULL(test, dev);
> +	mock_set_frame(dev, payload, sizeof(payload));
> +	m->ret[0] = 1;
> +	m->ret[1] = 2;
> +	m->ret[2] = 2;
> +	m->ret[3] = 3;
> +	m->nret = 4;
> +
> +	mctp_serial_tx_work(&dev->tx_work);
> +	KUNIT_EXPECT_EQ(test, dev->txstate, STATE_HEADER);
> +	KUNIT_EXPECT_EQ(test, dev->txpos, 1);
> +	mctp_serial_tx_work(&dev->tx_work);
> +	KUNIT_EXPECT_EQ(test, dev->txstate, STATE_DATA);
> +	KUNIT_EXPECT_EQ(test, dev->txpos, 0);
> +	mctp_serial_tx_work(&dev->tx_work);
> +	KUNIT_EXPECT_EQ(test, dev->txstate, STATE_TRAILER);
> +	KUNIT_EXPECT_EQ(test, dev->txpos, 0);
> +	mctp_serial_tx_work(&dev->tx_work);
> +	KUNIT_EXPECT_EQ(test, dev->txstate, STATE_IDLE);
> +	KUNIT_EXPECT_FALSE(test, netif_queue_stopped(dev->netdev));
> +
> +	KUNIT_EXPECT_EQ(test, dev->netdev->stats.tx_packets, 1);
> +	KUNIT_EXPECT_EQ(test, dev->netdev->stats.tx_bytes, sizeof(payload));
> +	KUNIT_EXPECT_FALSE(test, test_bit(TTY_DO_WRITE_WAKEUP, &m->tty.flags));
> +	elen = mock_expected(payload, sizeof(payload), expected);
> +	KUNIT_EXPECT_EQ(test, m->outlen, elen);
> +	KUNIT_EXPECT_MEMEQ(test, m->out, expected, elen);
> +}
> +
> +static void test_tx_partial_escape(struct kunit *test)
> +{
> +	const u8 payload[] = { 0x7e, 0x33 };
> +	struct mctp_serial *dev;
> +	struct mock_tty *m;
> +	u8 expected[64];
> +	size_t elen;
> +
> +	dev = mock_tty_dev(test, &m);
> +	KUNIT_ASSERT_NOT_NULL(test, dev);
> +	mock_set_frame(dev, payload, sizeof(payload));
> +	m->ret[0] = 1000;
> +	m->ret[1] = 1;
> +	m->ret[2] = 1;
> +	m->ret[3] = 1000;
> +	m->ret[4] = 1000;
> +	m->nret = 5;
> +
> +	mctp_serial_tx_work(&dev->tx_work);
> +	KUNIT_EXPECT_EQ(test, dev->txstate, STATE_DATA);
> +	mctp_serial_tx_work(&dev->tx_work);
> +	KUNIT_EXPECT_EQ(test, dev->txstate, STATE_ESCAPE);
> +	KUNIT_EXPECT_EQ(test, dev->txpos, 0);
> +	mctp_serial_tx_work(&dev->tx_work);
> +	KUNIT_EXPECT_EQ(test, dev->txstate, STATE_DATA);
> +	KUNIT_EXPECT_EQ(test, dev->txpos, 1);
> +	mctp_serial_tx_work(&dev->tx_work);
> +	KUNIT_EXPECT_EQ(test, dev->txstate, STATE_TRAILER);
> +	mctp_serial_tx_work(&dev->tx_work);
> +	KUNIT_EXPECT_EQ(test, dev->txstate, STATE_IDLE);
> +	KUNIT_EXPECT_FALSE(test, netif_queue_stopped(dev->netdev));
> +
> +	KUNIT_EXPECT_EQ(test, dev->netdev->stats.tx_packets, 1);
> +	elen = mock_expected(payload, sizeof(payload), expected);
> +	KUNIT_EXPECT_EQ(test, m->outlen, elen);
> +	KUNIT_EXPECT_MEMEQ(test, m->out, expected, elen);
> +}
> +
> +static void test_tx_zero_write_escape(struct kunit *test)
> +{
> +	const u8 hdr[] = { MCTP_SERIAL_VERSION, 1 };
> +	const u8 payload[] = { 0x7e };
> +	struct mctp_serial *dev;
> +	struct mock_tty *m;
> +	u8 expected[64];
> +	size_t elen;
> +	u16 hfcs;
> +
> +	dev = mock_tty_dev(test, &m);
> +	KUNIT_ASSERT_NOT_NULL(test, dev);
> +	mock_set_frame(dev, payload, sizeof(payload));
> +	m->ret[0] = 1000;
> +	m->ret[1] = 0;
> +	m->ret[2] = 2;
> +	m->ret[3] = 1000;
> +	m->nret = 4;
> +
> +	mctp_serial_tx_work(&dev->tx_work);
> +	KUNIT_EXPECT_EQ(test, dev->txstate, STATE_DATA);
> +	hfcs = crc_ccitt(FCS_INIT, hdr, sizeof(hdr));
> +	KUNIT_EXPECT_EQ(test, dev->txfcs, hfcs);
> +	mctp_serial_tx_work(&dev->tx_work);
> +	KUNIT_EXPECT_EQ(test, dev->txstate, STATE_DATA);
> +	KUNIT_EXPECT_EQ(test, dev->txpos, 0);
> +	KUNIT_EXPECT_EQ(test, dev->txfcs, hfcs);
> +	mctp_serial_tx_work(&dev->tx_work);
> +	KUNIT_EXPECT_EQ(test, dev->txstate, STATE_TRAILER);
> +	mctp_serial_tx_work(&dev->tx_work);
> +	KUNIT_EXPECT_EQ(test, dev->txstate, STATE_IDLE);
> +	KUNIT_EXPECT_FALSE(test, netif_queue_stopped(dev->netdev));
> +
> +	KUNIT_EXPECT_EQ(test, dev->netdev->stats.tx_packets, 1);
> +	elen = mock_expected(payload, sizeof(payload), expected);
> +	KUNIT_EXPECT_EQ(test, m->outlen, elen);
> +	KUNIT_EXPECT_MEMEQ(test, m->out, expected, elen);
> +}
> +
> +static void test_tx_write_error(struct kunit *test)
> +{
> +	const u8 payload2[] = { 0x66 };
> +	const u8 payload[] = { 0x55 };
> +	struct mctp_serial *dev;
> +	struct mock_tty *m;
> +	u8 expected[64];
> +	size_t elen;
> +	int i;
> +
> +	dev = mock_tty_dev(test, &m);
> +	KUNIT_ASSERT_NOT_NULL(test, dev);
> +	mock_set_frame(dev, payload, sizeof(payload));
> +	m->ret[0] = -EIO;
> +	m->nret = 1;
> +
> +	mctp_serial_tx_work(&dev->tx_work);
> +	KUNIT_EXPECT_EQ(test, dev->txstate, STATE_IDLE);
> +	KUNIT_EXPECT_EQ(test, dev->txlen, 0);
> +	KUNIT_EXPECT_FALSE(test, netif_queue_stopped(dev->netdev));
> +	KUNIT_EXPECT_EQ(test, dev->netdev->stats.tx_errors, 1);
> +	KUNIT_EXPECT_EQ(test, dev->netdev->stats.tx_packets, 0);
> +	KUNIT_EXPECT_FALSE(test, test_bit(TTY_DO_WRITE_WAKEUP, &m->tty.flags));
> +	KUNIT_EXPECT_EQ(test, m->outlen, 0);
> +
> +	/* A wakeup while idle must be ignored. */
> +	mctp_serial_tx_work(&dev->tx_work);
> +	KUNIT_EXPECT_EQ(test, dev->txstate, STATE_IDLE);
> +	KUNIT_EXPECT_EQ(test, dev->netdev->stats.tx_errors, 1);
> +
> +	/* The next frame transmits normally. */
> +	memset(m->out, 0, sizeof(m->out));
> +	m->outlen = 0;
> +	m->idx = 0;
> +	m->nret = 0;
> +	mock_set_frame(dev, payload2, sizeof(payload2));
> +	for (i = 0; i < 3; i++)
> +		mctp_serial_tx_work(&dev->tx_work);
> +
> +	KUNIT_EXPECT_EQ(test, dev->txstate, STATE_IDLE);
> +	KUNIT_EXPECT_FALSE(test, netif_queue_stopped(dev->netdev));
> +	KUNIT_EXPECT_EQ(test, dev->netdev->stats.tx_errors, 1);
> +	KUNIT_EXPECT_EQ(test, dev->netdev->stats.tx_packets, 1);
> +	elen = mock_expected(payload2, sizeof(payload2), expected);
> +	KUNIT_EXPECT_EQ(test, m->outlen, elen);
> +	KUNIT_EXPECT_MEMEQ(test, m->out, expected, elen);
> +}
> +
>  static struct test_chunk_tx chunk_tx_tests[] = {
>  	{
>  		.input_len = 5,

[Severity: Medium]
Is it safe to register a live netdev in init_net with the production
netdev ops here? mock_tty_dev() allocates the device with
mctp_serial_setup(), so mctptest%d gets mctp_serial_netdev_ops with
ndo_start_xmit = mctp_serial_tx. register_netdev() then announces it
through RTM_NEWLINK and a uevent like any other interface.

Something with CAP_NET_ADMIN may bring the interface up while the suite
is running, for example mctpd or a network manager reacting to the new
link. In that case mctp_serial_tx() can be called whenever the tx queue
is awake. That includes the window between register_netdev() and
mock_set_frame(). It also includes the window after
mctp_serial_tx_work() calls netif_wake_queue() on completion, which
test_tx_write_error() follows with a second mock_set_frame().

mctp_serial_tx() would then hit WARN_ON(dev->txstate != STATE_IDLE).
It would overwrite dev->txbuf, dev->txlen, dev->txpos and dev->txstate,
and schedule dev->tx_work on system_wq. That work then runs
concurrently with the direct mctp_serial_tx_work() calls made by the
test. With panic_on_warn, the WARN_ON alone takes the machine down.

On the test side, mock_set_frame() updates txstate, txpos, txlen and
txbuf without dev->lock. It also sets STATE_START before calling
netif_stop_queue(). The test bodies reset m->out, m->outlen, m->idx
and m->nret without any lock, while mock_tty_write() may be running
from the scheduled work.

One bad interleaving looks like this. The scheduled work has reached
STATE_DATA with txpos at 10 for a 68 byte frame. mock_set_frame() then
stores txlen = 2. next_chunk_len() only checks txpos == txlen, so
STATE_DATA never terminates and the work reads dev->txbuf[dev->txpos]
past BUFSIZE. The extra output can also run m->out past 256 bytes and
reach the KUNIT_FAIL() in mock_tty_write().

Could the test device use its own netdev ops with a stub
ndo_start_xmit? I think mctp-usblib-test.c does something along those
lines. Alternatively, is there another way to avoid exposing
mctp_serial_tx() on a registered device?

Separately, it would be good for mock_set_frame() to follow what
mctp_serial_tx() does: stop the queue first, then update the tx state
under dev->lock.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216183007.55-1-ndokutovich%40gmail.com
