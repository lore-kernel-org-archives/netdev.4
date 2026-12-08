Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796754699;
	b=19mXzXqQR2opeNIGtpVBvxrZO0DJHS41DxM85q8sXypjlX7VhOkE5Cip2SldpdtBtsib
	 IQ88hz5U7FvTTRH3NfI9tVux7U0RSL4NSk7fknWOytZrjKksIpuExCs02M7xvkgVtc5iO
	 it/0VbGojL5iCijqf6O9qxtEM1vFrGOVnAfQAUbfAbKDZRjQI7KmFxSAW98Fvs560XGgk
	 s13PSuURhiNw67fBoOzpK2n0vojyXGq/fuvGhNQicwyEApZTW2GVIs9wBnBtWKg54Mkcs
	 7mx7o/9pQjt2zLw7krdGjwFDdt3r8VJ1JdWSKqmhrQJqaVsw9Z6FWgXD+xK5v7kwssA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Ql4TkU8+sxtPiFVvfaG0OcorSfaudSBa80VcTU4BdBQ=;
	b=30EIsFN+Wt6flSWrMGMcpZFfKxD932xXfd3E5rCU/hZpPUTw+kw57IKswIfcurZAZhn5
	 UaIdWjE0l6eEJ2AnJqlvnIr0Nt7gnRNqU5YqjHIoQLTLfmZ6Ff5cYPglmcsbg+kWj7tT+
	 Nk/rPhG3C2iNAtMzONlKxkVOR44H/4pk2AAasXT1EpOqcHZxfYUDpFBDI3OZ2r8wga6pS
	 PU30vs/EEQRZuvGi8Z4rEOzHhsdP5h6yB1QxjQL8O/UIhujhloxyR+frxI9tunFPmsClp
	 S095gWHJO0wfxFsrT34hps2jpcX4mmoAEDALEH6mHzoA3Y9Y7UXtYc0HggfmF77/+vQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hMhnRgW+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.48
