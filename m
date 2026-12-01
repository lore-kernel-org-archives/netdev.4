Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796117436;
	b=VyMPt6HeYG2LGapw6A0plqMgepS1liN+/TOhTlFT/OhRKCZzzLoE5v0sx5zLqkyJ2/ts
	 A3DxbVF4xC9v3EXISeb+0KcS7QMlSJSus3Zq7fTt2neayWHE5HP1SMroubR1BYnhDzyrQ
	 SXY4Hm9PVCy77R2U9g1hCi0yG7gNP2vMHKsa/Lt9bPGsWo49PT8DpGJTZ2tgggNJVCGCZ
	 hA9fSJq2BjIVLTeYB69R0AjUCCEO3GLonA/jK89sib5B4XYvHhLZDP7bRywF37WplE/M6
	 cdWuWT5ZKmf4Y+7/rFF0ITtzySkbZvgy11Q3NbqczgTrmAhkwU4LouthXmMxeADdr2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117436;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oGBWOlWM6mic/aLj8NoryUjvPdwtov/z147UuXk1pxQ=;
	b=CL7OsJfpZR4rmD9tkqBOqRLHgM9+dcisZbmr0tYIEbvIRFn0LwHVAlICZtOBV33oCBp2
	 mcOPtCIPSIRMBn6e5miPt5wSQStEvMVGBcIF+NI3LnmSl+bmEBztnyaPDIJdvWnr5maHp
	 cvJqD9Wtu621GOQJwI8WB7uW/QUMo8sl17WeRcU7UzZte1mcVbWgS7YdpKohX2WJAnHKH
	 XjSu/RdoiDpoOy2TJl/V2DDv7LFR9vAn0a3F+ekz+xkt199rdutEDqdK1bLo3+xUfXz4O
	 CWl8RARM0fdSSS35ZgW9Ka8Zr4iZ5T2mrw6u8JgXvB3JtOAym+yPRpByJ3Fwh1Q5ZeQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="G95s/YDI";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE2BC606A31A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 09:30:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE2BC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G95s/YDI
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so13176411a12.0
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 01:30:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796117434; cv=none;
        d=google.com; s=arc-20260327;
        b=YqkIgIAZXNtPOIg+MRolW6C8sQS0rvmKDVX8TiIuwBC2cPgxWfpOMuU2LIGtu2+sxn
         rcBmhWSMmQA7eruk3MYVLcPzJd2L0H+AlfwnezaooWvtXx6EFCt6uSbuY9IcS6WcIcYg
         gi6UfQeA8jbyzsdtFBmU/GhCs72ZCY6IWdylKW9yKX1ggImB2osHdJfbDBf7dV+60AZA
         30An+BNO68dT9Sj8UhnsOdbZ/hh+j5oq3i8GxgZx5lTiSgU3jjB79+1FKAQ0V1RcI5uT
         s4FRE971OE+q/WQ6k0Hew1C6FkyIJjP5fOa141KoS5hzHi5B2LzCRYrRs8UQcTeIJjRR
         +CMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oGBWOlWM6mic/aLj8NoryUjvPdwtov/z147UuXk1pxQ=;
        fh=NgTFeGXDnjq5l1tYcZTj/nBblbevSeAdajGlmCOlUac=;
        b=KSz7hAk1SL54kOVO4FtDMp8yttA8TSLI6CBWIwAOWjXJiP+Xl0R5jq9tZbOXarjwJZ
         eYEvr9Xg3gdQjOY1aWL370XZN+6CakD/HFIVwkSAf3z2YvP5QLvVz+y7EhRBqcvvAYPy
         WxG1k9UdX0fhTXJ1aZigGabIp+dkx3N6c+GML7BnhaZaXiX6ekK/fUS6O0Pbr4onS6K0
         Fi97DXMLyIeZSSb91oImWMD5YrChnmwBXqs7mva5nt+MKSUSTWUQJQsuxrXFaerL51kK
         EfbbRYxQc4gLo0QwMi4BRToAoA6iIEM45lxNjPSRfOeFdVrnu7Ejf3rcVueytkyVFxZb
         2r3A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796117434; x=1796722234; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oGBWOlWM6mic/aLj8NoryUjvPdwtov/z147UuXk1pxQ=;
        b=G95s/YDI3MdxP9Cjw50K9JzE/42yL3OaCxlTCA3AQyGREJqvNjiKwVAwd301T0b3kB
         tcKRJ10L0YUZ7TEgnoV5okaQqn2GAb9Mawj4LK78jgpZXW2spEO6iShFEHLd07YJl2Nm
         y7MUqKrn7pZcJzrKSmG+dQ8WDLBtxyzqN0dDyk6gO24VlKTHzEmuDEGmRVh/5kro+ASY
         dtrcD+ZWaGPEJgStcZgCZ3EohNdTuzLT+9QaJ0qV3Znlvo0sI6Yr6VhQpv2tNzwv5t5n
         mPqlnVaQqFOfTUCcBBKL/oITbXpFMxXCsZ4Xgfckmechag7paUZClMrNbewdLVmH/VZT
         9n9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117434; x=1796722234;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oGBWOlWM6mic/aLj8NoryUjvPdwtov/z147UuXk1pxQ=;
        b=VYvZxGz4jLu95RsaWK1UlMB4cMQrmYYWKKQ8lke4Ow7jqMQNjztrKJk/x+8tmC0hyG
         jUvj9cPDMAaG4ExLJ8CoS21AhpzAERWGACwRNIfeRlE09IDxrdn0VrE4sycyhqlf5LGf
         5t1wzVW4hGkHbdNxfffxsPjhgMZq6BsKvMSh/hWAVxskmgAuur7fdfHXwXWH9V3NKp9z
         IexVmTRBIjlVyrV/Qxm/KvrYO3PB1uI+XegZRe+A3n6AuZNnwdPWLb+Jh4fpe963xZva
         5+Ova3NhxdX3pliKf9VscyoUhVHqKKzkFRQvBHLgHy9x40PLE/JeplRJHMZcGi/7UKY4
         oe7w==
