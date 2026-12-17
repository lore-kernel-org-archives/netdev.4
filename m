Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542312;
	b=W/Fd81lCzLe6bps37nX/uaO99nPfcnJgRdouRnJFwlV9kKg+kfLp4YlVkPMBjR1mLPHh
	 eQaoZ/5EZ/8wCVy6qXtkTt9QxSXvHhALVogGLeUUVOXNZwBGYViDVjZLpTg2xibZaPQiO
	 0qgwy6VW4c+1eJ9x6GYzYe9vAkUEgw7hdibhm9tFQW/4rl/vxoPIW9LkW8F63LrloJqxQ
	 hZ7Rtbd9eDtnEbSrnjgn+q0X3Z/OYTss4QsYsWI57fPia05N3XomAr0FInIJFnDXZQxjH
	 /I3nfWnRYIrrzEgzrEyFw10WnnWm+afW9z/uFGkl81SYpEFbWJ8JftXM14a3Xqc6fLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=6apRJmRzPuDYIEoGp+TGOoJw/v2PR32GMyWi7NjuUjw=;
	b=c9SLORzdYKm4T4naPNs3rnmmEO2FF7miBdYEdGIkdAW4nfQGi6tIl68BhW+TF+FPSrHS
	 s5sKVzHZKNCJjzYMY7jFG9pb+0gkVSG2ZdpWW1wJ8mwGjKb8TTLTLHhGGn5WJftiaLjnO
	 FS0GHZdQaH/H6VjlTfcRo67lPajs0vpEtPg5VO3hjlARa6rL07wWfrjjYSYf5ItZ9Z1Hh
	 G3fSnt2rniYBePbRqS5/gyBd0ogu9fFlXxEs38k7vSU9TQQk8Lx4bTmVi/EQUQQW+gajm
	 6+obGHV9dNY8MVRXwia1HLIXiF3q5p9HUNrW+RNBadkjnJgDUQvQ3qXQyQMFqfyLovg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YVPjU+IU;
	arc=none smtp.remote-ip=209.85.219.69
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5BC3606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 21:18:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5BC3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YVPjU+IU
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921df40991cso13365216d6.3
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 13:18:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797542311; x=1798147111; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6apRJmRzPuDYIEoGp+TGOoJw/v2PR32GMyWi7NjuUjw=;
        b=YVPjU+IUi8AqnuAsBU4TtmHodMgQyG8IokUgrniSZDKEu3UQKGofwXDiXHFbGlQZmR
         R9YthenR0FHiq8qSvUtXrsClttfJsNwH0HHcxMZsVLRoyu6e4oTN3lVy6Dq3dnNHQzXE
         ESVqJ4wIlBLlWC0h9D0ml26fAY+48rrnppdKaAT5bz3F5T2kEYk3yQO1E6fUxK2BbSHF
         I85v9opsOxALAYXf+831wfS8a/b/RKtN1kwBvElKv+snZNHV7Evod2mHD4I4D+xo4Zzl
         D4CZ3ODZ+kLE2zch4NtBbSnb37ul4Z5H+W7lWfX9pth56ClY58OAMb9TFCb0UfclHYUJ
         zZKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797542311; x=1798147111;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6apRJmRzPuDYIEoGp+TGOoJw/v2PR32GMyWi7NjuUjw=;
        b=tUCiZyhAK93NueXUdSfiI04xcg1WgbYQFaVzRkKuTbyogPH1j2nmBtjMQmhBi8rjHG
         L6Z9R2lF1BKd6LhSizQuh0z6ww3zDGF/fvBDBJClpQIeuyXBHDnqFFDy7zUy2uLUm9z/
         QOwM5i0LZznPzlvZjFCJENKtLOVbs7FA62yLswUJxUM1tAct5EfTjjUZ7f9FE1BcyoS8
         IKIqsEYLVrJ7auWp1Fjq2FOsH0b/FgmT+CRiTwVJ2Vrp0rdEV2JJQNu3thexAzL4FF5q
         tPAy/AQhAmAc96SMIV/EJYa4V9mdQq6+DQtpoHiY3D6l54n9cVOouEqvOpaHYNNHJBga
         oJRQ==
