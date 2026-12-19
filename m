Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797642846;
	b=qHQa4vzNbusFzYWLHKW8V6rqSu7KeygiBAPN6B0I7ROaBnjBf7i7UStJQ+ZlGrwwU3Cg
	 5i5S3lARNT0/yYkiYy9Cvegyi7IUAZQ7LHDL/5cYVieeX/zVJVfJt1XglXb7GCr2prKtb
	 tLvj161dScL5FrGmgqgtInVGDsNopjD3zNRYeg9CPToyQAFDATmT/H6XAXsLy9TW3biUi
	 gMEJx8g3JwA00vTgcK6wY6UDe7CK7nhL3CPN2eGdiP/4PTWG0omPSB4U00OKuZZagHmyI
	 S2LR2XHe6fkoIwK/Yc9V8UBjNprRRja1YH1i0olcV0Adpb/dTKLnwBHwKaSO6AcfqnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pAO02CXV0NzBr1e7DVItKclHFNSMmud1Wz/+feiJUic=;
	b=X7FExQ/uIjUEdbYcr+8Hg2kDZ6L3ZUXUa8F5W5xKrVN7uCuDYd4gJug9C1ASXuOoiyGS
	 9t4nZubl91qlaoT+FSlJZnpBMRWMy3H08vHBbRhCN4XD0J4NQ7zLyGfDshZo7k/T/CzwU
	 0uqGXQ5vdVEDDCnvG6OemerPgN0QbzaBzpChok6MFayBcc+weE2tTUYEp5W/J9zIeBmKa
	 /i83O7oY2I2dRE+0MyA5xgyzjMXsJNErGwUKvs13CNw5VZDhlotYb0z94oyZUJOokqnNn
	 h2fsS7Dj2WCWpTWAa4fcSjqDxiS+z+GMIhxF2CyYqwO4WGmsBGTqDwEdHqR9gTILzxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gAicVbdJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.171
