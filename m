Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796011095;
	b=mWaEq7sG1SBDKKwZ7aBvQMzNJs4QqUz3ZGvQIZ1DO8Zj+J2z4oTdRdfjWjIJMAQRej9j
	 7c5Im11jJEy9Fj9T/jgRMKQs4VGMqiZ+tATIzRsu8o7RnJY/6UUpPQFywHDBl5N+FClgF
	 0xnx9SW9jmInIhEcI2mCKEC6dapMlq8I2rCN6h0AUDzY8KdyvmEeOf7gyQt/SOQ3jwJUC
	 7/kuBjUhbruzhf1pcikyzYAGI9iqCpOQcwkHCmZOtNi+EEssa04vpw+AyFgjDxEMcIzdi
	 2NEQGiruviaDc53f9n+acSpa/SopcbupljITNMeQT+BwoKoGR5stw/8xdAiS5tWQQtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796011095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=vmWawePf6QDcOBtRhkSLmV1xKEAVP51DyDF+85c96Y8=;
	b=dsuF6spcdLUrx72pMH1rzT5tHKVT/0J9xVUNAXrPxZcQByZhqyYXBRj3qdGHAlC8m9PT
	 ycg+L8ZmA+abtbXNySiX0dGLMMl0V9s5azGAx+5HbP9D6WkOVwJRtzVyYEV74gpcTld9n
	 IvSXcM1RtXlBcu9VOpaUvehZXD13+/EcUf4DFcJaPMzqoS4HsKQ8XmslgDqsnx1rtkCNA
	 JoKBTQx3XW1bzau6FMWmsNeN/ZGu6Qytz7KcjVM1ZGbDKQOMzPcltHovtyF9GAxLmpTcG
	 951MM+4yHdEXSeEkWEgvvL+rXN/uZr8v99lzsjnVxs6SCuEX2Fx5sH60zhnbFahBBiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=octane.security;
	spf=pass smtp.mailfrom=octane.security;
	dkim=pass header.d=octane.security header.i=@octane.security header.a=rsa-sha256 header.s=google header.b=duVoC5EK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2290606A33D
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 03:58:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2290606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=octane.security
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=octane.security
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=octane.security header.i=@octane.security header.a=rsa-sha256 header.s=google header.b=duVoC5EK
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so81495755e9.3
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 19:58:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796011093; cv=none;
        d=google.com; s=arc-20260327;
        b=LNSpVKGFWPoflj3xaYVX0tTVQFzSgm/K9sBbJcviImPjNvWe/ct0gjzSW/LMBCQrIh
         RGw0Iaa+tyGdBeRlrbs9FUmmaWGhCD+DACx0lteosUVGYveSi2faddV0E6rvDXrkj4My
         BnjAjCYjKFBTNpybrrvDmm5LfV3f0XJXMHwWHde4OtPiUGr0t2rRpO526qJPl2y8po8T
         M+jv2Ikb+wK8iHI2rHHsCFAsJldT2VQYdH7QASUntnLKFmcrsyhl0/EMUlokeWQ5qDmx
         nOFEP0tGGP8oLTugMA+c6E/EpGRLya/vt7Z2+wookxQZdNoiF9TFRJy7msei/C32qEGv
         rZRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vmWawePf6QDcOBtRhkSLmV1xKEAVP51DyDF+85c96Y8=;
        fh=KR9rw3WyLc6LlEXjN63NKT3ZyI3U+h3Gbv6VnUGd5p8=;
        b=dOWRWbbXjJzKGXTkXjiBUAZ2yMTkWBUPngaIJx3pSUmJVDmba881ERz9EQW0Spwbw8
         cSew9qgxLVL6Ojk2fWgEe8TY7Dh3Er4dL7wrQ9tN/g9UH1Jja+NWngunmjAReAesOKEs
         dFzw+nEpJNs3xfYGmsMu72e1ZrRoBwdvkK252SvN7gEafogIy9cs9KTFT/aT/Ny8X6dN
         iOzh6s8NRhsIeCL61S+6p+CqAYrCn90MBF4wwsU38LPZZhXlIcrCyuefGZ6T2BRvt27A
         RA+9Aa2NIw44XseI5hmNKudUqhmnFHSDHwGiQ6vDIzMmrmYwjXayL5yfwNqq7OgeAInP
         g23Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=octane.security; s=google; t=1796011093; x=1796615893; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vmWawePf6QDcOBtRhkSLmV1xKEAVP51DyDF+85c96Y8=;
        b=duVoC5EKBpyhyiQX7QMKuupp02JmtWaDerzJNY1iO9JrVb+sL2hD+CEBn2Tbc/EJ2/
         xyItD2w0VDD7yeueQjcyGpOWpqAzwX52eiH7Px9e/XI9rAGQg2yGMC8CcNrzkPDUO0hF
         FSV09cHqmUQYBfzH38v6bXnNpkv5LZuVSMjjdjpC4k2tXswXAhCs7d96fIwwv4LouWqv
         OTZk1hKkjUXKooa50nOWtCPZ/tQyRHHvGbLRFp+F3IFCsd63U42MovQEvJjvVfYvgNo1
         FGHXZsIbKAsT9Igv1Z0SFFmC9oXJm7swIL1j81k/YNBXzktavnV1v3CNh4meOYLsoh84
         A8MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796011093; x=1796615893;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vmWawePf6QDcOBtRhkSLmV1xKEAVP51DyDF+85c96Y8=;
        b=tcHSZ5T/esaUGTMhLhN/qqKbHSx0KNr6ueh7cHkhTX5hxN3+aAM5ZJPq3ykUsTe7fV
         wdq/EWBWO/e1Bs6WkAW8yZiDX8ArV5gWayMmwBk6F5IAAM0pLlJCix4tJGEEvWnN8Rxs
         tztVjkjYrpFAVS3q4eQKHOqO9YDLbEzD6qPzV40GjBxxf9beCAAiYX23auJeXWwpOWdp
         bXvlxyK/LmJDkIEGMGgPB825mrpSdQ+JpYDCFvwmAKO40g6x4q3k5XPFFoIfn1iq6fRl
         5rL5liXGEm38H8dGeMIcjZIVkTfu7pwnT2PAxsHrN9zE3eLYIKpSA+2Ir3/D2euHWb9G
         l1Zw==
