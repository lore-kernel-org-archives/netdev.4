Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797561027;
	b=dnOWoaYIFkqavqM+ekiS/gBd2KcDaSRvey+98UXQbKniG78O9+xi/lejP6U8PiZa0t8J
	 aWNcqz43arcJhbEQ9dAUyeoBDaZCVfjSn5e0vF+6Dq9O/a7FCNpQVYQxGiaHhpxbDOxrJ
	 R6w97LyjF4fcN1mi4Gwsv09XvZgwyNQKD/daSZujgDf0gr3IX+ObRcYeRGWPpKwlim9ta
	 MV06j4Foq4LcrT8a9LOK8+b4QlPB26lz9u02f4JxkzD9k2GMIwn1h5IZIvAfsrpIT9MH/
	 tNwTXTwIxrBLjj1y/sCgc3r15GozQwx7VYNHTpWskzrXjLBeyOa3UKh/CubRa3heUWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797561027;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uRE4j2hVTzN6oWmqr+KYKpTMe2koLyiyIAdoCBJhA+s=;
	b=5mD+wUnpsP3JYSRozfdaG+cBSVtLw/XHkLAAwc474lqpu1duK91sjNmlIW9XDRDx9/2l
	 AQRaPP5Q9bBkc8Kfat4t7W6ZTtX2xxsk0uM4LWWnl9l5n6/8A88seTAr6R4R9D+Yd6/5W
	 I+27TWEkx+US+kSZeASU4EAhLPyr3E43F0cOx5SJasE96jatk3FB93KbioSJlMqhKEHOZ
	 WOwJNM+11kbr8Ru+KIa3f2YGm5J9C3MYzP0vgG7X92KZiOAfaKJAv63qJmHHoJBpwKyWr
	 16A+JB3Sv4PvO1AskfeuoUms7iGwkiDSG4JbkHdsnRW//8e1SlbcF52urNUFToXwvng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=RY+B9LW8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D356606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 02:30:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D356606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=RY+B9LW8
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so1620487a12.3
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:30:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797561024; cv=none;
        d=google.com; s=arc-20260327;
        b=BTd6ON5A0ozHSESc6V60GB3sXH8st+OHLRHbHUd/3Csy7hiItdeux1eb9k5VTVZqcx
         SvFz9/RgG4ozZ4FQuCxjx8mTB7SBa4z8LViRjwdevNAocFsBpzogdxKy9LshYbZFxbty
         eeUl9tsH0MRpgEfS5ZYmX3JW0AxOiJt9zAcPQN1a6X6qM+ZfT9dVAqzx4C1AW54Rt1gj
         7GXUPa67qJ3A+FKPQFa8H83kkNPFaDgedyWWU4aLjSVwS5mkk+KSC44JsO+lAgBeakRo
         76zxC8HoWWl8rIqUYACgeavbNgnN6rKKORk8h7vdPd5kgdqpr/Q8IdfmXuCk1nW7c1qD
         +buw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uRE4j2hVTzN6oWmqr+KYKpTMe2koLyiyIAdoCBJhA+s=;
        fh=NO78VpzLKqimP5KOCpJcG11isWkbqU8C5GE0mzJdfYI=;
        b=BvUZgnpnYCBGX31RrEZuKLo+1bx3vCFn2ZRS+3dmKOGDaUbR0ivzZIwxhQ2CC3+lT5
         T1imefxVWJuT1VKTElAKBVJCz+n+M3e9GoVDsZXcLKTAQsGYAaj7K+PlJnE5TFypyL6X
         iSVcLbSxyElhln4gP5d1jh8nZ0X/7cXjg+CrMXRVG9PeYajq+dP4YVDRZvgpea04eZog
         SYfUb3dkrf9bflfSedf/c+zBKcEUvKAUPt7b1mS91rMu6Lq0dnmvH3OjbomrgQAZIf5p
         YGRcTriBT/WogyDPuDSouPB46enP2kbMBf8WyNBtZOzOFqxoGz4p9sy4/rjBjSIJ6biu
         1oEw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1797561024; x=1798165824; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uRE4j2hVTzN6oWmqr+KYKpTMe2koLyiyIAdoCBJhA+s=;
        b=RY+B9LW8wZkr3rEr++gFvbr4mt+/eDC4bUc/X/TaZWaeBwFI8v6+b55255hOHNUR3w
         mZ1gqHL6gZnE2yKboPdlBcIK949NQ4m8zcKc4k298fzsQTNttL5UMwWmuFGy35J3zQFd
         nihHr7PPNKAAQEqKSh/9ZyPKqkaYNcQJ2+FkQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797561024; x=1798165824;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uRE4j2hVTzN6oWmqr+KYKpTMe2koLyiyIAdoCBJhA+s=;
        b=W64LPmWubC7/UKtST1aOiPU8o/qbaKbQnClXWPus6jMP25P/4k7ftezSM/uAyA38JD
         jL6lrS2wtVaKi0mDM9eBCrwg9IIkJfUiBTHyH5ZiPw72oo5ESsRXHgNy9+rSsgto/VkY
         toLIleTo1ANk3JoAiTanDe6gKtP+sMf/1aIrERpQNIDcHyNdO+oMhxEB8V6wEwP6OMga
         KLt356Saf+FkDeIHyd9pq5u+HFyeMO0LYh1HmXDSXo+oKnhkd5mtTIZ9ymoXg/+Jdy+D
         PPDoItcuXm54aa85Syhg1zs3Xq871+4fxqjptF5MtqUdwa1m+HCiL/hLNO9rYs0YbXNt
         4Qbg==
