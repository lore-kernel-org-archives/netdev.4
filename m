Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796434958;
	b=gDZmiNO8/EPqhlkKDv80K5kS/nKOYrH670+IzYZ6VWIuMs2g+np6kOTQyZba6uxt5ezI
	 7ki9UWKzSD3S8RJKLwRGWCWKODnv1evaTdBwS3koqpoo4oFSwGfDXT2GxVlQBIWr3aORj
	 L64+SqaZJC2s5fB9CxY5WILuSBSw/xSfsajbG2x04Sz/PVVOgbARO9A41jC9r9l5Ah74w
	 bf78JOPwzZicOKZ/CD0wdKPUps/p4JFYr5AfUklCz+f5QjZH08/kcBi+qrysS0qRiKhUs
	 ol1Sanm/0+j9GJpHzZop+31QRrW4wN1sjp4sLxUO0m60If+l/jz05xMipL6xbYwyySQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796434958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ZdwFQ62XqNUzhPWgpXfm0yWMtcxoXT2tl2LJyiS1Kog=;
	b=CdzclCv2f9S4/5PtjXsCuLWLlqc2T6N3bIFjoW/e2mEl1O3pvIXvXRPqkSOOLYLxcYsW
	 7r8yJlU7qZJVMn+UCIsq2OkLaDgRfhGL7ZMReXgmLiHMmDBlGCCCgJT0cUztRBJKBioJT
	 ulILfJ7Gwkf1rIJxnPAsyZPSCZ/R+Th9GfFUi5sxvCJv+I9S6Nl/XlGETJPTavT19td/Y
	 Iqb3kFZ/i8vokh0DORPXjXRQF5aGaxe+LCa6HtcDyNQPfQNWQs2qb/rfj+F0gCA7Tj3UH
	 smh66CrabinWpFQrQMwg8EIJg01yvhmClF588Dj8BvjtdHLBQomQ9PN3D64O9cS1J6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AeBkIVJ7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96443606A32D
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 01:42:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96443606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AeBkIVJ7
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-55e297d7a51so11223461cf.0
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 17:42:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796434957; cv=none;
        d=google.com; s=arc-20260327;
        b=QjzPaX2UWcXiVwOssPkjt2vXE2vA2MAyLFFugFNFvfYnivzh/kQnp5iToD7WNcdADz
         CU41dZHRZRGUn6DxKNteJkgFHQP5gHaD234tOylVLsrytuIGBlAGNnZlA31w2mDdSNJB
         qEAy+QM3MAeP8X1DvAE4QHoHjSamRhlcI8oFvcj8H51dkleKjCjuF1iMrfpNrDEgDR4M
         pPxcwaXwQkvHZqJtquG1lwYVh6vup5IwGSoHbntTTa+tE3NUZHZAWfx2+lfrRsc6M7zu
         rDBZRk53hqIs/mL4dgbu30fxh0WbUmC9ML+kNjc9htwzejCV2lxWJ0oLzueBYDu+c+Al
         w2Mg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ZdwFQ62XqNUzhPWgpXfm0yWMtcxoXT2tl2LJyiS1Kog=;
        fh=+V45enyNHmcnJqqQz/KGTQC+h52TZTkBwIuJZxniCbM=;
        b=q6MeEXF6zYIC7/Ca9y+3sQQ4Xys/FqF5W/7hSdrPhw8AwKZu2Jab6gfsKzUW55uUg1
         ACO6FVhFFM+YGc55wFxpmisoMVa5JEEf/q6ftg33TEfK2irliJmEBw/IZPhcBVPFK9O2
         9V9ep2vrYgK/wvgMBF8kJ0dRa7Tm+YcEq+Ib139UlI54q1XG9f6QBuBqbWLUf0IfaZ7W
         0xWqBPdAVlCMLQCdmTkwG6OgVJB58Wjo+AB7pHtEy2r3GVgC0S7Y4Ff7K9qJkc+GlSFW
         VFXQ3+ikIXpDLjAA4V5gycDSY592hTSYhA0QdvIi+eFyvYsQguFXFkdHjTODv52weyTM
         fPeQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796434957; x=1797039757; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZdwFQ62XqNUzhPWgpXfm0yWMtcxoXT2tl2LJyiS1Kog=;
        b=AeBkIVJ7QItTyaBieOB+I6062IbZtEUXtuoszdNCA4jffpybjelCDktzIoGu8Bczvq
         u0KppDgpgHuso/TnTc7fNqX4OPLXjYiNl6Se6iEdBTYfNik/TsWLxwIG/VoBmIJGWKZm
         7Q/I5erta6A+oo/+VdNO5JcySXV66mFsQES3MZnx33NJSyhJTJ4Ome5oXbgtwshCxeg0
         SQG0RGsv00pFYdCwUNx3bA0HKRxJdNL/O2aUEivnYl4k7neiuPiAHovxQHzjbwrg0t5c
         DkbA+fwxAHRsrwCf5Xmf0kucdWyXzzixAI3jiH4DrD7Jlea98AieL0H+MYVJE+6jeZTi
         E0vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796434957; x=1797039757;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZdwFQ62XqNUzhPWgpXfm0yWMtcxoXT2tl2LJyiS1Kog=;
        b=OdtlbPc448gJkrBOYfxXcbmDCy1afQjOntgypeL7NeElfmfC08SfyOG2IOI3EHTBuD
         L0G+qtSDzWd5jHaFA5WEX4P1FAe3wCg05jqA+CemB3sJH39ebM518ctZ3ZXjd1/xGhFe
         tP4oFQxwRh0EYjCOziXY3DrsaysRynHqnYXhAEjB4Fx7TcW7ouuVJgUohAKsIhh+pFaD
         hNlTs8DPL9gnJqSXWvd6uuG+5d7yqnwFD+fktLIa56nCoUHpIz5d0e3EBi480Pn8a7wd
         Nws58wsuUte2FuODKVktKaYTPdOcEEYey2VJvvH0YvP841sxcgaTzwpwJIpb9pvyvozN
         mp3Q==
