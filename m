Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797908744;
	b=ldjeu4Rhs4VH7zngIMqRuTD/aKGkzmoD2p4AWjP2Bx6gKZtyOZvmdezG6hT4dtoy9xDQ
	 vG/tlwTRM9Bq65vA8RSGIQ1GCqizxfivEbN/ZgoM5YR/RzT0JusvJicmEgICMvYQsI88M
	 s6z+lLweKF/1NZnTl41unI4ONWEESLL2oDyuDXWGWq+PdfyMOQUIsHq+PNfrX3V7IejwT
	 7nXfZk9xyw0KTUY2ahkmktDneBMgdRbz7vBIr2V5IJiDahhITxxk3k5zuz/g4OxT+9BaV
	 rlAB6IJ64rAJABjtR1M53/jX/fyQS/tuoN0Zr94gGFjV3QUxYcInp8dpNfwn1zvTxjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wfeyuE8bqudPO6T14QtzEXguxHDYr2sw8prjZdDHJpI=;
	b=PZ54uKHLeM+MlxA3ZSmYZY5a9b9Yadz0SbKXaM5XMcR8ks4Jbe2cveYr50tdHDR5whns
	 V1yoecAK3jYpOrYvQqazxPAbbTomqY+eryB3vTtXqK9dFuMsYp+HpQPQsxzf8mjKFqwl6
	 +lgaimg/KiTp0q9ms7I+kYJBa3I5cnni02IdXwoXdhv/8U6yfNP+7ddEa/gCG2KkrsmmS
	 mgQJXcHHIED7P0Ieqy09mrlIjQv96tch9gnZpnKa/hdLbLjUvRHRa2p/cTibkC1PCXcSu
	 h1RDXe5HoUMfiS/AHAWQWGoF/NrWFt8SR1djwV/tX+I1ytyWyDKakIMen0NIAw76RlQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=presceralabs.ai;
	spf=pass smtp.mailfrom=presceralabs.ai;
	dkim=pass header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=meqTfw1v;
	arc=fail smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5131E606A337
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 03:05:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5131E606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=meqTfw1v
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-681ea3db2b7so357732d50.3
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 19:05:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797908742; cv=none;
        d=google.com; s=arc-20260327;
        b=i5v3Acs8mBgNeZFJOZLXIBEmwZeI7E6pKqiPAtiL4+DucwaWvtSbduA3zEFru5p/Nw
         KO2gvTeyjZn1Qq1NNk7H55rwOmndVksJLxiLPbUAh208XyXaXR73SHMmtNy/xZ9uouzh
         91v5b2gz5QqPWDEMbTVhi0dS+DPUm9bKMQri9jtjSqKYRurnDj27ZIai56FwD8u+3xuG
         l0r0vl9UFfUQOVeXkWS8OuihTWBbP0MFnrUBmtMlDTreaO5QRy1d0vzYohVxWbA6fm98
         p0eCJOrV5/HBz3e+MyUQbUDL8A2Zg9PgrNcVDcYhY3Nva0SYzQU7f/KQCNPdbLpKRCs6
         0gRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wfeyuE8bqudPO6T14QtzEXguxHDYr2sw8prjZdDHJpI=;
        fh=4cv63RbzeGoxP2PvrCTw5/HKV6R5HLSd5xOuMl9UmAQ=;
        b=QrBc1VJsJx8mZ3YVE9D5p1CN49XzpHLIPknnmU0OgQv/pWAjW0Gd9NDtF4W8ZmRCOA
         HGU6r6QveRFo3aXymivOk2JUEJu0bH6h3/k7QSq78GMk3nDe3lV8uwBZCXPVskHpGEnn
         ikABy/q6TjRTU+PWYcFoYgtcy5dj2zYSJ1ZhWtUsLyTGnS7sRB/3jteXRNeoq/0Ekst3
         C5VKDGRI17rUNz9vt5ZewSeNHIyPU5NGELYtiTL2hRQqAQBwp9UNcv+8DW0fy//tP7tg
         A9bqB1I3DKMKXMT7I8R7PhDZE4XVlDbesb+vXAXGqMZOh+/Wq5CINCfSMGfcMFpmp83b
         gXPw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=presceralabs.ai; s=google; t=1797908742; x=1798513542; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wfeyuE8bqudPO6T14QtzEXguxHDYr2sw8prjZdDHJpI=;
        b=meqTfw1v9Pi7G1NIRSZ8srNEa0SJQFHtfYoJDrM1nkMPjZl28FRDoYKEOgFNBjN64R
         jDahuwTXmp6jWvVo2VWqpDBcInCZOTAhaSVt6T+bfse+bsPI5cAyEVEGVEVGe0plU08e
         wGYMrNFu1TnpsCOLt0jNh8gRDVhggrpZ1WOwnqC4tWpM2E99YAgy6ZRB05oaPYMh0BbD
         C6IC83E5diL5uYtFmiidMPkuCk1QFsQ4Yaa0rJ3TVsTcf5Ms+6xjtRS8KlioO4ReUU9h
         ZyQlqNip0s0gw/6D/kMBVh2u//xapYH7o1KNc0xMfDyC2h901Ju6cWiB8X1OgOQFde9x
         UyYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797908742; x=1798513542;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wfeyuE8bqudPO6T14QtzEXguxHDYr2sw8prjZdDHJpI=;
        b=eQnj5iHYiTsVkG5vRv8CTFOL0iiz7b1oi/j/QYjb0fnx7dRX7bVM/TfMxpyXKAGJ/V
         hWORNoq6kaDmmj9V5GEFYP5df8YFclXAJEYeadjATlDXa/EbjHKk7E+C8EfBCmXlq619
         igO3TvFXfN++XaFyqr6TPursUJYQY1wDwi4dGxewURjepd5HBbvRRO+uuqBbJmnaNUzK
         zr2WHdQrpOl0lbYkmYIO/HY8p7KWsdQLNAsFN+i1AG54HAujqnM7FKap3Cr5jT+Y1+aU
         zptF/NtBg48hQgoF4zl91vakxV12NvRiGFHA8/47qmQm4zQnzJkbn8w0efTlp00meHOV
         8NNA==