X-Forwarded-Encrypted: i=1; AL+hErEAOoLbSjU7hq8Kfqy874lI1GJ9dk1KcajgQyEBDxidCUyW8y6c2r/uq9fHxvtq9djxZHhng2Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uH81KK9R1SS0VLADYWfrFbXgKRyrw20OKCrGL9Sn+Gs8E3pvhkw
	RqOiSpqJ0iyalJUE2Fa1u5cl1GHihUY/+4Fn+bSBTRJRAWGASJOKIHQxuIIADH358R0kDb09c0q
	5Giy66n0lk5/64rYIk4beuiXxt9ka6s1i/TDMgsIDbQ==
X-Gm-Gg: AZFdTZd6FF4Co1Mfd/UiPwKfX2jg4HrT+cvCB2rQpDBNgy0IoW6eRbqv89gBkQkH4sI
	oTf5VAy5Xj8XJALNv2s43HbKzNYcxZlj3EkuWVuql84r0C9lPZ2wuxVDSa0E8WkYdVZfXkRyXbd
	GHgW0IChmkyqvuDyKLiXXO2IRWvki98E0EaLyE+7uk9a+fvacIqUkL01guCXKYNGFA4Nj7yWYZj
	cvh3+qPPEsIm7PQwX4IcuEGYzw1MZX1/FUt6dZL89ZQkpMQYDtdwXZwPwvs5ICttydI2OLSZ/xk
	CCPVM2ZFIIb7jMjrV6P4l7ure/RhUuFH3iCUh7bzcsr5l2pzS/TdT/6CDRJhK/SAtZFqG7nom6q
	+KfOjbKcTwMeG1KosI/Qma+QHWn9xdh/KZSE4//Lc1MkC/tZxah6tB394K8n5ogbg/pWhOemZuQ
	h3unB/GyuS2Svom2K/XjxP5pkYZLDQ/vzRAzjY/Wq2Ey7JnOquBQBZ/saeP+z0wU4nJSbqVREoH
	4NjAQXvLebCSmn9g3MMP14xkg==
