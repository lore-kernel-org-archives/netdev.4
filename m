Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796127005;
	b=X2XWRBfZFNzNWsRsDIjZrX/jHPgBMQISsRjzIGvoWNGT2uK1QHVUwVaUSeILfN1Ofonw
	 wB3v8pgWcyrs0AfXlDEAHplz20vg3Wpu+J/41CBGGEE9GfQWQFwPJUXeMIz3gO13ufBA0
	 9jpKUhHUBZKhQp/PlDsPU6IgfhGBpTyEUIgQjGSO+BDFHq+vkclThVMT2vg09KwYJ7+kY
	 ZirdFXWUHjsfb9GLGeM7WoX8mzHVxdwlg5nVTxemggxgxZ64Kfa0mog5mx9jM7FwZMx+u
	 uZ+HLE3U4AeFan2IzMKy0Nr2Qu5ff8AoWclt9ybZnDWGxze+cuPXkTb1UpEV5HKrHZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796127005;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=8QrcofJT17GwKV9EJUyWgioXAyT281raE8Z444hD3Z4=;
	b=39+WZuEq1ASPe3ys9IAmSTP00EvNHAL3eMVwIZlgNBppIRUiWCd8BuCWGLTMAhHgtq5Z
	 uAJq7qt6H3WWl2PEkDeWWbrEuO9ULqmF1fXn1x+JZeK0kzPrq4l/JaCgBjmQY/bRUeCne
	 cSEvj6Rvnb6UAR/t4+I34muh1dWhMy64x5Os6JazkWrFenuWuTn6CLydJYhL2nG/9gLxq
	 3WsZMMCKsV4KnOnAtIhyNAIyYFQu64Iu4QvbNl4XX6Mw+q0VYhGQowUizlkFCtaQDuL9A
	 HusevpFr2tfw+pyqtYlG1jWTZRDUIrg05imSsSHUKtLYwXvYpnIixGb9DAjNEKOW7Tw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=HDk2SkOs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18FF8606A325
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 12:10:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18FF8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=HDk2SkOs
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so17566350a12.2
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 04:10:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796127003; cv=none;
        d=google.com; s=arc-20260327;
        b=kcoTwu3nKl+AXQIAH2jB7RpRnNpuC4eSBXnSTK8rPQ8UwDwp10+p+Tx9/K0a5GsJC7
         AHzjhXRwXi6QX/cc432OYwgZMBIyJPpruWNCKwH37CRLm3lJR4523ijVPuoYUe0V/7/z
         mD4zd4bp/Og6n5yZ3ROwwHSgf3yvlh7tf3cezxm+g8lo16zlI52ubgcvFSPLofhf8bMz
         ggCPBaIlF4t0N2JOvGFoocfQLYfjcEx6oK6aT16j0QfG8DK/1Y5Sy348M8i5ysE0EMa4
         4C3Ab2bl/YGK8LNENgILq7TAS7fHD1Av0VynZStbtXcjpJsvkFellKqZMDQmgPcaE0dZ
         7Nsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8QrcofJT17GwKV9EJUyWgioXAyT281raE8Z444hD3Z4=;
        fh=hGmsNn35tA/6XZMxZ5Y3NOfYK2o/9cRWA6lYA8bu8oQ=;
        b=rqTQh2F4lyt7T2cMXqcYe79Q2p05L5LNy+CrrPgIP++SM2QPS/9H2aWLcd6ogzKxhC
         xzxJhPENKQjEmggsois5NnZzz97ZG3YOSJgqm+uaClfKIM/CThvU+j/vGTErnXvSSNsa
         oGC7/+vVm2FT7ZZwhBT61P1teiNM2H2KxX5pJ5nssjjlyPDEcwi5CxoI0qfDj/3ij9hp
         xCRjkLMx51NXwJ6E9iQV3Tes3WEHwhnUHWfOAj+I5tyg3s409OZXWjdjHGfiHIx5YATo
         Z0vdX78g/kV49XV+dgGc0PihXpjg4gdTAoZzdUJUCPIdjHnDkx3KOcFVyvRT/RLx1run
         YekQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796127003; x=1796731803; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8QrcofJT17GwKV9EJUyWgioXAyT281raE8Z444hD3Z4=;
        b=HDk2SkOsT4Fi2/6AWxoXrfTN7G6H9b4Q4fpUJkbWm5LMH47T/wjtWkdbd1whdBt00B
         7MfG2EqhRH2d50Z3nOIUsckzhLz6iXypuF/LW6TBsfUIjfX31z+ObTukAtKjCTHcHzL0
         92FFD3Xf60TJsQFTAvDuCdPIjzBLxVcX0D+MU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796127003; x=1796731803;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8QrcofJT17GwKV9EJUyWgioXAyT281raE8Z444hD3Z4=;
        b=21hEQaTjeWSYqjVajS2PbtYZgvFMO54Ht1uWoWGwTH6Q7Fgu9iw5RfBdoD6fqWYDFD
         HbAS7YkIC43+tju7qgSUvI37TR32uTUtsPgaIYrY247avINCnbisdUOoNHLL9DFQvkWC
         WVeLxfC0+bYhgfFzzi9Z+eo8Xuibw37bS3T5nPyHaRkbLBFnOgh0M4YV8X41+okz2MbR
         yYHh+MUHPwJX3cWI8KrjJ6cvAZq3aRF8kKgyYctt94Czlpf/MsFAEvf9tYi2sIjQFDGS
         XHv1fnPGGmSCU8LdahQhiMZn7/8vpkRDi34j6oBSyYovVUSgf5rCTG9YkqLXHbcfcPxN
         D/Xw==