X-Forwarded-Encrypted: i=1; AL+hErFMh14rOV1fjv5HS2YScgQr2uNXtgSV7zKfu9FLTC2NZ7VVXk6o2IKslSOzpnC+3gaCJ2yam8Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/UAJ5bGyaiMzkzIPXDFuF9Uw19tmKcyqW4yN/PtMRbOE3Z3S9
	oQs1Y2n9lHClrYxIKK6912mGXjk5s+KhL3hZj4RTaX/SjwN5j1RFIRXkQQXwlxw7e5hvvXNwkR8
	cAc9Qtg0WsA==
X-Received: from qvqh4.prod.google.com ([2002:a0c:fca4:0:b0:921:db34:3254])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:ad4:5c47:0:b0:924:5280:fd95
 with SMTP id 6a1803df08f44-92453213e07mr69366396d6.0.1797542310502; Thu, 17
 Dec 2026 13:18:30 -0800 (PST)
Date: Thu, 17 Dec 2026 16:18:29 -0500
In-Reply-To: <20261210170758.5783-1-ahmadexp@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261210170758.5783-1-ahmadexp@gmail.com>
Message-ID: <willemb.3204fe8a5867d@google.com>
Subject: Re: [PATCH net v9 0/8] ptp: ocp: fix SMA routing and DPLL selector reporting
From: Willem de Bruijn <willemb@google.com>
To: Ahmad Byagowi <ahmadexp@gmail.com>, netdev@vger.kernel.org
Cc: richardcochran@gmail.com, vadim.fedorenko@linux.dev, andrew+netdev@lunn.ch, 
	horms@kernel.org, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, jiri@resnulli.us, arkadiusz.kubalewski@intel.com, 
	jonathan.lemon@gmail.com, milena.olech@intel.com
Content-Type: text/plain; charset="utf-8"

Ahmad Byagowi wrote:
> Fix Time Card SMA routing and DPLL reporting. This series applies
> independently of the SJA1105 and PTP core series.
> 
> Changes since v8:
> - Put DPLL readback before auxiliary route preservation so an
>   intermediate commit never writes a route the getter cannot decode.
> - Cover the actual DPLL core get/set sequence in the local fixture.
> - Keep disabled-input handling with readback. Describe the output
>   enable-bit fix and the empty SMA1 sysfs display without a default.
> - Remove the auxiliary-route extack the DPLL core overwrote. The
>   rejected 10 MHz request still returns EBUSY without writing.
> - Wrap two driver comments and clarify that the ART tests used
>   out-of-tree host fixtures, not physical hardware.
> - Keep the bind patch read-only, with no SMA register writes at probe.
>   The pre-existing both-enabled case can be fixed separately.
>   ADVA capability reporting and debugfs snapshots are also separate.
> 
> Previous series: https://patchwork.kernel.org/series/1235107/
> Review: https://patchwork.kernel.org/comment/27456768/
> 
> Coding-assistant support was used to draft and split the SMA/DPLL
> changes, prepare host regression tests and edit the changelogs.
> 
> The local fixtures exercise driver callbacks and the DPLL core with
> modeled registers. No physical Time Card or ART hardware was tested.
> 
> Ahmad Byagowi (8):
>   ptp: ocp: serialize SMA routing across sysfs, PTP and DPLL
>   ptp: ocp: program the encoded DPLL frequency selector
>   ptp: ocp: decode SMA selectors before reporting DPLL frequencies
>   ptp: ocp: preserve auxiliary SMA routes on DPLL changes
>   ptp: ocp: recover SMA direction from both enable bits on bind
>   ptp: ocp: correct the DCF output frequency
>   ptp: ocp: correct the ART 10 MHz input selector frequency
>   ptp: ocp: advertise only selector-supported ART frequencies
> 
>  drivers/ptp/ptp_ocp.c | 182 +++++++++++++++++++++++++++++++++---------
>  1 file changed, 146 insertions(+), 36 deletions(-)
> 
> 
> base-commit: 08d0d57c8b4e3bb880f959d2ef94c67d4cce8a40

Please address the Medium sashiko findings
