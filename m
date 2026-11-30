Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796066441;
	b=FoSbEtO3m6S+8tU1PVXEXh56r8limzwSKs5BGPV3A9A7IhU5hMlz9PS7Cb4vCddJpXbN
	 JvKFVraY4WPjFVZPa5xl1irQxm5YsYSWFvCg8oFPkNM9XPDsoUeWAa8/SO0py/xlpHVDS
	 RMdpkW9PlR1pvhYEZvJ5wbYV0pdrTdZshGEzj7v7KvSBY9at5ueaw7uMGnH689HYiVXdF
	 etfLR0sHPzGxOOx91ukvqEQlY5mACmYRst5Jj1ZiRwcnjqr8S73jc7+/cAOa7XFmnSTtY
	 VtvCM8e4X46APFVgFIvJbDvjHuyfMjPhC/vI74SIdEwjF5hH68CM9yYKlI8Da3+37kQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796066441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=r2ROPAq8lQ5ZHReZHfJQ0kSMPfr9l0LAGtFbY9+6tsw=;
	b=O8ip0RBPLu+sSL3uR/lA4ko139YgVWtmocaoPf/7wz2kOTPhrgDdDJhIqGDLEK/gE1I+
	 Jov8lvYmuhFWABVGLYPOZUW/MxRZKPLsEKxISqmn1HPwkcmDxL21ww9b94HOTOZJu3GUy
	 dwCxU1YDowN1D8ZW+8oEKaSzMJYOhb269aRkCaSYPlrmiE02DY9KQF5xdmyjuEV9vyJFc
	 lpGPLsjjVP2Cg7Om/3OiYaJmqkNGh1AhVFGmOmxW1k1+Waqq+9iWkhPpP4sKFvXzjUwgY
	 ZmPUUs4l3NaonOCIxL1RqX5KLsmXrNVMD5Hn1p/4OsufG6wSU9Pw5y9cpGTH+Yy1HEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TFkGarm8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20175606A31C
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 19:20:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20175606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TFkGarm8
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8b58d6f67a5so5347481b3a.2
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 11:20:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796066440; cv=none;
        d=google.com; s=arc-20260327;
        b=ggTgg36pIpCOXAK1KSaa90hO8WS+JOV6o4cLLhOp1eH3Vb3wpPRrZTCzruD6N22k55
         T+VVcY3kbnmBMbibvzAlLR1TcqjSP/UoLaShpYIzZIMRQaKI1gE2R/MkYuvgV+n3I2Cu
         m5pqI//20HGSPTatKukBPfLuUK7U6z4rsrSOS11FaI1FzV0gAhUKEvKJrA3SMzJRJ0b2
         fFiWCv2QxrUfaOC0lMk6Pqpq3U7BDM6FaoJCzEXXefIsjrJ4aHbR+mzn97GW3IiQ1VPE
         7UpG+WWsnihZN8vvw8CBv62Y+one2aTnM4UvzJeyn6DAgvDOUrVFNh2Nlm5ZkTx07u7f
         aiuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=r2ROPAq8lQ5ZHReZHfJQ0kSMPfr9l0LAGtFbY9+6tsw=;
        fh=yqiB8tPdrKGBoArixKV2Apik5tTLdPOZF5e0tNXWfHc=;
        b=SeEWB7/GS7szif+PVgnc2cA3TUQI6yzlBjC+f8VdfDf5YpqxfGY+Pm9IpaTRiXMg2m
         9mKDI64kHe+lcWFJxJQx32si3P02xVDKNAK/bb+AitbyH7kTv+gmziKYB01wbM2xjcaQ
         VV8+FVfk+G+QVj+aoIVuXyuju4F1gut5KqVhMK6aFMqeQWpIwAeuLVXQWDNF3JB9oYWs
         PXVk6LoV2mIxIbf/+DDPJYHJ84gzivs4QrJCzxCCp0M8SINihZRX0cfed3xSef7kM0SR
         kd9stDZKW1vizBqdL4UkO5d03mVax8EbfB8D7r2I43tZ88VAX1wEQ4fuAA8RjWqPXLVp
         vnnw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796066440; x=1796671240; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r2ROPAq8lQ5ZHReZHfJQ0kSMPfr9l0LAGtFbY9+6tsw=;
        b=TFkGarm8WIRtjW8cEB3zREc030+QDzdu711Cx6kfDqNp4I+UcH3LJK2xpyWMaWLqxO
         bB2C8uiYwEUH3esMbaGU/JNfHsEjK84DaVM2tgm6+FDOjXNfO4eQzeXAkf045h4NjJ0g
         Q7507OePbW7XYNAgVKLE/1bsqlQdbni9/TAfQkZUG+l1HuV5Q6xMkJeoH7y35T4L20Um
         9kus1ucTWCJO3kCAsh8GVdiUkQolYhruG6TSyTCNr3hj4I6xlmZZT22R3v09Lyy3YG/f
         K+8bPoP/H/Jx5/E0OLk3KlP3McEtuev2eBCCMW7BS3D+BIXImAcdE80Y7T0WDerZNy/Y
         4FGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796066440; x=1796671240;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r2ROPAq8lQ5ZHReZHfJQ0kSMPfr9l0LAGtFbY9+6tsw=;
        b=EGGK9o/f01vrfqTvNLpyacowo80OZhaiDTl6VXE0iTCzzZjYaSorBxFYt7ZV410/Nn
         iFvqLNEieMzBLTwipKDaZ9fbr24b4Te9MyEnNZ+4+xV7qVPL6iNBQMDYF+GFgrGpETVu
         8d2uxMHxZvsPEbpnHsc/hEkqFm0B+LKw9CBoXcTwuUb8e21a/lS86pxNs5/Jaa2XsGV2
         dF63hwDlbjCNSYXCK7rKidL6G6AszmLE5dpNI1HY8hGrDR0wJacZWNx8snDiRsZGwz4r
         IFG9+mcL9T0l3psMgRK0PA40NrWD9cSHKL754XW0H7/JaElk9PmeywI5nFJyAUSpVWb+
         9n+w==
