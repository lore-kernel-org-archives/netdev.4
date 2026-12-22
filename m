Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797905647;
	b=cSkyXL9ktODpqb+IA5M8Efasv2j+virEOkShr0cCCuWXDdwux72D7g7LlbOGHbvW0qNv
	 FQHYDW1ADQBEehhQ9l/fTFwTMClhVEqYaVsCje3Iks3sJKeu4uS9/GAjQrYR5C0Dao1sB
	 U7Qu3to5TAdX+NN0kSbQIY/E86sh4SXjN6A/7KyK7IffFMbzjXGCqKJ8edP2jErTog1/4
	 p99FBzQbHtNhZhksPNYJSyTe/dsXpWvfwTPqhmM+dIY81oQePDlSrE/us1da3+wU+oF63
	 rFRCW5Ims16XcCh+8LQW2Mf5IbfRkpBC/tf4ADPi+gs/bDmC/8x1FZpxYXpIcj3HAOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797905647;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=rE2b4u546pBWbfM3QlS3xBFEWJKzUyjqjXnP+xmop94=;
	b=j9LtYWIEogqje7bM9+OXDSR5uyRgHqmsc+LzHE8JwwCAqk+ewrO5DjTP90LnfoCNfcei
	 HedFxTtTE1xqE6WBBloPl7ZEJuXjEKS39hryqTVGKUZXYMb6Sb/Zw778LITcR3dxCrWas
	 gKhzEEqlouFU0/o8IGQQMleFvtdrCpRuf0KSfhRoUNVOLk45WqTcoWEzio/NNUcvWeF4s
	 qfHPp+I7yNkTE4qW5sSwkEZYKhjxGgc7KlVrjuEwZnxqsSHQUA01s6hpMFj5LPmYzF5jU
	 tZqqmMjroxkqpAozGlWMftKUkPOYIQtiERJHoa8LXRbi7sNqnz0RDKg97h8tj5qpIQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b="Jsmo/ueO";
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBF10606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 02:14:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBF10606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=Jsmo/ueO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1797905638;
	bh=rE2b4u546pBWbfM3QlS3xBFEWJKzUyjqjXnP+xmop94=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Jsmo/ueOash/ZCJ90SIcYLLor9ytrITTGypItULMxwVrQ9/tGrYkbfCaT9tH3/ae4
	 oJ7VRmcSxyypbpVWegUZ0XngcNw+mMdTONzdh0bCwqZ3hcDZOS5GbLa2fpF4cKhJYr
	 lN/oo80aSR9QpSObku14bwyFT7UlhuQarjvCfKq1zbjNuDqPO58Hn8vRGWzEt0kZ3v
	 pesSz8kraMKcGn/P0y7AyupNCNmGtRyRUF3g0xaDEElRq6W83QYMJDOeHO+OSmhYHy
	 vGqyG2aRHfwANKGOGF7pFmYVlIAzO7igAHxqIdEcJJWbc+I4mb7RM1dtShyQL9ACt9
	 P/zJrngWYKEeg==
Received: from pecola.lan (unknown [159.196.93.152])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 4E9ED60349;
	Tue, 22 Dec 2026 10:13:58 +0800 (AWST)
Message-ID: <d5236f8d74d715f562825003ae846a132fe07f0a.camel@codeconstruct.com.au>
Subject: Re: [PATCH net v2 2/6] net: mctp: serial: reset rx position when
 starting a frame
From: Jeremy Kerr <jk@codeconstruct.com.au>
To: Nikolai Dokutovich <ndokutovich@gmail.com>, Matt Johnston
	 <matt@codeconstruct.com.au>
Cc: netdev@vger.kernel.org
Date: Tue, 22 Dec 2026 10:13:58 +0800
In-Reply-To: <20261221182600.50250-3-ndokutovich@gmail.com>
References: <20261221182600.50250-1-ndokutovich@gmail.com>
	 <20261221182600.50250-3-ndokutovich@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Nikolai,

