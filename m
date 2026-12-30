Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798652641;
	b=Tqj6YhSa0345lWq1owE2thFhJSRNQfIqsfiGasV5bWocORaI9NHGuNwtlLtqtIyKARfH
	 6Qbt6ZzI8st7BSJ5KIqVMuMBgteyWM6lYUHSAWU3q+RsDNxZ3XLNx4SQI6dYbJtqMx4mh
	 Z7/1J40fjKLiVAhUWoVDnVFnNzM6HBbQlC5V1blRPVkmuQgyOpFlqlKrVhS1cos00Cf+N
	 az4YebnC87Wibw5YAyJD9f77ewCAwSjLif0HAJzwHITmzMIC67zqOJGb1fnsVM+RFfhPi
	 mrfLBKkawr/16T3VaZlqjYFceEpg4C1lh+eO6uv5b6yqiEGhD7DL/YyJhSgYpfEP8rw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652641;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PoiFCKCi6xytRe9oBXKwspWsNhe2aDkuRE0mN3aZ5vw=;
	b=xUtHtwDTZ3p/kC853yIRGMqCRbumbP9slRjoGHoSq9f1Ce3AeAbigEZa53RSTnKNnca9
	 Mhrz1dgJfuwbwnn/IlPTeqfRSQgP1vQ6Z48Kr+Wq+Fb1uhsfPmYJ2SoBL4yXupp9lf1OG
	 iJh+gl5GpOqTdgAe3YYUSVn7Pr1WXmJR2Rd0611hKkU0IcJN3U/TUgqv+gmf5YhorRdqJ
	 ZXSJJKJNeyUXZs/mYWHQjcNXXW5obb/UEOYLHutHRBurjmKeXSkqzkziZV7jGrMUFOtw7
	 cY10B6r0Z1BU+jRQLG9DKWUpjZwgkqu5HZER3B8zOaIcdAO5U4rwBDR6vVH7tSHG1gQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nBhw3wgn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E018E606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 17:44:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E018E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nBhw3wgn
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8e8253e8cc1so3218041b3a.1
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 09:44:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798652640; cv=none;
        d=google.com; s=arc-20260327;
        b=KUroag74t2BIqxqqE7oAFcB3X6Arx22bbdcf+vLh8ykqJOCoP9LAleA5jD8nW4JEKr
         dXBXaETIObSzibqq7m9d5Oggd+SB1uC40hB4101GlMexicJ0iUQ0Rdrg0oGH9S7ioVEv
         +s01Cm6lw3sxgrkICEj5774xkvhiMvoZSi5ICEHNrD5q/TqHrNYEGSWfFRd9lEGQG3jo
         98MMoDQP90X5MrygE1ZudBzSMDuRTVpR20mhOvypa2F1sBAkqEerP53WbQQBvXQmQfCW
         4KVSyN8JwWACK5IDWQt6n1y5cM+ZQvTjHi2+FOi+siZUGcdjMJd2OfpMsmBhS/b8BS9P
         KVEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PoiFCKCi6xytRe9oBXKwspWsNhe2aDkuRE0mN3aZ5vw=;
        fh=RLIRyV/wLkCcmfpJceGMqfnaotsO0r4F1rBN/wJn+4Y=;
        b=TQbywWeODAK/0U3tH0SCLdtpYtxTgAuMWy8BMd07PT3Hq9Tf2QS63IMx1Pgif6hSye
         D655Iz2bmd1N6EbeNAancYcgPcS1WxL616VPGWTNgbxi7gwEDJUpPun+qDOaTX4EaLlx
         Mx1Bh65MkHsTTCuhQ1MCnyHhQUnEiNznkVzSS4rgyq5Sapf8XhEVds+4tmgBBSl0OehJ
         Pqxxi3ov7yryd9g4RbKb1u6+k7SVve3ykBlgBkoat1z7p8f51ctAfKAEow9CD1m8S6Ym
         JSMqu6+izCx2c0TCiVki+EtxVQV2dmJyzxidLaSt8BAXbZKViYtRel9gAJ15bZB3mBge
         r5nw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798652640; x=1799257440; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PoiFCKCi6xytRe9oBXKwspWsNhe2aDkuRE0mN3aZ5vw=;
        b=nBhw3wgnO4Te0SaC02TaHFuN8OvJCM7rh7YK9Inwd5Xzu32E06ML4ooT5zVrtrV5Tq
         wrWnBC6CDGoZzk9caM++lUdR1I6MxKVcyORRyHHek66wuwE7226eHtTyXB95oKkGHEkn
         jkjrpEmono/l10akZdwVtpu3JfUOjcMNDRll8AHBWPmtYfTBnXgYlmsIFdxBCEsGawbu
         xH8sv3BNLnU9qbBooydn1JoLgY+Thq9N0MuNZW9WSuyHmQDdaJ9vme0Be22+Q/8IuzqS
         Nqrc0Uk3ZX2RT0/LHEskAUONh12wk9hh4fr8kemBDBflZn/4OCKAZ3HU9h8vE9nwZ2Rv
         Bsig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798652640; x=1799257440;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PoiFCKCi6xytRe9oBXKwspWsNhe2aDkuRE0mN3aZ5vw=;
        b=sFFn2HBKj+VPdHWo9ao4+vyAxaLhqgReFVp7UYxz9L6pbvEd4r295ZMJkoSh0i7gU2
         Z4phQ0tuDFL7b0PNn6C7c8jhPvtVq4DOGPdn6uiF+sWccz0nPa4UbycuJ0mk85beJQEl
         27xjSfmyUzU+gEDHkU07kgW4r9fM/yn7pVZw8B64cORxIeqgRcgTe8mQawtcgykrMvVS
         3eqWc/e5tYGnRF5Tor0P4TR1URbHLx4CeQ7yxGf0um9LN/c32dWwnX1HuiQU0Peo4DmH
         cTsXE6nV0GHw9tPGJIaZ6k1yv0bJ+zeoLLGE/vilwNQWKYv1tAh6HjQyUMbWKIF1MYmx
         phGQ==