X-Forwarded-Encrypted: i=1; AL+hErEDeLYQfH9omNcZKTe45a5fShUOTJyTeVJLVh6jbeToQvhCJe/2iPD8D4MMwVFTtGVSliziJNk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+x2VAgIPWe1BOOktx/GmUOCI21CTuZ9DA0AbZACLrbRqyah05+
	u8gb3TY0Vbzi7IaMBHTHEgxWn/2qT9Ifh7xhO46XKbqREjWIfQ2i/KMNuh4/cg/RZjDf8cYgSDq
	YW0+GdPM7/LE5pAi7dcQmvz75frbmgJI=
X-Gm-Gg: AZFdTZcYXdXwRjR/8gUGZB1mR6n981zKopwfXxn9YtIcfYzV0ZYWVXhqvgjjRTLSGCE
	S4LoqeHBTBgHF35x425F5IIXwTkz6OthX6PxE5PNeH3qAP4V5VOocVx06sJ/Hu17kC8PFsB7c6S
	5u66SfD1E4c5N96LhGsrmHfxZo15ahaW7vUITpwxmIlp4BKLK+KmCLS48mlvctBB/0NQ4D0jYQx
	q1G6e/SsFttOcIC/q9PNRalNP6ay2W/HCGspkXP3xh4dsd4U1hrFDx7V8H6FuCYoFXN531SphDW
	7hCM9qfvxFYHx9bOQ2kJpMgPPWfdDZ9wPeMKY4Pi4fN3tqEWm7ulDdXZuVfPhCfmiET0EwtjsPw
	fJSuaHWl18HavKXspqhinFyKt/fCVub5OuxJcWi9Suct10KKnR7vBFDAhst6mGsY07E45In5+o8
	NSoyw9lT3GzRQoGapfhm0R7yyxD2dNGMgAdWI=
X-Received: by 2002:a05:6a00:b87:b0:89d:29fb:b5e7 with SMTP id
 d2e1a72fcca58-8c87c3889c1mr34964870b3a.24.1796066440516; Mon, 30 Nov 2026
 11:20:40 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1795572890.git.kyuwoncho18@gmail.com> <5d2a09ae8d660d10091942d426c0c8f1f82c1705.1795572890.git.kyuwoncho18@gmail.com>
 <CADvbK_f36Xbdv-ybXLH2Dz-_sk=YSk1htLncSP0g2k5NpZCzeQ@mail.gmail.com>
In-Reply-To: <CADvbK_f36Xbdv-ybXLH2Dz-_sk=YSk1htLncSP0g2k5NpZCzeQ@mail.gmail.com>
From: Xin Long <lucien.xin@gmail.com>
Date: Mon, 30 Nov 2026 14:20:29 -0500
X-Gm-Features: Aa3M54oqh9a8kZ6pc6KyJxcikfbi2I6ul1DvOkDpADtZAgufa1s0GeurOSBOF9E
Message-ID: <CADvbK_cBxHOoB9e4RmysOg8nwkByPyP=wVy6ys9sTMrXYSrBew@mail.gmail.com>
Subject: Re: [PATCH net v4 1/1] sctp: fail the association when the INIT-ACK
 cannot be processed
