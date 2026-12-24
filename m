Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798115224;
	b=ODgeSYfkugDHmgfnGcF8Sp2X97bRz8tTJvypuE+/jPrifwvMMdis7OyDhpHM8f6Dsdr+
	 6i3PwUNJ19yCHIG9XOyHovMmtnk5yNaFD096MOBK0i5CrcyxbynbbXAF43NOTtXKre+0S
	 6LOT4rjsbsAaP5HDefNDk08LRGXJqoXkzsNcEipQ0Bq0xj5yFucGIOAG1M4P20/QoqDy+
	 0uJYvSAtCnhJNld2p1PrLkp7n4/Ci5URY+VAnKA+0ITpORF9SIYHUjReRquTjXUDx/+qo
	 /t0i/u2M0xL5InrMWzABaEd+k10BE+waoa+0KeJ7ZH0Z0oEbxXhaGLeJIJ0UWT9+YWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798115224;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=cB7TXoPZOSvxKt0BC5Lk8sF2HJezDAAYQocksm+UMss=;
	b=aposxr4bo68U+8l0p/LJAKc8Z5Eb02+cLrZy3iiUd1c1TxhQDH18jUNeQkJbB0ihfazH
	 +Bpj3JM/l/0iaxeRKRJ7j36wWC5+HmSlAvEN9zPX4ctaV+C+m1HXmUBW+BETs91ibNxFm
	 ++NK/JDQfCu0axeEkmGoGTJoYwQGFXlMZSg0oP1/CO95KavWUugzbYw7+DSBMuuhqi3Zr
	 ouSL1g35fq+Q1YlG7k8PcOz1g/i/UEFV8DFfYiTWDrwJfKL4xDHJDuA9kGlvhrWiIfFEM
	 CRe/6oQkwigPBwvGOfq4Zu1Y2NC4oGHhpWlojx+oAtManqD7oqRk4rj69nRkYyaYahg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dT6c0OlD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C086606A33E
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 12:27:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dT6c0OlD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1A2E1F000DB;
	Thu, 24 Dec 2026 12:27:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798115224;
	bh=cB7TXoPZOSvxKt0BC5Lk8sF2HJezDAAYQocksm+UMss=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=dT6c0OlDl8bHVcjdGBdzpQRxU5D33jkvjZqvEB6GA9zMlUzyEdt2qEhJmd8nMAOVb
	 Am3TyxcrFfAGJcyFg+3cPOOXSeDVymEJX6XZlIE+nF7mFh94yo/psdDZAZgNhS8jOl
	 Nj/pt/RB1kPC4Z3RpfkxWgMAMn2O5mXmzRj8OgtAKJcdEhnW/y/eNHVC1KJjcRuQ2s
	 OESFFqXBFlQ0yuI3VX4DP72gWcZ6rS0EqQw4j9LKBfZs5USQSZcDGIfYLGKlz+OLv6
	 uGtENm4R5MDcxf+6p+lCJYm3NRdGjGBdEwXxCcSaa7Unb5BMY75eSzTHyJga7TqR6Q
	 2M7z9Y+iTKczQ==
Subject:
 Re: [PATCH net v2 6/6] net: mctp: serial: add KUnit tests for rx/tx handling
From: netdev-bot+sashiko@kernel.org
To: ndokutovich@gmail.com
Cc: jk@codeconstruct.com.au, matt@codeconstruct.com.au, netdev@vger.kernel.org,
 kuba@kernel.org
Date: Thu, 24 Dec 2026 12:27:03 +0000
Message-ID: <179811522342.179043.6228249723526827498@kernel.org>
In-Reply-To: <20261221182600.50250-7-ndokutovich@gmail.com>
References: <20261221182600.50250-7-ndokutovich@gmail.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] mock_set_frame() (drivers/net/mctp/mctp-serial.c:714-727) stands
  in for mctp_serial_tx() in the new TX tests, but it orders things…
- [Low] test_rx_delivery_and_truncated_trailer() (drivers/net/mctp/mctp-
  serial.c:927-954) is described as an "RX delivery test", but it cannot…

Pre-existing issues:
- [Low] The comment on struct mctp_serial::lock (drivers/net/mctp/mctp-
  serial.c:60) says "protects our rx & tx state machines; held during…

--

net: mctp: serial: add KUnit tests for rx/tx handling

This commit adds mock tty KUnit tests for the mctp-serial transmit state
machine. They cover short, zero and negative tty write results. It also
adds an RX test for a valid frame whose raw FCS contains 0x7e, plus a test
for the truncated-trailer boundary case.

> diff --git a/drivers/net/mctp/mctp-serial.c b/drivers/net/mctp/mctp-serial.c
> index 9cc3ff4acabff..78cca968365bf 100644
> --- a/drivers/net/mctp/mctp-serial.c
> +++ b/drivers/net/mctp/mctp-serial.c

[ ... ]

