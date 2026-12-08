Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796711448;
	b=QkaYSc1uj0kehTk+8MtPb9EllxF5h6PU/JG27l2oQ4fKoNnpsIMUjujOikoNpkJ8fbet
	 QAHD+ynmYc2xqKR84WBqTtLo+GEz5aas8LT2DFP6RREDiprKuObw1emu1fI8KCYiQgZmy
	 jPh+Mb1krYNup1WRbdMz3UdiIEKvZLSCzinvLAxpHy/tq4qKbnOazamHNSwoDH6o+MZUY
	 PzMGdL1bpa+kpenpfsMJIHkYhfONueyXPhYB1Es5nswZrwJGWHhB8Uiin6huWaPZOmow5
	 QPhSAaMaI7kJMGLWgQaEGdri3L6tFi4mGkEE/dMOrQikb870M2nf0KIQTcfmnpplW6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xyrQYLZG06gt5BaxtykcAYbRm9gr66+4p7YzUnz2LN8=;
	b=cOQcoaRa68Bqq35rpV4tjWhlMpLBejQE0r7ZqAstqOlgPdCQruvFswA15VBLIu1lsZx6
	 rmL1gF5Zvu5YjAXq08OQ0wU5kZcQXITJapcGw5KLJ+aV+JilcpDQuDZxV08kC6HrMEwYi
	 OzZFyYplpHGXKLF/wluEwEzBptkGWrzgTg6GhAsQSZu60gCf1jaNqbGgJdG5t7CXKLBFy
	 qtuvYkQ5wQgecWXEHe8cmzpSDrLjhGXvZ2qbAYsCS2aNlthWJCVqB3L/gvOexI/byBELz
	 aX3LcCFNgo2ilbfjaKt+960SqDBWb8u1ppwSoPt7Nng9uv4k5M0vrNkJ1+JOjV3bkFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QuFABrtt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.173
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 772BA606A330
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 06:30:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 772BA606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QuFABrtt
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5f03b268ea7so450463e0c.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 22:30:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796711447; cv=none;
        d=google.com; s=arc-20260327;
        b=rua7ZVvWY2kyoXG4oq/0079SBe667EQ4yAvu/dE+NlVSN24kBEqnS+B6XyoL3WzB5U
         +RcFVe4s6GGhD+cUC0PRro+djFvR8bQOTt74HONGsj3lVgjok0nkd3OK+diRuc2pWupN
         4WFNt+fQ+odeYY7Z1udO1jt23MqGWFA4/PJ1297MnrGl04m7ehz1559Q0EjWEhIFU+Om
         nuolaeNeVghjY9o+/qeVqG+HSiIJqPLT3dhGM1IFJ0amgLiUFm7/zTj+oWz96qn+rSl3
         Sv0TNn8dFq7RX94tU7lm3pSVLVR6LkDjmn0RkaUGQJgC7nl3nVs/sojZlLAA84x6Dl4G
         HQ1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xyrQYLZG06gt5BaxtykcAYbRm9gr66+4p7YzUnz2LN8=;
        fh=BU1eejqIsmbd1akKKbz7voRAcIKzHuSRfDtw3hKUQn4=;
        b=C0yavDaB6kbvIsj2LXIruEFBMi6WUVirmdiVWFJZjXb6y8sd1vvq3RG7nmkEJhWrAO
         UFHMmwEPbX/HBPxiX/1p4yD8VuzWhcMpiDb72JTcyZAnEczSPXE6fsz8jbmeXGYn1hOc
         WNXjylDxG53n7/iojHAxexp5lPoR90KBmyK9gs+Bix0d2vWSgqkHXMYyw0xD4WtGYsBU
         KrnM3MSFnk00imlu4FpFT2d8jin/BbUs3jtA/IKYAriZzkRumaRv8kj0FWdSwPBMXgIp
         OFrz1hGf3VPDcFv47fd8q67r76me+uORJm1sIUk56UnUMFYvcPBqBMgo5/wiR00nyaeF
         EgsQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796711447; x=1797316247; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xyrQYLZG06gt5BaxtykcAYbRm9gr66+4p7YzUnz2LN8=;
        b=QuFABrttpbDnmCN0+weQ5KKalgC+jX9n/qT3NZcyRI1fjTtd3uDzEOXSI+zv+6eRlt
         MErv9KczJlCs9PIdmJXb2+aDAsh8XTXA937ncsdnxrZFtxC2FkgQsxbgvFebOBSLTGpv
         aBJS5qBHetiPd4O7YOoa4j4hceg08Ua4Af9XHV/8+M5Mtzzi/BimskiHikUiRfhR1JpO
         U3J1FXIhR2GQBbrI7yHkdXVi2N1Aw0HXiAa/7N4982JO4tboS7MV/Znb4VDAPRetOoks
         W8H4rDB+t0qlmMiZtPa6siT0onRboxqbmgqSi53pGYC7asRPT7SeB9EbFr793VtW58KU
         hukg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711447; x=1797316247;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xyrQYLZG06gt5BaxtykcAYbRm9gr66+4p7YzUnz2LN8=;
        b=gGzndEzqQqUVmf5yAWkiTPIoPo6m7kNqqTaCruGqwdtjfKriCeIFYW/wbbcf7tt1Fv
         YbxFE19AHxJu0xeJY60d7B+bPawwRWeOT7253HoWQ31qoN5Pp4u1gfIqpXjM3SLj4WgS
         J+9cjpFfFttP07Soz31cVRZl5eRmx6WhWLhzYJmDZvIUOsLo7kcB2Od/wYRbEwW3k2Vc
         LnnHipBAvWZyq+9PZUvfZMABSjwSmc4bUG7A5BVqxJMT1NVht5vjj/i08yICu5oAwRpM
         evW6ThFS89DPXEaiIp7uSg23uQNQ5hnA8iG3KjF3fWRdSkHpjiUlRhnSJ4Bapec8tjuk
         +G7Q==