Received: from mail-vk1-f171.google.com (mail-vk1-f171.google.com [209.85.221.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69016606A32E
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 01:14:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69016606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gAicVbdJ
Received: by mail-vk1-f171.google.com with SMTP id 71dfb90a1353d-5f1cecbcc5dso292916e0c.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 17:14:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797642845; cv=none;
        d=google.com; s=arc-20260327;
        b=LLrD7/0Xrozt2YD9SOg3VG+nE1RZNP1yAWSJVV8dAM75RYhMEpi6RkHjiSxDtkUNnF
         IkjiOLOYfieSrCj4vXE2dgGE37Bob7Ma47ndZsJXA04E1loniuoYHMkzJ28jDcNpcLu5
         xyGW2Mt7RQRhnANx3gezhKzhM6b4I6YmkiJRvEQVukOGsDyQKlaUoCuhM4dwlWCC5QDM
         SeraOgsx6/+8Py5jHiBzcrtSLIGAiaPt03jAlkK9cGQdX0Zj/cItcr2IypMpfN4Oa2K2
         6PEl0D3cHPBIPgjA7+SL44ykyQrhF6Sxub2tBATrQAPHiu1Bh64BTe5BYGQyEd+2ix9w
         IIgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pAO02CXV0NzBr1e7DVItKclHFNSMmud1Wz/+feiJUic=;
        fh=Itqym6jXIaopcq/RF83sYcNffFH6W3AmbNvQxg6Q0qc=;
        b=bYXLyeRVpU8CGvMvFMwWL+C3j5Mc6F0FCbtThbka0RhHwPJuHqCj96wJ1lJLAvip5H
         4Z9tDZAt3JFjt+D7I+HnmHoue5fOhOJJ98hikRrqs4HFSzhX8D80oOdaWUwmeDO+2tnl
         pCW9hpzkVAOYBqp1OwH1jpeOKzbGGSivEh0+kHHPYSR5JLDZcRp6ACJQ1bUqfJ6xSrQo
         3cgEI4C4Iub/5OLBm4Wf/ybLtXHI0B6niefONn/ReunDVEtL1jKntyljfdBjaQhrR9N9
         XB/TVemB1jPnqFe4keCOLfY6rabBzTqSxEM6EiIy6lPS5eVdavZU+aY6rIRwYfzbKMu9
         GhuA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797642845; x=1798247645; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pAO02CXV0NzBr1e7DVItKclHFNSMmud1Wz/+feiJUic=;
        b=gAicVbdJkVOaGT9B9JtQN/z4KO+Wbt4f5SR7ML9Frf3kUlo1FdyauxHGexVMj8xP3q
         UU+AaYJtg3S30zA8+jjsWZyz8xxncDJ8wtBnrn+uCBBoloaQLBGtMsK8m1ooJeUk6dFT
         /JGl7w2nRIrJUJIRKoCgCx+cft5ru7DeWpod/UFaJihwa5qEGoYgVyj+cJJzLSnMLO3z
         NpvNcrSKVrbkuAanTClgbtGljI0gnvyi6p4JBKYsMkmtmcI9FMOCm7wtLL+dMZpA82dR
         nknCBtRhTZuVABYSNpr0c70d+YFXItfK7qqzI/oeZGu197BPwzUiNtVljQy5vlDyLKiI
         6dTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797642845; x=1798247645;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pAO02CXV0NzBr1e7DVItKclHFNSMmud1Wz/+feiJUic=;
        b=hk/KCBMWabA37TmEEkJG4+t8CM2T+pOied67eJnIzaTxopdoGRBrp54Ok/XK74+N2v
         1wHLIVSKQlhtsN0rGOVZJxF8PYIugbocRk7r9Vh8M10F2+objK354Pl2jyEZPyWGvBJT
         jTCWwb6FAvi3HZjJ6PA9UJJvHVyDVh/0+CoPEdotbF8JqCtegm2XNnE1E24exYCVZUCS
         43fLcXuOfnfUyXLIVAoGMo0CQaIg1tcVI/RgREiIG0u6K+dtckQZ9Y8QqIllkE0nFl9j
         dJ1BHQqtJUW1B0hqGjwqrTgBZt0oca+ZGtn5+AFnAhUzlbkosXFI6M/kzUIJ7xZAzgFv
         9fMA==
X-Forwarded-Encrypted: i=1; AL+hErG0tICz7Br6jaE/qbclX9Ajw1i1BY6yjdXCpi0d2mfvzSYUpRVEGcZ9epPBkLP/YDrDfB6RoZQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpgKFzNKAxr5+GVHmqQjVGhMR2l3RSt9f4/rD9tZoe5v3yLupX
	BLYmv71zCiZlZJKjohROB8Cjef1aovyeT0qwO+a4Q6xrDA0AimPo1eNRLS16geqGqXsNMbRAJJh
	WyXoI8cLhu22O9EyaOp3JCCJM1MY626Y=
X-Gm-Gg: AZFdTZfUL6dt+DFFg1kVYmzNkO5P3gu7dL7F2eKW/gFoh3+FH5ZkDZsDmVxYSDPRyBl
	CPREJ9jX7euc/QpcxmZd/WKp60/Lb+yLP/PMD7MGE+P3Ot7Om/D5vESPsOVu6Iduax7OexLawWv
	PM+lpisI81fJAnl7ynPRyTpMQca/qk2RF2udnSll2yNNxLeuna/8fA3hVaUnZPJicsUBG2Xhgk5
	xKxn5KWtteTRSk213+4z7rlkFvYWpzFpY3JdnmSCn1BFvqNd0SH/dXXkzPOdSPfJP0bxk/g1khO
	2yQ9ct4EOnsMKgf+bvZV6dDXVYJI6ROClZv7ofC5oBPlmVdLhZNq3NnpF4Ougdou5YFOpcmcu1U
	Ao3CgWLWgYaz/Zgc11Fe4dsZ5bQpoToZsGH9LWbSbDk/5zhfzhlNQfnybvx559oiRRYcRBWwGB7
	nB1t5Kgt3/8XN+DaZs8ymDssy00DNvTqo8G8+y5v7kCq7mLhU6CbRmkc7ilpORvd8F3eqDtFXhV
	Hqe53kzguOZjQ4gEFxxqWO9iQX3hQ9HeB2xlqVglELR/1yv7aO8
X-Received: by 2002:a05:6102:292a:b0:7dd:8c0b:ba05 with SMTP id
 ada2fe7eead31-7dd908c41b7mr94284137.32.1797642845292; Fri, 18 Dec 2026
 17:14:05 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-submit-acx00-phy-stats-v1-v7-0-d32bb6de5669@gmail.com>
 <20261210-submit-acx00-phy-stats-v1-v7-2-d32bb6de5669@gmail.com>
 <2d96ae6c-8e91-43b0-9a20-1d5887273737@lunn.ch> <20261218165645.3d0311dc@kernel.org>
In-Reply-To: <20261218165645.3d0311dc@kernel.org>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 18 Dec 2026 18:13:54 -0700
X-Gm-Features: Aa3M54qcrg_K2lAoYY2As__-EMNVO8InXFt6vvWXNYYxQkOZ-txpBJRYf6NsvpA
Message-ID: <CADvTj4oP5Qn2OBghSo2B9+3hQvXqLGc48r=BUSWfzinY61M=xQ@mail.gmail.com>
Subject: Re: [PATCH net-next v7 2/3] ethtool: document PHY-dependent receive
 counter coverage
To: Jakub Kicinski <kuba@kernel.org>
Cc: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
	Russell King <linux@armlinux.org.uk>, Willem de Bruijn <willemb@google.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Oleksij Rempel <o.rempel@pengutronix.de>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 5:56=E2=80=AFPM Jakub Kicinski <kuba@kernel.org> wr=
ote:
>
> On Wed, 16 Dec 2026 14:23:35 +0100 Andrew Lunn wrote:
> > On Thu, Dec 10, 2026 at 05:17:56PM -0700, James Hilliard wrote:
> > > A PHY can count a frame with a bad FCS in its receive frame, byte and
> > > error counters. In particular, a frame error count does not tell us h=
ow
> > > many bytes were in the damaged frames. Describing both rx_packets and
> > > rx_bytes as successful traffic implies a guarantee that these hardwar=
e
> > > counters cannot provide directly.
> > >
> > > Document that RxFrames and RxOctets may include errored traffic and t=
hat
> > > RxErrors can overlap RxFrames. This also covers PHYs that count only
> > > successful frames, without changing the values their drivers report.
> > >
> > > Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> >
> > Reviewed-by: Andrew Lunn <andrew@lunn.ch>
>
> "may or may not" sort of definitions are pretty useless for the
> consumers IMHO. The commit message talks about how hard it
> is to subtract bad bytes, but the documentation now adds:
>
>   +Do not assume that adding ``RxErrors`` to ``RxFrames`` gives a total.
>
> So frames.. AFAICT there was some back and forth on this topic (why not
> subtract errors in drivers which need it), but I think we swung too far
> back.

So, doing subtraction like this is somewhat complicated when
it comes to correctly handling edge cases, the values are polled
separately which makes things somewhat complex as you don't
really get an atomic snapshot of both values at the same time.

We can do subtractions for frame counters but not byte counters,
in fact it's AFAIU entirely impossible to do for the byte counters
since the hardware does not report error bytes.

Since these are likely rarely used diagnostics I think it's probably
good enough to just report them more or less as-is from the PHY
registers.

> In my mind the definition of "success packets/bytes" should
> be what was passed to the next layer.

From my analysis, that isn't possible with this hardware as there
are frames which affect the PHY counters but appear impossible
to forward to the MAC.

> If we truly can't do the
> math that's fine, let's add a small asterisk. But let's _try_
> to have consistent definition across the devices.

I mean, we can't do it with bytes on this hardware since the PHY
hardware does not report error byte counts, and we know the
bytes it counts include frames that increment the error frame
counter.

I'm guessing precise behavior will vary a bit in practice between
hardware so a looser definition is probably the most practical
option.