> +static void mock_set_frame(struct mctp_serial *dev, const u8 *payload,
> +			   size_t len)
> +{
> +	unsigned long flags;
> +
> +	netif_stop_queue(dev->netdev);
> +	spin_lock_irqsave(&dev->lock, flags);
> +	dev->txstate = STATE_START;
> +	dev->txpos = 0;
> +	dev->txlen = len;
> +	memcpy(dev->txbuf, payload, len);
> +	spin_unlock_irqrestore(&dev->lock, flags);
> +	set_bit(TTY_DO_WRITE_WAKEUP, &dev->tty->flags);
> +}

[Severity: Low]
This isn't a bug, but mock_set_frame() does these steps in a different
order from mctp_serial_tx(), the producer it stands in for. After this
series, mctp_serial_tx() does:

	spin_lock_irqsave(&dev->lock, flags);
	netif_stop_queue(dev->netdev);
	...
	dev->txstate = STATE_START;
	set_bit(TTY_DO_WRITE_WAKEUP, &dev->tty->flags);
	spin_unlock_irqrestore(&dev->lock, flags);

mock_set_frame() calls netif_stop_queue() before it takes dev->lock. It
also calls set_bit(TTY_DO_WRITE_WAKEUP) after it drops the lock. The
earlier patch in this series ("net: mctp: serial: recover from tx write
errors") removed that same set_bit-after-unlock ordering from
mctp_serial_tx().

None of the new tests call mctp_serial_tx(), so three parts of it are
untested:

- the set_bit() under the lock
- the skb->len > MCTP_SERIAL_MTU drop path
- the WARN_ON(dev->txstate != STATE_IDLE) check

Moving the set_bit() back outside the lock in mctp_serial_tx() would not
make any of these tests fail.

The commit message explains that the stub netdev ops are deliberate, and
the tests are single threaded, so the mock's ordering can't race with
anything here. Could mock_set_frame() use the same ordering as
mctp_serial_tx()? Alternatively, could a test call mctp_serial_tx()
directly so the producer side is covered too?

[ ... ]

> +static void test_rx_delivery_and_truncated_trailer(struct kunit *test)
> +{

[ ... ]

> +	dev = mock_tty_dev(test, &m);
> +	KUNIT_ASSERT_NOT_NULL(test, dev);
> +	for (i = 0; i < sizeof(fcs_delimiter); i++)
> +		mctp_serial_push(dev, fcs_delimiter[i]);

[Severity: Low]
This is a pre-existing issue, but the comment on the lock in struct
mctp_serial doesn't match the RX path that this test drives:

	/* protects our rx & tx state machines; held during both paths */
	spinlock_t		lock;

The RX path never takes dev->lock. mctp_serial_tty_receive_buf() loops
over mctp_serial_push(). None of mctp_serial_push(),
mctp_serial_push_header(), mctp_serial_push_trailer() or mctp_serial_rx()
take the lock while they update rxstate, rxpos, rxfcs, rxbuf and the rx
stats.

The new test calls mctp_serial_push() without the lock, which matches the
code but not the comment. Should the comment be updated to say the lock
only covers the TX state?

> +	KUNIT_EXPECT_EQ(test, dev->rxstate, STATE_IDLE);
> +	KUNIT_EXPECT_EQ(test, dev->netdev->stats.rx_packets, 1);
> +	KUNIT_EXPECT_EQ(test, dev->netdev->stats.rx_bytes, 1);

[Severity: Low]
The commit message calls this "an RX delivery test". Can these checks
tell a delivered frame from a dropped one?

mock_tty_dev() registers the netdev but never opens it, so netif_running()
is false. The frame passes the FCS check, and mctp_serial_rx() calls
netif_rx(), which reaches:

net/core/dev.c:enqueue_to_backlog() {
    ...
		if (unlikely(!netif_running(skb->dev))) {
			backlog_unlock_irq_restore(sd, flags);
			goto bad_dev;
		}
    ...
}

That path frees the skb with SKB_DROP_REASON_DEV_READY. mctp_serial_rx()
ignores what netif_rx() returns and increments the counters anyway:

	netif_rx(skb);
	dev->netdev->stats.rx_packets++;
	dev->netdev->stats.rx_bytes += dev->rxlen;

So the rx_packets and rx_bytes checks pass even though the core drops the
packet. They would also pass if the skb were built wrongly (protocol,
network header or payload copy).

The test also calls mctp_serial_push() directly. That skips the
netif_running() check in mctp_serial_tty_receive_buf(), which every
production caller goes through.

Could the commit message say this test checks that the raw 0x7e FCS byte
is accepted, rather than that the frame is delivered? Or could the test
bring the device up and check the skb that actually reaches the stack?

> +
> +	/* A frame truncated in TRAILER keeps the raw-FCS ambiguity. */
> +	for (i = 0; i < sizeof(truncated_trailer); i++)
> +		mctp_serial_push(&truncated, truncated_trailer[i]);
> +	KUNIT_EXPECT_EQ(test, truncated.rxstate, STATE_ERR);
> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261221182600.50250-1-ndokutovich%40gmail.com
