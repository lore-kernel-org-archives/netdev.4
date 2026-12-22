Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797906151;
	b=uNnvo4MczZ7dO4vUqVqVDQBMboXknYxQg+aTEKSK/NQjVvaSuDueGivOns9FDyB7MKmu
	 /IC9qAjBNuzakBsjQ6mdmO8hlsszc2a99ooCQlyHanzkZeH7cyv3/OvVeEtJofQcCjxwJ
	 dhqEp/zmqt3ZJat0mWJTswpD99QwpOi/37gmTiiQ8dKcvlfWRoN3gZKXYbKEM9J7rttdY
	 ZVW5CGucQioYtEyry9kdfbK2PntXD3IZ8YVlL0n4oqzg2XhHpKlRolo062DGQXGgajATW
	 VzMbR5otG7/8RdAE8yKv0RLYMpI1r1ZgERE0qyqZ1PjffyMo+9KN8qDM0tWhm4wKcIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797906151;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=HzS3ZZEtWnhqAGLAyqZKa1dsv7y6SpFOWozi1xGwnOI=;
	b=DrMtVfmcgVkw/+hMowR/ib4lYPp7L0Ccp5PrSo6LhQLT3D0AdvcDJhineCFOH25SeABq
	 j9VE91m9gKnvTv0js8QMM+HCK5I2TeDDnkcYNhRVWQzEi1SC9bsR0pf7fNBrO15NJM0uq
	 RlbPbzvY/VKrsDIFQaP2ZBGaU76C+i2AS6opySEBs8SKqdEGcRLIOikSPOAzNR02e2YCa
	 W5gbweDG2Hh5tFFJXBr9X9opsgFQXur0H82ElhIWb8i2U4tyKR0GaYKcODTQTBb26HbIr
	 dxWaiUSxJFamXTSTnL1oo0r6ZDpD1RjhqxfQ+IzO4A0HddE6PAlpynXYIVPEbPpVy/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=Q+H3tyTv;
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EDF5606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 02:22:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EDF5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=Q+H3tyTv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1797906149;
	bh=HzS3ZZEtWnhqAGLAyqZKa1dsv7y6SpFOWozi1xGwnOI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Q+H3tyTvWwhzi9cxFDtDqHyjJ6V5t9PbZjfVtQlmp6oQtvD3X2QKM5/xLlZMBpji+
	 CCx+ZHpjkHtCYHB55dropTE931aI5KaiTUH79gSCyHfetN7IoePhDNz3BxQkyGZU2z
	 6aDira6/EaBG+V5As6Qu+AQMoVL66jrVnPtDvqh1qNE9Uv6RMzXiFwc3Jx9WO0AJs7
	 eCIV1cBX9nJdep0oVuK26B9x89wKUJTYo6RIecPvf0je+mG7ffl6D7NDeQiknYzHn9
	 XNvQmuJo8vaqF4Z1jp65NdOD7OORNVgXm+VWE0U2asOgGZEkOgwZFoWjBDLtnIeqkt
	 fCCZUAqk231xw==
Received: from pecola.lan (unknown [159.196.93.152])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 184BE60349;
	Tue, 22 Dec 2026 10:22:29 +0800 (AWST)
Message-ID: <73d1e15cf12171af12b2a1e651210662b52ce527.camel@codeconstruct.com.au>
Subject: Re: [PATCH net v2 0/6] net: mctp: serial: fix RX/TX state handling
 and KUnit sentinel
From: Jeremy Kerr <jk@codeconstruct.com.au>
To: Nikolai Dokutovich <ndokutovich@gmail.com>, Matt Johnston
	 <matt@codeconstruct.com.au>
Cc: netdev@vger.kernel.org
Date: Tue, 22 Dec 2026 10:22:29 +0800
In-Reply-To: <20261221182600.50250-1-ndokutovich@gmail.com>
References: <20261221182600.50250-1-ndokutovich@gmail.com>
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

> Changes in v2 (Sashiko review of v1):
> - Patch 2: handle unescaped BYTE_FRAME as a delimiter outside
> =C2=A0 STATE_TRAILER instead of resetting rxpos only in STATE_IDLE; fixes
> =C2=A0 swallowing the next frame's opening flag and repeated delimiter
> =C2=A0 mis-sync while preserving raw 0x7e bytes in the FCS.=C2=A0 Add a K=
Unit test
> =C2=A0 for a raw 0x7e FCS byte, aborted-frame recovery and repeated delim=
iters.
> =C2=A0 STATE_TRAILER raw-FCS bytes are preserved; a truncated trailer rem=
ains
> =C2=A0 ambiguous by format design (covered by a boundary test).
> - Patch 5: reword commit message to describe the permanent TX queue stall
> =C2=A0 (the WARN_ON path was not reachable), and set TTY_DO_WRITE_WAKEUP =
under
> =C2=A0 dev->lock while publishing STATE_START in mctp_serial_tx() to clos=
e the
> =C2=A0 pending-work wakeup-bit race.
> - Patch 6: use stub netdev ops for the KUnit test device, stop the queue
> =C2=A0 before updating state under dev->lock, record a mock overflow flag
> =C2=A0 instead of calling KUNIT_FAIL() in atomic context, and add RX deli=
very
> =C2=A0 plus truncated-trailer boundary tests.

Nothing major, but it's a little easier to review if you include these
notes in the individual patches. Just an overview here is good.

If patches 1, 3 and 4 have not changed, then please preserve the
Reviewed-by (or other) tags.

Cheers,


Jeremy