X-Gm-Message-State: APuU4Z8Ip6JfijY9r9k8Z1rXQzOHlOZGFLb6I4KlbdllAhl74Q/X6xsW
	4/tEv1jJ8dhpmrB3lq66wg4/KjWat5QhNWEXTbLJjJJjOQzU9H/82Sykb4/jlmGW7YcSnfHW4Ws
	ghRLZw9Y4sigFlcnG5wjrhP/CBh9nCuz9I7D8HcNXtQ==
X-Gm-Gg: AZFdTZcOKG7gdMB4eOblU1ZOPS+g7MZG9RaoKlDXAwNRhtH7t4Wqx7HmCQ7ONFJqGI5
	GCWhJTgxVyML9WlNDwzH4tPzcGk7EKz0eiu0Ds8Vm1En3Q0cT9IjrRiRN6noP+I/v8vmzj7oAQ/
	qxgxe/P/mwE+FvwG6BWGgWlO9WBVgZCGrLPN/UVg8uzN0XOMMUGdOQe+/gOu3SfgZFjNhLP0E9v
	MQ9pF6AJNxtdZ7vS5rUBj+Xeanwd/xC7qP8mBBMmN9WcFos7RftIZEVMCxOxMiR4FcWjvz5IqQS
	yRRAQX83PNb5oaiz+BF52l+/odJ6nuass0cC2w+ewXxTMj5uPeVEKjghp6Eh2mp27BH4FgsOsBq
	7yhNSaTdqKhGf/SCn3nEr7IYHmIwa3VTaJhUOe6h24mzAqYISYis8DU4Xzm58jhv2jUhi07Y4Sw
	mIuNvB43wOCD9gG7by7VAygPebznkvUg0d7RkxGNCqeLwl1AgeIL+IsYQH/1ENup5MBuVcO7tvs
	e9C
X-Received: by 2002:a05:6402:4585:b0:6b7:63b7:4e7c with SMTP id
 4fb4d7f45d1cf-6ba37e8f6cbmr27178037a12.17.1796127003349; Tue, 01 Dec 2026
 04:10:03 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128033737.467966-1-piyus@iiitd.ac.in> <044db48c2f9bcea1d814e72ed1a771ad86b28cb1.camel@kernel.org>
In-Reply-To: <044db48c2f9bcea1d814e72ed1a771ad86b28cb1.camel@kernel.org>
From: Piyus Kedia <piyus@iiitd.ac.in>
Date: Tue, 1 Dec 2026 17:39:50 +0530
X-Gm-Features: Aa3M54o4xENfTii2VGw90u_6a85ByQoR_KD06bYYj-WL6zf1wWpLKCQZs0-RfhY
Message-ID: <CADq=QSxU5z03R4Ej-TMyFDQkdrb=1Coy3Vf63WOhB2O1x4yK-A@mail.gmail.com>
Subject: Re: [PATCH net] net/rds: do not leave ic->i_cm_id pointing at a freed cm_id
To: Allison Henderson <achender@kernel.org>
Cc: netdev@vger.kernel.org, linux-rdma@vger.kernel.org, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	linux-kernel@vger.kernel.org, Kapil Vaswani <kapil@presceralabs.ai>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Allison,

Thanks for the review! We have submitted a new patch that addresses
the issues mentioned in your review. Kindly check.

https://lore.kernel.org/all/20261201120335.3527546-1-piyus@iiitd.ac.in/

Best regards,
Piyus Kedia
Kapil Vaswani

