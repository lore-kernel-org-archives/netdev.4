Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798896768;
	b=4gsNFzVsqE6re5QeJEJzeaVhpz71X2/0A35Y0ycxlBIHbJuatVpthTnJucQPzeAN1XPH
	 rDyqxPDg/TQLZ4l48I34CDL70T00nx/YvlXog9s2jUbnSqbooLxzpjjTaAs13z4wimHNr
	 ioAA5iXJho9JkbTmv8Yp3RfEvwhhnE4SYSw2uSNr5Y/hNQHH9jg8zsDnYV0ublq+ig/U4
	 3rgoM3Ir2yhUp5qn6w+LfoguRvSX6XymdWF0RD78PzwTfJiPQLwjLQL/gPmu66bIREJ7Z
	 MrkvP/QexTpRnZaT+WAphRB6EP8hV1yILfCvltRCKbE2/qfA1OU3iMH739NkCGRR1EQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798896768;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=27hoH4Ebsd/QmMuzvP4dFV7ErXWZ+wwWLVX2u6BqKOI=;
	b=ifqChPAxFDtewsn5eE/mdg39jvrGmt3HeQHOSGAEvcGlw1W9vqSu8CsYELdPxUxNiCvJ
	 7n8wBJ8R2t7GpD89qj4C44KB/OgZyl/GOtLyuQnbXf+fmSFHhY3SkPlHEM+m1WHTcYH1S
	 HMCZmHxFwMW8haop9tXQG3xaJeBQq85+/QydQcLNGRoANmQ+S6qIbk2EBhHHHR3IGq8Lk
	 mZ/F246fxtCcpnTZHsaSd0LR73SO+yQgJiW+ifKi9u/sv5X0LMljnmEzBvHT/25+rJdqi
	 NhglXIm6TQP/nCGfJ5UXObsIy9g3ZUnezQV8xHpkWCmXZZoL7y2IJ8xXZRRLy9SJ/bA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R4f9Sgyf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.42
