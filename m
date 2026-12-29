Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798539642;
	b=Gz0eHPM5gf2TkZ3CaPprmYFBsSKpl9aONh9WVU2jni+pdk4uOnBh52g7oVC5HttNIobK
	 fD7G64ao2SYiojlC5VYogkmkU9UJh8iMgSkT3x8r/v34J9Qd9G0My+Exgm1enAnQyzJU+
	 dl9GB4H6P+VASQk2pt84aoOy+dQ1BGqedVkKKLf8O0HXUZhkfEwBLWvHqnfBQ3gvyiBZ3
	 VCV24yShGdrd41NzC14z3SBHh1mWFpGoa/h0CWDq2mvyDM9nz87zot0t0JeNwE7H/evgL
	 Ms09RIUICnVqfib+FmpyFYk+0rK43woBuxE/Q2nandDC5ftvHRUW+2h3/mk4L1cyD7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798539642;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=EFKzM6jJwKkx/E4cmSOxjaSss/rt3NtkfihXLQ5GCfI=;
	b=KoV+POtiC0r+/xA3B8rjmlE/IdYcHm+xe4nKJQlwd5iaexFLYOaZU439gtgVvATlhrgm
	 mWnZxopp804aVznxSqlGLLKdfoEq9aHRmgdk/c3ciPNsE/caj3S2jW/I4Tc708fYJyded
	 yfyavVpM0IkJKM/1dH5p2Nn04LdV/DcFa8T5RlRCbQjSHbBN6rh6oyciuGDfZPh0TmgpV
	 vF0XXSQB1X/m3X80kUN2an6WfVYeZAkJkzSEUMzZ4OnndvdFgrq2Dcxb5f6uUI//BjyMZ
	 U4Hasjjcelt2SwD7AIITOzSyY+LEE8bJhdN2ev73qF090dhIyD1jTm/Us298CSoOGww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BBNGN0eO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB8A7606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 10:20:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB8A7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BBNGN0eO
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-9247e3ea98cso54716136d6.1
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 02:20:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798539641; cv=none;
        d=google.com; s=arc-20260327;
        b=n01UCvak7xDUYrBtFXEwXrsSw6wZnv77ojPloCUwNxycxyhNBAFefoVdQRB7822UE7
         guxJBuRyNui6rCflbhTpwkltxPmFh9PvS+UxxcO77ZyV3+0LqryeChe20fRlQlxsYq9O
         3mZ3Dg+nwpjENpyF4Yauo8Va/iIGWQz/9B3KRqlOsQ+bPL/5PyMermepINovLDz7g/ay
         ROduFQb0vYAQx4N+zBsWIshwZUeCErYWk+yqfhId/erKeHJ1EBWECGvalMMFzkrIjNW3
         +RTSaXUB1sevMA3+nEl3D6J7kqLHeIxPeAT1lfslKxgNV75q+ECfp4QI8IjyYYxm0JC4
         sDZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EFKzM6jJwKkx/E4cmSOxjaSss/rt3NtkfihXLQ5GCfI=;
        fh=2esaeWDp6qpWArrE1VaC/KtNiB23JYJMaznYc+ecMSk=;
        b=kTo9HCZwE57y1Y6nbzIfk00Bbv00aste4e43jnV7Dzghx0oJUi7WwlZanl04VNTM0d
         jVFr4pYpA/1rLnr/uU8Zvdi9BnUKEC4ttr7v1ycgGLJLH2+XiR4NVXnyAg5lJJrUa/6l
         4VCKriinm+eZNi6DG18cKIetQAOlWMud9XISsRMJCyIMKaX0E8VL5HrePg9BjBGny54Q
         TYOfIQDyxfcujyP7DMOQpjq6COzy3BAuwgRSFFkfJjYgD4dCXQkbyCaaMqKz76RQGNtu
         zrNqFqdlN638Mvt7pVxPMArTUlR4718rDFhErrFHuZq4PI5M4/IMdCH74AczLeO1AyTl
         jRfg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798539641; x=1799144441; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EFKzM6jJwKkx/E4cmSOxjaSss/rt3NtkfihXLQ5GCfI=;
        b=BBNGN0eOQ46TiVkx/hCfZQ3x8QfR/QGrndcy+H/Uu2/VFHNMq7wksAFUWB/pW3G1fc
         1Vai8xTvwNm++NJUQ8MtT1PD3wH71N8fbcveIVJIPcBCRlJQ4WSp0RTaV1sorBeNHl5J
         BiDwjmunnYidH978bWB5t7q9aJF8pzePdI/fTzIXfnsvJAR/YxieGZhF8iYQI2bu3rS9
         wuX7BZ4gjGGBaomeAWDdIXY65MQnul+vEUHLC4sn8NErLH/LUBvJbdlWXaKbO4KtQ/sQ
         hzIj06UfAeLT3OZ5N7bFwJn8xdkstsBzb0CAu0SfZGT8Dfh+Sh8tnS8xzYrONTsNbsEh
         HpQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798539641; x=1799144441;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EFKzM6jJwKkx/E4cmSOxjaSss/rt3NtkfihXLQ5GCfI=;
        b=s0Ee904cy9c2iazb93Fl3DvTLQT7IgtnDaZ1QYtx1itcKf+wC4aFa07VJpToZt2GOk
         +SzZBe5HYrSLhWaQSarQ40mHFV03LzRWHrEgESNwTRe21i1OJL7FxvU5KIkVx+LbwF6Y
         0euGlQhU6LFx86GbdZdMLpIdksSBOAN9BqFAHMprXk5dtAuhVuG90gbbAgziC9lxhG8G
         JVDBf9kf9RSVk5+3vi+RxYi5RGjoNF+882ODk2nExHUpODCLXWZkTp7yCVEjgzYz1e4T
         bVvUUvIktVTmhtzwFUFrnF3cqXy/XYoqt4wI2KtcF7kUGiF4toYL0CFf3HpFJwT8Omus
         0lMg==