Received: from mail-ua1-f48.google.com (mail-ua1-f48.google.com [209.85.222.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09779606A32D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 18:31:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09779606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hMhnRgW+
Received: by mail-ua1-f48.google.com with SMTP id a1e0cc1a2514c-99e1babd683so24847241.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 10:31:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796754698; cv=none;
        d=google.com; s=arc-20260327;
        b=O7g0NDWL5ZTA0lORNw2MRzAEJ8cOH7O8GlUnxI1+do6JDcw0MTSABl5gIs+nLDQ3Yy
         IxF7VoCRXoLkjPqd+ztZn2S9gfk/bFXXf5Gn7iI8VycLGJ+0wt887V3GTB2lBgXuMqxD
         3rUYkRqyuv+oFtfBza9rKKUh217XsU3b/gKFT4YQiwwXkv/xeWCS2uT60vsPB3Y4O1y9
         RgXGresFIgH0Yg9EqykYs9t/XeeLDEi8TvbggbwTSEwTdVXxnIlJ4MHVIwwviY1Wnxcl
         AOOdg9P5aOc1ZDoNQu+KDPGPFWn2Ar9UCHEgfEyEWtJ5xbbzR8ojnrEiYLlg7BXyfCNw
         B5XQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ql4TkU8+sxtPiFVvfaG0OcorSfaudSBa80VcTU4BdBQ=;
        fh=Q0qGVYTb4BW3MIp0UZy4aPpcS7Yh9Xa+Bd9lMddXndg=;
        b=FqRWGDesVHCOH26V5HSWhbiUHnKLesGNBLv6q5XcLbWt2cc1rvCa8YhhYdc7tmTIKJ
         Wy7wfbX0nfOdi06BOaUuEaZ1iQ/ob49FJXMasDnS91egoqTPiEs5Ea7tmVPhTf2wPKTs
         tW4CR1FXFm3dny5U6jmauxAX09WoHBEA0q2AY+Rg8FtCgPTkcrZEi/4DEtEs0vIJFTxs
         9FkZISjg8TZ2UtW159zGH4oT6+RVbRNHiOLXlxHhAjTPgFDNnvburZJ7Jy1HGfQiGv2a
         FjlqhZGr0giXMbdTA40kUBIQVqnHkjSE3i1lREswLQtnBCxydTXof59CJbB9c2geZRqb
         djFA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796754698; x=1797359498; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ql4TkU8+sxtPiFVvfaG0OcorSfaudSBa80VcTU4BdBQ=;
        b=hMhnRgW+cVT3SOMgOTZp73cy+dNeRkFKHluxwA608euM6gfkM8GDYbDV4o9XDeQAyc
         lI76xclnaWJdbDN+9dwIbRffW6o/bVqJCJ1x+7220sTZX4Z3b8u27QNPK3yDuRToeEio
         NesAn8U14n/qpLygxszHJWEDgxaZbZectaCz5qpgpUHEf2ZR+Cwj+TSEboQAmskc1+xt
         l87J5fDmINgsKLP+QrCZOGWbrX+D2Qn+PSpr5FUkRMCtWBGN285LIA91IG0cAWbQhjE6
         ecUyyc8dZPHrFTiJ9uwrz1L3AzDGnH9v3hbuZ2lKaVboChEqWCOna5unPxUCf4mdEFjW
         cVMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796754698; x=1797359498;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ql4TkU8+sxtPiFVvfaG0OcorSfaudSBa80VcTU4BdBQ=;
        b=1GSZ6Fsk7z8zsE/fEr6W2wQ5FypNbIRUkqLxjgrWsb9FSdQEhdHpifs6cGBBRuXJuY
         IpThJ42IOmmnFj1GmtWz4OVz9ULVxDhCCtH52a+k7fuMXJJR6rMezekjsY0ABDndHOJX
         GLYV/hLsSbJOnPc5t9iVDgxrhWTeIRl+KOFOG6WT88MpIKlLLTP74ECpGYve465RN9OT
         njOrYwNdzfBL5RNgj7T6yLHbR8jrzJlkuyKWjkSvM0SjireowQNs3ISSbLg8yIBcb/ay
         Apcg/x2IDNLzzpIuKMt7zgHGCs8tJkX3SqzFu1K9qtpQiZs4+jksy8175wU1BHdMtkzH
         2+5Q==
X-Forwarded-Encrypted: i=1; AL+hErGwUySBT/HIh9jx9VWJoXH4i5jUOkHd7LDJK/Eg5dL84dLFwDNxfAQ5fGMXi1Mgy2k0SUYBuqo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFr9vf8XnKQfkQPgPUO3QmxWtWhy6pYlHaYUT0931otCV8JCg4p
	3qlXH6MHYzbe1ZcrFmKoZdZsnWQzZjHDCS7rbaXF+WUbimJ6B7MC7llD3JdO+VG8BaqGCEhB9Z7
	3KO9CwCCmQExMMUwKEhzIl66fziwnFn8=
X-Gm-Gg: AZFdTZdgG8j71+6TyTlZoIQJ8ezPfFP+s7XngSTUSjDMLdsLcsVoA00fj+JK/GksMa4
	2NZAjjj7EiXtxRtj6k+T78uefCs3nB+Z+M1fNC0akOJwx85k3mFtIlMcQnl4dSHMgF4j+WFK9ze
	nDu1IXemPVm4Eb3E5p/89CFvWVz7+XL82Jmx5RLDmoNfuTJHJYzb9N3kXSbx+FY/6XUI2e00+3a
	s/Bv2cSnh7qDOIoVZ7/ZJfTwLbtjQVbY74617mX1dXhgmOkn4kUE9rpaXsrD4fKFve3qba6jWGd
	SyP3+fvYu0Y2KFW3Q4jrJebYoBvoNK6Y+EaMEMEvq3QAsMOXitW5U+UqbtjSLVus8t2s6Ux4VMb
	n1C9PyubOicWdm3Lm/j2Et1Uv3FMpcetcnYsjKfoWV2/xv0YraUKHH7WRft0IrBeJ2Y+GWJrSs3
	bIaYjLyR0JH7jK+SNxwr2TNWOQsWot4JhleU4JqbOXXQmqlojdtBs8JzNF4Ro10B2lx7a77tBL2
	RhJEqOYhWvUppUeOSgmB42fRBTdtuE=
X-Received: by 2002:a05:6102:6cf:b0:7d8:7198:9ff with SMTP id
 ada2fe7eead31-7db48ac8f3cmr61428137.5.1796754697899; Tue, 08 Dec 2026
 10:31:37 -0800 (PST)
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
 <2026120809-stubble-disloyal-f8c7@gregkh> <fa3f5de7-e13a-4b49-ad0f-c3fc0bdcd645@kernel.dk>
In-Reply-To: <fa3f5de7-e13a-4b49-ad0f-c3fc0bdcd645@kernel.dk>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 8 Dec 2026 11:31:26 -0700
X-Gm-Features: Aa3M54pwP_ChFYes77yYFEyJHk8oNUU3pSOo_jtcQSuOnecEE-Cx7FAOnOjtRnQ
Message-ID: <CADvTj4o=rWqqEg4Kn8muLfXRkX4ECsNqRgRczunuG0NvhAUF6g@mail.gmail.com>
Subject: Re: [PATCH 0/6] tty: support IOCB_NOWAIT for reads and writes
To: Jens Axboe <axboe@kernel.dk>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, 
	Shuah Khan <shuah@kernel.org>, Daan De Meyer <daan@amutable.com>, 
	Christian Brauner <brauner@kernel.org>, Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Marcel Holtmann <marcel@holtmann.org>, Luiz Augusto von Dentz <luiz.dentz@gmail.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	David Heidelberg <david@ixit.cz>, Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>, 
	linux-bluetooth@vger.kernel.org, linux-input@vger.kernel.org, 
	linux-ppp@vger.kernel.org, netdev@vger.kernel.org, 
	linux-serial@vger.kernel.org, oe-linux-nfc@lists.linux.dev, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 6:29=E2=80=AFAM Jens Axboe <axboe@kernel.dk> wrote:
>
> On 12/7/26 11:12 PM, Greg Kroah-Hartman wrote:
> > On Mon, Dec 07, 2026 at 02:32:38PM -0700, Jens Axboe wrote:
> >> Hi,
> >>
> >> ttys have no way of being told that a single read or write shouldn't
> >> block. IOCB_NOWAIT is never looked at, and the files don't set
> >> FMODE_NOWAIT, so RWF_NOWAIT fails and io_uring either punts tty IO to
> >> io-wq or issues it inline once poll says the tty is ready, where it ca=
n
> >> then sleep in io_uring_enter().
> >>
> >> Patches 1-2 are prep. The line discipline read and write ops get the
> >> kiocb rather than the file, and the read op becomes an iov_iter based
> >> one, which gets rid of the 64 byte bounce loop and the cookie
> >> continuation in tty_read(). Patch 3 makes the tty core, n_tty, n_hdlc
> >> and serport treat IOCB_NOWAIT like O_NONBLOCK, and patch 4 sets
> >> FMODE_NOWAIT on tty and ptmx files. Patch 5 stops n_tty_write() from
> >> failing a nowait write with -EINTR because io_uring task work is
> >> pending, and patch 6 adds a selftest for the io_uring case.
> >>
> >> One behavior change to note from patch 2: with VMIN above 64, a
> >> non-canonical read no longer returns after the first 64 bytes.
> >
> > So the goal here is to use io_uring for tty connections?  While that is
> > cool, who actually needs this?  Are people doing lots of tty connection=
s
> > that they care about the overhead of a normal read/write?
> >
> > Ok, as I write this, I guess cell modems would care as that's how cpus
> > are tied to them for network data, but even then, the overall speeds
> > seem quite low to require io_uring.
>
> The goal is not specifically to use io_uring for tty connections, it's
> to ensure that the kernel drivers are sane and predictable and allow the
> use of proper nonblocking IO for any device type, really. We have a long
> history of shitty and unreliable nonblock semantics, and let's not get
> into the historical mistake that is O_NONBLOCK!
>
> And while tty and model speeds are obviously low, there's no need to
> equate io_uring usage with only being for the fastest and lowest of
> lateancies. While it does do that, it's also just a generic async
> interface that you should be able to use across any file type,
> predictably.

One rather common issue I've run into is that uart TX doesn't have
a good way to provide frame separation, we can kind of hack around
this issue in userspace but it's not ideal so I had prototyped using
io_uring to allow submission of multiple opaque frames:
https://lore.kernel.org/all/20261208-submit-serial-framed-tx-v1-v1-0-07c775=
4dbdee@gmail.com/T/

>
> I sent out 11 short series for this, with the hopes of closing all of
> these gaps once and for all.
>
> > Anyway, sashiko turned up a few issues, if you want to address them?
>
> For sure, I'll take a look at them.
>
> --
> Jens Axboe
>