X-Forwarded-Encrypted: i=1; AL+hErF/A98nKAt4Wfv2bbwBEW0s+czIIRh7LwTJttFKO/0QpvUmWrKWqVd/P1vIo2V9T4EwWzG52Qs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9gHimofjE82x2QZGJ8KWwJ0TdKUyJTyKQwWOsd7otQLEo9sOtN
	vLp0u6ruaVRMYh8FEa0qZ8mzxNeI3MHoV1yTs4R5dYbdltQ6sjI9XxpuL90UlUEEfc3QLzL2eUG
	490vZNdoA8CutccKhUOLTOyHamqA8y3I5Mu6fk5o=
X-Gm-Gg: AZFdTZeRxYQNXtk9UxD8ukK5p93+9ksGlGkl6poAr08BWZGpsbPLnyntOIxYRKScg2f
	t5cJu5ZIzrPkZQC0OfJD1iohpx1JyxJx0aeR4gpVkaiVRy+lsiEkNC7Tm3BU2qBOmv3JRoH+baB
	CO20gcpqq/2hdT2N4ZKu4/+UlkZx3LaS9xpzUWoXLddsVLnyCnmk0aGVgO38EI09fHdaCCYFbuB
	nxx0DRsSSwQTT1YGwV37aNMzJ9I35nr777P5g2Cm3CPl1TttHRPJwUvi7L7OeJ/thcCbSNTL5Y4
	woQk/SGXIFcFc8EcZVD/uUxO85YojKIz/c8RoZxkvkcCuI4qvkL4clqveuSiePeUiMOR95njRUc
	l/GOTldhXHeZcNlXUss84HOSbFbTMEk00Ex9hE5IOiyLBtJRek7Kur+h8WpsvDgn3HygrvSM=