> mctp_serial_push_header() and mctp_serial_push_trailer() enter STATE_ERR
> without clearing rxpos when the version byte, the length byte, or the
> closing delimiter is invalid. After STATE_ERR sees a BYTE_FRAME, rxpos
> still holds a stale offset from the aborted frame. Resetting rxpos only
> when STATE_IDLE falls through to STATE_HEADER is not enough: STATE_ERR
> consumes the opening BYTE_FRAME of the next frame and leaves rxpos=3D0, s=
o
> header case 0 rejects the version byte; the next intact frame is dropped.
> Back-to-back BYTE_FRAME delimiters and an unescaped BYTE_FRAME seen in
> STATE_DATA or STATE_ESCAPE have the same problem: the delimiter is
> swallowed as payload.
>=20
> BYTE_FRAME is escaped inside the payload, so an unescaped BYTE_FRAME
> outside STATE_TRAILER is a delimiter; the two FCS bytes in STATE_TRAILER
> are sent raw and may legitimately contain 0x7e.

What about the header length byte?

> Handle BYTE_FRAME once at
> the top of mctp_serial_push(): outside STATE_TRAILER abort the current
> frame and start a new header with rxpos =3D 1; keep STATE_TRAILER in
> mctp_serial_push_trailer() so raw FCS bytes and the closing delimiter are
> handled as before. Repeated delimiters keep rxpos at 1, and an aborted
> frame no longer swallows the opening delimiter of the next one. A frame
> truncated inside STATE_TRAILER is inherently ambiguous with the raw FCS
> format and keeps the existing behavior in mctp_serial_push_trailer().
> Header case 0 now only rejects non-delimiter noise because the top gate
> handles BYTE_FRAME.
>=20
> Add a KUnit regression test for a raw 0x7e FCS byte, an aborted frame
> followed by a new one, and repeated delimiters.
>=20
> Fixes: a0c2ccd9b5ad ("mctp: Add MCTP-over-serial transport binding")
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
> ---
> =C2=A0drivers/net/mctp/mctp-serial.c | 57 ++++++++++++++++++++++++++++++-=
---
> =C2=A01 file changed, 51 insertions(+), 6 deletions(-)
>=20
> diff --git a/drivers/net/mctp/mctp-serial.c b/drivers/net/mctp/mctp-seria=
l.c
> index 0ef28dd3c83b..0cf6acf216be 100644
> --- a/drivers/net/mctp/mctp-serial.c
> +++ b/drivers/net/mctp/mctp-serial.c
> @@ -299,10 +299,7 @@ static void mctp_serial_push_header(struct mctp_seri=
al *dev, u8 c)
> =C2=A0{
> =C2=A0	switch (dev->rxpos) {
> =C2=A0	case 0:
> -		if (c =3D=3D BYTE_FRAME)
> -			dev->rxpos++;
> -		else
> -			dev->rxstate =3D STATE_ERR;
> +		dev->rxstate =3D STATE_ERR;
> =C2=A0		break;
> =C2=A0	case 1:
> =C2=A0		if (c =3D=3D MCTP_SERIAL_VERSION) {
> @@ -351,6 +348,18 @@ static void mctp_serial_push_trailer(struct mctp_ser=
ial *dev, u8 c)
> =C2=A0
> =C2=A0static void mctp_serial_push(struct mctp_serial *dev, u8 c)
> =C2=A0{
> +	/*
> +	 * BYTE_FRAME is escaped inside the payload, so an unescaped
> +	 * BYTE_FRAME outside STATE_TRAILER is a delimiter.=C2=A0 The two FCS
> +	 * bytes in STATE_TRAILER are raw and may legitimately be 0x7e;
> +	 * mctp_serial_push_trailer() handles them and the closing flag.
> +	 */
> +	if (c =3D=3D BYTE_FRAME && dev->rxstate !=3D STATE_TRAILER) {
> +		dev->rxstate =3D STATE_HEADER;
> +		dev->rxpos =3D 1;
> +		return;
> +	}
> +

I'm not a huge fan of having this single state transition separate from
the other state-specific handlers; the fewer exceptional cases, the
better.

If you really want to handle the BYTE_FRAME here (basically: if it's
reducing a lots of repeated handling), then shift the semantics of
rxpos in STATE_HEADER to be be starting from 0, rather than pos =3D=3D 0
being meaningless.


> =C2=A0	switch (dev->rxstate) {
> =C2=A0	case STATE_IDLE:
> =C2=A0		dev->rxstate =3D STATE_HEADER;
> @@ -382,8 +391,6 @@ static void mctp_serial_push(struct mctp_serial *dev,=
 u8 c)
> =C2=A0		break;
> =C2=A0
> =C2=A0	case STATE_ERR:
> -		if (c =3D=3D BYTE_FRAME)
> -			dev->rxstate =3D STATE_IDLE;
> =C2=A0		break;
> =C2=A0
> =C2=A0	default:
> @@ -560,6 +567,43 @@ static void test_next_chunk_len(struct kunit *test)
> =C2=A0	KUNIT_FAIL_AND_ABORT(test, "Ran out of chunks");
> =C2=A0}
> =C2=A0
> +static void test_rx_delimiter_recovery(struct kunit *test)
> +{
> +	static const u8 fcs_delimiter[] =3D {
> +		BYTE_FRAME, MCTP_SERIAL_VERSION, 0x01, 0x44, 0x7e, 0x17
> +	};
> +	static const u8 aborted_next[] =3D {
> +		BYTE_FRAME, 0x42, BYTE_FRAME, MCTP_SERIAL_VERSION
> +	};
> +	static const u8 repeated_flags[] =3D {
> +		BYTE_FRAME, BYTE_FRAME, MCTP_SERIAL_VERSION
> +	};
> +	struct mctp_serial dev;
> +	size_t i;
> +
> +	memset(&dev, 0, sizeof(dev));
> +	dev.rxstate =3D STATE_IDLE;
> +	for (i =3D 0; i < sizeof(fcs_delimiter); i++)
> +		mctp_serial_push(&dev, fcs_delimiter[i]);
> +	KUNIT_EXPECT_EQ(test, dev.rxstate, STATE_TRAILER);
> +	KUNIT_EXPECT_EQ(test, dev.rxpos, 2);
> +	KUNIT_EXPECT_EQ(test, dev.rxfcs_rcvd, 0x7e17);
> +
> +	memset(&dev, 0, sizeof(dev));
> +	dev.rxstate =3D STATE_IDLE;
> +	for (i =3D 0; i < sizeof(aborted_next); i++)
> +		mctp_serial_push(&dev, aborted_next[i]);
> +	KUNIT_EXPECT_EQ(test, dev.rxstate, STATE_HEADER);
> +	KUNIT_EXPECT_EQ(test, dev.rxpos, 2);
> +
> +	memset(&dev, 0, sizeof(dev));
> +	dev.rxstate =3D STATE_IDLE;
> +	for (i =3D 0; i < sizeof(repeated_flags); i++)
> +		mctp_serial_push(&dev, repeated_flags[i]);
> +	KUNIT_EXPECT_EQ(test, dev.rxstate, STATE_HEADER);
> +	KUNIT_EXPECT_EQ(test, dev.rxpos, 2);
> +}
> +

This looks more like three tests.

> =C2=A0static struct test_chunk_tx chunk_tx_tests[] =3D {
> =C2=A0	{
> =C2=A0		.input_len =3D 5,
> @@ -622,6 +666,7 @@ KUNIT_ARRAY_PARAM(chunk_tx, chunk_tx_tests, NULL);
> =C2=A0
> =C2=A0static struct kunit_case mctp_serial_test_cases[] =3D {
> =C2=A0	KUNIT_CASE_PARAM(test_next_chunk_len, chunk_tx_gen_params),
> +	KUNIT_CASE(test_rx_delimiter_recovery),
> =C2=A0	{}
> =C2=A0};
>

Cheers,


Jeremy
