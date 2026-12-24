Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798115223;
	b=EViYVopIIoq/adNqTr8fj3+dLRrz7q//Z4EBWo0N7rfx4XavOCcu2OQbn4tVXRWO+sV9
	 5Moe6htSJ0XdCEX0mV0d3ipMEuO+4LgHkCIL9P6DCtaMwDMG5BxWZnsbfYOKKwubMAUhP
	 pSUbBfzL1r7rFbCN07T//FR8mmxH2XHowQcBlImOWpdZBgrC2sA1mfQ/rZg4ZWZGeGNb2
	 i36ro6WIyjt2tHEv1sidoZfcDpuBzPW4WeB1+6iWkM2WIyYSvbeQ1wIDdzbhIsDcoZl/P
	 rPz/9zBiRwhnV20YjavOLTJHt1M0nRKeXiTkVausdkJ3sgwiKAoHseSP9dJZfNrqUyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798115223;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=3lnpecsprW6zIL21aZ7u038W2kw0UMyVIRcVVswp/dA=;
	b=5FfK5iCX4eNzdbHq3sSGKveUKwu+U/02cx9bOv0kzgPdgjEirioApWeVtsx3DbJzey7n
	 qF6y87ZLeT6+kD+fAQq3rFoQ/ZWt67s2PHWMmVDM7lYu9WpUkWpF3444I04YOvc30ni6j
	 lC87DHxvGctfk5/35ZtWs6vxUpM4oOlZ985xRg+dHPAI3uU+nmTaOaVt4A0+00Wd8Uq0T
	 6T7Zci/QDlWYOYZU35bBBO5xr68lmJ3WhDKViGj9/wYJfk26HOdnrYIFrg6DmrJSaz9gI
	 3MPcTbq6ZaeorvzREQcZQAiCRU9H4WphjIX9VWy2zjyjAsPDfLoUxkdi9+fKE1qrEaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V0lI4x2X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63ADF606A31F
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 12:27:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V0lI4x2X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 031E21F000DA;
	Thu, 24 Dec 2026 12:27:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798115223;
	bh=3lnpecsprW6zIL21aZ7u038W2kw0UMyVIRcVVswp/dA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=V0lI4x2XAhs5XuiDmHymdxlPPtnVa9rQpNgrFGZvQjCtcKcZFW2DsT5/mHeLReDyS
	 XS1Wt/TbXfNOlx9A8NYnuWnxCjoEL9E+8ho83R4WlHudE3C5dONTBD+9aapmjYD4IP
	 jmUMwcbhmGRAjO3MSnY9I16Dl3Chg/hg6ZhYJy3guSbc/BeJ9/w7P2D1w7q77xdvS/
	 EKzDok/WtZDG4qTaGqGEbTAGM6gz+0YemfNehs7TlZhbr+rVxRRSWiug++Tw6X+xOb
	 8dpeniJ7D6fAJXIlX6pyIW+Jhb8QJGNMS5jmQ5iPOt2812ovD1vAtYgqiIdoemYqAT
	 uDonFodz3ls7A==
Subject:
 Re: [PATCH net v2 5/6] net: mctp: serial: recover from tx write errors
From: netdev-bot+sashiko@kernel.org
To: ndokutovich@gmail.com
Cc: jk@codeconstruct.com.au, matt@codeconstruct.com.au, netdev@vger.kernel.org,
 kuba@kernel.org
Date: Thu, 24 Dec 2026 12:27:02 +0000
Message-ID: <179811522259.179043.3597328933325640742@kernel.org>
In-Reply-To: <20261221182600.50250-6-ndokutovich@gmail.com>
References: <20261221182600.50250-6-ndokutovich@gmail.com>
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

- [Medium] The patch now finishes STATE_ERR the same way as STATE_DONE in
  mctp_serial_tx_work() (drivers/net/mctp/mctp-serial.c).

--

net: mctp: serial: recover from tx write errors

This patch makes mctp_serial_tx_work() finish STATE_ERR the same way as
STATE_DONE. It counts tx_errors, clears TTY_DO_WRITE_WAKEUP, resets to
STATE_IDLE and wakes the queue. It also ignores wakeups that arrive in
STATE_IDLE, and moves the set_bit(TTY_DO_WRITE_WAKEUP) call under dev->lock
in mctp_serial_tx().

