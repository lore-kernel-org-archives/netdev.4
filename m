Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797530999;
	b=Qmh4EtfO033mTDsfaXMX8LnvihQKG32WQ0tLrMGEe6RereHtTaJV4HhYgLCaOza9VmQ/
	 k/7AzQ7ebR8hDTqMjKnT+L2q/4TH13FgjhbyeR9gQKxJEYxi4qIcFik9RctLHEfB3OH/e
	 ufvjjKs8trRks/9nY8j+x7DaXGuaJbG+MaVW8X4Ctzeh34dDO7caHGKvrkDXx+vtPkLEP
	 zuJx5Yg+E80BjhkeqbUVhChFw288lK8FUPSzMDv0kQt2sk8j/kG1HMXA6HflQvfDXvb8H
	 KhzsOYczrXYbBVQ7UzS73GsnqjC0dJFvelv20Hcwk2IZQ1fI9f6Fdt+IHlaxqsqHlsg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fde0ZDsT0yWw9Esz/vvTcvUVKeOhVkKp2ADnJa50luI=;
	b=r9fxf9m3eNeAmbbWRXZ6Wo3jqX9iJwhbARYUQToMBl0e5pbapOPrK/8D1OcRVRFNXC0T
	 71cL76v/Szv9RAt7uEPEtTBkcmp/0VbEqHIGY/4RPNN/X9JZbtCj2hEJWT/n49i6MYI29
	 +F+w8dORZyT1/5ine3vngae4pjkGuxxZKxvtZRoHBsptnn1g/u3BNP1GWPE2JJQ4y/CiL
	 pgnxsgIOfwKXb15KkoA3te8dxPBfjEwVc8KwrWT1ufu2+e7o6SuXq927HSC+zdJ8v4yWv
	 eSPQc1Ut54nVrJtDXkL6xhT/y457RC/9QgEdc5x1W7N5kPWwJMeMLHjYZMBn02oQlYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WtWhoQyB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4257D606A323
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:09:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4257D606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WtWhoQyB
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-560369c1dbbso4411cf.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 10:09:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797530998; cv=none;
        d=google.com; s=arc-20260327;
        b=CVRlzgWIuhbDvyTa3KZlKeIVI9WEKtrIIZ47mSgND8yPiO7WAOp/+6ZT2zAF4HCEed
         TDQoU64jMUKBhQ49TjNatN8JMHB4xBBD9Ip0f8MTCVwv/x2KOAuLzXCNkPmkcmbqZjPk
         zb5p++IKwbuwxinbNxOstRGzpFFXSh6ZpgRamZLIB10Kplyob1RlFfXQEv+Gz8tmSBWz
         9DkdZbKMBz7jU5n/WAnsYPwz6/APhGLS/1zLRaSV5+VCg3YakJ2Jk5D+QZKEI9K7Apg1
         nbGQd2irIRWkJdGyRLkjD6t/8/dfrhQTgrBTHZC6qwSSS8BlO7zFoGBZJX01mH2XibTp
         +wgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fde0ZDsT0yWw9Esz/vvTcvUVKeOhVkKp2ADnJa50luI=;
        fh=9HuhWC3GMxmu5o52GdAZyyZ7QtRnuix2zRIIyaiS9I0=;
        b=gVp0kSOcC5eovAG3tDVTTdkOdKPgyGWjWYXg/JYxNLaCfSCQiD4CUQna+OYG174E7d
         zJwFCWilfLi3JmaC4NHC2rrgJcnjb1fbhrX90IUFd5VzBnbaVdThByYheIUmjm6Zao/A
         WQR2jVZCtTMXBJSMgSTZEOMJgwV7nmjFuOaTpbdE4u74IfvO5lsWD2BzGP4JiPDak9Sc
         ndEZXEm6yS9pOKZRnPc0fBfEukSRcugnnosJDI8fALcc/7FHfIt1rjkhTRd5IGGt3i8G
         c8bLiotiZgQ0P/y8O6iuHCn1XL4lAJRZGv4KHS9teWp/VRSR0biPP32OiByNH3pfSpgo
         zb2Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797530998; x=1798135798; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fde0ZDsT0yWw9Esz/vvTcvUVKeOhVkKp2ADnJa50luI=;
        b=WtWhoQyBLtl97fQnMQOAzEPNPrWgxHDlkXk/9X7Ly7T13tFg2b93Go7Fpyu+2Vb0No
         6UzNb90Qz1e2cFFdjgOUINY7zoVGmY2agygnlTJuVFj+BIAAkhuUR133oxpj1x8yBow+
         8QEcVi1b1/wkfGl/cWktS6CzzHVVHGOLfJuZ19lzwkPr5U6ikFBfqzvaaD+Wk3HWWmzU
         Jdh2rs7FpbgWbkJ7/xnxm3yiniA6duyZul3bbFFzaSBMpF9yKEsDl5YJNKEO3VOKZYYG
         ZHSRpwFtQQMY/sCnkom9NBDhc9x3Jqk8qYe0LWMnZPVQ+4kTFR/7X8PgQVsHA8/Dlx3V
         ttSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530998; x=1798135798;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fde0ZDsT0yWw9Esz/vvTcvUVKeOhVkKp2ADnJa50luI=;
        b=AZzi9kQxWyIiZdcxyw64YumCJsiyk3FIZzTIWzO964aAAf8HDIRQsqOjToGgZtQtZF
         obBqPbCQ2m/9B+0RszJmY66PAdBQ88Ju2seh2fg+z6Uhgn0JWDF8AtWt64smp4Hk4bV9
         QuwzoRgE0NcUxBU5ssdgE1joo/whcDpoo6Kf4GHFi9eKWzAiMZX80qDa26e/OyQYcDBP
         uah2S1E4iTGHLYkL4o9dczufngBkh1fG3wyKibSdUxlH0IEtyQo4Q1WE+DF6MP5mGYe9
         a9Vny/a8lMLT1CH/A0th8ksXwB0EQnbaz4ysDGy9OdRmBLLczsritcn7qXez35d7m9HH
         Pk6w==