X-Received: by 2002:a05:6402:f2a:b0:6bb:2a86:1a37 with SMTP id
 4fb4d7f45d1cf-6ccb0231efbmr200519a12.31.1797561023921; Thu, 17 Dec 2026
 18:30:23 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208162436.291968-1-piyus@iiitd.ac.in> <a9eac73f68a39731e3b158bd1d5c7f9d6b7bdfcf.camel@kernel.org>
In-Reply-To: <a9eac73f68a39731e3b158bd1d5c7f9d6b7bdfcf.camel@kernel.org>
From: Piyus Kedia <piyus@iiitd.ac.in>
Date: Fri, 18 Dec 2026 08:00:11 +0530
X-Gm-Features: Aa3M54rTpzhy9sP3KytaU-duhD4wLN4jsK4EEwDnk3IADk1OzvWcjLP8kUD22DY
Message-ID: <CADq=QSyHnrME0pEVLsdWsPKo19khfwYU0xmz7NzRL7O7NtSU5g@mail.gmail.com>
Subject: Re: [PATCH net v4] net/rds: do not leave ic->i_cm_id pointing at a
 freed cm_id
To: Allison Henderson <achender@kernel.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, linux-rdma@vger.kernel.org, netdev@vger.kernel.org, 
	Simon Horman <horms@kernel.org>, rds-devel@oss.oracle.com, 
	Santosh Shilimkar <ssantosh@kernel.org>, Avinash Repaka <avinash.repaka@oracle.com>, 
	linux-kernel@vger.kernel.org, Kapil Vaswani <kapil@presceralabs.ai>, 
	"piyus@presceralabs.ai" <piyus@presceralabs.ai>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Allison,

Thanks for pointing us to the UEK fix.  We=E2=80=99ve sent v5 based on it:
https://lore.kernel.org/r/20261218020425.3353819-1-piyus@presceralabs.ai/

The shutdown now waits for any RDMA map that is still running, and new
ones back off once the connection is going down, so they never touch a
freed QP.  We also added your suggestion to check the MR state first
in rds_ib_post_inv(). We dropped the other changes from v4, but can
send the RDS-local ones separately if you still want them.

