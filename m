Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796713419;
	b=iQSLqc/MWt5jfCV9StrQhhPH5LbWxUcQ3Ert96VUk7odr5BrurmzwdrgzRH8eHOdiwfM
	 0/CZzW5uYL6sT9IZnJMMjEyCSZffJy2PVowi+QBXx1ik8WZXGdITlPoLdLhyHTc3oceuS
	 f9TZ5MGgcMqu24x6avt7lJk0sLASy/gMPsK0cZOhHtRbIMG/yKiaHOpqcMDpQp7DKEct4
	 NEx8pr+JzHqBoM9BHF5SNkLRR5WNvL+DfZZB6my6A8pS5HnhKt8N4dzlAgumKmkbvI2lg
	 x/GkB4cPX0Pg+/pQt41jimZqPkUnx11bO9z+dwfZ6lCa23fo2Xv4RtnQm2vjIZipHRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=huKJAnKu0pj33iFAs3hnYKK+zyIK7g/F+exZReIj4ew=;
	b=lJ8DtDYYHjUu3CK7CfofLMiAhH9k5dJahSRms1UZ2nBvVu2qslHecIWtZryg7nTyWMeq
	 yACSjN5G5L0c7wApcBWe3xq4n4UpgTHDGhu+muzw6HPvbF6jPcr0q1pVRw1NaCNYPQjis
	 xtp2p2U2vSDyeJ6X1LwsRdHleXRAPPJQG1e9urTC6Ers1n5QANkGEGr7l0nOlduKNJflH
	 SvksCjp4M/fzbFkwKnWV3EWWUJgyfRwJY2l4DAJmiKcTXA2i9U1NoZ2zwx4ocSfIxrXKd
	 /LPIxXT6uo2lA8oGwFkpvy2Sl4bqcoJXeuhSjK6D9/qhkLHav/+nn4iNFTeti6QyuWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nbefjB+S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.42
