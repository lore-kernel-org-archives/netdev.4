Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798115222;
	b=WeEzcjhBo/p9Oi9wYUSRo54+CEk3qFQEZ7TEFWlZpAmbyq2+WeHTCKroDTa915R1S4Yy
	 Tlq66RwC6XguWdn83nFns3+Sgs9NFN1Nb8KnY5HU8nL1u2SE7xcPkmzo5xrN87j7tFaHI
	 ZPrDYYpf0kIWwaryN8aWBmFCTHYva2jUluEjplvPQzeJOmHLnNGtKx+z/5xtQNQmcvbKT
	 0YAH2oOF64vNzV8Tv48l14VHk4AqhUdm583TemxPc0z67bljsD3bdnID60FK4WzWToebe
	 JTGmMnf1sb2BwNdQtHM1rd0QjQ9CMA7Aq/PUSUD+EiCIhVzSc72Na74t6SfNwwoF9Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798115222;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=msAi/1cfpOZ3UB2WZjiz0rFAHnhNAYCM3HE2XmHfnVA=;
	b=kHDL3c17CkU2eG5v5IT6uWh+C2fLf21niKwF+KC3rJdbW+98Ht4i3VzRIl1IA5VLb4BW
	 fKFZf4KA0DyyWYJzOW0Ct8jYqIvlt0UK/IUBrDSinHTmsel9ZFvMlqsArkV9tmpSvkxwk
	 5oi0K1a2xDzjBe4gvZQWuHS7oNSrXksxPuvHNjuUwBAsAX9HYSmr66b4Mqp4qZeiMjDVf
	 pToRu1BYQxab6wFeEMr4ebSU6NIDkVlPNC35LsUuggJqwNXHTMKhnXdLBuTsCeu8uD6yx
	 XxLl4VCEBp9JvOcxDz9Zw6ZsLdLgY4N48qwLay5JEWllg3VtOY2HKuv7LYamfgsDUBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bQynmEQG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D70C3606A320
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 12:27:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bQynmEQG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CE981F000DA;
	Thu, 24 Dec 2026 12:27:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798115222;
	bh=msAi/1cfpOZ3UB2WZjiz0rFAHnhNAYCM3HE2XmHfnVA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=bQynmEQGU3Dk35m7q0hDJDKdXpFYSJjZmX1LOiGUyMX93DUhXZ58RC18NZ6ihM867
	 UVTu9vkXFUbep8k6s2S0YT3axi9mdqf6+2k2WA+0rgc9yM44O2/FOIpUzpkxr8ORkj
	 +0lgT+5Eog0A8RbXwlku5ymCTcT6mZAg5nUQ3eUt9oH8AY1EV8uV98k3AiNx1igWiP
	 +EHXGzybrRRGx0jovrSWoFMO4zA27I7tzc9LpndrTnvDarJO+bKFpemkfXPAL2K6RP
	 ivbN86P+LKE+DKGggMO/wiW3ff8Ku5PUts/JsjgPqaRUjupgyYH4hpkDeGeKtDiowp
	 m5nOHPo0S8udQ==
Subject: Re: [PATCH net v2 2/6] net: mctp: serial: reset rx position when
 starting a frame
From: netdev-bot+sashiko@kernel.org
To: ndokutovich@gmail.com
Cc: jk@codeconstruct.com.au, matt@codeconstruct.com.au, netdev@vger.kernel.org,
 kuba@kernel.org
Date: Thu, 24 Dec 2026 12:27:01 +0000
Message-ID: <179811522174.179043.7253031970662839507@kernel.org>
In-Reply-To: <20261221182600.50250-3-ndokutovich@gmail.com>
References: <20261221182600.50250-3-ndokutovich@gmail.com>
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

- [Medium] The `aborted_next` case in the new test
  test_rx_delimiter_recovery() is described in the commit message as a…
- [Low] The commit message understates how bad the original bug is.

--

net: mctp: serial: reset rx position when starting a frame

This commit moves BYTE_FRAME handling to the top of mctp_serial_push().
Any unescaped 0x7e outside STATE_TRAILER now aborts the current frame and
restarts header parsing with rxpos = 1. It also drops the BYTE_FRAME
handling from STATE_ERR and header case 0, and adds a KUnit test for a raw
0x7e FCS byte, an aborted frame and repeated delimiters.

> mctp_serial_push_header() and mctp_serial_push_trailer() enter STATE_ERR
> without clearing rxpos when the version byte, the length byte, or the
> closing delimiter is invalid. After STATE_ERR sees a BYTE_FRAME, rxpos
> still holds a stale offset from the aborted frame. Resetting rxpos only
> when STATE_IDLE falls through to STATE_HEADER is not enough: STATE_ERR
> consumes the opening BYTE_FRAME of the next frame and leaves rxpos=0, so
> header case 0 rejects the version byte; the next intact frame is dropped.