On Mon, Nov 30, 2026 at 11:49=E2=80=AFAM Allison Henderson <achender@kernel=
.org> wrote:
>
> Hi Piyus,
>
> Thanks for the patch. The Sashiko review for this one didn't get mailed o=
ut, so you may not have seen it:
> https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261128033737.467966=
-1-piyus%40iiitd.ac.in
>
> Comments below:
>
>
> On Sat, 2026-11-28 at 09:07 +0530, Piyus Kedia wrote:
> > rds_ib_conn_path_shutdown() frees the connection's rdma_cm_id and only
> > clears ic->i_cm_id afterwards:
> >
> >       rdma_destroy_id(ic->i_cm_id);
> >       if (ic->rds_ibdev)
> >               rds_ib_remove_conn(ic->rds_ibdev, conn);
> >       ic->i_cm_id =3D NULL;
> >
> > rds_ib_remove_conn() takes locks and can sleep, so the pointer is left
> > pointing at freed memory for a while.  Both FRMR paths read it with
> > nothing that excludes this teardown - rds_ib_get_mr() from sendmsg()'s
> > RDS_CMSG_RDMA_MAP handling, and rds_ib_unreg_frmr() from the MR pool
> > flush - and the NULL test in rds_ib_unreg_frmr() does not help, because
> > the pointer is not NULL, it is dangling:
> >
> >   BUG: KASAN: slab-use-after-free in rds_ib_unreg_frmr+0x119/0x860
> >   Read of size 8 at addr ffff888022d67010
> >    rds_ib_unreg_frmr+0x119/0x860
> >    rds_ib_flush_mr_pool+0x685/0x9f0
> >    rds_ib_flush_mrs+0x57/0xc0
> >    rds_release+0xc9/0x220
> >    __sock_release+0x65/0x160
> >
> >   Allocated by task 37:
> >    __rdma_create_id+0x48/0x4f0
> >    __rdma_create_kernel_id+0x3c/0x80
> >    rds_ib_conn_path_connect+0xfa/0x320
> >
> >   Freed by task 9508:
> >    kfree+0x1c7/0x660
> >    rds_ib_conn_path_shutdown+0xc2b/0xd30
> >    rds_conn_shutdown+0x3ca/0x940
> >
> > The same dangling pointer reaches the registration side, where a fuzzer
> > found it posting a work request to the QP of a cm_id already destroyed =
-
> > rxe reports that as "qp has been destroyed" from its own
> > WARN_ON_ONCE(!qp->valid) and then faults on qp->state_lock.
>
> The rxe "qp has been destroyed" crash doesn't look like it comes from the
> freed cm_id. rdma_destroy_qp() frees the QP and clears id->qp well before
> rdma_destroy_id(), so that post went through a live cm_id. The new check =
in
> rds_ib_post_reg_frmr() doesn't close that. So please either drop that cla=
im
> from the commit message or fix it separately.
>
> >
> > Clear ic->i_cm_id before destroying it, so a racing reader sees NULL
> > rather than freed memory, and check the pointer in rds_ib_post_reg_frmr=
()
> > the way rds_ib_unreg_frmr() already does - it is the one FRMR site that
> > dereferenced it without a test.
> >
> > This does not serialise the two sides: a reader that has already loaded=
 a