X-Forwarded-Encrypted: i=1; AL+hErEuXt/kv35fNU3oKmIrNJbVDBmOftbBYEGeSf+169UEbPumXbWDUl8Fy33Qpu9cOOHETw0i+WA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Ot3EXwYLqlJVIFYjrtrgBY6nJnKQrl+PRxqMm4HuTjGIEA+4L
	vVmZmK8e1KdUtoRotBXXm9/KAhxFa0R6pNPYZ1gtIP8gm0mQED0NjEKUYt/aO5W6bD2gFfN3JFn
	NIs5UvWp/5+4Etu72ZsdcvDoLr0dVcR0=
X-Gm-Gg: AZFdTZdhz2l4mls5hZDQnEH4wd6uc9YXduqgtk7us4OkvVqnIx03/3qNYeOH+y5h0eG
	IGcYy7XhwOxqltIXo9Xs2hOH7nIQ4r+gS7/i88lTSmrQphgtvewBWTt+Vb8a23NmOyXFPxWh5qo
	OQu3EKSFfHiJdP7niQ0BgYHhNlvM1xl5vo7gaBdechG4HrXuibR3Br84mhBuJq9uOMlsrGONuHV
	MuW7/PSsYpQt0bcKxLrAmNJWXI00V7XNPOgV9h+ufM8NRdAM3bkJsa619xbtPwLxgOP/pqAK03G
	qdd1KqP3AT4c6gQyfFkHk4j17xOfIeE4697CmABq988KFCMxkxVqw5osQuknbJZjjxqmwfEye2d
	T8BRzEz2F0unEdoPFnb0er6i/TpA7PcYoVbs=