X-Gm-Message-State: AB4q+uHJN0SxhTVeQ53Ns6xQpM361HpYhtUf26Aqf5If75wchwu/YwiV
	zcMNgqvh8+c5D72LsN06YhxzixXk44Zy/sN/xY8S2ZcZ8+xra2GIKjRoQ11E8/sEzcIGzsT5rxg
	wLlVEOJXGLj3vAx3t9GG0kguc5A2G97s=
X-Gm-Gg: AZFdTZdGwzCJUdlVfQp6tmjDVxif2TtfahX+zqoZOqfw0GtSi1n+4OjJZPdNYPMV7M4
	JFNcIWaUXXy8gAM5cpNR65/JQFqYdlM5amcd4PzIkVufTjTdUP3T9dAKV676onGyTKYkzGx0xs0
	Qk3KS3I2T9h8eQeTrCRSAhHRtMyIYMlvzOgkxr4Y4WbeTiu/oltN2EpYiYbkpM0Ok0KdOFA8PS5
	+T7L3ebozBK1mJmJo9Bcx+ZdxLJ1wk5H8yEgMrpBWYFXy4pBkX5qLjz41oXfMBjFpSqrXtqHO+8
	eN0SmAcEK9cKX59BZD2MumWqdUEOrbjki91aC3w4DIXV6Jc7xNw5Hj5CVXBtrHa+SI1r1Ddy5S1
	O9E2CpGQSUMCuYjdb/cZr/dDZ1lBPgYC9LWn0PnlFOSn8u8HpE98m5uAkZE5UkzVVwfJgak8Kj1
	Yvx/ZS3FDH3yHH4gOyIT95ep5AZah1Uhwrp2TsVsnAe2ObE8CXDsYZaDAA9FaMbUOCGj7P2JMCM
	LbLq2lOwlD2GLudRA==