X-Gm-Message-State: APuU4Z8shp/nQwca8OXemd0n0ZoKQZRK5Ejm7yYJF7jhISeT3Iwj/lMK
	wrKoDhcY79ovG68NG6MAxYxvFj6YQRHg93EtwN19lN1dmmddCXAgJ8ayN+zfBipRp1GRxc3/f84
	fBkgcQ6n4Y0sTM7cPcbcSdUpriBi+wAWkdD03hWFhGA==
X-Gm-Gg: AZFdTZclGjcI/o9QubsjT1ZC63q1Cp2IPSa+Bjpjsq7cgHaaRmYWWJd0bIHPYY5+hQr
	X0EJFXUX7SrxvpvdBgU1asEaxpYcH/OSRAlWdmddYvluhBBHTx5OIO1tSgUgB4wgJEqivmKoDsk
	slXmNnmI63OxY1mdrsogOHc7fu5f6oh+y0XW9wIOzLCqx/OsS0YJzzmAgjz7dj1UsIGLo/wLej0
	y5yAMoDGb5dZpEjKPbmftKsVsaMVq3ibKQwfeT0BtWXwGzYl2JWfSYGt9zD1mQ80b9hG0IalLDn
	LWSJdScEjADWPigv6LlovkNBB1+c0P+o1lSq8SAjJRPhTmNK7xv2P9vNaNvisyKa1r63yqm0Uu8
	Q48f0e2A0eLXuKNfIOaNXpoZXIU0ccaUbARqpnrAHBs2ziYp/3ymxw7dDcVL0HQa0jN6yGG5e8d
	LWg3hARmad+r+p3Mcn81kRwJA=
X-Received: by 2002:a05:600c:a117:b0:4bb:a5e1:7497 with SMTP id
 5b1f17b1804b1-4bba5e18d83mr245963785e9.32.1796011092905; Sun, 29 Nov 2026
 19:58:12 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119040253.15986-1-shubham@octane.security>
 <20261119040253.15986-4-shubham@octane.security> <20261126124026.GZ31322@horms.kernel.org>
In-Reply-To: <20261126124026.GZ31322@horms.kernel.org>
From: Shubham Antil <shubham@octane.security>
Date: Mon, 30 Nov 2026 09:28:01 +0530
X-Gm-Features: Aa3M54oXaGjMjjbnAy1x8yYP9-FQAEFwOtvaA1oXDgWzlifxoElcrp9VGELHFWY
Message-ID: <CAEBzjKH0mR+eP-RQ0NnO8jE6_qzjFWUuLnNTZocfSvjf18536Q@mail.gmail.com>
Subject: Re: [PATCH net v8 3/4] nfc: nci: uart: quiesce callbacks during teardown
To: Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org, oe-linux-nfc@lists.linux.dev, david@ixit.cz, 
	gio@octane.security
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Simon,

Thanks for the review.

I have reworked the changes into four smaller, independent patch sets,
separating the core, UART lifecycle, firmware admission, and firmware
teardown changes. I will submit them as separate v9 threads and note
the dependencies in the cover letters.

Regards,
Shubham Antil

On Thu, Nov 26, 2026 at 6:10=E2=80=AFPM Simon Horman <horms@kernel.org> wro=
te:
>
> On Thu, Nov 19, 2026 at 09:32:52AM +0530, Shubham Antil wrote:
> > The UART write worker can miss a wakeup while handing SENDING back to a
> > producer.  Teardown also has no state which prevents a new wakeup from
> > queuing work after the close path starts cancelling it.
> >
> > The Marvell open path has a related publication window.  It registers t=
he
> > NCI device before publishing the UART back-pointers, so an early open c=
an
> > use unset transport state or lose the controller response.
> >
> > Serialize transmit scheduling and the worker's final state transition.
> > When a transmit burst is active, record a wakeup before consulting the
> > shared queue.  A partial skb can temporarily be owned only by the worke=
r,
> > and an empty-queue test in that window would otherwise discard the sole=
 tty