> diff --git a/drivers/net/mctp/mctp-serial.c b/drivers/net/mctp/mctp-serial.c
> index d084efd59a462..9cc3ff4acabff 100644
> --- a/drivers/net/mctp/mctp-serial.c
> +++ b/drivers/net/mctp/mctp-serial.c
> @@ -216,14 +216,20 @@ static void mctp_serial_tx_work(struct work_struct *work)

[ ... ]

> -	if (dev->txstate == STATE_DONE) {
> -		dev->netdev->stats.tx_packets++;
> -		dev->netdev->stats.tx_bytes += dev->txlen;
> +	if (dev->txstate == STATE_DONE || dev->txstate == STATE_ERR) {
> +		if (dev->txstate == STATE_ERR) {
> +			dev->netdev->stats.tx_errors++;
> +		} else {
> +			dev->netdev->stats.tx_packets++;
> +			dev->netdev->stats.tx_bytes += dev->txlen;
> +		}
>  		dev->txlen = 0;
>  		dev->txpos = 0;
>  		clear_bit(TTY_DO_WRITE_WAKEUP, &dev->tty->flags);

[Severity: Medium]
What happens on the peer when the write fails while the sender is in
STATE_TRAILER?

After this change, the STATE_ERR path resets to STATE_IDLE and calls
netif_wake_queue(). The next mctp_serial_tx() then starts a new frame
(BYTE_FRAME, 0x01, len, ...) right away. Nothing ends or aborts the frame
that was cut short on the wire.

The trailer is sent raw, without escaping:

mctp_serial_tx_work() {
    ...
	case STATE_TRAILER:
		buf[0] = dev->txfcs >> 8;
		buf[1] = dev->txfcs & 0xff;
		buf[2] = BYTE_FRAME;
		txlen = write_chunk(dev, buf + dev->txpos, 3 - dev->txpos);
		if (txlen < 0) {
			dev->txstate = STATE_ERR;
    ...
}

On the receive side, mctp_serial_push() only resyncs on BYTE_FRAME
outside STATE_TRAILER:

	if (c == BYTE_FRAME && dev->rxstate != STATE_TRAILER) {
		dev->rxstate = STATE_HEADER;
		dev->rxpos = 1;
		return;
	}

So the peer stays in the trailer and takes the start of the next frame as
the missing trailer bytes. This can happen after 0, 1 or 2 trailer bytes
were sent, which includes txpos 0 once all payload bytes are out, and
zero-length frames.

In mctp_serial_push_trailer():

  rxpos 0: the new 0x7E becomes FCS-hi and the version byte becomes FCS-lo.
  The length byte then fails the closing-flag check, and the peer goes to
  STATE_ERR.

  rxpos 1: the new 0x7E becomes FCS-lo. The version byte 0x01 then fails
  the closing-flag check, and the peer goes to STATE_ERR.

  rxpos 2: the new opening 0x7E is accepted as the closing flag. The frame
  the sender counted as a tx_error is delivered as a valid packet. The
  version byte then arrives in STATE_IDLE, and the header handling sets
  STATE_ERR.

In each case the first frame sent after recovery appears to be lost at
the receiver. In the rxpos 2 case, the sender's tx_errors and tx_packets
also no longer match what the peer actually received.

The commit message says the queue is woken "so the next frame can be
transmitted", but that frame doesn't seem to arrive intact. The KUnit
test added later in the series, test_rx_delivery_and_truncated_trailer
("A frame truncated in TRAILER keeps the raw-FCS ambiguity", which
expects STATE_ERR), documents this receive behaviour. The tx side isn't
changed anywhere in the series.

Would it make sense for the STATE_ERR recovery to put the line back in a
known state before waking the queue? For example, it could emit a
terminating BYTE_FRAME (or enough bytes to close out the peer's trailer)
before the next frame starts.

>  		dev->txstate = STATE_IDLE;
>  		spin_unlock_irqrestore(&dev->lock, flags);
>
>  		netif_wake_queue(dev->netdev);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261221182600.50250-1-ndokutovich%40gmail.com