X-Received: by 2002:a05:622a:2512:b0:536:5ee8:cca9 with SMTP id
 d75a77b69052e-55e3895e0femr67628151cf.12.1796434956652; Fri, 04 Dec 2026
 17:42:36 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAHC9VhSDYwekbzzZB3LwQG=hVVX0-wfFg0i2n2Y_MuyAtv7OWA@mail.gmail.com>
 <20261204163412.988198-1-luca.boccassi@gmail.com> <axNi4aU78yaigWx-@google.com>
 <CAMw=ZnSRLFGrvOQ+sgfebvq9cAg0qAc88P3_RyUJase6Ktqjhw@mail.gmail.com> <axNoQfXHYj0K1nOl@google.com>
In-Reply-To: <axNoQfXHYj0K1nOl@google.com>
From: Luca Boccassi <luca.boccassi@gmail.com>
Date: Sat, 5 Dec 2026 01:42:24 +0000
X-Gm-Features: Aa3M54oTm1QkpgUGI-b90ZDiiAJYirAH1B0gT8C1oOkXCrm1oorDi-hDHk477OY
Message-ID: <CAMw=ZnTZp_MZKfi4mfwA-A0PXWu5rgRtYuzVYRe8p-RfaMKjaA@mail.gmail.com>
Subject: Re: [PATCH v2 bpf-next 0/4] af_unix: Allow BPF LSM to filter
 SCM_RIGHTS at sendmsg()
To: Kuniyuki Iwashima <kuniyu@google.com>
Cc: paul@paul-moore.com, andrii@kernel.org, ast@kernel.org, 
	bpf@vger.kernel.org, casey@schaufler-ca.com, daniel@iogearbox.net, 
	eddyz87@gmail.com, gnoack@google.com, haoluo@google.com, jmorris@namei.org, 
	john.fastabend@gmail.com, jolsa@kernel.org, kpsingh@kernel.org, 
	kuni1840@gmail.com, linux-security-module@vger.kernel.org, 
	martin.lau@linux.dev, memxor@gmail.com, mic@digikod.net, 
	netdev@vger.kernel.org, omosnace@redhat.com, sdf@fomichev.me, 
	selinux@vger.kernel.org, serge@hallyn.com, song@kernel.org, 
	stephen.smalley.work@gmail.com, yonghong.song@linux.dev, brauner@kernel.org, 
	Lennart Poettering <lennart@poettering.net>
Content-Type: text/plain; charset="UTF-8"

On Sat, 5 Dec 2026 at 01:29, Kuniyuki Iwashima <kuniyu@google.com> wrote:
>
> On Sat, 05 Dec 2026 01:15:00 +0000, Luca Boccassi wrote:
> > On Sat, 5 Dec 2026 at 01:07, Kuniyuki Iwashima <kuniyu@google.com> wrote:
> > >
> > > On Fri, 04 Dec 2026 16:34:05 +0000, luca.boccassi@gmail.com wrote:
> > > > Hi Kuniyuki,
> > > >
> > > > Is there any update on this series? It turns out it's something we really, really need in systemd as well...
> > >
> > > Hmmm ... ??
> > >
> > > I remember Christian and Lennart didn't want the filtering
> > > capability with BPF and rather preferred just a socket option
> > > for all or nothing.
> > >
> > > What has been changed then ?  Any context ?
> >
> > I wasn't part of those talks, but what happened is that AI tools
> > figured out FUSE exists, and our security issue tracker is keeling
> > over :-)
> > So we really need to be able to install sender-side filters to stop
> > certain types of FDs, like FUSE ones, from being sent in the first
> > place...
>
> What's the preferred API ?
>
> e.g. the app wants to preserve fd order, etc.

Given the typical way these protocols are constructed is that an index
of each FD to identify it is passed in some custom format in the
message buffer, which means it's unrealistic the filter could do
something about it, I think the sensible way would be to preserve the
order, and if the Nth FD is dropped, every (eventual) FD past it is
dropped as well, and the FD counter is updated to reflect this? The
in-band index is typically checked against the received FD count, so
this should work out of the box.

E.g. if 4 FDs are sent, and the filter drops the 2nd, the 3rd and 4th
are dropped too, while the 1st one still goes through, and the message
has a FD count of 1.

I am not a kernel expert so I do not know whether this would be
expressed in the bpf-lsm program, or in the kernel code itself.

Christian/Lennart does this make sense?