> > wakeup.  Once quiescing starts, block new work and cancel the worker
> > synchronously.  Track an active transmit burst across partial writes an=
d
> > worker restarts so each tx_start() has exactly one tx_done(), including
> > when close interrupts the burst.  Protect tx_skb with the same lock as =
the
> > transmit state.
> >
> > Publish the Marvell UART back-pointers before NCI registration, but kee=
p
> > UART callbacks gated until nci_register_device() has initialized the co=
re
> > queues.  Add a core ready callback immediately before public registrati=
on
> > so transport state is visible before an early device-open can submit it=
s
> > first reset.  Keep the generic ready publication after transport open a=
s an
> > idempotent fallback.  Gate receive parsing on an active firmware downlo=
ad,
> > NCI_UP, or NCI_INIT.  Bytes rejected outside those states discard any
> > partial parser state and still unthrottle the tty, so a later reset
> > response cannot be spliced into an old frame and a throttled peer canno=
t
> > remain asleep.
> >
> > Before the close-time reset, close command admission and drain a respon=
se
> > already owned by the NCI receive worker before cancelling command work.
> > Make the response and command workers honor that closing gate, then reo=
pen
> > it only for the reset exchange and a driver's final close command.  Can=
cel
> > commands after both synchronous stages so a signal cannot leave its skb=
 for
> > the next open.  This also preserves close callbacks which legitimately
> > submit a final proprietary command.  A late response therefore cannot m=
ake
> > an old command runnable after cancellation.
> >
> > Ask the transport to finish complete queued frames and wait for both th=
e
> > UART queue and tty driver buffer with a bounded timeout.  Keep a partia=
l
> > frame intact while a reset exchange remains possible.  If framing canno=
t
> > be preserved, skip the reset, stop the writer, flush the tty driver's
> > output, and release the unsent data.  Leave that line-discipline instan=
ce
> > poisoned so a later NCI open cannot append bytes; recovery requires clo=
sing
> > and selecting the line discipline again.  Clear receive parser state af=
ter
> > the transport flush and immediately before reset admission opens.  Retr=
y a
> > partial write from the bounded flush itself, so line-discipline close d=
oes
> > not depend on a write-wakeup callback which its write lock prevents.
> >
> > Keep tty->disc_data and receive admission valid while the transport clo=
se
> > performs its reset exchange.  Stop generic callbacks afterward, halt th=
e
> > controller while its device-managed reset GPIO is still valid, and with=
draw
> > the UART back-pointers before releasing private state.  Apply the same
> > barriers to the failed-open path and document the sleep, lifetime, and
> > queue-ownership contracts of the lifecycle helpers.
> >
> > Discovered during an AI-assisted source audit using OpenAI Codex,
> > gpt-5.6-sol.  Patch development and test planning used the same assista=
nt.
> > Confirmed with repeated NCI UART registration, device-open, and hangup
> > cycles using an unmodified kernel and a pty-backed user-space controlle=
r;
> > no error injection was used.
> >
> > With the fix applied, the final v8 registration/publication reproducer
> > passed 5 cycles under KASAN, UBSAN, and lockdep, and 5 cycles under
> > strict-mode KCSAN.  Lifecycle testing observed all four expected CORE_R=
ESET
> > commands in each of 5 cycles under both configurations.  No physical
> > Marvell controller was available, and no in-tree selftest covers this U=
ART
> > path.
> >
> > Fixes: 9961127d4bce ("NFC: nci: add generic uart support")
> > Fixes: e097dc624f78 ("NFC: nfcmrvl: add UART driver")
> > Signed-off-by: Shubham Antil <shubham@octane.security>
> > ---
> >  drivers/nfc/nfcmrvl/main.c    |  40 +++-
> >  drivers/nfc/nfcmrvl/nfcmrvl.h |   4 +
> >  drivers/nfc/nfcmrvl/uart.c    |  60 +++++-
> >  include/net/nfc/nci_core.h    |  20 ++
> >  net/nfc/core.c                |   7 +-
> >  net/nfc/nci/core.c            |  73 +++++--
> >  net/nfc/nci/rsp.c             |   3 +
> >  net/nfc/nci/uart.c            | 347 +++++++++++++++++++++++++++++++---
> >  8 files changed, 496 insertions(+), 58 deletions(-)
>
> Hi Shubham,
>
> This patch is large and complex.
> It adds both core changes and a driver implementation of them.
> Please consider splitting this up into smaller steps.
>
> I have similar concerns about the complexity of patches 1/4 and 4/4.
>
> And, less critically, patch 2/4 could be split into a patch
> that adds READ/WRITE_ONCE annotations, followed by one that fixes
> the bug described there.
>
> Given the overall complexity here, you may wish to consider multiple
> patch-sets; the bugs described seem independent of each other.
>
> I suggest splitting things up because smaller patch-sets are easier to
> advance than larger ones. And the current series seems too large to me,
> even if split into smaller patches.
>