X-Forwarded-Encrypted: i=1; AL+hErElZ4wcyOc+bCxoRj12foDk+DFb1dwipM1wsZoUvwkRwIxbvIrx4mT6nV4cPZphatV2/ZdG3E8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEB1PYGipQbE5pGohxI6sd4YPZy5fh5ShlGM0tBgnDw/UX7YmkN
	d9UZkMBO7MlWsvtuDx1ZAj6d9opf4ozQLRGYtraH6cX/2wU63azkqip7GTOZCu2LROl29VmaILF
	KZeDeBgQ9R1PNV/h17n+Rbc2KFCjLp7A8zFJfx4xn
X-Gm-Gg: AZFdTZcEyqnF4FvlYixJvKq+wbasMaH2FrtMkRefMj0fGWeWEQTaooGuHyKwWnA3zND
	4qND7XypPWiJAcD4dt7SCGAxhegrfG/hIbUWHx5sD5jun0aePSDpeJN0RSyr0q3mstAg6yDBK7w
	rab/6navpbQOmL9HQsuY79UFQ9XIkiMrl9iKRlL+dMN54j9V9S+4v6XLyM68gsWiSvDYSu48214
	51rk+dCTlw168IndQcQGeT8l1Dnn+J5osGweR5B7ktSYzzgakUJlkLrsZWoYCwxUrqueZlR5tV1
	Nuop/sFcK6qgmoTtaSa4wNOpOkaMT4nQZxs42Qfz/y3uuLw6DcUdMvpXuKlZufiB+yMEf4Vwbil
	TWiYNnMqLLC30+kgz3yBLcWHeh3Ajs+fmVmJajnvByojX+cC4cdIt360SH+Xw2k+R3AkhAcJKiq
	Y7rCRIE6Z9En0G7kUplFdzVZE1D8E6AzJz1sbAfZI1TROoa3ieVx2xseqZ5OZ27gIcu4H5BA==