X-Received: by 2002:a05:6402:5005:b0:6b8:791e:5d4d with SMTP id
 4fb4d7f45d1cf-6ba638a6273mr22990681a12.27.1796117433997; Tue, 01 Dec 2026
 01:30:33 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118041238.14396-1-evostrov@amazon.com> <CAHfVqdVw9OQ4OPmpLp4pJQhFw_9E7SLwNDjYXYuuGkU95=gGdg@mail.gmail.com>
 <20261123181346.383390ae@kernel.org> <CAHfVqdVkTOYR_1So9S4pQj+xvvpoJG+qFY0zW6eOFuUzxBiigQ@mail.gmail.com>
 <20261201082848.4513-1-evostrov@amazon.com>
In-Reply-To: <20261201082848.4513-1-evostrov@amazon.com>
From: saeed bishara <saeed.bishara.os@gmail.com>
Date: Tue, 1 Dec 2026 11:30:23 +0200
X-Gm-Features: Aa3M54r6SISzkMa1x-abtBkc5IQgW9q-2LybNNArcWizcuSKXTARh3L9F0OP7OI
Message-ID: <CAHfVqdV58mPf6ABLgvBUtdKrxiVytvywiZkB_djp_qrsdGhMsQ@mail.gmail.com>
Subject: Re: [RFC] net: ena: use tx-push-buf-len while tx-push is off
To: Evgeny Ostrovsky <evostrov@amazon.com>
Cc: Jakub Kicinski <kuba@kernel.org>, netdev@vger.kernel.org, 
	David Arinzon <darinzon@amazon.com>, Shay Agroskin <shayagr@amazon.com>, 
	Arthur Kiyanovski <akiyano@amazon.com>, Gal Pressman <gal@nvidia.com>, 
	Michal Kubiak <michal.kubiak@intel.com>, Paolo Abeni <pabeni@redhat.com>, 
	Eric Dumazet <edumazet@google.com>, Kuniyuki Iwashima <kuniyu@amazon.com>, 
	Shai Brandes <shaibran@amazon.com>, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 10:29=E2=80=AFAM Evgeny Ostrovsky <evostrov@amazon.c=
om> wrote:
>
> On Tue, 24 Nov 2026 11:08:19 +0200 saeed bishara wrote:
> > On Tue, Nov 24, 2026 at 4:13AM Jakub Kicinski <kuba@kernel.org> wrote:
> > > On Sun, 22 Nov 2026 10:32:31 +0200 saeed bishara wrote:
> > > > IMHO, we better introduce a new parameter, that is agnostic to
> > > > push/pull mode, we can choose to deprecate the current one in the l=
ong
> > > > term.
> > >
> > > Agreed on new param, not sure about "agnostic to config mode".
> > > Or if we can deprecate the old one since its uAPI.
> > I mean the new param will be served whenever the driver inlines/copies
> > the packet header into the ring of descriptors, regardless to where
> > the ring is located (host or device)
>
> Thanks both. We will add a new parameter instead of reusing
> tx-push-buf-len. We will keep tx-push-buf-len, since it is uAPI.
>
> The new param is the number of header bytes the driver copies into
> the TX descriptor ring. It works the same whether the ring is in device
> memory (tx-push on) or in host memory (pull mode, tx-push off).
>
> > >
> > > The driver can store both values in one tho, effectively forcing
> > > them to be in sync.
>
> The driver will store the old and new values in one field, so they stay
> in sync.
>
> > >
> > > All the new one tx-hdr-depth ? max-hdr-len would be more logical
> > > but we use "max" to indicate the max value for a param.
> > yeah, max doesn't work well here as the driver inlines this fixed
> > number of bytes, even when the packet is shorter, the driver pads with
> > zeros.
> > I think the name should highlight the "inline" attribute is it's a key =
one.
>
> Agreed. We will add two attributes, the same way as the tx-push-buf-len
> and tx-push-buf-len-max pair:
>
>   - tx-inline-header-len: settable. The number of header bytes the
>     driver copies into the TX descriptor ring.
>   - tx-inline-header-len-max: read-only. The largest value the driver
>     supports.
>
> We plan to add both to the ethtool uAPI. Does that work for you?
Ack.
>
> Thanks
