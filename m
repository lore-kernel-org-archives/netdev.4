Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797794647;
	b=GK9x72oaSc4dxXaiUmHLBFnpD9oo46SIHkZKqJcbSDk+k6eyafoxNnoQ1u30rjTVoAYB
	 rcYrLuwGGEW7WkA31wSpx1cun5Iavh5VyzeqFBkDW4/wdUWWUz5G+28GP9zP7hWl9KRSL
	 qC7W8Q6Q2MQZH9fQlubRa1is/Aa3uho9BQLtU55XQCGGHfv8ea6vRjp5eI0vHj3qJrAUo
	 QgejaorIjUJOp4YJT2TknB4u0xRo0T+rtOZHTlzMQ5RkBZA2s5thbbIf379yN7EtdUd2E
	 9dgSTytXTELQpZPoINkhFgSglvBpCz0yZkUz1g/TkaCg835n717gkPvPhNQ6CAUmhNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797794647;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=kEx1D6syM4sh1OmF7LAQEmD4iqUoG/2RYdrSu6XB1U0=;
	b=V6NKUAdF8t9adm7ItqegHyHEzGc02wGEitJ4MExyinCoG7tDOy5DQwZouDsn/Eg4U0uf
	 sTvTYpmSm1ZwZ9jhmmuqgEZAaa9whpPlDgK7r2FhkjAcQ/YOmK27uvjmPjaWaTnH/qI99
	 o0A0+PAC9Wj+iXGnRpiqVy9zhjtJ6A8b+lwuO3YGHOIvQ8lZbx/cvpRpjuUhTD3r9jO+I
	 KgvbH8zkD3WYMuk4Rty2PHiWgdLDtSuW7PDGqvwg6rloKkRoeUPcx3JsEJPiDKkqh+liE
	 dn6LhSEk5UH13SYd+v6VbnBO66tJKzs47xdYuMR1CKi5yYT//DORkFYJElBUdQk4mZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VSrqYzWx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51B28606A33A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 19:24:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VSrqYzWx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B60431F000D9;
	Sun, 20 Dec 2026 19:24:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797794647;
	bh=kEx1D6syM4sh1OmF7LAQEmD4iqUoG/2RYdrSu6XB1U0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=VSrqYzWxKcYhBGqaByCcuW5RPI1hzXt9G7ia9R6oISW5G4M7GG4b148u7V9vjXX1w
	 l3fnyS2vnIY3U1+Xxrpqo/bzc66VsL4+hX9Q+ezJ9OHrK6IMYm/3mGMGwUcB+Iqtzr
	 6ryhtDwSwi3Pf2Iq9FyyME9ORdHg5ZHUpGxv3Uyglzq6+1I4VmOMPavtfAKa4uHfDb
	 HddWv5tSlLhhhu6hzOTE6tfrtZozqH8S9tU0/0rmDYKBfjcs4Iv+GVAM6p2JParGSz
	 VStpVS0215i2jIrgGGu3tb8RJvHdAGk9/UUPk2xtdqkZOPvdjb+u34m/+xwHNgdvve
	 bR/9C2QLgYhvQ==
Subject: Re: [PATCH net 2/6] net: mctp: serial: reset rx position when
 starting a frame
From: netdev-bot+sashiko@kernel.org
To: ndokutovich@gmail.com
Cc: jk@codeconstruct.com.au, matt@codeconstruct.com.au, netdev@vger.kernel.org,
 kuba@kernel.org
Date: Sun, 20 Dec 2026 19:24:06 +0000
Message-ID: <179779464632.3147.6791466950903287233@kernel.org>
In-Reply-To: <20261216183007.55-3-ndokutovich@gmail.com>
References: <20261216183007.55-3-ndokutovich@gmail.com>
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

- [Medium] The new unconditional `dev->rxpos = 0` in the STATE_IDLE case
  of mctp_serial_push() (drivers/net/mctp/mctp-serial.c:356) ends the…

--

net: mctp: serial: reset rx position when starting a frame

This patch resets rxpos to 0 in mctp_serial_push() when the RX state
machine moves from STATE_IDLE to STATE_HEADER. Previously, an aborted
frame could leave a stale rxpos behind, so every following frame was
dropped.

