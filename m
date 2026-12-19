Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.145.95.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797706153;
	b=Mp0GVkLZax6DajTXyaKbnXbTFNK2o4BZQul21m9TlmzWP9hEP6U8l5rPTkX4G2vJE3NO
	 M6zEMGGq87PMNbIh88qBqLxzg08osPMpTZXpjsmfeqexq3tG76j/b5UCyq0EZRXp9JgfS
	 V/iBs9arK2ceJgBkahnb8sTGB7Tn9VareSnIf6/sxuLuK3nRsU2R+j0JoIaMAFWgUs6i0
	 dxai2hzJpsV17FGtMbTmXr7gOMvba/minYt3MJbaOLNZUfjGUPZVEqvF4swDxBF0mVbKX
	 rcPFR8C8rHQ2N5sWAsEDwh/GFETdSadwvrWY4bpwZSMECUcco0Hvf0DJffVfm7IgQ7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797706153;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Date:X-Clacks-Overhead:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=phLoLY8sG9iulbJN8NMYWFyZ07EfPXrdlIoaUIuqpso=;
	b=U2i/ybTbLIh2Y/8Eu6gGK/ee/UBnMpHy9ONjsLw0GXkBS7jXL7pdnztKOEQq83S7emew
	 zZOmYFmv13t2dy0ZnCSz56jpA14koMCHv4PhUO3mfMDmoKkSt1qFdspRMK8L/dV1Ms3PR
	 OZhwLZHyEiZY1hddZGHf7Tn1+2N63VNq1ly/T5e1bfbcttp22xSnVRid/afYyrIE+mzPk
	 1MrQtI2XtW3TnHbvaA5ISAgBfBU4N8JDybWyf1BTdrqQThZ9+v8GMQnHbipSgwJGQSfaw
	 oR4bioo9xbgHqsZkt5PMF+Vjjyfhhk3qtbIB4xUp5BF7jiiqQU7LNnoRjQ0/r/yybEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=toke.dk;
	spf=pass smtp.mailfrom=toke.dk;
	dkim=pass header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=CLSUxxFI;
	arc=none smtp.remote-ip=45.145.95.4
Received: from mail.toke.dk (mail.toke.dk [45.145.95.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 878E9606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 18:49:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 878E9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=toke.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=toke.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=CLSUxxFI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=toke.dk; s=20161023;
	t=1797706150; bh=a1v+6ePYfHgYSAOJASylA6Wn3n4gviP1GzEEXNW5RSY=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=CLSUxxFIoMfWIC9UByepwXLKdjHHwQdGqX8aZKR1rjgnl9po18nkBxK1srNkttO/Y
	 WD26BNcRHDx+Ql0EPD7V87f3+6i9YNrLi0eScoNnRLS4jk/rCkiBcQvoSZXyEtw6gj
	 HHFL/fF/pTfjc45sxRGSy6SjdG0lHw9KdLaFK1MwSRqnf9ujUMwo/D72jCKuL62mlS
	 xrgoh5UOCABBr7fx6XwWJyRICQ4UoZwZAQqUj+6rocj50l/PR8ylQEOg6owa7QHQAu
	 sxqSAY1vpGImPYs3eKXPEWt2rIWcG8rN2kf+CXhYn5YXKmSk0Wc+lxZEyGHrwF3scJ
	 qogp9glKbHG8Q==
From: Toke =?utf-8?Q?H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
To: Beyonme Devnak <devnakx@gmail.com>, Jamal Hadi Salim <jhs@mojatatu.com>,
 Jiri Pirko <jiri@resnulli.us>, "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
 cake@lists.bufferbloat.net, Beyonme Devnak <devnakx@gmail.com>
Subject: Re: [PATCH net] net/sched: sch_cake: initialize cobalt rec_inv_sqrt
 in cobalt_vars_init()
In-Reply-To: <20261217202748.8783-1-devnakx@gmail.com>
References: <20261217202748.8783-1-devnakx@gmail.com>
Date: Sat, 19 Dec 2026 19:49:09 +0100
X-Clacks-Overhead: GNU Terry Pratchett
Message-ID: <87ecbdayxm.fsf@toke.dk>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Beyonme Devnak <devnakx@gmail.com> writes:

> cobalt_vars_init() clears struct cobalt_vars with memset(), leaving
> vars->rec_inv_sqrt set to 0 instead of inv_sqrt_cache[0] (~0U).
>
> As noted in the comment above cobalt_should_drop(), both entries 0 and 1
> of inv_sqrt_cache[] are ~0U (~1.0 in Q0.32 fixed-point) so that the first
> packet exceeding the sojourn target schedules vars->drop_next at
> now + p->interval via cobalt_control(). However, on a freshly initialized
> flow bucket where cobalt_invsqrt() has never been called,
> vars->rec_inv_sqrt is still 0. As a result:
>
> 1. On the first over-target packet, cobalt_should_drop() sets
>    vars->dropping =3D true, sets vars->count =3D 1, and computes
>    vars->drop_next =3D cobalt_control(now, p->interval, 0) =3D now.
> 2. On the very next over-target packet, next_due evaluates to true
>    immediately (without waiting p->interval), causing a premature
>    drop or ECN mark on transient slow-start bursts.
>
> Once that first premature drop or mark occurs, cobalt_invsqrt() populates
> vars->rec_inv_sqrt from inv_sqrt_cache[], masking the bug for subsequent
> flows hashing to the same bucket.
>
> Initialize vars->rec_inv_sqrt to inv_sqrt_cache[0] in cobalt_vars_init()
> so fresh flow buckets wait a full interval before the first congestion
> signal as intended.
>
> Fixes: 046f6fd5daef ("sched: Add Common Applications Kept Enhanced (cake)=
 qdisc")
> Signed-off-by: Beyonme Devnak <devnakx@gmail.com>

Nice find!

Acked-by: Toke H=C3=B8iland-J=C3=B8rgensen <toke@toke.dk>