X-Received: by 2002:ad4:5609:0:b0:926:4f0f:c36 with SMTP id
 6a1803df08f44-9264f0f0ecdmr246085196d6.43.1798539640969; Tue, 29 Dec 2026
 02:20:40 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228221204.3204097-1-valentin@devling.xyz> <20261228221204.3204097-4-valentin@devling.xyz>
In-Reply-To: <20261228221204.3204097-4-valentin@devling.xyz>
From: Austin Schuh <austin.linux@gmail.com>
Date: Tue, 29 Dec 2026 02:20:29 -0800
X-Gm-Features: Aa3M54o1Qm6MYdmJmg8bnhy3Q7jaoIS-cYOBi-inqmM-uyckTymg05_Uaa0k7Yw
Message-ID: <CABsbf=G6JEpM_BWFj6p_xg74QJEb2M+45NZ3OYPJo=MdSo2xTw@mail.gmail.com>
Subject: Re: [PATCH net 3/3] sctp: end partial delivery when the association
 shuts down
To: "Valentin D'Emmanuele" <valentin@devling.xyz>
Cc: netdev@vger.kernel.org, linux-sctp@vger.kernel.org, 
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, Xin Long <lucien.xin@gmail.com>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 2:12=E2=80=AFPM Valentin D'Emmanuele
<valentin@devling.xyz> wrote:
>
> If an association shuts down during partial delivery, the rest of the
> message never comes, but sp->pd_mode stays set. At the default
> SCTP_FRAGMENT_INTERLEAVE level, a one-to-many socket then delivers
> nothing more, for any association, until it is closed.
>
> Any peer that can set up an association can cause this, a Linux sender
> even by accident: it leaves a message unfinished when its lifetime
> expires halfway.
>
> Free what is left in the queues, as the deletion does, and end the
> partial delivery. The reader gets SCTP_PARTIAL_DELIVERY_ABORTED, if it
> subscribed to that event.
>
> Austin Schuh's patch "sctp: end partial delivery when the association
> restarts" fixes the same after a restart.
>
> Without the previous patch, more closed sockets would get the event.
>
> This patch was written and tested with the help of an AI coding
> assistant; I reviewed it.
>
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Signed-off-by: Valentin D'Emmanuele <valentin@devling.xyz>
> ---
>  net/sctp/sm_sideeffect.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/net/sctp/sm_sideeffect.c b/net/sctp/sm_sideeffect.c
> index d2e63d9fda..ca1793ada8 100644
> --- a/net/sctp/sm_sideeffect.c
> +++ b/net/sctp/sm_sideeffect.c
> @@ -919,6 +919,10 @@ static void sctp_cmd_delete_tcb(struct sctp_cmd_seq =
*cmds,
>  {
>         struct sock *sk =3D asoc->base.sk;
>
> +       sctp_ulpq_flush(&asoc->ulpq);
> +       /* That frees the rest of a message in partial delivery.  End it.=
 */
> +       asoc->stream.si->abort_pd(&asoc->ulpq, GFP_ATOMIC);
> +
>         /* If it is a non-temporary association belonging to a TCP-style
>          * listening socket that is not closed, do not free it so that ac=
cept()
>          * can pick it up later.

This fixes the block, but flushing first loses complete messages that
were already acknowledged.

Without I-DATA, a fragmented message that completes during another
message's partial delivery waits in ulpq->reasm.  abort_pd would
deliver it, but the flush has already freed it.  Unfragmented messages
wait in sp->pd_lobby and do get delivered.

I tested this with a scripted peer on a one-to-many socket:

  DATA  TSN 0, stream 1, first fragment, starts partial delivery
  DATA  TSN 1, stream 2, first fragment
  DATA  TSN 2, stream 2, last fragment
  SHUTDOWN

The stream 2 message is never delivered.  If the peer sends an ABORT
instead of the SHUTDOWN, it is delivered.

Calling abort before the flush fixes it.
(asoc->stream.si->abort_pd(&asoc->ulpq, GFP_ATOMIC);)

Austin