X-Received: by 2002:a05:622a:8441:10b0:55e:36e0:29e3 with SMTP id
 d75a77b69052e-5605abacaadmr1412351cf.20.1797530997732; Thu, 17 Dec 2026
 10:09:57 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217034734.253531-1-jmaxwell37@gmail.com> <CADVnQy=D9n4z3CpU0GAVAyh8fQmUd_=+zR=Qr7LMnAXnAx7tuA@mail.gmail.com>
 <CAGHK07CPCU=Y2-wTzG8p9AT2BVfvdo9UeSfpxyLRiJt4aVFJUw@mail.gmail.com>
In-Reply-To: <CAGHK07CPCU=Y2-wTzG8p9AT2BVfvdo9UeSfpxyLRiJt4aVFJUw@mail.gmail.com>
From: Neal Cardwell <ncardwell@google.com>
Date: Thu, 17 Dec 2026 13:09:40 -0500
X-Gm-Features: Aa3M54qFDzRJ24jZquZ0B-IcjqqpHfW4T3nB0Y_h_FEAB2Xg4En_LpBCYFmRjkY
Message-ID: <CADVnQy=sErgwaFYehXcvYHi_jLqh-kzR9hq-f+kSygiZ2zb20g@mail.gmail.com>
Subject: Re: [PATCH net] tcp: fix tp->retrans_out leak after non-SACK undo
To: Jonathan Maxwell <jmaxwell37@gmail.com>
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Jian Johnston <jian.johnston@gmail.com>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	Yuchung Cheng <ycheng@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 11:37=E2=80=AFPM Jonathan Maxwell <jmaxwell37@gmail=
.com> wrote:
>
> On Thu, Dec 17, 2026 at 3:25=E2=80=AFPM Neal Cardwell <ncardwell@google.c=
om> wrote:
> >
> > On Wed, Dec 16, 2026 at 10:47=E2=80=AFPM Jon Maxwell <jmaxwell37@gmail.=
com> wrote:
> > >
> > > tcp_mark_skb_lost() only reconciles tp->retrans_out when the skb is
> > > already marked TCPCB_LOST.  A spurious-RTO undo, however, clears
> > > TCPCB_LOST on every skb in the retransmit queue
> > > (tcp_undo_cwnd_reduction(), unmark_loss=3Dtrue) while leaving
> > > TCPCB_SACKED_RETRANS set and the skb still accounted in
> > > tp->retrans_out.
> >
>
> Hi Neal,
>
> > Thanks for the report and patch!
> >
> > It seems bad to do an undo operation while there are retransmits out
> > in the network. That's because, if some of those retransmits repair
> > actual sequence holes, then that means there could be real packet loss
> > that the connection never reacts to with congestion control. That's
> > why tcp_try_undo_partial() checks for a non-zero tp->retrans_out and
> > bails out if that's the case, rather than actually performing an undo.
> >
>
> That also explains why tp->retrans_stamp is not reset to 0 there.
>
> > Do you have a sense of how the connections are performing an undo
> > operation while there are retransmits out in the network? Do you
> > happen to have traces or packetdrill tests for this case?
> >
>
> I don't have packet drill tests. Jian reproduced this by introducing a
> partial ACK
> and observed that tp->retrans_out leaked and then the connection got
> a premature ETIMEDOUT on the next retransmission as tp->retrans_stamp
> was stale. So the main outcome is the connection dies long before it shou=
ld.
>
> > I am busy with other stuff right now, but will ask an LLM to try to
> > figure out what might be going on in your scenarios, and write a
> > packetdrill repro test case.
> >
>
> Thanks please let us know if you find a better way to fix this?

Thanks again for finding this issue and sending the patch! Gemini
constructed several packetdrill reproducers for the bugs you
uncovered. The blast radius is quite wide: this problem affects SACK
and non-SACK connections, and impacts basically all undo mechanisms
except for the Eifel/timestamp undo of fast retransmit (which has
protections, as discussed above): it affects Eifel/timestamp undo of
RTO, DSACK undo, and F-RTO undo.

I am building a patch series with undo fixes, undo tests, a version of
your patch for catching and fixing the bad retransmit bookkeeping, and
some patches to add WARN_ONCE warnings to catch these kinds of cases.
I'm having Gemini review the series and run the tests. I'll send an
update when I have the results.

Thanks!
neal