(I've moved to piyus@presceralabs.ai from piyus@iiitd.ac.in.)

Thanks,
Piyus

On Mon, Dec 14, 2026 at 11:38=E2=80=AFAM Allison Henderson <achender@kernel=
.org> wrote:
>
> On Tue, 2026-12-08 at 21:54 +0530, Piyus Kedia wrote:
> > rds_ib_conn_path_shutdown() frees the connection's rdma_cm_id and clear=
s
> > ic->i_cm_id only afterwards, so in between the field points at freed
> > memory.  rds_ib_get_mr(), rds_ib_post_reg_frmr() and rds_ib_post_inv()
> > read it with nothing that excludes the teardown, and rds_ib_post_inv()'=
s
> > NULL test does not catch a dangling pointer:
> >
> >   BUG: KASAN: slab-use-after-free in rds_ib_unreg_frmr+0x119/0x860
> >   Read of size 8 at addr ffff888022d67010
> >    rds_ib_flush_mr_pool+0x685/0x9f0
> >    rds_ib_flush_mrs+0x57/0xc0
> >    rds_release+0xc9/0x220
> >
> > Clearing it before the free is not enough on its own: the CM event
> > handler tells rdma_cm whether to destroy the id by comparing it with
> > ic->i_cm_id, so a handler running during the teardown would see it
> > cleared and have rdma_cm destroy the id the teardown destroys too.  Add
> > rdma_destroy_id_and_clear(), which clears the caller's pointer under th=
e
> > id's handler_mutex, in the same hold that stops further callbacks, and =
use
> > it wherever RDS destroys ic->i_cm_id.  The FRMR readers take one
> > READ_ONCE() snapshot, rds_ib_post_reg_frmr() gets the NULL test and
> > returns -ENODEV like rds_ib_get_mr(), and a new cm_id is published only
> > after its IS_ERR() test.
> >
> > This does not serialise the two sides: a reader that has already loaded=
 a
> > non-NULL pointer can still be preempted before using it.  Closing that
> > would mean giving the registration path the exclusion the other users o=
f
> > ic->i_cm_id have, which is a larger change than this one.
> >
> > This was found with syzkaller driven by an AI agent; the fix and this
> > changelog were drafted with Claude Code and reviewed and tested by us.
> >
> > Fixes: 1659185fb4d0 ("RDS: IB: Support Fastreg MR (FRMR) memory registr=
ation mode")
> > Cc: stable@vger.kernel.org
> > Suggested-by: Allison Henderson <achender@kernel.org>
> > Co-developed-by: Kapil Vaswani <kapil@presceralabs.ai>
> > Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
> > Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
> > ---
> > v4: the Sashiko review of v3 - a CM handler running during the teardown
> > could see ic->i_cm_id cleared and have rdma_cm destroy the id twice.  I=
t
> > is now cleared by a new rdma_destroy_id_and_clear(), under the id's
> > handler_mutex.  One patch for now; I can split out the rdma_cm part.
> > v3: https://lore.kernel.org/r/20261207121006.2416725-1-piyus@iiitd.ac.i=
n/
> > Tested with KASAN and lockdep on rxe: with debug-only delays forcing th=
e
> > review's sequence, v3 hit KASAN in _destroy_id() in 2 of 2 runs and v4 =
in
> > 0 of 2; v4 also ran the v1 reproducer's 600 s connection-drop loop clea=
n.
> >
> >  drivers/infiniband/core/cma.c | 11 ++++++++++
> >  include/rdma/rdma_cm.h        | 14 +++++++++++++
> >  net/rds/ib_cm.c               | 39 ++++++++++++++++++++++-------------
> >  net/rds/ib_frmr.c             | 20 ++++++++++++++++--
> >  net/rds/ib_rdma.c             |  7 ++++++-
> >  5 files changed, 74 insertions(+), 17 deletions(-)
> >
> > diff --git a/drivers/infiniband/core/cma.c b/drivers/infiniband/core/cm=
a.c
> > index 337a49d1acf7..d3ced8c4e823 100644
> > --- a/drivers/infiniband/core/cma.c
> > +++ b/drivers/infiniband/core/cma.c
> > @@ -2126,6 +2126,17 @@ void rdma_destroy_id(struct rdma_cm_id *id)
> >  }
> >  EXPORT_SYMBOL(rdma_destroy_id);
> >
> > +void rdma_destroy_id_and_clear(struct rdma_cm_id **idp)
> > +{
> > +     struct rdma_id_private *id_priv =3D
> > +             container_of(*idp, struct rdma_id_private, id);
> > +
> > +     mutex_lock(&id_priv->handler_mutex);
> > +     WRITE_ONCE(*idp, NULL);
> > +     destroy_id_handler_unlock(id_priv);
> > +}
> > +EXPORT_SYMBOL(rdma_destroy_id_and_clear);
> > +
>
> Hi Piyus,
>
> Thanks for sticking with this.  I missed that clearing ic->i_cm_id
> before rdma_destroy_id() breaks the ownership check in
> rds_ib_cm_initiate_connect().  The new helper does fix that, but I'd
> rather RDS not need a special rdma_destroy_id() variant in the RDMA
> core, and I think the exclusion work makes the reorder unnecessary
> anyway.
>
> If you're still working on the map pending gate for the registration
> side, I think the invalidate side then only needs a small change in
> rds_ib_post_inv(): test fr_state before loading ic->i_cm_id instead of
> after.  Shutdown waits for i_fastreg_inuse_count to reach zero before
> it destroys anything, so an MR that is still FRMR_IS_INUSE should mean
> the cm_id is still live, and one that isn't never needs to look at it.
> I haven't tested that, but your forced-delay setup should be able to
> confirm it.
>
> That would shrink this patch down to the RDS-local changes: publishing
> the cm_id only after the IS_ERR() check in rds_ib_conn_path_connect(),
> and the checks in rds_ib_get_mr() and rds_ib_post_reg_frmr(), which I
> think are worth having either way.  The KASAN trace and the
> Fixes/stable tags would then go with the patches that close the race.
>
> Thanks!
> Allison
>
> pw-bot: cr
>
> >  static int cma_rep_recv(struct rdma_id_private *id_priv)
> >  {
> >       int ret;
> > diff --git a/include/rdma/rdma_cm.h b/include/rdma/rdma_cm.h
> > index d639ff889e64..346c7b9b86fc 100644
> > --- a/include/rdma/rdma_cm.h
> > +++ b/include/rdma/rdma_cm.h
> > @@ -168,6 +168,20 @@ struct rdma_cm_id *rdma_create_user_id(rdma_cm_eve=
nt_handler event_handler,
> >    */
> >  void rdma_destroy_id(struct rdma_cm_id *id);
> >
> > +/**
> > + * rdma_destroy_id_and_clear - Destroys an RDMA identifier and clears =
the
> > + *   caller's pointer to it.
> > + *
> > + * @idp: Where the caller keeps the identifier.
> > + *
> > + * *idp is set to NULL under the identifier's handler lock, in the sam=
e
> > + * critical section that stops further event callbacks: an event handl=
er for
> > + * the identifier has either returned before the pointer is cleared or=
 is
> > + * not called again.  Code that reads *idp without a lock sees NULL fr=
om then
> > + * on rather than a pointer to freed memory.
> > + */
> > +void rdma_destroy_id_and_clear(struct rdma_cm_id **idp);
> > +
> >  /**
> >   * rdma_restrict_node_type - Restrict an RDMA identifier to specific
> >   *   RDMA device node type.
> > diff --git a/net/rds/ib_cm.c b/net/rds/ib_cm.c
> > index 16bfeaaf3b97..8ed802aaa463 100644
> > --- a/net/rds/ib_cm.c
> > +++ b/net/rds/ib_cm.c
> > @@ -901,7 +901,7 @@ int rds_ib_cm_handle_connect(struct rdma_cm_id *cm_=
id,
> >       BUG_ON(cm_id->context);
> >       BUG_ON(ic->i_cm_id);
> >
> > -     ic->i_cm_id =3D cm_id;
> > +     WRITE_ONCE(ic->i_cm_id, cm_id);
> >       cm_id->context =3D conn;
> >
> >       /* We got halfway through setting up the ib_connection, if we
> > @@ -978,6 +978,7 @@ int rds_ib_conn_path_connect(struct rds_conn_path *=
cp)
> >       struct sockaddr_storage src, dest;
> >       rdma_cm_event_handler handler;
> >       struct rds_ib_connection *ic;
> > +     struct rdma_cm_id *cm_id;
> >       int ret;
> >
> >       ic =3D conn->c_transport_data;
> > @@ -990,24 +991,27 @@ int rds_ib_conn_path_connect(struct rds_conn_path=
 *cp)
> >       else
> >  #endif
> >               handler =3D rds_rdma_cm_event_handler;
> > -     ic->i_cm_id =3D rdma_create_id(&init_net, handler, conn,
> > -                                  RDMA_PS_TCP, IB_QPT_RC);
> > -     if (IS_ERR(ic->i_cm_id)) {
> > -             ret =3D PTR_ERR(ic->i_cm_id);
> > -             ic->i_cm_id =3D NULL;
> > +     cm_id =3D rdma_create_id(&init_net, handler, conn,
> > +                            RDMA_PS_TCP, IB_QPT_RC);
> > +     if (IS_ERR(cm_id)) {
> > +             ret =3D PTR_ERR(cm_id);
> >               rdsdebug("rdma_create_id() failed: %d\n", ret);
> >               goto out;
> >       }
> > +     /* Publish only a valid cm_id: the FRMR paths in ib_rdma.c and
> > +      * ib_frmr.c read ic->i_cm_id without a lock and test it for NULL
> > +      * only, so they must never see an error pointer.
> > +      */
> > +     WRITE_ONCE(ic->i_cm_id, cm_id);
> >
> >       /* rds_ib_laddr_check() only vouched for the local address being
> >        * on an IB device; the address resolution below picks the device
> >        * on its own, so restrict it to the same kind.
> >        */
> > -     ret =3D rdma_restrict_node_type(ic->i_cm_id, RDMA_NODE_IB_CA);
> > +     ret =3D rdma_restrict_node_type(cm_id, RDMA_NODE_IB_CA);
> >       if (ret) {
> >               rdsdebug("rdma_restrict_node_type() failed: %d\n", ret);
> > -             rdma_destroy_id(ic->i_cm_id);
> > -             ic->i_cm_id =3D NULL;
> > +             rdma_destroy_id_and_clear(&ic->i_cm_id);
> >               goto out;
> >       }
> >
> > @@ -1045,10 +1049,9 @@ int rds_ib_conn_path_connect(struct rds_conn_pat=
h *cp)
> >                               (struct sockaddr *)&dest,
> >                               RDS_RDMA_RESOLVE_TIMEOUT_MS);
> >       if (ret) {
> > -             rdsdebug("addr resolve failed for cm id %p: %d\n", ic->i_=
cm_id,
> > +             rdsdebug("addr resolve failed for cm id %p: %d\n", cm_id,
> >                        ret);
> > -             rdma_destroy_id(ic->i_cm_id);
> > -             ic->i_cm_id =3D NULL;
> > +             rdma_destroy_id_and_clear(&ic->i_cm_id);
> >       }
> >
> >  out:
> > @@ -1178,7 +1181,16 @@ void rds_ib_conn_path_shutdown(struct rds_conn_p=
ath *cp)
> >               if (ic->i_recvs)
> >                       rds_ib_recv_clear_ring(ic);
> >
> > -             rdma_destroy_id(ic->i_cm_id);
> > +             /* Clear the pointer before freeing what it points at, so=
 a
> > +              * reader that loads it from here on sees NULL instead of=
 a
> > +              * dangling pointer.  rds_ib_get_mr(), rds_ib_post_reg_fr=
mr()
> > +              * and rds_ib_post_inv() read ic->i_cm_id without holding
> > +              * anything that excludes this teardown, so a reader that
> > +              * loaded it just before can still use it after the free.
> > +              * The CM event handler sees no change: for this id it ru=
ns
> > +              * entirely before the clear or not at all.
> > +              */
> > +             rdma_destroy_id_and_clear(&ic->i_cm_id);
> >
> >               /*
> >                * Move connection back to the nodev list.
> > @@ -1186,7 +1198,6 @@ void rds_ib_conn_path_shutdown(struct rds_conn_pa=
th *cp)
> >               if (ic->rds_ibdev)
> >                       rds_ib_remove_conn(ic->rds_ibdev, conn);
> >
> > -             ic->i_cm_id =3D NULL;
> >               ic->i_pd =3D NULL;
> >               ic->i_send_cq =3D NULL;
> >               ic->i_recv_cq =3D NULL;
> > diff --git a/net/rds/ib_frmr.c b/net/rds/ib_frmr.c
> > index 8397aa4a17ac..358916c07c9c 100644
> > --- a/net/rds/ib_frmr.c
> > +++ b/net/rds/ib_frmr.c
> > @@ -123,6 +123,7 @@ static void rds_ib_free_frmr(struct rds_ib_mr *ibmr=
, bool drop)
> >  static int rds_ib_post_reg_frmr(struct rds_ib_mr *ibmr)
> >  {
> >       struct rds_ib_frmr *frmr =3D &ibmr->u.frmr;
> > +     struct rdma_cm_id *i_cm_id;
> >       struct ib_reg_wr reg_wr;
> >       int ret, off =3D 0;
> >
> > @@ -164,7 +165,22 @@ static int rds_ib_post_reg_frmr(struct rds_ib_mr *=
ibmr)
> >                       IB_ACCESS_REMOTE_WRITE;
> >       reg_wr.wr.send_flags =3D IB_SEND_SIGNALED;
> >
> > -     ret =3D ib_post_send(ibmr->ic->i_cm_id->qp, &reg_wr.wr, NULL);
> > +     /* Test it the way rds_ib_post_inv() does.  This catches a teardo=
wn
> > +      * that has already cleared ic->i_cm_id; it does not exclude one =
in
> > +      * progress, which can still destroy the QP or the cm_id under th=
is
> > +      * post.  -ENODEV is what rds_ib_get_mr() reports for the same
> > +      * condition, and __rds_rdma_map() turns that into
> > +      * rds_conn_connect_if_down() and rds_sendmsg() into -EAGAIN, so =
the
> > +      * caller retries once the connection is back.
> > +      */
> > +     i_cm_id =3D READ_ONCE(ibmr->ic->i_cm_id);
> > +     if (!i_cm_id || !i_cm_id->qp) {
> > +             rds_transition_frwr_state(ibmr, FRMR_IS_INUSE, FRMR_IS_ST=
ALE);
> > +             ret =3D -ENODEV;
> > +             goto out_inc;
> > +     }
> > +
> > +     ret =3D ib_post_send(i_cm_id->qp, &reg_wr.wr, NULL);
> >       if (unlikely(ret)) {
> >               /* Failure here can be because of -ENOMEM as well */
> >               rds_transition_frwr_state(ibmr, FRMR_IS_INUSE, FRMR_IS_ST=
ALE);
> > @@ -270,7 +286,7 @@ static int rds_ib_post_inv(struct rds_ib_mr *ibmr)
> >  {
> >       struct ib_send_wr *s_wr;
> >       struct rds_ib_frmr *frmr =3D &ibmr->u.frmr;
> > -     struct rdma_cm_id *i_cm_id =3D ibmr->ic->i_cm_id;
> > +     struct rdma_cm_id *i_cm_id =3D READ_ONCE(ibmr->ic->i_cm_id);
> >       int ret =3D -EINVAL;
> >
> >       if (!i_cm_id || !i_cm_id->qp || !frmr->mr)
> > diff --git a/net/rds/ib_rdma.c b/net/rds/ib_rdma.c
> > index db7e92e7bd29..b85486734a4b 100644
> > --- a/net/rds/ib_rdma.c
> > +++ b/net/rds/ib_rdma.c
> > @@ -549,6 +549,7 @@ void *rds_ib_get_mr(struct scatterlist *sg, unsigne=
d long nents,
> >       struct rds_ib_device *rds_ibdev;
> >       struct rds_ib_mr *ibmr =3D NULL;
> >       struct rds_ib_connection *ic =3D NULL;
> > +     struct rdma_cm_id *i_cm_id;
> >       int ret;
> >
> >       rds_ibdev =3D rds_ib_get_device(rs->rs_bound_addr.s6_addr32[3]);
> > @@ -604,7 +605,11 @@ void *rds_ib_get_mr(struct scatterlist *sg, unsign=
ed long nents,
> >
> >       if (conn) {
> >               ic =3D conn->c_transport_data;
> > -             if (!ic || !ic->i_cm_id || !ic->i_cm_id->qp) {
> > +             /* One snapshot: the teardown can clear ic->i_cm_id betwe=
en
> > +              * two loads of it.
> > +              */
> > +             i_cm_id =3D ic ? READ_ONCE(ic->i_cm_id) : NULL;
> > +             if (!i_cm_id || !i_cm_id->qp) {
> >                       ret =3D -ENODEV;
> >                       goto out;
> >               }
>