X-Forwarded-Encrypted: i=1; AL+hErGMDy7v/w/9IeYktQW0a90zcOhNzQJeI9lBAqlrwU290WLVzPez8qRVADkBLdF6janplLnljo0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuE8mvFUpTGGdpL9sHaDD9CP2lDdZU7yyJVt48S86VWBhwjKgm
	qe9a6N3Nznfm7+ekp6Y4rulWIIXRPmeSibw6Dqe+xYMvXQxomi+ndOVyoabi+6J6uL2Jzr/nP/w
	tDXEsoD/lXY/mZTh54Q5tyQGps2WNtK4=
X-Gm-Gg: AZFdTZcty2yopJi+MPLg/0OlDbllGEVzZLK7SfAdayMKjHxmWequtkNNz/eNkunktan
	aQPUcYCDHSQla1qBv88gTwv2PxiIyMhhhMei41TYTolNFkrvXWheEiJbHAbEUVBH92cfBMGY9zs
	sCaGzbsp+zvQnfxOARcrBhlsQZVcGUcj7ycCI5qNfiy/KFxk7dt56w5a/KWCjfNKyw1p4BJzYfC
	67GlTvecWMgfnxuDoSkP0mlXKhd1rxUX9bOcotfXGG7hn6KlRjLGYelvvVdT77D4EiQyQ69gDrL
	S1xLmLDKJJmuURlNxzQBUI2x4tDMVDA1+KhoW5Looj+l9DeXT+wBIaMwO3sCGDK66sW8hs+0J6G
	TldfqGZsmyIe0UJCqqdP/gUywV3auOWHAGbyHib8rsMrkjEwD3BnuwChxngCe4xT8RX8HNhgWUC
	BMMfLYMOcoFdCOAMimgqRjCdfOPNdy+k0GnRj3L0lsiq+xTPDGRxCMoQFuc4HFPvd1oP/qOmtTt
	8B4jHeOmarSFXWSISbdoGtj6CM+gsM=
X-Received: by 2002:a05:6122:c9c:b0:5f0:452a:7a1d with SMTP id
 71dfb90a1353d-5f0452a7ebbmr2426918e0c.14.1796711446432; Mon, 07 Dec 2026
 22:30:46 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk> <2026120809-stubble-disloyal-f8c7@gregkh>
In-Reply-To: <2026120809-stubble-disloyal-f8c7@gregkh>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 7 Dec 2026 23:30:35 -0700
X-Gm-Features: Aa3M54ogFNg04RELarvMFds4n8o15eY4qxNSdKRLr5VmeH1q-mSoboPSuLYzlTg
Message-ID: <CADvTj4odCeG-yxyxJahkLQ6wR0BjjE8RaZF8We1XuwHTRopOUw@mail.gmail.com>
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

On Mon, Dec 7, 2026 at 11:13=E2=80=AFPM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> On Mon, Dec 07, 2026 at 02:32:38PM -0700, Jens Axboe wrote:
> > Hi,
> >
> > ttys have no way of being told that a single read or write shouldn't
> > block. IOCB_NOWAIT is never looked at, and the files don't set
> > FMODE_NOWAIT, so RWF_NOWAIT fails and io_uring either punts tty IO to
> > io-wq or issues it inline once poll says the tty is ready, where it can
> > then sleep in io_uring_enter().
> >
> > Patches 1-2 are prep. The line discipline read and write ops get the
> > kiocb rather than the file, and the read op becomes an iov_iter based
> > one, which gets rid of the 64 byte bounce loop and the cookie
> > continuation in tty_read(). Patch 3 makes the tty core, n_tty, n_hdlc
> > and serport treat IOCB_NOWAIT like O_NONBLOCK, and patch 4 sets
> > FMODE_NOWAIT on tty and ptmx files. Patch 5 stops n_tty_write() from
> > failing a nowait write with -EINTR because io_uring task work is
> > pending, and patch 6 adds a selftest for the io_uring case.
> >
> > One behavior change to note from patch 2: with VMIN above 64, a
> > non-canonical read no longer returns after the first 64 bytes.
>
> So the goal here is to use io_uring for tty connections?  While that is
> cool, who actually needs this?  Are people doing lots of tty connections
> that they care about the overhead of a normal read/write?

We run systems with configurations such as 3 uarts running at 12M baud.

Would this help with that sort of use case?

> Ok, as I write this, I guess cell modems would care as that's how cpus
> are tied to them for network data, but even then, the overall speeds
> seem quite low to require io_uring.
>
> Anyway, sashiko turned up a few issues, if you want to address them?
>
> thanks,
>
> greg k-h
>