X-Forwarded-Encrypted: i=1; AL+hErFJqYXjRdy9c7G70k3L5LJovM1kCayk+1VrO+n+LYT8qeYUCkaJVSgTOPHtOvCIb8egEf+PaD0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFc55mWz470X8ttA8zrFzngGmWvYBxVQu9tsC3esrY/aj1FhhOX
	RHhU09gp7+vSqgB26KHixeTHGwpBd+N+1Yj35hCFE/sriOf+Ej3fTEVkccvWBjswhryDUHK7Nu1
	xqJIMZQhuhPH3V2T17nMytxn/3wlIyYaVQaGPOXvXnR8=
X-Gm-Gg: AZFdTZf/1tUG/ImFUlJYUfAp4soewP5ZdF9OLdZwg7swA4zr+7GwidaQ67gzZQV2KQj
	0DrIH57gdKrNG+M/71f4W/YCO0w6CywECgUpmMqOmPFGgKznagHCCD2jgjl5HRmEB78wjKWqfht
	IRTm6wcXxYBkpGd85avx9pXuDJruJU/eXw/B7msY1+1HXfCVJcpblLBCGBt7gkpeq0/2QCkyJIy
	1gjw/ly1TdKFCMwqBE1L7I3eadE27TcaYkVzwvL1c6f89iWkodhJxWhjOuqpm2RYYcWNaevL9ph
	tq01GsTBRjV6yUHdToW7paVBtt+s7MKfkzx0Jud+Wkbmoe/bUjWh8GjrlTBTjpNTWDl2WasV4pM
	oWlHnKs7m6RDtr4UD4fSIVtsiyV24r45Xq3YRGJf7FziJKC6yv9NbD2nv4lmIBCKpKQbsd5LVte
	aB9BFh