> diff --git a/drivers/net/mctp/mctp-serial.c b/drivers/net/mctp/mctp-serial.c
> index 0ef28dd3c83b6..6b6a2bda37606 100644
> --- a/drivers/net/mctp/mctp-serial.c
> +++ b/drivers/net/mctp/mctp-serial.c
> @@ -353,6 +353,7 @@ static void mctp_serial_push(struct mctp_serial *dev, u8 c)
>  {
>  	switch (dev->rxstate) {
>  	case STATE_IDLE:
> +		dev->rxpos = 0;
>  		dev->rxstate = STATE_HEADER;
>  		fallthrough;

[Severity: Medium]
This ends the permanent drop loop. Can an aborted frame still cost the
next, intact frame, though?

In STATE_ERR, mctp_serial_push() goes back to idle on any 0x7e:

	case STATE_ERR:
		if (c == BYTE_FRAME)
			dev->rxstate = STATE_IDLE;
		break;

That 0x7e may be the opening flag of the next frame, but the parser does
not record that. With the new reset, the next byte has to be another 0x7e
to pass mctp_serial_push_header() case 0:

	case 0:
		if (c == BYTE_FRAME)
			dev->rxpos++;
		else
			dev->rxstate = STATE_ERR;

Take the stream "7e XX 7e 01 len <data> fcs fcs 7e". Frame A is cut short
after its opening flag and one bad byte, and frame B follows directly:

  7e  -> rxpos = 1
  XX  -> fails the version check in header case 1, STATE_ERR
  7e  -> B's opening flag, STATE_ERR -> STATE_IDLE
  01  -> rxpos reset to 0, fails header case 0, STATE_ERR
  ... all of B is discarded until its closing 7e

Before this patch, the stale rxpos of 1 let B's 0x01 pass the version
check, so B was received. Is this pattern now a regression compared to
the old behaviour?

Back-to-back flags ("7e 7e 01 ...") hit the same problem. Header case 1
rejects a repeated 0x7e instead of treating it as the start flag:

	case 1:
		if (c == MCTP_SERIAL_VERSION) {
			dev->rxpos++;
			dev->rxfcs = crc_ccitt_byte(FCS_INIT, c);
		} else {
			dev->rxstate = STATE_ERR;
		}

There is a related case this patch does not address. STATE_DATA and
STATE_ESCAPE, and trailer positions 0 and 1 in
mctp_serial_push_trailer(), accept an unescaped 0x7e as payload or FCS:

		} else {
			dev->rxfcs = crc_ccitt_byte(dev->rxfcs, c);
			dev->rxbuf[dev->rxpos] = c;
			dev->rxpos++;

DSP0253 and the driver's TX path (needs_escape()) both escape 0x7e
inside a frame, so an unescaped 0x7e is always a delimiter. Suppose frame
A declares len=N but loses k bytes, for example to a UART overrun. A's
closing flag and B's opening flag are then read as A's data or FCS. The
trailer then fails, or B's 0x01 lands in header case 0, and the intact
frame B is dropped. The STATE_ERR path increments no counter, so these
drops are silent.

The commit message says:

  Reset rxpos when starting a new header from STATE_IDLE, so an aborted
  frame cannot leave a stale position behind for the next one.

A flag that was consumed or swallowed is stale state of the same kind,
and it can still drop the next fully delimited frame.

Would it be more robust to handle any unescaped 0x7e directly, instead
of resetting unconditionally in STATE_IDLE? That would cover 0x7e seen
in STATE_ERR, STATE_DATA, STATE_ESCAPE, or trailer positions 0 and 1.
The parser would abort the current frame and enter STATE_HEADER with
rxpos = 1. Header case 1 would accept a repeated 0x7e and stay at
rxpos = 1.

A related limitation, already documented in the code: the per-byte
TTY_OVERRUN, TTY_FRAME and TTY_PARITY flags are ignored in
mctp_serial_tty_receive_buf():

	/* we don't (currently) use the flag bytes, just data. */
	for (i = 0; i < len; i++)
		mctp_serial_push(dev, c[i]);

Using these flags would let the driver abort damaged frames early,
instead of waiting for the length or FCS checks.

The later patches in this series only touch the TX path and the TX KUnit
tests, so this RX parser behaviour stays as it is at the end of the
series.

>  	case STATE_HEADER:

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216183007.55-1-ndokutovich%40gmail.com