Received: from mail-ua1-f42.google.com (mail-ua1-f42.google.com [209.85.222.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDE11606A330
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 07:03:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDE11606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nbefjB+S
Received: by mail-ua1-f42.google.com with SMTP id a1e0cc1a2514c-99e1408dc59so1854695241.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 23:03:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796713418; cv=none;
        d=google.com; s=arc-20260327;
        b=KLgB4JyqwwpiUg6eHE0FihPsDgBmjORKUdd4Ab3l8NKyV4zPESp713WJma61yWZNRN
         IE9/YIv4ppt6Y7ljec6ltH1GVLegfnap0keQYT4DX9qfc6+0jFKcW3oRBjeje/mL2aH+
         e8WOYd/K1aWPWo46gs67EHvgPnNBirhcGrU0GGEWTsnS8abYXRJduKCsQasfDXEDu7a6
         XS5ikr3iMvxeaSuyxgO/LmaGXOKAJfdRNwbCYQPB8kjNP8QYI5q3XLqw1lnoyB4kldZf
         8f+qnfKbZseUsUr8aPjuOqpfIH+p6cuQKIhsUUo9bOy+0qeoQFwjUKtHDSl7vAMhbnGt
         yv5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=huKJAnKu0pj33iFAs3hnYKK+zyIK7g/F+exZReIj4ew=;
        fh=uoVan3IOVkvi33vHt66CU6hcIvdNFXDYMw1Yq/udRks=;
        b=iawiEoVbKwzEXJZlGzW/9AT8gVum2k78sjG5+GarGSECshQw+DkvVOamExF1RDShRt
         vkE3wzyuSJ9UJlUTAvyQfeJKnXQdcA+s+K+WrvHaSYu4TX8596cusSn71nPlV3abjw5F
         LcLDkt6QpXzDHOo7yeCOJ2ZFIvc5K+UiYi8CYHQAQYuZKeGmIHRn2J2eaE1HkAjveBIH
         LF/PTZjN1jyinTXcHq5/A8g8YaCi3Bydt5S4BbDaURyAPKXfqfukDHAs83CiQYHIN3q/
         CsMXXwriZMsNFGvKlJgQMj/F/MglAdnrTR8eYMkpOaOwO+vU7ha/Nys5/CH/AYEtHFOf
         Yi5Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796713418; x=1797318218; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=huKJAnKu0pj33iFAs3hnYKK+zyIK7g/F+exZReIj4ew=;
        b=nbefjB+SbDOT1GAmfYL2m7oGMDrGdJGistV88WO1ImrTKFDxnMkt1nZKhPTIdyjZ0P
         V312djjVarGUHXCZSvRG1CALPVCCMAZ8sbJ/2p8cu+LPxI6ewKiAnW+wMUcWQ4lrPOTp
         UYFBwYVYLR1jq6A6yIyE+wZA8oxbAjd7jNC3kVQjjrtec8OZQPeyi+rUn6XVJOyLxDk+
         DMjrhIaMO2yGVDecL3zvuko993n+VEAymGzRFkwtRAR+mOVins3bMZD+Cg/tjGeZcAcg
         g0Gq4tnG118TJUMb7h4u+kmXqxv8JkYqP6FJ7KyJSgBZ4fvx3ugAqzg7IWxsMMJKI+dD
         yKgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796713418; x=1797318218;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=huKJAnKu0pj33iFAs3hnYKK+zyIK7g/F+exZReIj4ew=;
        b=jYP0Nylu82jEu+ZKiVVKuugYmZJx7IsxYsBrCyWwHbxhXAWySuj595leEWiyoc7lMm
         pQogQNpuMXoi9/0aFlQ7eUSr8Yn63LwLscdgkhd5NSLADdhM51eJ+c5gFRZocP8cAew5
         dGEZ1Od2rvptIdkpRuLTYe0LcJV5+DwVJ/rFcnXvzalUnrdUcelYvykcYt4dUGwSBuJ/
         zqK+GhJODf8eyXq10ilSTj5VjO7CNwX7AMgSXTxHhofiHqA12NwN5+R7DcU1Um00pI5F
         PRAjUF74B0Fz2pFVMHG8h3l4Lyc0NVLVkDYrpimNqKv/9kQeZ8A4FxhvzYyFaUmu39JF
         lWHQ==
X-Forwarded-Encrypted: i=1; AL+hErHbIQF0iPS4S9GH7Q5+cNwhZ0e0xUybr8uJbQUMLRUgKxbnVm45uUabPlMLk7N1vtKzlYqxHGY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHH+NpHOusinyGCt1N8pbo1vvhh9As98EebyvjF814x9BPpLeGt
	ziPqDvu2osJrUKsYbPAWFmsrU2QLZDJWQ/1GMl5GZuY8MYwelotF2c2e9OmluqiTOemAf7G+cJe
	6mxMjWf76ry+1TZgCBy7Nk1I06A2fkmU=
X-Gm-Gg: AZFdTZdMyefHZeU8FEiGTq9jrQAbrLlemJSIlTbwADOyMBENef7yk7KC+Ygl53uYB5j
	hl93qFyeHaPkd+0eVRlR2v434w010L7Imkjj7dkzaBtntFDqmG3jPZVFi54v/3ZMZwyRxgdA2bO
	VsCMRz9BQ3pCc05dxUb0fS16qqOxEvCAvI7ewEmQ6LH3IwHwUjUQXXMnWQfMNmrZriYp3B3BvAH
	MyalhuysSDSi0YlyCDDbO9z3/TbbUPWMP4DtW1hXDvdgU6AclZ+2wflu9Wwq8JiIeQSpl6ZLREa
	8b5OPxxE0+krXnLzD+dVakFuB5Xaei5xF+b/qbr1PmKBv1BmRKkAG0slttlTb1XQA2g4GlLCTdG
	xHZT47b0A41n3mESVov0qss7VSxHHDYS9AsAk1IWiOdv9AoXdS8NUvzM55G2lJolnNOCJbHpFW1
	9q2GOKNoSVYZYfFhrOKAjBtK/4ONGaCZqOWTiCHEOdp/eWWb72Op+JGu4KDujACdHU1+ndQ5V6L
	czyYblJ8zREFcuk4jUAdYlvjghOuOc=
X-Received: by 2002:a05:6102:54a4:b0:7db:385e:c68 with SMTP id
 ada2fe7eead31-7db385e1d2cmr822749137.14.1796713417681; Mon, 07 Dec 2026
 23:03:37 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk>
 <2026120809-stubble-disloyal-f8c7@gregkh> <CADvTj4odCeG-yxyxJahkLQ6wR0BjjE8RaZF8We1XuwHTRopOUw@mail.gmail.com>
 <2026120814-veggie-reactor-9c49@gregkh>
In-Reply-To: <2026120814-veggie-reactor-9c49@gregkh>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 8 Dec 2026 00:03:26 -0700
X-Gm-Features: Aa3M54oUYgZuaYtmj9qcZXZtHJA4XHDmDNx8eNd_8LyK-IfozMxlaP01DjuNB3E
Message-ID: <CADvTj4ohVR6ZLnJobKhv8uCP7b18o2oPVN+RF5FveaDG=4veqg@mail.gmail.com>
Subject: Re: [PATCH 0/6] tty: support IOCB_NOWAIT for reads and writes
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jens Axboe <axboe@kernel.dk>, Jiri Slaby <jirislaby@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	Daan De Meyer <daan@amutable.com>, Christian Brauner <brauner@kernel.org>, 
	Dmitry Torokhov <dmitry.torokhov@gmail.com>, Marcel Holtmann <marcel@holtmann.org>, 
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, David Heidelberg <david@ixit.cz>, 
	Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>, linux-bluetooth@vger.kernel.org, 
	linux-input@vger.kernel.org, linux-ppp@vger.kernel.org, 
	netdev@vger.kernel.org, linux-serial@vger.kernel.org, 
	oe-linux-nfc@lists.linux.dev, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 11:43=E2=80=AFPM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> On Mon, Dec 07, 2026 at 11:30:35PM -0700, James Hilliard wrote:
> > On Mon, Dec 7, 2026 at 11:13=E2=80=AFPM Greg Kroah-Hartman
> > <gregkh@linuxfoundation.org> wrote:
> > >
> > > On Mon, Dec 07, 2026 at 02:32:38PM -0700, Jens Axboe wrote:
> > > > Hi,
> > > >
> > > > ttys have no way of being told that a single read or write shouldn'=
t
> > > > block. IOCB_NOWAIT is never looked at, and the files don't set
> > > > FMODE_NOWAIT, so RWF_NOWAIT fails and io_uring either punts tty IO =
to
> > > > io-wq or issues it inline once poll says the tty is ready, where it=
 can
> > > > then sleep in io_uring_enter().
> > > >
> > > > Patches 1-2 are prep. The line discipline read and write ops get th=
e
> > > > kiocb rather than the file, and the read op becomes an iov_iter bas=
ed
> > > > one, which gets rid of the 64 byte bounce loop and the cookie
> > > > continuation in tty_read(). Patch 3 makes the tty core, n_tty, n_hd=
lc
> > > > and serport treat IOCB_NOWAIT like O_NONBLOCK, and patch 4 sets
> > > > FMODE_NOWAIT on tty and ptmx files. Patch 5 stops n_tty_write() fro=
m
> > > > failing a nowait write with -EINTR because io_uring task work is
> > > > pending, and patch 6 adds a selftest for the io_uring case.
> > > >
> > > > One behavior change to note from patch 2: with VMIN above 64, a
> > > > non-canonical read no longer returns after the first 64 bytes.
> > >
> > > So the goal here is to use io_uring for tty connections?  While that =
is
> > > cool, who actually needs this?  Are people doing lots of tty connecti=
ons
> > > that they care about the overhead of a normal read/write?
> >
> > We run systems with configurations such as 3 uarts running at 12M baud.
> >
> > Would this help with that sort of use case?
>
> Are you seeing latencies or problems running at that rate today?  That
> doesn't seem very "high speed" compared to storage i/o rates these days.

I'm not sure about latency since our use case is not particularly latency
sensitive in general, however we have seen a lot of issues with RX buffer
overruns that are non-trivial to handle due to the relatively high RX rates=
.

We're trying to move to DMA driven RX but I haven't come up with a
reliable way to do that since the DMA engine on our SoC appears to
require dynamic descriptor resizing to handle more than 1 UART at
12M baud.

This is tricky since our sunxi h616's dmaengine can stall with DMA
descriptors above size 1 if say there's only 1 byte received over uart
before a response is expected. The issue is that the dmaengine's speed
limits are tied more with descriptor count than bytes being transferred
so we need to dynamically scale the descriptor size up when the FIFO's
have a substantial backlog. I've prototyped something along these lines
but have not managed to make it fully reliable.

Not to mention it's way too easy to run into interrupt storms as well so
a hybrid irq poll strategy also seems to be needed to deal with that.

I'm not sure if this is the best way of handling this but I've essentially
tried using FIFO threshold triggered interrupts to dynamically resize
dma descriptors, this kind of works but the logic is super complicated.

I did find a ton of UART bugs in the process of trying to make this work
reliably so I've been sending in patches fixing those initially.

>
> thanks,
>
> greg k-h