X-Received: by 2002:a05:690e:4814:b0:67d:e933:44d6 with SMTP id
 956f58d0204a3-6820eb05619mr141960d50.27.1797908742303; Mon, 21 Dec 2026
 19:05:42 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218020425.3353819-1-piyus@presceralabs.ai> <179790646389.3133.16232278374634905091@kernel.org>
In-Reply-To: <179790646389.3133.16232278374634905091@kernel.org>
From: Piyus Kedia <piyus@presceralabs.ai>
Date: Tue, 22 Dec 2026 08:35:30 +0530
X-Gm-Features: Aa3M54oRYZOfsQzFkZOrMnaLg49gNclUuCF-oyw7eFGZ-q1t5-2HqH_rCtQTxQ0
Message-ID: <CAEWgk+X7V7JimhWmnKNxLBzcSFd2ORTnpA+qekzpSD88=eohqw@mail.gmail.com>
Subject: Re: [PATCH net v5] net/rds: fix FRMR use-after-free of the QP and
 cm_id at shutdown
To: netdev-bot+sashiko@kernel.org
Cc: achender@kernel.org, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	netdev@vger.kernel.org, horms@kernel.org, ssantosh@kernel.org, 
	avinash.repaka@oracle.com, linux-kernel@vger.kernel.org, 
	kapil@presceralabs.ai, jgg@ziepe.ca, leon@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

v6 has already been reviewed.

https://lore.kernel.org/all/20261220091249.1574794-1-piyus@presceralabs.ai/

pw-bot: cr


