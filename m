Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798058169;
	b=UBmCVWtIPw1/X2OTSWaftr5riOCiRoYQZsJmjOB8CHbIhXUm3u3sTRg7k8upHE3wLrDF
	 26EAdM4bcAEDGF8wGEX7CBwaiX96ejAwQBWVPxHrTx1O2O62k1GLCiMx9ZphPK7CfMQbW
	 Vii8WFyNBelUEAybWRka/kAtNrH42FmrJ5C1bii732NEpakhX5YJh2wlfGHBT05R3/PGZ
	 ZDsUIaUTSw9QKqyl6Y5sBmq+2JApfcR8jY25VdqdfecqjfVdsoahSrNQFoIMP9gg0nKNx
	 rf/f2kiHtpj/5UHoiLmJQWzZu2qm/gFjKZYncssk3UCeHq1gZUncrspJ/iih68eIusg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798058169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/bprFDRoOlT+YLP5GiUOpKFeylRwmfLiazcYq4W7Ykc=;
	b=TzY9heiaHFpJqm5l41cAlz84X37WxCDsgKrVKxvbNM5ascbHI772LMbTbIUasadyagF4
	 IFaCtfY3wtTF80pkOpW3E7sbahmgHXPvLIT66aKl0yCW2cQXS5OQMWpmCfY6q1KFrhri0
	 A0sVpCgGl1tIjU2tiYEDIXhHsIH3V45/Z1jGcpzIlmOZzgURgd35vN9JnWapBcaGiIQwF
	 I/kaoya1CPoRqBG6ttXPzVaZWWaioGothUe0NFa+jf+09SFjeWKQnw4Y3skdyDJI0QN+T
	 D1fjdVqkdbucZGWJQ+7IaGHJ7mP4zw+GVCAH04I4xVeYi+jJqSwGQAd43Rg+fKehLWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dozo4e+E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73B4F606A333
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 20:36:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73B4F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dozo4e+E
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8f2384e6587so992887b3a.1
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 12:36:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798058169; cv=none;
        d=google.com; s=arc-20260327;
        b=hjOWSgInOt6GZb/uACIid8jV76Ive6L6nxU5QwYdaWVN2Oc3kK8BQyPirSqwmbgKJL
         xtvyjXqr3oGPTYo39YKm16ew4NZ5hdatQ11xdZbGV400f1/pLujxHaPc8ONr38Jc55Wm
         Mv120WTm06kLnI4Mnaak+YvlMLmqGpeGSkVm+gKRzTNDtt5KM3pZYO78VXGrW5X9MVVc
         3lX7uHDXlJ7FE4+l+cis6ozaZX7/DS22JVsbcYVBo9PFysTDdf+XTTFsKoCif4XUlAzw
         6+JHIZYba8OqVXaNwxwRdkkiOttG6P98P3KdgmwxoS/T1ZzaV9qQ+Ydb+FI/5m4p/kPs
         dq0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/bprFDRoOlT+YLP5GiUOpKFeylRwmfLiazcYq4W7Ykc=;
        fh=dG6uq3J2OPwHYeVjyvoLGp7I3Zt0S0LZ+EjPaiHhklw=;
        b=VjiVzC2ZO6d8Tpusj/EnYaG+as8+lnwyz6N5u/zDURSSja7uxbgupmF7lnGlynQ6OH
         WubAIDmUD8YZrR72LGS6f5vSbGSncc9vs5mBWB8evElOIiN35Z54jZ3Ilg9Ze+Roi6H1
         7fouluU4CcivfOk3Z+c032/f1RqdyG61ZeOp0krRf6ihxiLwuMjN/9/EHA1nabpT1+Ot
         nbpv+320NWqA9wHyn9swZ6GzCH+PZ0ggVse0dNzwrS//aAzdDbD0ZeLS+MEGNpqO5ns5
         nRkTkZGlN/BZfRPq1yib5sPI9jvlL8QyoFFl36rBu7E6rq2LAYOwsC7SnsvCqTgsDsot
         o2CQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798058169; x=1798662969; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/bprFDRoOlT+YLP5GiUOpKFeylRwmfLiazcYq4W7Ykc=;
        b=dozo4e+EuQMi50HTiRrMm7+DviDkRxamM/xU1eKGXPYMYe3tiwadcf725ma6O3A6n0
         xJKjrwKkvlgHjHBirzf/YrNzlmgLm0WFTBRw2ddSGrUsZ1yC+p3ZipQekXgQDgY2J734
         L8NoZD+863aFzzlulPpq97bAaxfJ2gd6qWdC0TyJL/h9SvisZrqi0es/Hs+S7Yyo3+1/
         HTFHDcSAgclQd7zne3Uh44aVkjuXsulNe6IC1ELt8kO8DJWb0JNenHY8Cnz7nCbyBbCV
         TgIGUQFADb507MWuBN3wBz2gjTHFspN/Km2KNEWgJQmNXJ7mQQDjMrYsN390avj8GvzM
         7bYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798058169; x=1798662969;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/bprFDRoOlT+YLP5GiUOpKFeylRwmfLiazcYq4W7Ykc=;
        b=dRpimrgZfQEbWC/RqSI2RD55YJUjY0Ul1AcLI17+P7mBJTkHrgVTiiGoJuoZCH+VIZ
         azqCYebn81mnW+uCin1RvqbbyfSxfZxlUdFlZ4CIH6TnGBnIfARY1IzjyH2qXtVtfQNb
         vHJpOeaQA7tof1PM7VveCS2s7s1n38jItYYj+zsvAlFRSB7k2I5c3elOXBxxQ0Xt5cua
         188piL3Gmfw+Ajnfl2HIe+Mw+D06zBqnGESeMAM0wvO4LN2++ZDA2VjnkPVyW6hxuqfk
         vmzxvNyB/Tk9ibdmpJ/8OK5N6XLzaS/QpTTSP9gSQWW2VYd8cDBEeQrVumAlOFadzypA
         LJqA==