[Severity: Low]
Could the commit message describe the impact of the original bug more
fully? The only concrete consequence it gives ("the next intact frame is
dropped") describes the rejected alternative fix, not the baseline code.

On the baseline code, one bad version, length or closing-flag byte seems
to make the receiver drop almost every later frame. This happens whenever
the peer sends its own opening and closing BYTE_FRAME for each frame, which
is what mctp_serial_tx_work() does:

  bad version byte: push_header() case 1 -> STATE_ERR, rxpos stays 1
  bad length byte or trailer flag: STATE_ERR, rxpos stays 2
  closing 0x7e: STATE_ERR -> STATE_IDLE, rxpos unchanged
  next opening 0x7e: STATE_IDLE -> STATE_HEADER -> push_header()
    case 1: 0x7e != MCTP_SERIAL_VERSION -> STATE_ERR
    case 2: 0x7e > MCTP_SERIAL_FRAME_MTU -> STATE_ERR
  the same thing repeats for every later frame

rxpos is only reset after a successful header case 2 or a successful
trailer, and this loop never reaches either one. mctp_serial_open() only
sets rxstate.

The parser can sometimes resync by chance when a raw FCS byte happens to
be 0x7e. Otherwise rx stays stuck until the ldisc is re-attached.

Would it help stable backporters if the message said that the original bug
drops nearly all later frames after a single framing error?

> diff --git a/drivers/net/mctp/mctp-serial.c b/drivers/net/mctp/mctp-serial.c
> index 0ef28dd3c83b6..0cf6acf216bef 100644
> --- a/drivers/net/mctp/mctp-serial.c
> +++ b/drivers/net/mctp/mctp-serial.c

[ ... ]

> @@ -560,6 +567,43 @@ static void test_next_chunk_len(struct kunit *test)
>  	KUNIT_FAIL_AND_ABORT(test, "Ran out of chunks");
>  }
>  
> +static void test_rx_delimiter_recovery(struct kunit *test)
> +{
> +	static const u8 fcs_delimiter[] = {
> +		BYTE_FRAME, MCTP_SERIAL_VERSION, 0x01, 0x44, 0x7e, 0x17
> +	};
> +	static const u8 aborted_next[] = {
> +		BYTE_FRAME, 0x42, BYTE_FRAME, MCTP_SERIAL_VERSION
> +	};

[ ... ]

> +	memset(&dev, 0, sizeof(dev));
> +	dev.rxstate = STATE_IDLE;
> +	for (i = 0; i < sizeof(aborted_next); i++)
> +		mctp_serial_push(&dev, aborted_next[i]);
> +	KUNIT_EXPECT_EQ(test, dev.rxstate, STATE_HEADER);
> +	KUNIT_EXPECT_EQ(test, dev.rxpos, 2);

[Severity: Medium]
Does the aborted_next case also pass on the unpatched code? Here is
{0x7e, 0x42, 0x7e, 0x01} traced through the baseline mctp_serial_push():

  0x7e: STATE_IDLE -> STATE_HEADER, case 0, rxpos = 1
  0x42: case 1 rejects it, STATE_ERR, rxpos stays 1
  0x7e: STATE_ERR -> STATE_IDLE
  0x01: STATE_IDLE -> STATE_HEADER, case 1 accepts the version byte
        using the stale rxpos = 1, so rxpos = 2

The baseline ends in STATE_HEADER with rxpos == 2, which is exactly what
this test expects. An abort at the version byte happens to leave rxpos at
the value the next frame needs, so this vector doesn't seem to exercise the
stale rxpos bug.

Would vectors like these tell the fix apart from the original code?

  abort at the length byte: {0x7e, 0x01, 0xff, 0x7e, 0x01}
    the baseline ends in STATE_DATA with rxlen = 1; the patched code
    ends in STATE_HEADER with rxpos = 2

  separate closing and opening flags after an abort:
  {0x7e, 0x42, 0x7e, 0x7e, 0x01}
    the baseline ends in STATE_ERR

  an unescaped BYTE_FRAME in STATE_DATA or STATE_ESCAPE, which the
  commit message also says is fixed

Of the three sub-cases, only repeated_flags fails on the baseline.
fcs_delimiter passes on both versions and only covers the STATE_TRAILER
exemption.

Later in the series, "net: mctp: serial: add KUnit tests for rx/tx
handling" adds test_rx_delivery_and_truncated_trailer(), but it doesn't
add any of these vectors. So at the end of the series, the new delimiter
check in mctp_serial_push() still has no tests for these paths.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261221182600.50250-1-ndokutovich%40gmail.com