Received: from mail-oa1-f42.google.com (mail-oa1-f42.google.com [209.85.160.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC376606A31F
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 13:32:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC376606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R4f9Sgyf
Received: by mail-oa1-f42.google.com with SMTP id 586e51a60fabf-531cbd66feeso1396264fac.1
        for <netdev@vger.kernel.org>; Sat, 02 Jan 2027 05:32:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798896767; cv=none;
        d=google.com; s=arc-20260327;
        b=BU13MexSPvtBLNPpc8HqbadVxkDXr/61U2PRsszEUQnlZRdZbX0GGxO6QClGzxmTs8
         Ap89EKU8lWQpntqxioCmX/P90hCzPNRya08vTEKOUff5QzggZvcWxk9u+Df38jmtHjrg
         ZwhoOyuBqpR8IdLW9RTlkbvLlYO9HVKq2F2VyUKekVMuSr3QpfQCYWSQs58kdnmlIW2v
         s+sa08vv4y7B89EQASPP2zt5gefOk259PeS5hapVm1EVR/IHXiYZVFl01o2Q+7oQ8uJf
         2o5Mk/5VA5w9M9mqKR9cvE9C4qUUIcKlzswNMk7RARtfO81YmeA5An8xNRRo09X8O1eV
         O7QQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=27hoH4Ebsd/QmMuzvP4dFV7ErXWZ+wwWLVX2u6BqKOI=;
        fh=icXVe57wUhcGKqyriF64Nx5gPhBukSU0Jyv2Fv4BJDk=;
        b=Kn3Kfq0tigId4vPOGJXs7UytITzgZyVXtLmhV+rCTcwQiItZTcSEeAeXoHm8ZpZnxt
         /o6JbAEIlvkcvtNmG1axrLd7pfDVsd0lsgxEP3KGu/oHkjxM5cC0QnO+VRwzMR3QOKxI
         at5QgcpdY0g3GvSS7BJ09mL0KcYsrnX86rl/yhF/QRKAz2c/n4iv3/DDSDSyXDjdmwbg
         OWd+5Z92dVU4QZfwjZjaSnYydG7L6DQaj8XcZfFlfZ8d4ZgqUuln8sE7Xkv5nxAjV5Ku
         dT9HVPbymJXT2X0zD/clRWyr1eWF23Z1ux865/wkuVaDuy9aKSBa9s5wePGjjgt5Wp2k
         NQ8A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798896767; x=1799501567; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=27hoH4Ebsd/QmMuzvP4dFV7ErXWZ+wwWLVX2u6BqKOI=;
        b=R4f9Sgyf1vI+f13T+5QgQW2uW77gneDWaR36DWOBzOK7pA/DGV4GVgJFtFFCx4FjdK
         HoF7Jdyvk9VOM1PIEIqibfRuIzxLck1+JPeq1HdRyAIf4fb6PbT4w3btLXbhTKSQXom0
         mcw38A9PuNAJmv+24ow05FJ8enTnw1YHmJhihmmnmIU3OvtjINL1eNJX+g5N5vyDmcVl
         BvyHQYfobou0myZVteP+oH0RSUMK8Ziigya/EFygnhEBzmuaH/dzGBCYsL7/GzbIJM3i
         atTRpdOCFuXYQCFqOB+CsEHe6+iBqU7JSRGUYA7SaSQQNTZ8202jGDq0Q12gCZPywyN3
         9C/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798896767; x=1799501567;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=27hoH4Ebsd/QmMuzvP4dFV7ErXWZ+wwWLVX2u6BqKOI=;
        b=LPLk8FmIRrOqwl7Aq+7X20aBaDPYBpqYNblpJ59kJTD03XAwI+NfqtZSgx03MXf9Qp
         ZFfsutNtny0nbPkHl8MH/5ooogOPgGI6i+wos3SoNIX5QofqaJEHaNPyTs03B+g+DBrB
         rOa61xtJb3fKbtInkmcrnxIE/5K9eBLZZ9DwazNjfV9a/WCRQ3W+SpL7J58AwzmtEDIx
         Bpi5PpJ9TfbzWIca46gttW0gBncsz6jffVZcS2CI9XK04MN2oz7SkyY6gHiTjBkBs4pA
         jiUm+HdIzuprRicz4c4K+yBMU+tN1sqD079rIPswdW8GbvVZFX7ISbhtLHIE+2uUU7+F
         mMgA==
X-Forwarded-Encrypted: i=1; AL+hErEsAh0J49mYxnQXgk4C31H8cgH0F4lwFSJU4vHZE7gugi6aUiT0oUC2Y6HtQ64kbkK1vmlpSvc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGLueMRh6axpS/Z6hn8rHpq6No/KSbPHCK9IHCHcgzi6uvPxuI
	6GNf9ef/NYCkBUXB+Y7evw5beaxKVsX9GJNY1sonet+onUbzPoN9yCY8x/vhCsRwufzxOyspCv/
	Xlp4RnPjQhzB/KEG45jlqc16zUKt8g8U=
X-Gm-Gg: AZFdTZfNS/22TGh4+LZttSRz1v5NPVnENQX4yhUYHPmtH0Zn55Xm/49z6ZyykZyNTZk
	gsECweZqYKxGPtx8JyaudJepqjtFcBRF3uPdxC83K5Q3GvY6JvSGnxIUGnAt7BkAEs+25eQex+X
	WNtjE6RtHisfS23z+BDduygBwrhF9g8W/KD9z82K/K5+/lOSFBGKmvdtxpmwuXoYwgOe+otIOSl
	ipnVLHbBDyFdKiC2h9Ys+M40KdXX/+aZH26/UaZijg8BuYO/sznX6GfteGTrAbx722RK2IhsFqV
	/bfFRPlv90nIPcFQS/O2j2hIdabHPpxH9uh5brBnk5srYSkMC8ZS9CuT/div5aQnD0WIpr479au
	+bJCanEWnHbmiaopGb5PDhYJaOQ/dwyejROFbrH2sYy/+RDVjj8PqAik+htsU4X+r0hM77uNFPD
	eUrKYc5FVkbfvwADlQ5atDfr/uERsP1wPKAZXqgxlPf48pzMKi+iFk/6W43iQwrGMPmSdADt0=
X-Received: by 2002:a05:6870:478d:b0:4c8:1104:d1f4 with SMTP id
 586e51a60fabf-51a783e0013mr31192186fac.44.1798896766681; Sat, 02 Jan 2027
 05:32:46 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20270101032431.31469-1-kerneljasonxing@gmail.com>
 <20270101032431.31469-4-kerneljasonxing@gmail.com> <sashiko-outbox-295152@kernel.org>
In-Reply-To: <sashiko-outbox-295152@kernel.org>
From: Jason Xing <kerneljasonxing@gmail.com>
Date: Sat, 2 Jan 2027 21:32:09 +0800
X-Gm-Features: Aa3M54o32S4cnrDQwuY3udtYBD4HRraAGP-77YtzSSxWehVRpnsMYCRpopgNAXw
Message-ID: <CAL+tcoCGEFfFgb2ex-PS4v_5gyWJC+zrfsWK5g_rer=2Wcsfjw@mail.gmail.com>
Subject: Re: [PATCH net 3/4] igc: convert RX hardware timestamps in NAPI to
 fix UAF and pointer leaks
To: sashiko-reviews@lists.linux.dev, Willem de Bruijn <willemb@google.com>, 
	David Miller <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "Nguyen, Anthony L" <anthony.l.nguyen@intel.com>, 
	"Kitszel, Przemyslaw" <przemyslaw.kitszel@intel.com>, jacob.e.keller@intel.com, 
	Alexander Lobakin <aleksander.lobakin@intel.com>, 
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>, dima.ruinskiy@intel.com, 
	Kuniyuki Iwashima <kuniyu@google.com>, Richard Cochran <richardcochran@gmail.com>, 
	Gerhard Engleder <gerhard@engleder-embedded.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev <netdev@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

+ maintainers && netdev ML

On Sat, Jan 2, 2027 at 11:26=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] igc: data race on adapter->link_speed in igc_ptp_rx_hwtstamp()
> --
>
> commit 0432ae97b344cdcba75f38973e7585ff95621835
> Author: Jason Xing <kerneljasonxing@gmail.com>
>
> igc: convert RX hardware timestamps in NAPI to fix UAF and pointer leaks
>
> This commit converts inline RX hardware timestamps (timer0 and timer1)
> directly in NAPI via igc_ptp_rx_hwtstamp() instead of storing the raw
> ctx->rx_ts pointer in skb_hwtstamps(skb)->netdev_data, and removes the
> ndo_get_tstamp callback.
>
> > diff --git a/drivers/net/ethernet/intel/igc/igc_main.c b/drivers/net/et=
hernet/intel/igc/igc_main.c
> > index a3b153bbb081c..beed42ee0bd5b 100644
> > --- a/drivers/net/ethernet/intel/igc/igc_main.c
> > +++ b/drivers/net/ethernet/intel/igc/igc_main.c
> > @@ -1962,6 +1962,19 @@ static void igc_add_rx_frag(struct igc_ring *rx_=
ring,
> >       igc_rx_buffer_flip(rx_buffer, truesize);
> >  }
> >
> > +static void igc_ptp_rx_hwtstamp(struct igc_adapter *adapter,
> > +                             struct igc_inline_rx_tstamps *rx_ts,
> > +                             struct sk_buff *skb)
> > +{
> > +     if (!rx_ts)
> > +             return;
> > +
> > +     skb_hwtstamps(skb)->hwtstamp =3D
> > +             igc_ptp_rx_pktstamp(adapter, rx_ts->timer0);
> > +     skb_hwtstamp_cycles_set(skb,
> > +                             igc_ptp_rx_pktstamp(adapter, rx_ts->timer=
1));
> > +}
>
> [Severity: Low]
> Can these two igc_ptp_rx_pktstamp() calls race with igc_watchdog_task() o=
n
> adapter->link_speed?
>
> igc_ptp_rx_pktstamp() performs a plain unlocked read of adapter->link_spe=
ed
> to pick the RX latency adjustment.  Concurrently, igc_watchdog_task() upd=
ates
> adapter->link_speed without locks (via hw->mac.ops.get_speed_and_duplex()=
 on
> link up, or setting it to 0 on link down):
>
> CPU0 (NAPI)                       CPU1 (kworker)
> igc_ptp_rx_hwtstamp()
>   igc_ptp_rx_pktstamp(..., timer0)
>     switch (adapter->link_speed)
>                                   igc_watchdog_task()
>                                     adapter->link_speed =3D 0;  <-- data =
race
>   igc_ptp_rx_pktstamp(..., timer1)
>     switch (adapter->link_speed)  <-- different latency adjustment
>
> Besides triggering KCSAN, a link-state transition between the two calls c=
an
> apply different RX latency offsets to hwtstamp and hwcycles for the same
> packet (diverging by up to 6450 ns).
>
> Snapshotting adapter->link_speed once with READ_ONCE() before converting
> timer0 and timer1 (paired with WRITE_ONCE() on the writer side) would kee=
p
> both timestamps consistent.

It's the pre-existing 'data-race issue'. The entire structure should
be protected by WRITE/READ_ONCE pair, which I don't intend to
implement at the current stage because honestly I don't see the real
use/value of this. Unless someone objects (please feel free to do so),
I would cook a series of patch to add that pair for the net-next
branch.

Thanks,
Jason

>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101032431.31=
469-1-kerneljasonxing@gmail.com?part=3D3