X-Forwarded-Encrypted: i=1; AL+hErGaXU8txsZqbq3hmL5Ms1eX20bfumFfEDDqqY2KqbM1/Nd0QGorJUHCZalfIo1qE09OgOLVx1s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpynvT+IsDrttiiJJoFShw6PKgm0PjbPosTn7Hc4PmA2NcbfzF
	cS0snlqIJY2m4kYOzloLZhBiDD5oJkZtj60bJuoDYVTEYxtdfGlE8QS+x1Duy9ahtOhsV/yrbrc
	YQ0Zsb/tw4S1dXwh2VzpIgFcUydL+Lx0=
X-Gm-Gg: AZFdTZcBFSq5eDpdIZDExZPMcb3Elx2enUy+7CWcIQ/+I1juXncup70iLnwJnzEg0Hj
	zWQyYXW7BFJ6TxvgaQffw1gdxdmid57dCM/IEcAzsGrCWSWB1fEatZoeAm2J/DsVcyqEMXxtxTu
	w3jadY5AD4QLky19n4ex384/9xCz0DT47+l7I1nUfxzpFeGhY4SX5ipDWvozpHnx6H9w1PVxG7J
	3/WpkzGpgFZ/BdbCk1YR7wqsGs+bZuRAnqY4XmaoA6zCPMDaQuORn5mZjfOL6mY3AuY6I45c+2L
	Jx3D0rKvUMB/TKF8elZr3DvvDZ25skk5wbJtAqpeotQtfI4xPAbFY6N/JP6Z77a9/bLgHwTNI4m
	jqcFZtN9ZsdpehbMpKLOvu+FSd573f3p8YDNBlGrz15gt1UzgWq4pRWEIm2mHb7hRW9lCM4mRqZ
	/p9xn8JosAMGGR+F4npg0451u1uomxw2Mxijg8OPgwW6mAIvTlolJl6N6sdmw=
X-Received: by 2002:a05:6a00:4517:b0:8f2:272d:aa71 with SMTP id
 d2e1a72fcca58-8f274e08084mr5135336b3a.38.1798058168671; Wed, 23 Dec 2026
 12:36:08 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219191600.90451-1-xy@heapracer.io>
In-Reply-To: <20261219191600.90451-1-xy@heapracer.io>
From: Xin Long <lucien.xin@gmail.com>
Date: Wed, 23 Dec 2026 15:35:57 -0500
X-Gm-Features: Aa3M54o5qnz3Fn_trIvm5ayORvYuBCs_3BCRM39Dpipp9yNPezO2zVNdi_3MGK4
Message-ID: <CADvbK_d8s9Q1VXedHHUwSvZstfH6FZ_aYQSN9msZRkJb5tpCvQ@mail.gmail.com>
Subject: Re: [PATCH net] sctp: clear stale outbound stream state on shrink
To: Xin Yi Hsu <xy@heapracer.io>
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Kent Overstreet <kent.overstreet@gmail.com>, Wyatt Feng <bronzed_45_vested@icloud.com>, 
	linux-sctp@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 2:16=E2=80=AFPM Xin Yi Hsu <xy@heapracer.io> wrote:
>
> When outbound streams are shrunk in sctp_stream_outq_migrate() -- either
> when INIT-ACK clamps the negotiated stream count in sctp_stream_init()
> or when a denied ADD_OUT_STREAMS request is rolled back in
> sctp_process_strreset_resp() -- two pieces of stale per-stream state
> remain behind:
>
> 1. Since commit 2075e50caf5e ("sctp: convert to genradix"), shrinking
>    stream->outcnt no longer frees or zeroes the removed struct
>    sctp_stream_out slots.  Slots previously marked SCTP_STREAM_OPEN
>    during initial setup retain state =3D=3D SCTP_STREAM_OPEN as well as a=
ny
>    mid/mid_uo sequence numbers (affecting both standard DATA and
>    interleaved I-DATA streams).  A subsequent ADD_OUT_STREAMS re-exposes
>    those slots as already open before the peer confirms the request,
>    allowing DATA chunks to be transmitted on unconfirmed streams and,
>    for non-interleaved associations (!peer.intl_capable), setting
>    stream->out_curr to one of those streams when a fragmented message
>    is partially transmitted.
>
> 2. sctp_stream_outq_migrate() drops unsent DATA chunks for sid >=3D outcn=
t
>    via sctp_stream_shrink_out() (without calling sctp_sched_dequeue_done(=
))
>    and frees/clears their per-stream ext via sctp_stream_free_ext(), but
>    never clears stream->out_curr.  If stream->out_curr pointed to a
>    removed stream, the next outbound dequeue with a non-empty
>    out_chunk_list on any stream scheduler (FCFS, RR, PRIO, FC, WFQ)
>    dereferences the stale stream->out_curr->ext, leading to a NULL
>    pointer dereference or, if a fresh empty ext is later allocated for
>    that sid, treating the empty ext->outq list head as a struct
>    sctp_chunk (list_del corruption).
>
> Fix both as a single logical teardown step in sctp_stream_outq_migrate()
> for removed streams (sid >=3D outcnt): clear stream->out_curr if it point=
s
> to the removed stream, free its ext, and zero the struct sctp_stream_out
> entry so it returns to SCTP_STREAM_CLOSED with zeroed sequence numbers.
> Surviving streams (sid < outcnt) keep stream->out_curr intact.
> sctp_stream_update(), which replaces the genradix, only runs in
> COOKIE_WAIT, where stream->out_curr is always NULL: no DATA is
> dequeued before COOKIE_ECHOED, and the stale-cookie fallback from
> COOKIE_ECHOED purges the outqueue before returning to COOKIE_WAIT.
>
> Note on tooling and testing: AI-assisted analysis was used to identify
> the root cause and draft this patch, which was reviewed by the author.
> The bug was reproduced by an unprivileged user on an unmodified v7.4-rc7
> KASAN kernel (no kernel modifications or fault injection).  Built with
> W=3D1 (0 warnings) on v7.4-rc7 with KASAN, PROVE_LOCKING,
> DEBUG_MUTEXES, and DEBUG_ATOMIC_SLEEP enabled, and verified in QEMU/KVM
> against the private unprivileged loopback SCTP reproducer with no KASAN,
> lockdep, or list-debug warnings (kernel selftests were not run).  The
> standalone reproducer is available privately to maintainers upon request
> (omitted from the public post per
> Documentation/process/security-bugs.rst).
>
> Fixes: 2075e50caf5e ("sctp: convert to genradix")
> Fixes: a5f8a90ac9f7 ("sctp: stream: fully roll back denied add-stream sta=
te")
> Cc: stable@vger.kernel.org
> Signed-off-by: Xin Yi Hsu <xy@heapracer.io>
> ---
>  net/sctp/stream.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
>
> diff --git a/net/sctp/stream.c b/net/sctp/stream.c
> index 30037d0ca160..49d8bda80b3f 100644
> --- a/net/sctp/stream.c
> +++ b/net/sctp/stream.c
> @@ -98,8 +98,14 @@ static void sctp_stream_outq_migrate(struct sctp_strea=
m *stream,
>                 }
>         }
>
> -       for (i =3D outcnt; i < stream->outcnt; i++)
> +       for (i =3D outcnt; i < stream->outcnt; i++) {
> +               struct sctp_stream_out *sout =3D SCTP_SO(stream, i);
> +
> +               if (stream->out_curr =3D=3D sout)
> +                       stream->out_curr =3D NULL;
>                 sctp_stream_free_ext(stream, i);
> +               memset(sout, 0, sizeof(*sout));
> +       }
>  }
>
>  static int sctp_stream_alloc_out(struct sctp_stream *stream, __u16 outcn=
t,
> --
> 2.43.0

Acked-by: Xin Long <lucien.xin@gmail.com>