X-Forwarded-Encrypted: i=1; AL+hErGFAPzxTBLoFN6pLqb3zFoTrJmexXVGep74TekfpECZRUGxPyznxki/J0X0KxtYB20EhkQX3k4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9MzCw1Fn4SQ+C+7rWgiYJwXP0M8ArR7tR2L0qfSiuJCpg4hLK
	CCiICGtvBN/BQS0sMKu+xTFwFyuWqikwPOXFNt007B7r93yel0aWc+WuEB5wUcA7CeYvbr0DC7S
	TREOZeElH+ZqoD+tPOTZonYWUFjCwiCM=
X-Gm-Gg: AZFdTZfGJm4N17tGFDakjBiRCtTtslyE/e8D7ZA41mQA4/HztihpZQluZ4e0NtmCgYP
	ltHw2RnqZ9S+gSTi/R3vp4iF6gj8ysqYVth7ngUQjdgAoJvFZQozS9nJuX9XGIJpHGa0ykqncr1
	1oVGih7rUJFqUeR6gYW2H1xF7Ri3I7J0Ia7vwlM3SiisQD7FdVrDUTzou6e/Dx4Jks8tCe/+GxM
	K6RYTRGjysyL/khLsn2HbMSQn8KrDY4GEX62is8zVAU6UV0PORpzlIcwGiMcYi4hS6oog6GroWz
	V9RQKlPe9hF6nq0kprGhCu8MukpYGW+dlilCVrylrzLGvnj93BMh0lD6IVWsnT1SHODMahJl2Sl
	4Wj7BB4NbDIHzjBA0sfINoif5vTBqP1FFStL9nxFNn9/+76iXlHAGcf16GgkheIcc9wF+jBRogG
	lU/aUoEyY+7np/5XZ8vxQJV5BMI9JhVg4m1Y5WUgTS/KhGu0HKdgD6lP+Jfg==
X-Received: by 2002:a05:6a00:3d55:b0:8f2:288b:5e31 with SMTP id
 d2e1a72fcca58-8f274dc257cmr20975492b3a.35.1798652640095; Wed, 30 Dec 2026
 09:44:00 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221180749.3849350-1-zhenwenliang@google.com> <179809258977.179043.971141033190390586@kernel.org>