On Tue, Dec 22, 2026 at 7:57=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 (2) =C2=B7 Medium: 2 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] The new path-up gate in __rds_rdma_map()
>   (net/rds/rdma.c:299-308) runs for every request where cp !=3D NULL,=E2=
=80=A6
> - [Medium] rds_conn_shutdown() now blocks in wait_event(cp->cp_waitq,
>   !atomic_read(&cp->cp_rdma_map_pending)) (net/rds/connection.c:444-445).
>
> Pre-existing issues:
> - [High] This problem wasn't introduced by this patch, but it lives in
>   the same FRMR invalidation path at teardown.
> - [High] This problem wasn't introduced by this patch, but the patch's
>   invalidation fix depends on it ('the teardown already waits for every=
=E2=80=A6
>
> --
>
> net/rds: fix FRMR use-after-free of the QP and cm_id at shutdown
>
> This patch adds a cp_rdma_map_pending counter. __rds_rdma_map()
> increments it before checking that the path is up, and rds_conn_shutdown(=
)
> waits for it to reach zero before calling the transport shutdown. It also
> makes rds_ib_post_inv() check fr_state before reading the cm_id, and hold=
s
> an extra i_fastreg_inuse_count reference across ib_post_send().
>
> Link: https://github.com/oracle/linux-uek/commit/81b038b57dee
>
> > diff --git a/net/rds/connection.c b/net/rds/connection.c
> > index c752a8623cfca..95be2d2c8bd7c 100644
> > --- a/net/rds/connection.c
> > +++ b/net/rds/connection.c
>
> [ ... ]
>
> > @@ -436,6 +437,12 @@ void rds_conn_shutdown(struct rds_conn_path *cp)
> >                          !test_and_set_bit_lock(RDS_IN_XMIT, &cp->cp_fl=
ags));
> >               wait_event(cp->cp_waitq,
> >                          !test_and_set_bit(RDS_RECV_REFILL, &cp->cp_fla=
gs));
> > +             /* The path is not up now, so no new RDMA map request wil=
l
> > +              * use the QP.  Wait for the ones still using it before t=
he
> > +              * transport frees it; see __rds_rdma_map().
> > +              */
> > +             wait_event(cp->cp_waitq,
> > +                        !atomic_read(&cp->cp_rdma_map_pending));
> >
> >               conn->c_trans->conn_path_shutdown(cp);
>
> [Severity: Medium]
> Can this wait deadlock against a mapper that is already inside get_mr()?
>
> This wait runs before conn->c_trans->conn_path_shutdown(cp). Only that
> step moves the QP to error with rdma_disconnect(), calls
> rds_ib_flush_mrs(), and re-queues i_send_work/i_recv_work.
>
> A mapper that passed the gate in __rds_rdma_map() stays counted for the
> whole get_mr() call. On the FRMR path it sleeps uninterruptibly:
>
> __rds_rdma_map()
>   rds_ib_get_mr()
>     rds_ib_reg_frmr()
>       rds_ib_map_frmr()
>         rds_ib_post_reg_frmr()
>           wait_event(frmr->fr_reg_done, !frmr->fr_reg);
>
> It can also wait on the pool's flush_lock/flush_wait. Or it can wait in
> the wait_event(fr_inv_done) in rds_ib_post_inv() for an MR on another
> connection that shares the per-device pool.
>
> The REG_MR completion is ordered behind earlier SENDs on the RC send
> queue. rds_ib_cm_fill_conn_param() sets rnr_retry_count =3D 7, so those
> SENDs can be retried indefinitely while the QP stays in RTS.
>
> Several drop triggers leave the QP in RTS:
>
> - a malformed incoming message, via rds_ib_conn_error()
> - an incoming connect while the path is UP
> - ADDR_CHANGE
> - a DREQ from the peer
> - device removal
>
> Before this patch, the rdma_disconnect() in the shutdown flushed the
> REG_MR and woke the mapper. Now the three parties wait on each other:
>
> rds_conn_shutdown() waits for cp_rdma_map_pending =3D=3D 0
> the mapper waits for the REG_MR completion
> the REG_MR completion waits for rdma_disconnect() in conn_path_shutdown()
>
> While blocked, the worker holds the path's ordered cp_wq (or rds_wq). So
> cp_send_w, cp_recv_w and cp_conn_w stall, and the
> flush_work(&cp->cp_down_w) in rds_conn_path_destroy() can hang.
>
> Would it work to wait for pending maps after the QP has been moved to
> error, but before rdma_destroy_qp()/rdma_destroy_id()?
>
> > diff --git a/net/rds/ib_frmr.c b/net/rds/ib_frmr.c
> > index 8397aa4a17ac8..c909bbdc11a10 100644
> > --- a/net/rds/ib_frmr.c
> > +++ b/net/rds/ib_frmr.c
> > @@ -270,13 +270,19 @@ static int rds_ib_post_inv(struct rds_ib_mr *ibmr=
)
> >  {
> >       struct ib_send_wr *s_wr;
> >       struct rds_ib_frmr *frmr =3D &ibmr->u.frmr;
> > -     struct rdma_cm_id *i_cm_id =3D ibmr->ic->i_cm_id;
> > +     struct rdma_cm_id *i_cm_id;
> >       int ret =3D -EINVAL;
> >
> > -     if (!i_cm_id || !i_cm_id->qp || !frmr->mr)
> > +     /* rds_ib_conn_path_shutdown() frees the cm_id and its QP only
> > +      * after every MR in use has been released.  So read them only if
> > +      * this MR is in use (an MR not in use has nothing to invalidate)=
.
> > +      * Acquire: read them only after this check.
> > +      */
> > +     if (smp_load_acquire(&frmr->fr_state) !=3D FRMR_IS_INUSE)
> >               goto out;
>
> [Severity: High]
> This isn't a bug introduced by this patch, but this change relies on "the
> teardown already waits for every MR in use", and that wait has no bound.
>
> rds_ib_conn_path_shutdown() loops:
>
>         while (!wait_event_timeout(rds_ib_ring_empty_wait,
>                                    rds_ib_conn_path_shutdown_check_wait(c=
p) =3D=3D 0,
>                                    msecs_to_jiffies(1000))) {
>                 queue_work(system_bh_wq, &ic->i_send_work);
>                 queue_work(system_bh_wq, &ic->i_recv_work);
>         }
>
> rds_ib_conn_path_shutdown_check_wait() requires i_fastreg_inuse_count to
> be zero.
>
> That count goes up in rds_ib_post_reg_frmr(). It only comes down on an
> INUSE->FREE/STALE transition in rds_transition_frwr_state().
>
> An FRMR MR created by sendmsg(RDS_CMSG_RDMA_MAP) without RDS_RDMA_USE_ONC=
E
> stays FRMR_IS_INUSE in rs->rs_rdma_keys until RDS_FREE_MR or socket close=
.
>
> rds_ib_flush_mrs() only collects drop_list, free_list and (with free_all)
> clean_list, so it never invalidates such an MR.
>
> Can an unprivileged local user who holds one such MR keep the shutdown
> worker of the shared rds_connection spinning here after any drop? If so,
> the connection is never rebuilt, and other sockets' traffic to that peer
> stalls.
>
> A simple timeout on this loop would reopen the cm_id use-after-free that
> the new rds_ib_post_inv() check depends on. User-held MRs would probably
> need to be moved out of FRMR_IS_INUSE at shutdown instead.
>
> [ ... ]
>
> > @@ -293,7 +299,15 @@ static int rds_ib_post_inv(struct rds_ib_mr *ibmr)
> >       s_wr->ex.invalidate_rkey =3D frmr->mr->rkey;
> >       s_wr->send_flags =3D IB_SEND_SIGNALED;
> >
> > +     /* The invalidation can complete and release the MR before
> > +      * ib_post_send() returns, and the shutdown could then free the Q=
P
> > +      * that ib_post_send() is still using.  Count one more MR in use
> > +      * until it returns, so the shutdown keeps waiting.
> > +      */
> > +     atomic_inc(&ibmr->ic->i_fastreg_inuse_count);
> >       ret =3D ib_post_send(i_cm_id->qp, s_wr, NULL);
>
> [Severity: High]
> This is a pre-existing issue, not one introduced by this patch. The comme=
nt
> says the invalidation can complete before ib_post_send() returns, so is t=
he
> ibmr itself still protected here?
>
> The extra i_fastreg_inuse_count reference keeps the QP alive, but not the
> rds_ib_mr. rds_ib_mr_cqe_handler() keeps using ibmr after it publishes th=
e
> fr_state change that releases the waiter:
>
> rds_ib_mr_cqe_handler() {
>         ...
>         if (wc->status !=3D IB_WC_SUCCESS) {
>                 rds_transition_frwr_state(ibmr, FRMR_IS_INUSE, FRMR_IS_ST=
ALE);
>                 ...
>         }
>
>         if (frmr->fr_inv) {
>                 rds_transition_frwr_state(ibmr, FRMR_IS_INUSE, FRMR_IS_FR=
EE);
>                 frmr->fr_inv =3D false;
>                 wake_up(&frmr->fr_inv_done);
>         }
>
>         if (frmr->fr_reg) {
>                 frmr->fr_reg =3D false;
>                 wake_up(&frmr->fr_reg_done);
>         }
>         ...
> }
>
> rds_transition_frwr_state() also reads ibmr->ic after its cmpxchg.
>
> This is the waiter at the end of rds_ib_post_inv():
>
>         wait_event(frmr->fr_inv_done, frmr->fr_state !=3D FRMR_IS_INUSE);
>
> It can return as soon as it sees FRMR_IS_STALE. rds_ib_unreg_frmr() then
> calls ib_dereg_mr() and kfree(ibmr) for STALE MRs.
>
> Take a LOCAL_INV that is flushed after rdma_disconnect() moved the QP to
> error:
>
> rds_ib_conn_path_shutdown()
>   rds_ib_flush_mrs()
>     rds_ib_flush_mr_pool()
>       rds_ib_unreg_frmr()
>         rds_ib_post_inv()   <- returns once fr_state is STALE
>         kfree(ibmr)
>
> Can the handler's later accesses then hit freed memory? These are the
> reads of frmr->fr_inv and frmr->fr_reg, the second cmpxchg on
> frmr->fr_state, the store to frmr->fr_inv, and the spinlock taken by
> wake_up(&frmr->fr_inv_done).
>
> In the INUSE->FREE case with free_all =3D=3D 0, the MR goes back to clean=
_list
> and can be reused. The late "frmr->fr_reg =3D false;
> wake_up(&frmr->fr_reg_done)" could then end a new registration's wait
> early.
>
> [ ... ]
>
> > diff --git a/net/rds/rdma.c b/net/rds/rdma.c
> > index 71b57abb96c42..58f75d1799a77 100644
> > --- a/net/rds/rdma.c
> > +++ b/net/rds/rdma.c
> > @@ -288,6 +288,25 @@ static int __rds_rdma_map(struct rds_sock *rs, str=
uct rds_get_mr_args *args,
> >
> >               rdsdebug("RDS: trans_private nents is %u\n", nents);
> >       }
> > +
> > +     /* get_mr() uses the connection's QP, and the connection shutdown
> > +      * frees that QP.  rds_conn_shutdown() first marks the path down =
and
> > +      * then waits until cp_rdma_map_pending is zero.  We do the rever=
se:
> > +      * count ourselves first, then check that the path is up.  So eit=
her
> > +      * the shutdown waits for us, or we see the path down and give up
> > +      * without touching the QP.
> > +      */
> > +     if (cp) {
> > +             atomic_inc(&cp->cp_rdma_map_pending);
> > +             /* The count must be visible before we read the state. */
> > +             smp_mb__after_atomic();
> > +             /* Acquire: if the path is up, its QP is fully set up. */
> > +             if (atomic_read_acquire(&cp->cp_state) !=3D RDS_CONN_UP) =
{
> > +                     trans_private =3D ERR_PTR(-ENODEV);
> > +                     goto get_mr_done;
> > +             }
> > +     }
>
> [Severity: Medium]
> Should this gate skip ODP registrations?
>
> When rds_pin_pages() returns -EOPNOTSUPP, need_odp is set.
> rds_ib_get_mr() handles that case using only rds_ibdev->pd, and returns
> before it looks at the connection:
>
> rds_ib_get_mr() {
>         ...
>         if (need_odp =3D=3D ODP_ZEROBASED || need_odp =3D=3D ODP_VIRTUAL)=
 {
>                 ...
>                 ib_mr =3D ib_reg_user_mr(rds_ibdev->pd, start, length, vi=
rt_addr,
>                                        access_flags);
>                 ...
>                 return ibmr;
>         }
>
>         if (conn) {
>                 ic =3D conn->c_transport_data;
>                 if (!ic || !ic->i_cm_id || !ic->i_cm_id->qp) {
>         ...
> }
>
> rds_sendmsg() always sets rm->m_conn_path before rds_cmsg_send() runs, so
> cp is non-NULL here. rds_cmsg_send() then turns the new -ENODEV into
> -EAGAIN.
>
> Consider an ODP RDS_CMSG_RDMA_MAP to a new peer, or one sent while a
> connection is reconnecting. Before this patch it created the MR and queue=
d
> the message. Does sendmsg() now fail with -EAGAIN in that case?
>
> The comment "get_mr() uses the connection's QP" also doesn't hold for ODP=
,
> and the commit message doesn't mention this change in behaviour. Would
> gating only when !need_odp keep the fix without changing ODP?
>
> [ ... ]
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261218020425.3353819-1-piyus%40presceralabs.ai