> > non-NULL pointer can still be preempted before using it.  Closing that
> > would mean giving the registration path the exclusion the other users o=
f
> > ic->i_cm_id have, which is a larger change than this one.
> >
> > We found this with a syzkaller-based fuzzing harness driven by an AI to=
ol.
> >
> > Fixes: 1659185fb4d0 ("RDS: IB: Support Fastreg MR (FRMR) memory registr=
ation mode")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
> > Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
>
> Nit: as written, the sob chain says Kapil handled the patch before its au=
thor did. If
> Kapil co-developed this, his Signed-off-by needs a Co-developed-by ahead =
of it.
>
> > ---
> >  net/rds/ib_cm.c   | 12 ++++++++++--
> >  net/rds/ib_frmr.c | 12 +++++++++++-
> >  2 files changed, 21 insertions(+), 3 deletions(-)
> >
> > diff --git a/net/rds/ib_cm.c b/net/rds/ib_cm.c
> > index 16bfeaaf3b97..17d748f08607 100644
> > --- a/net/rds/ib_cm.c
> > +++ b/net/rds/ib_cm.c
> > @@ -1077,6 +1077,7 @@ void rds_ib_conn_path_shutdown(struct rds_conn_pa=
th *cp)
> >  {
> >       struct rds_connection *conn =3D cp->cp_conn;
> >       struct rds_ib_connection *ic =3D conn->c_transport_data;
> > +     struct rdma_cm_id *cm_id;
> >       int err =3D 0;
> >
> >       rdsdebug("cm %p pd %p cq %p %p qp %p\n", ic->i_cm_id,
> > @@ -1178,7 +1179,15 @@ void rds_ib_conn_path_shutdown(struct rds_conn_p=
ath *cp)
> >               if (ic->i_recvs)
> >                       rds_ib_recv_clear_ring(ic);
> >
> > -             rdma_destroy_id(ic->i_cm_id);
> > +             /* Clear the pointer before freeing what it points at.
> > +              * rds_ib_unreg_frmr() and rds_ib_get_mr() read ic->i_cm_=
id
> > +              * without holding anything that excludes this teardown, =
and
> > +              * rds_ib_remove_conn() below can sleep, so a pointer lef=
t
> > +              * behind here is one they dereference after the free.
>
> rds_ib_remove_conn() doesn't sleep, it only takes spinlocks, so the "can =
sleep"
> part should be reworded here and in the commit message. Also, the load an=
d NULL
> check are in rds_ib_post_inv(), not rds_ib_unreg_frmr(), so this comment,=
 the one
> in rds_ib_post_reg_frmr() and the commit message should refer to that ins=
tead.
>
>
> > +              */
> > +             cm_id =3D ic->i_cm_id;
> > +             ic->i_cm_id =3D NULL;
>
> Since the readers are lockless, please use WRITE_ONCE() for the store and=
 a
> single READ_ONCE() snapshot in the readers (rds_ib_get_mr() currently loa=
ds
> ic->i_cm_id twice). Also, the same free-then-clear ordering appears on bo=
th
> error paths in rds_ib_conn_path_connect(), so please apply the same chang=
e
> there.
>
>
> > +             rdma_destroy_id(cm_id);
>
> >
> >               /*
> >                * Move connection back to the nodev list.
> > @@ -1186,7 +1195,6 @@ void rds_ib_conn_path_shutdown(struct rds_conn_pa=
th *cp)
> >               if (ic->rds_ibdev)
> >                       rds_ib_remove_conn(ic->rds_ibdev, conn);
> >
> > -             ic->i_cm_id =3D NULL;
> >               ic->i_pd =3D NULL;
> >               ic->i_send_cq =3D NULL;
> >               ic->i_recv_cq =3D NULL;
> > diff --git a/net/rds/ib_frmr.c b/net/rds/ib_frmr.c
> > index 8397aa4a17ac..09e732ac2324 100644
> > --- a/net/rds/ib_frmr.c
> > +++ b/net/rds/ib_frmr.c
> > @@ -124,6 +124,7 @@ static int rds_ib_post_reg_frmr(struct rds_ib_mr *i=
bmr)
> >  {
> >       struct rds_ib_frmr *frmr =3D &ibmr->u.frmr;
> >       struct ib_reg_wr reg_wr;
> > +     struct rdma_cm_id *i_cm_id;
> >       int ret, off =3D 0;
> >
> >       while (atomic_dec_return(&ibmr->ic->i_fastreg_wrs) <=3D 0) {
> > @@ -164,7 +165,16 @@ static int rds_ib_post_reg_frmr(struct rds_ib_mr *=
ibmr)
> >                       IB_ACCESS_REMOTE_WRITE;
> >       reg_wr.wr.send_flags =3D IB_SEND_SIGNALED;
> >
> > -     ret =3D ib_post_send(ibmr->ic->i_cm_id->qp, &reg_wr.wr, NULL);
> > +     /* Check it the way rds_ib_unreg_frmr() does: the teardown clears
> > +      * ic->i_cm_id, and nothing here excludes it.
> > +      */
> > +     i_cm_id =3D ibmr->ic->i_cm_id;
> > +     if (!i_cm_id || !i_cm_id->qp) {
> > +             rds_transition_frwr_state(ibmr, FRMR_IS_INUSE, FRMR_IS_ST=
ALE);
> > +             ret =3D -ECONNABORTED;
>
> This should return -ENODEV like rds_ib_get_mr() does, so that sendmsg() g=
ets
> -EAGAIN and a reconnect is started.
>
> > +             goto out_inc;
> > +     }
> > +     ret =3D ib_post_send(i_cm_id->qp, &reg_wr.wr, NULL);
> >       if (unlikely(ret)) {
> >               /* Failure here can be because of -ENOMEM as well */
> >               rds_transition_frwr_state(ibmr, FRMR_IS_INUSE, FRMR_IS_ST=
ALE);
>
> Lastly, the CI shows a conflict with commit 5b61d9aed8f6 ("net/rds: give
> cm_id->context a reference on its  connection") in net-next. This patch t=
argets
> net, but we should mention the conflict below the --- in v2 so the mainta=
iners
> know to expect it.
>
> Thanks for working on this!
> Allison
>