In-Reply-To: <179809258977.179043.971141033190390586@kernel.org>
From: Xin Long <lucien.xin@gmail.com>
Date: Wed, 30 Dec 2026 12:43:48 -0500
X-Gm-Features: Aa3M54oKbTcomkHwnUCmRLchTQmUJOqfL6e4RgpKaMViqZMzBbmfZ0-K3A8b9ds
Message-ID: <CADvbK_fpvrE=-C2s4EQmaxzpbrFx4Fy-+dJQbLZFwZtDK9OiJA@mail.gmail.com>
Subject: Re: [PATCH net] sctp: set peer.auth_capable only with a valid key in sctp_assoc_update()
To: netdev-bot+sashiko@kernel.org
Cc: zhenwenliang@google.com, linux-sctp@vger.kernel.org, 
	netdev@vger.kernel.org, marcelo.leitner@gmail.com, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org, wbriggs@cellusys.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 1:09=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 2 =C2=B7 Medium: 0 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [High] The patch fixes only one place where 'peer.auth_capable set but
>   asoc->shkey NULL' can happen, inside sctp_assoc_update().
> - [High] In sctp_assoc_update(), the patch moves the
>   'asoc->peer.auth_capable =3D new->peer.auth_capable' assignment from th=
e=E2=80=A6
>
> --
>
> sctp: set peer.auth_capable only with a valid key in sctp_assoc_update()
>
> This patch moves the copy of peer.auth_capable in sctp_assoc_update() so =
it
> sits next to sctp_auth_asoc_init_active_key(). It also clears auth_capabl=
e
> when that call fails. The aim is to keep the ABORT that
> sctp_sf_do_assoc_update() sends on failure from calling
> sctp_auth_shkey_hold(NULL).
>
> > diff --git a/net/sctp/associola.c b/net/sctp/associola.c
> > index c5d520c8d799a..76ff4ef24987b 100644
> > --- a/net/sctp/associola.c
> > +++ b/net/sctp/associola.c
> > @@ -1101,12 +1101,12 @@ int sctp_assoc_update(struct sctp_association *=
asoc,
> >  {
> >       struct sctp_transport *trans;
> >       struct list_head *pos, *temp;
> > +     int err;
> >
> >       /* Copy in new parameters of peer. */
> >       asoc->c =3D new->c;
> >       asoc->peer.rwnd =3D new->peer.rwnd;
> >       asoc->peer.sack_needed =3D new->peer.sack_needed;
> > -     asoc->peer.auth_capable =3D new->peer.auth_capable;
> >       asoc->peer.i =3D new->peer.i;
> >
> >       if (!sctp_tsnmap_init(&asoc->peer.tsn_map, SCTP_TSN_MAP_INITIAL,
>
> [Severity: High]
> With the assignment moved down, what value does auth_capable have when
> sctp_assoc_update() takes one of its earlier -ENOMEM returns?
>
> sctp_tsnmap_init(), sctp_assoc_add_peer(GFP_ATOMIC) in the else branch, a=
nd
> sctp_assoc_set_id(GFP_ATOMIC) all return before the new assignment. The
> association therefore keeps its old auth_capable and old peer_chunks.
>
> That old value can be 1 while asoc->shkey is NULL, if an earlier
> SCTP_CMD_PEER_INIT or SCTP_CMD_ASSOC_SHKEY failed during INIT-ACK process=
ing
> in COOKIE_WAIT (see the comment on the second hunk).
>
Not possible, see the comment for the 2nd findings below.

> An INIT collision from the peer could then reach the same crash site the
> commit message describes:
>
> sctp_sf_do_5_2_4_dupcook()      /* tietags case 'B' */
>   sctp_sf_do_dupcook_b()
>     sctp_sf_do_assoc_update()
>       sctp_assoc_update()
>         sctp_assoc_add_peer(..., GFP_ATOMIC, ...) fails
>         return -ENOMEM;         /* stale auth_capable =3D 1 */
>       sctp_make_abort(asoc, NULL, sizeof(struct sctp_errhdr));
>         _sctp_make_chunk()      /* chunk->auth =3D 1 if ABORT in peer_chu=
nks */
>         sctp_control_set_owner_w()
>           chunk->shkey =3D asoc->shkey;   /* NULL */
>           sctp_auth_shkey_hold(chunk->shkey);
>
> There is also a narrower case that this patch changes. Before the patch,
> auth_capable was overwritten with new->peer.auth_capable at the top of th=
e
> function. If the colliding INIT carried no AUTH, the ABORT was not marked
> for auth.
>
False.

The stale 1 is kept, but it can't reach shkey_hold(NULL). Old auth_capable
=3D=3D 1 implies a valid old shkey: shkey is set only by init_active_key() =
on
success, together with auth_capable, and is never nulled. So on the early
return chunk->shkey =3D asoc->shkey is a real key and the hold is fine.

> After the patch, is the stale 1 kept on these early returns, so that the
> ABORT now goes through sctp_auth_shkey_hold(NULL) where it did not before=
?
>
> > @@ -1186,7 +1186,16 @@ int sctp_assoc_update(struct sctp_association *a=
soc,
> >       asoc->peer.peer_hmacs =3D new->peer.peer_hmacs;
> >       new->peer.peer_hmacs =3D NULL;
> >
> > -     return sctp_auth_asoc_init_active_key(asoc, GFP_ATOMIC);
> > +     /* peer.auth_capable makes chunks listed in peer_chunks use
> > +      * asoc->shkey. Set it only together with a valid key, so the
> > +      * ABORT sent by the caller on failure does not need one.
> > +      */
> > +     asoc->peer.auth_capable =3D new->peer.auth_capable;
> > +     err =3D sctp_auth_asoc_init_active_key(asoc, GFP_ATOMIC);
> > +     if (err)
> > +             asoc->peer.auth_capable =3D 0;
> > +
> > +     return err;
> >  }
>
> [Severity: High]
> The comment states an invariant: auth_capable is set only together with a
> valid key. Only this call site enforces it, though. Can the same
> init_active_key failure still happen on the INIT-ACK path?
>
> In COOKIE_WAIT, sctp_sf_do_5_1C_ack() queues these two commands:
>
>         sctp_add_cmd_sf(commands, SCTP_CMD_PEER_INIT,
>                         SCTP_PEER_INIT(initchunk));
>         ...
>         sctp_add_cmd_sf(commands, SCTP_CMD_ASSOC_SHKEY, SCTP_NULL());
>
> During PEER_INIT, sctp_process_ext_param() sets the flag when the peer li=
sts
> AUTH in SUPPORTED_EXT:
>
>         if (asoc->ep->auth_enable)
>                 asoc->peer.auth_capable =3D 1;
>
> Neither the clean_up nor the nomem exit of sctp_process_init() resets it.
> Several GFP_ATOMIC allocations can fail on the way to those exits.
>
> If PEER_INIT succeeds, SCTP_CMD_ASSOC_SHKEY in sctp_cmd_interpreter() cal=
ls:
>
>         error =3D sctp_auth_asoc_init_active_key(asoc,
>                                 GFP_ATOMIC);
>
> sctp_auth_asoc_create_secret() can fail at that point, and the function
> returns -ENOMEM before asoc->shkey is assigned. On a fresh connect()
> association, shkey is still NULL.
>
> In either case sctp_cmd_interpreter() drops the remaining commands, so th=
e
> T1 stop and the NEW_STATE to COOKIE_ECHOED never run. The association sta=
ys
> alive in COOKIE_WAIT with auth_capable =3D 1, peer-supplied peer_chunks a=
nd
> shkey =3D=3D NULL.
>
> >From there, would any control chunk whose type is in peer_chunks hit the
> same NULL hold in sctp_control_set_owner_w()?
>
>         if (chunk->auth) {
>                 if (!chunk->shkey)
>                         chunk->shkey =3D asoc->shkey;
>                 sctp_auth_shkey_hold(chunk->shkey);
>         }
>
> Two triggers appear reachable:
>
> A local close() with SO_LINGER {1,0} or with unread data goes through
> sctp_make_abort_user(asoc, NULL, 0). sendmsg(SCTP_ABORT) takes the same
> route.
>
> A remote trigger runs in softirq. T1-init retransmits the INIT, and the
> peer answers with another INIT-ACK carrying an unrecognized "skip and
> report" parameter. sctp_verify_init() then builds an ERROR chunk through
> sctp_make_op_error_limited().
>
> Would it be more complete to clear auth_capable on failure inside
> sctp_auth_asoc_init_active_key() itself, so every caller is covered? Anot=
her
> option is to skip marking a control chunk for auth when asoc->shkey is NU=
LL.
>
False.

SCTP_CMD_PEER_INIT and SCTP_CMD_ASSOC_SHKEY were removed.
sctp_sf_do_5_1C_ack() now calls sctp_process_init() and init_active_key()
inline, and a failure of either returns sctp_stop_t1_and_abort() ->
CMD_INIT_FAILED -> DELETE_TCB. So no asoc survives in COOKIE_WAIT with
auth_capable =3D=3D 1 && shkey =3D=3D NULL.

Thanks.