To: Kyuwon Cho <kyuwoncho18@gmail.com>
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>, Jun Yang <junvyyang@tencent.com>, 
	linux-sctp@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 2:19=E2=80=AFPM Xin Long <lucien.xin@gmail.com> wro=
te:
>
> On Tue, Nov 24, 2026 at 9:36=E2=80=AFPM Kyuwon Cho <kyuwoncho18@gmail.com=
> wrote:
> >
> > sctp_sf_do_5_1C_ack() queues SCTP_CMD_PEER_INIT and SCTP_CMD_ASSOC_SHKE=
Y.
> > If either fails, sctp_cmd_interpreter() stops there, but the associatio=
n
> > stays: with the peer marked AUTH capable and asoc->shkey still NULL, a
> > chunk that the peer wants authenticated, such as the ABORT built by
> > close() with SO_LINGER {1, 0}, takes a reference on the NULL key:
> >
> >   BUG: KASAN: null-ptr-deref in sctp_auth_shkey_hold (net/sctp/auth.c:1=
13)
> >   Write of size 4 at addr 0000000000000018
> >   Call Trace:
> >    sctp_auth_shkey_hold (net/sctp/auth.c:113)
> >    sctp_control_set_owner_w (net/sctp/sm_make_chunk.c:112)
> >    sctp_make_abort_user (net/sctp/sm_make_chunk.c:1016)
> >    sctp_close (net/sctp/socket.c:1564)
> >
> > Process the INIT-ACK and set up the association key directly in
> > sctp_sf_do_5_1C_ack(), and abort the association with
> > sctp_stop_t1_and_abort() if either step fails, as is done when the
> > INIT-ACK fails verification. This also aborts when sctp_process_init()
> > rejects a peer that is ASCONF capable but not AUTH capable, which used
> > to drop the INIT-ACK and leave T1-init to expire. SCTP_CMD_PEER_INIT
> > and SCTP_CMD_ASSOC_SHKEY have no other users, so remove them.
> >
> > Fixes: 1b1e0bc99474 ("sctp: add refcnt support for sh_key")
> > Suggested-by: Xin Long <lucien.xin@gmail.com>
> > Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
> > ---
> >  net/sctp/sm_statefuns.c | 16 ++++++++++------
> >  1 file changed, 10 insertions(+), 6 deletions(-)
> >
> > diff --git a/net/sctp/sm_statefuns.c b/net/sctp/sm_statefuns.c
> > index fd9f94c12d42..206fa0b6cd4b 100644
> > --- a/net/sctp/sm_statefuns.c
> > +++ b/net/sctp/sm_statefuns.c
> > @@ -605,9 +605,11 @@ enum sctp_disposition sctp_sf_do_5_1C_ack(struct n=
et *net,
> >
> >         if (!sctp_process_init((struct sctp_association *)asoc, chunk,
> >                                sctp_source(chunk), initchunk, GFP_ATOMI=
C)) {
> > -               sctp_add_cmd_sf(commands, SCTP_CMD_INIT_FAILED,
> > -                               SCTP_PERR(SCTP_ERROR_NO_RESOURCE));
> > -               return SCTP_DISPOSITION_CONSUME;
> > +               if (err_chunk)
> > +                       sctp_chunk_free(err_chunk);
> > +               return sctp_stop_t1_and_abort(net, commands,
> > +                                             SCTP_ERROR_NO_RESOURCE, E=
NOMEM,
> > +                                             asoc, chunk->transport);
> >         }
> >
> >         /* SCTP-AUTH: generate the association shared keys so that
> > @@ -615,9 +617,11 @@ enum sctp_disposition sctp_sf_do_5_1C_ack(struct n=
et *net,
> >          */
> >         if (sctp_auth_asoc_init_active_key((struct sctp_association *)a=
soc,
> >                                            GFP_ATOMIC)) {
> > -               sctp_add_cmd_sf(commands, SCTP_CMD_INIT_FAILED,
> > -                               SCTP_PERR(SCTP_ERROR_NO_RESOURCE));
> > -               return SCTP_DISPOSITION_CONSUME;
> > +               if (err_chunk)
> > +                       sctp_chunk_free(err_chunk);
> > +               return sctp_stop_t1_and_abort(net, commands,
> > +                                             SCTP_ERROR_NO_RESOURCE, E=
NOMEM,
> > +                                             asoc, chunk->transport);
> >         }
> >
> >         /* Reset init error count upon receipt of INIT-ACK.  */
> > --
> > 2.43.0
> >
>
> Interesting, I don't see this patch show up in the Clashiko review:
>
> https://netdev-ai.bots.linux.dev/sashiko/
>
> Maybe you should review the 0/1 cover and repost?

Sorry, s/review/remove.
