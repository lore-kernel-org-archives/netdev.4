Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797500372;
	b=xPxRBfeGTS+YUicmyWMUCL0TmOj2MK7/Mk4ME7KWstCMa13HFYa9hhF4QB2rrKUpBmrp
	 8TZx5bTIFbyRFdsdXRABo9s8qY5cItRwCQldjyFsHldjLQPR+Ua2EbqXGUvBffUAoHEJV
	 jjJI+IAhQ2LA0J1eJhJOqGQgqVzdfvArDZVVc7ngZBnThtm+8HU2BvP+3URJHHkgUzBN+
	 FapGsilzNqCDtEYWz5ZV+c+8AvFf8e23vVo7hr7isHwEmziWQi8x7V2GqD+OribL06c6b
	 LBhLXIp1aH00PPubIouYcFdS5AoUy6BHPLKqKCxxyFYKzyn1C81uAg2FA88Os5yKtoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500372;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=DuALeE4CAZFhrS/3Uy+KzDl6Vzh9bCYE2lWlKFRFA2Q=;
	b=xFaeMGgFdbRNvr7AVQ3PjB7iw0OZujHBn0ZvkVGMFicdgnKUd/OBYl/g+rUNITnsV9Ai
	 hmG9sILzJOukMOy2EUxjEJaLI7re67aB3srB5O0xmCKy8eQREhxZDb9E7ltRylAWJcP30
	 tAtDiDgUAqdv6YL9n9O8HRtb0SGhOUqCvvx68Tb7oFpD4sIgzK9Z1/HbZ0gYFwJHhWU3r
	 mtlkf78QIbjS8LYe2wUbg46lttrnBO9XHAAkfoVRWe0EjuH2ORf6X6nzATWGT0aIkYmqU
	 Ofj8hyPZ/wHUNQ7MycL7ztRGS5gjncn0MQTWDf/EzTz3H85xdewIPFjNycxPuzzijew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=b+nelgqa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CA32606A339
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:39:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CA32606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=b+nelgqa
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso309122b3a.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 01:39:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797500371; cv=none;
        d=google.com; s=arc-20260327;
        b=dlezNr1/EjM5iXUOoakLmj3SbxzwcZGeAnpbNLvLpV1TrvIg0NAjFyUAF8DcY9LF3i
         J1R3Ywp3pcGqmkimlgtx6owPeeW9K1RvHNW3LpwRl4/8b7cSvnmBATsJvANn65vwNvVJ
         oLKCbJ6K06ZJWnoQNSkg1GMR30BPnU3c7vzkAlEw8tYv6AumNqAFxBTiA3EVR7zmw9Y6
         VZjqHW9gOT1A8PBGM5cgdZcY10tWtdwflADx6W9jusyDRcsVin2qlyPxT99RnauuAZHa
         VbTBiOwNAkicaKrRKOA3suEwH3dR0ySNi7xIO1mRNr3QMgh31VoEuf0CyO1lYp0rkt2u
         DDaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=DuALeE4CAZFhrS/3Uy+KzDl6Vzh9bCYE2lWlKFRFA2Q=;
        fh=XycLV5feH1b7OfKjEPGxg+gxACoxGevEnd6IW7pw+to=;
        b=UBLWzM8JW5CkovZtjVBS8lpl4Ny7CXdCN9S2MZcuv7KGCJkZBCsZDeHRLudd7/32kC
         LVfN7czA7Z4wJeuviZuiMxsITmCggzG6ufkdhgDLKn6KVTrc3UqrKgpA6TFzVDZbXJOF
         Gi6JCz09AssA+iFEvUO9iYsCq5nbfsauiOD2NqylIqNy5nVHZKNcbUEJFdmxHoAEiTeE
         QVhqeVgTfkeQDkI2V8dJRjJU6TKgmDLBSWPth9tVRkA/hS+tq7BMJbqaGfghDXCCrM+e
         yzfZC10n17D7XPv+s36MuCP9EzZ0Ls55yYrLkHbfZIyLHAqKW2i3rtzA3hOkUEPUYAZK
         ojPg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797500371; x=1798105171; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DuALeE4CAZFhrS/3Uy+KzDl6Vzh9bCYE2lWlKFRFA2Q=;
        b=b+nelgqawAbl05nH3j6DmTFHbaUMm03aoQTfdcEvDHyBVrPFajqkWKyVljhWynHPbT
         YomEhKr/dV633GqaPpQAvLIwIV9o8mCG0E2ppyMvVpppD8v8ThK3+PcopvhEJqFTWSrK
         3E40P0jVDayPH7itxJM24yxRiRxfIXj8djzMc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500371; x=1798105171;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DuALeE4CAZFhrS/3Uy+KzDl6Vzh9bCYE2lWlKFRFA2Q=;
        b=tWeCLNPW9psxo9KIOi8MrscxXQHkMgPDX1iZu5/s0ZHrPrO4tJ/aVGs1ZZLrsC+sug
         DeKhTYALfeVnt860+OzncOtwRIQb3aA9UkrLADY1Psx1koY7NsLVsMVtQh7hYjcjKPVl
         pqjD+229nfPaDvjmD/5EwZNe4JZ6uQs7rue6df/gShcyWHcnDqhXeJf36WGdI+xrhwcY
         u+GJxP21uba4spNHG0m7Kz1LQyqOHYkLIK6vwj63s9zjgHII5El+5fMwGWVxIZKMXtGS
         NN1RaFLG9LjVZDbWYpPWMi7ZJjzfRYdAKgbtLpoQnZ75HYacRUhSvdPczHcOM8fAU0Zb
         r5EQ==
X-Forwarded-Encrypted: i=1; AL+hErFkpebNK1+gVNkybkcqPyrXTPgx93L++eFxqlRv31RKDPl5a4kFUQQ6cBg0JxRcjJkTsp4f4is=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLPyQ8mqGyhea2hSHYq6fG+PUBlY1oiv8KXV5KcHS81LsSKC0Y
	2bibL5yP5Uva5N+qyMer2ClNGVWABwdB3Df/jcjIO9k8oYEvCIqAKupHEbLVXzQCY5iWrSlkH+J
	N2Y3pw9Ny0rl8jukvIt1EflwjiqnQIgTZeKtRtG8L
X-Gm-Gg: AZFdTZdj8B+7NfpfrNZ6olkDC5tnif4LgUnBq7gPJ+QDVWXcBMAXY1rxIO3yMx6t+8o
	VmF9/EsGuuFss/u3XcaqRPjxkloMxnruCW5AVPPfhsp8zLC7TZuQYGPZPQ695SsU0T9kkdM534f
	V6kJlRT546L2jahrrgC/2Wdn8UHW/0zMvzHD5AZnx811yiqgAvjgOHI8Ej23l1C4UA3dUZjImq+
	pEF3VHU+F/ak5zzibIWTCL8pY0g2GZwLvxrSpl59q6lGKkj3eX0fzyej5eGKu+rAgANK0fxdpfN
	TTErFakiB9tzvoYlqmrVmo2UKpoHN/nCIuPbICdS4Y27iMXB57O/H+D9SdSJgK47iH16QsGQm6E
	xLnKTrpIuD4rg808hYf1alzDe0lseEr7iE1hvWVb4ByyZspX+BL5MbOYoCEXjE/00/+EkXG3JiX
	1u2JRTT89+OO+iq1miqDeA/CS2bRWqDgPyFo8qqsdeVEYzMXr9f91utZeNu2mPQf6pmproW11Jd
	L8i8yMddEPX4O/5g93NHwQMHku6
X-Received: by 2002:a05:6a00:2e15:b0:8df:be7c:e319 with SMTP id
 d2e1a72fcca58-8f1888e768bmr1820559b3a.27.1797500370662; Thu, 17 Dec 2026
 01:39:30 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-sched-tfilter-v2b-v2-1-987a05c47ded@certik.com> <willemb.3273617b2cbc3@google.com>
In-Reply-To: <willemb.3273617b2cbc3@google.com>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Thu, 17 Dec 2026 04:39:19 -0500
X-Gm-Features: Aa3M54pNOu8m-S21DllUUmSrBsS2SKmQAa4tAviaT7UIMK8t4zVVaVrVk9G-TJQ
Message-ID: <CAM0EoMkfz6wCnzujJtkiTnPRapS0bYR7u1rtw7rC4DvwajGX4Q@mail.gmail.com>
Subject: Re: [PATCH net v2] net/sched: reject a filter action reservation held
 by the current task
To: Willem de Bruijn <willemb@google.com>
Cc: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>, netdev@vger.kernel.org, 
	jiri@resnulli.us, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, horms@kernel.org, marcelo.leitner@gmail.com, 
	vladbu@mellanox.com, druth@chromium.org
Content-Type: multipart/mixed; boundary="00000000000013e4f10662d12bbd"

--00000000000013e4f10662d12bbd
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 8:23=E2=80=AFPM Willem de Bruijn <willemb@google.co=
m> wrote:
>
> Dickson Wu via B4 Relay wrote:
> > From: Dickson Wu <dickson.wu@certik.com>
> >
> > A filter request can reserve an action index and name the same kind and
> > index again before the request commits. The second action sees an EBUSY
> > placeholder and returns EAGAIN. Filter replay rebuilds the same request
> > indefinitely.
> >
> > Track the task that owns each pending action reservation. Return a
> > permanent error with extack when that task encounters its own placehold=
er.
> > Keep EAGAIN for reservations held by other tasks, so transient contenti=
on
> > can still replay. This also replaces the v1 replay cap, which could fai=
l
> > valid requests under contention.
> >
> > A reproducer is available on request.
> >
> > Fixes: d864319871b0 ("net/sched: act_api: fix possible infinite loop in=
 tcf_idr_check_alloc()")
> > Signed-off-by: Dickson Wu <dickson.wu@certik.com>
> > ---
> > Changes in v2:
> > - Detect a reservation held by the executing task and return EEXIST wit=
h
> >   extack, addressing Sashiko's deterministic-collision finding.
> > - Keep unlimited replay for reservations held by other tasks, addressin=
g
> >   Sashiko's transient-contention finding.
> > - Correct Fixes to d864319871b0 as Sashiko suggested.
> > - v1: https://lore.kernel.org/r/20261205-sched-tfilter3-v1-1-ec7237e729=
88@certik.com
> >
> > Tested: W=3D1 x86_64 and i386 builds of act_api.o, act_gact.o and
> > cls_matchall.o had zero warnings on base and v2. Strict checkpatch
> > found no issues. In KVM, the original flower request hung on base and
> > returned EEXIST with extack on v2. A matchall collision showed the
> > same result. Distinct indices, concurrent requests and 50 action
> > teardown cycles completed on both. Matched gact/matchall tdc: 52 passes
> > and no failures on both; four selected flower cases also passed on
> > both. The v2 guest booted and shut down normally.
> >
> > This was found and the fix prepared with AI coding tools (OpenAI Codex
> > agents, with review by Claude). I went over the analysis, the review
> > and the patch before signing off.
> >
> >  include/net/act_api.h |  3 +++
> >  net/sched/act_api.c   | 39 ++++++++++++++++++++++++++++++++++++++-
> >  2 files changed, 41 insertions(+), 1 deletion(-)
> >
> > diff --git a/include/net/act_api.h b/include/net/act_api.h
> > index fd03f6319..59b7f5c99 100644
> > --- a/include/net/act_api.h
> > +++ b/include/net/act_api.h
> > @@ -7,6 +7,7 @@
> >  */
> >
> >  #include <linux/refcount.h>
> > +#include <linux/xarray.h>
> >  #include <net/flow_offload.h>
> >  #include <net/sch_generic.h>
> >  #include <net/pkt_sched.h>
> > @@ -16,6 +17,7 @@
> >  struct tcf_idrinfo {
> >       struct mutex    lock;
> >       struct idr      action_idr;
> > +     struct xarray   pending_owners;
> >       struct net      *net;
> >  };
> >
> > @@ -168,6 +170,7 @@ int tc_action_net_init(struct net *net, struct tc_a=
ction_net *tn,
> >       tn->idrinfo->net =3D net;
> >       mutex_init(&tn->idrinfo->lock);
> >       idr_init(&tn->idrinfo->action_idr);
> > +     xa_init(&tn->idrinfo->pending_owners);
> >       return err;
> >  }
> >
> > diff --git a/net/sched/act_api.c b/net/sched/act_api.c
> > index e142d33dc..da1c1e287 100644
> > --- a/net/sched/act_api.c
> > +++ b/net/sched/act_api.c
> > @@ -15,6 +15,7 @@
> >  #include <linux/kmod.h>
> >  #include <linux/err.h>
> >  #include <linux/module.h>
> > +#include <linux/sched/task.h>
> >  #include <net/net_namespace.h>
> >  #include <net/sock.h>
> >  #include <net/sch_generic.h>
> > @@ -366,6 +367,15 @@ static void tcf_action_cleanup(struct tc_action *p=
)
> >       free_tcf(p);
> >  }
> >
> > +static void tcf_idr_release_owner(struct tcf_idrinfo *idrinfo, u32 ind=
ex)
> > +{
> > +     struct task_struct *owner;
> > +
> > +     owner =3D xa_erase(&idrinfo->pending_owners, index);
> > +     if (owner)
> > +             put_task_struct(owner);
> > +}
> > +
> >  static int __tcf_action_put(struct tc_action *p, bool bind)
> >  {
> >       struct tcf_idrinfo *idrinfo =3D p->idrinfo;
> > @@ -375,6 +385,7 @@ static int __tcf_action_put(struct tc_action *p, bo=
ol bind)
> >               atomic_dec(&p->tcfa_bindcnt);
> >       if (refcount_dec_and_test(&p->tcfa_refcnt)) {
> >               idr_remove(&idrinfo->action_idr, p->tcfa_index);
> > +             tcf_idr_release_owner(idrinfo, p->tcfa_index);
> >               mutex_unlock(&idrinfo->lock);
> >
> >               tcf_action_cleanup(p);
> > @@ -875,6 +886,7 @@ void tcf_idr_cleanup(struct tc_action_net *tn, u32 =
index)
> >       mutex_lock(&idrinfo->lock);
> >       /* Remove ERR_PTR(-EBUSY) allocated by tcf_idr_check_alloc */
> >       WARN_ON(!IS_ERR(idr_remove(&idrinfo->action_idr, index)));
> > +     tcf_idr_release_owner(idrinfo, index);
> >       mutex_unlock(&idrinfo->lock);
> >  }
> >  EXPORT_SYMBOL(tcf_idr_cleanup);
> > @@ -893,6 +905,7 @@ int tcf_idr_check_alloc(struct tc_action_net *tn, u=
32 *index,
> >  {
> >       struct tcf_idrinfo *idrinfo =3D tn->idrinfo;
> >       struct tc_action *p;
> > +     struct task_struct *owner;
> >       int ret;
> >       u32 max;
> >
> > @@ -904,8 +917,9 @@ int tcf_idr_check_alloc(struct tc_action_net *tn, u=
32 *index,
> >                       /* This means that another process allocated
> >                        * index but did not assign the pointer yet.
> >                        */
> > +                     owner =3D xa_load(&idrinfo->pending_owners, *inde=
x);
> >                       rcu_read_unlock();
> > -                     return -EAGAIN;
> > +                     return owner =3D=3D current ? -EDEADLK : -EAGAIN;
> >               }
> >
> >               if (!p) {
> > @@ -940,6 +954,18 @@ int tcf_idr_check_alloc(struct tc_action_net *tn, =
u32 *index,
> >       mutex_lock(&idrinfo->lock);
> >       ret =3D idr_alloc_u32(&idrinfo->action_idr, ERR_PTR(-EBUSY), inde=
x, max,
> >                           GFP_KERNEL);
> > +     if (!ret) {
> > +             get_task_struct(current);
> > +             owner =3D xa_store(&idrinfo->pending_owners, *index, curr=
ent,
> > +                              GFP_KERNEL);
> > +             if (xa_is_err(owner)) {
> > +                     idr_remove(&idrinfo->action_idr, *index);
> > +                     put_task_struct(current);
> > +                     ret =3D xa_err(owner);
> > +             } else if (WARN_ON_ONCE(owner)) {
> > +                     put_task_struct(owner);
> > +             }
> > +     }
> >       mutex_unlock(&idrinfo->lock);
> >
> >       /* N binds raced for action allocation,
> > @@ -958,6 +984,7 @@ void tcf_idrinfo_destroy(const struct tc_action_ops=
 *ops,
> >       struct idr *idr =3D &idrinfo->action_idr;
> >       bool mutex_taken =3D false;
> >       struct tc_action *p;
> > +     struct task_struct *owner;
> >       unsigned long id =3D 1;
> >       unsigned long tmp;
> >       int ret;
> > @@ -978,6 +1005,10 @@ void tcf_idrinfo_destroy(const struct tc_action_o=
ps *ops,
> >       if (mutex_taken)
> >               rtnl_unlock();
> >       idr_destroy(&idrinfo->action_idr);
> > +     id =3D 0;
> > +     xa_for_each(&idrinfo->pending_owners, id, owner)
> > +             put_task_struct(owner);
> > +     xa_destroy(&idrinfo->pending_owners);
> >  }
> >  EXPORT_SYMBOL(tcf_idrinfo_destroy);
> >
> > @@ -1354,6 +1385,7 @@ void tcf_idr_insert_many(struct tc_action *action=
s[], int init_res[])
> >               mutex_lock(&idrinfo->lock);
> >               /* Replace ERR_PTR(-EBUSY) allocated by tcf_idr_check_all=
oc */
> >               idr_replace(&idrinfo->action_idr, a, a->tcfa_index);
> > +             tcf_idr_release_owner(idrinfo, a->tcfa_index);
> >               mutex_unlock(&idrinfo->lock);
> >       }
> >  }
> > @@ -1463,6 +1495,11 @@ struct tc_action *tcf_action_init_1(struct net *=
net, struct tcf_proto *tp,
> >               err =3D a_o->init(net, nla, est, &a, tp, userflags.value =
| flags,
> >                               extack);
> >       }
> > +     if (err =3D=3D -EDEADLK) {
> > +             NL_SET_ERR_MSG_MOD(extack,
> > +                                "Action index already reserved by this=
 request");
> > +             err =3D -EEXIST;
> > +     }
> >       if (err < 0)
> >               goto err_out;
> >       *init_res =3D err;
> > --
> > 2.43.0
> >
> >
>
> This is all quite complex for a rare edge case. Can this be solved in a
> simpler manner?
>

Something like attached... Compile tested only

cheers,
jamal
> Especially with LLM generated code, whenever the solution seems out of
> scale to the problem, please follow-up with a prompt to ask that question=
.
>
> One LLM suggestion (unreviewed):
>
> Right now net/sched/act_api.c:880-941 inserts the constant ERR_PTR(-EBUSY=
)
> into idrinfo->action_idr as the reservation marker. v2 leaves
> ERR_PTR(-EBUSY) untouched and adds a parallel pending_owners XArray just =
to
> map that same *index to current. Instead, struct idr is already backed by
> struct xarray (#define radix_tree_root xarray), which natively supports
> value / tagged entries (bit 0 =3D 1, xa_is_value(p) =3D=3D true, distinct=
 from
> aligned struct tc_action * pointers 00 and internal tree nodes 10). We ca=
n
> store the reserving task directly in action_idr's placeholder slot using
> xa_mk_value(task_pid_nr(current))
>
> pw-bot: cr

--00000000000013e4f10662d12bbd
Content-Type: application/octet-stream; name="simpler-act.patchlet"
Content-Disposition: attachment; filename="simpler-act.patchlet"
Content-Transfer-Encoding: base64
Content-ID: <f_mxrdagr20>
X-Attachment-Id: f_mxrdagr20

ZGlmZiAtLWdpdCBhL25ldC9zY2hlZC9hY3RfYXBpLmMgYi9uZXQvc2NoZWQvYWN0X2FwaS5jCmlu
ZGV4IGUxNDJkMzNkYzVlZi4uZTEwYzU5YjI4Zjc1IDEwMDY0NAotLS0gYS9uZXQvc2NoZWQvYWN0
X2FwaS5jCisrKyBiL25ldC9zY2hlZC9hY3RfYXBpLmMKQEAgLTE1LDYgKzE1LDggQEAKICNpbmNs
dWRlIDxsaW51eC9rbW9kLmg+CiAjaW5jbHVkZSA8bGludXgvZXJyLmg+CiAjaW5jbHVkZSA8bGlu
dXgvbW9kdWxlLmg+CisjaW5jbHVkZSA8bGludXgvcGlkLmg+CisjaW5jbHVkZSA8bGludXgveGFy
cmF5Lmg+CiAjaW5jbHVkZSA8bmV0L25ldF9uYW1lc3BhY2UuaD4KICNpbmNsdWRlIDxuZXQvc29j
ay5oPgogI2luY2x1ZGUgPG5ldC9zY2hfZ2VuZXJpYy5oPgpAQCAtMjUsNiArMjcsMTEgQEAKICNp
bmNsdWRlIDxuZXQvZmxvd19vZmZsb2FkLmg+CiAjaW5jbHVkZSA8bmV0L3RjX3dyYXBwZXIuaD4K
IAorc3RhdGljIGJvb2wgdGNmX2lkcl9pc19wbGFjZWhvbGRlcihjb25zdCB2b2lkICpwKQorewor
CXJldHVybiBJU19FUlIocCkgfHwgeGFfaXNfdmFsdWUocCk7Cit9CisKICNpZmRlZiBDT05GSUdf
SU5FVAogREVGSU5FX1NUQVRJQ19LRVlfRkFMU0UodGNmX2ZyYWdfeG1pdF9jb3VudCk7CiBFWFBP
UlRfU1lNQk9MX0dQTCh0Y2ZfZnJhZ194bWl0X2NvdW50KTsKQEAgLTU4NSw3ICs1OTIsNyBAQCBz
dGF0aWMgaW50IHRjZl9kdW1wX3dhbGtlcihzdHJ1Y3QgdGNmX2lkcmluZm8gKmlkcmluZm8sIHN0
cnVjdCBza19idWZmICpza2IsCiAJCWluZGV4Kys7CiAJCWlmIChpbmRleCA8IHNfaSkKIAkJCWNv
bnRpbnVlOwotCQlpZiAoSVNfRVJSKHApKQorCQlpZiAodGNmX2lkcl9pc19wbGFjZWhvbGRlcihw
KSkKIAkJCWNvbnRpbnVlOwogCiAJCWlmIChqaWZmeV9zaW5jZSAmJgpAQCAtNjcxLDcgKzY3OCw3
IEBAIHN0YXRpYyBpbnQgdGNmX2RlbF93YWxrZXIoc3RydWN0IHRjZl9pZHJpbmZvICppZHJpbmZv
LCBzdHJ1Y3Qgc2tfYnVmZiAqc2tiLAogCXJldCA9IDA7CiAJbXV0ZXhfbG9jaygmaWRyaW5mby0+
bG9jayk7CiAJaWRyX2Zvcl9lYWNoX2VudHJ5X3VsKGlkciwgcCwgdG1wLCBpZCkgewotCQlpZiAo
SVNfRVJSKHApKQorCQlpZiAodGNmX2lkcl9pc19wbGFjZWhvbGRlcihwKSkKIAkJCWNvbnRpbnVl
OwogCQlyZXQgPSB0Y2ZfaWRyX3JlbGVhc2VfdW5zYWZlKHApOwogCQlpZiAocmV0ID09IEFDVF9Q
X0RFTEVURUQpCkBAIC03MjUsNyArNzMyLDcgQEAgaW50IHRjZl9pZHJfc2VhcmNoKHN0cnVjdCB0
Y19hY3Rpb25fbmV0ICp0biwgc3RydWN0IHRjX2FjdGlvbiAqKmEsIHUzMiBpbmRleCkKIAogCW11
dGV4X2xvY2soJmlkcmluZm8tPmxvY2spOwogCXAgPSBpZHJfZmluZCgmaWRyaW5mby0+YWN0aW9u
X2lkciwgaW5kZXgpOwotCWlmIChJU19FUlIocCkpCisJaWYgKHRjZl9pZHJfaXNfcGxhY2Vob2xk
ZXIocCkpCiAJCXAgPSBOVUxMOwogCWVsc2UgaWYgKHApCiAJCXJlZmNvdW50X2luYygmcC0+dGNm
YV9yZWZjbnQpOwpAQCAtNzcxLDcgKzc3OCw3IEBAIHN0YXRpYyBpbnQgdGNmX2lkcl9kZWxldGVf
aW5kZXgoc3RydWN0IHRjZl9pZHJpbmZvICppZHJpbmZvLCB1MzIgaW5kZXgpCiAKIAltdXRleF9s
b2NrKCZpZHJpbmZvLT5sb2NrKTsKIAlwID0gaWRyX2ZpbmQoJmlkcmluZm8tPmFjdGlvbl9pZHIs
IGluZGV4KTsKLQlpZiAoSVNfRVJSX09SX05VTEwocCkpIHsKKwlpZiAoIXAgfHwgdGNmX2lkcl9p
c19wbGFjZWhvbGRlcihwKSkgewogCQltdXRleF91bmxvY2soJmlkcmluZm8tPmxvY2spOwogCQly
ZXR1cm4gLUVOT0VOVDsKIAl9CkBAIC04NzMsMTYgKzg4MCwxNyBAQCB2b2lkIHRjZl9pZHJfY2xl
YW51cChzdHJ1Y3QgdGNfYWN0aW9uX25ldCAqdG4sIHUzMiBpbmRleCkKIAlzdHJ1Y3QgdGNmX2lk
cmluZm8gKmlkcmluZm8gPSB0bi0+aWRyaW5mbzsKIAogCW11dGV4X2xvY2soJmlkcmluZm8tPmxv
Y2spOwotCS8qIFJlbW92ZSBFUlJfUFRSKC1FQlVTWSkgYWxsb2NhdGVkIGJ5IHRjZl9pZHJfY2hl
Y2tfYWxsb2MgKi8KLQlXQVJOX09OKCFJU19FUlIoaWRyX3JlbW92ZSgmaWRyaW5mby0+YWN0aW9u
X2lkciwgaW5kZXgpKSk7CisJLyogUmVtb3ZlIHRoZSByZXNlcnZhdGlvbiBwbGFjZWhvbGRlciBh
bGxvY2F0ZWQgYnkgdGNmX2lkcl9jaGVja19hbGxvYyAqLworCVdBUk5fT04oIXRjZl9pZHJfaXNf
cGxhY2Vob2xkZXIoaWRyX3JlbW92ZSgmaWRyaW5mby0+YWN0aW9uX2lkciwKKwkJCQkJCSAgIGlu
ZGV4KSkpOwogCW11dGV4X3VubG9jaygmaWRyaW5mby0+bG9jayk7CiB9CiBFWFBPUlRfU1lNQk9M
KHRjZl9pZHJfY2xlYW51cCk7CiAKIC8qIENoZWNrIGlmIGFjdGlvbiB3aXRoIHNwZWNpZmllZCBp
bmRleCBleGlzdHMuIElmIGFjdGlvbnMgaXMgZm91bmQsIGluY3JlbWVudHMKLSAqIGl0cyByZWZl
cmVuY2UgYW5kIGJpbmQgY291bnRlcnMsIGFuZCByZXR1cm4gMS4gT3RoZXJ3aXNlIGluc2VydCB0
ZW1wb3JhcnkKLSAqIGVycm9yIHBvaW50ZXIgKHRvIHByZXZlbnQgY29uY3VycmVudCB1c2VycyBm
cm9tIGluc2VydGluZyBhY3Rpb25zIHdpdGggc2FtZQotICogaW5kZXgpIGFuZCByZXR1cm4gMC4K
KyAqIGl0cyByZWZlcmVuY2UgYW5kIGJpbmQgY291bnRlcnMsIGFuZCByZXR1cm4gMS4gT3RoZXJ3
aXNlIGluc2VydCBhIHRlbXBvcmFyeQorICogcGxhY2Vob2xkZXIgKHRvIHByZXZlbnQgY29uY3Vy
cmVudCB1c2VycyBmcm9tIGluc2VydGluZyBhY3Rpb25zIHdpdGggdGhlCisgKiBzYW1lIGluZGV4
KSBhbmQgcmV0dXJuIDAuCiAgKgogICogTWF5IHJldHVybiAtRUFHQUlOIGZvciBiaW5kaW5nIGFj
dGlvbnMgaW4gY2FzZSBvZiBhIHBhcmFsbGVsIGFkZC9kZWxldGUgb24KICAqIHRoZSByZXF1ZXN0
ZWQgaW5kZXguCkBAIC05MDAsMTIgKzkwOCwxMyBAQCBpbnQgdGNmX2lkcl9jaGVja19hbGxvYyhz
dHJ1Y3QgdGNfYWN0aW9uX25ldCAqdG4sIHUzMiAqaW5kZXgsCiAJCXJjdV9yZWFkX2xvY2soKTsK
IAkJcCA9IGlkcl9maW5kKCZpZHJpbmZvLT5hY3Rpb25faWRyLCAqaW5kZXgpOwogCi0JCWlmIChJ
U19FUlIocCkpIHsKLQkJCS8qIFRoaXMgbWVhbnMgdGhhdCBhbm90aGVyIHByb2Nlc3MgYWxsb2Nh
dGVkCi0JCQkgKiBpbmRleCBidXQgZGlkIG5vdCBhc3NpZ24gdGhlIHBvaW50ZXIgeWV0LgotCQkJ
ICovCisJCWlmICh0Y2ZfaWRyX2lzX3BsYWNlaG9sZGVyKHApKSB7CisJCQlib29sIHNlbGYgPSB4
YV9pc192YWx1ZShwKSAmJgorCQkJCSAgICB4YV90b192YWx1ZShwKSA9PSB0YXNrX3BpZF9ucihj
dXJyZW50KTsKKworCQkJLyogVGhlIGluZGV4IGlzIHJlc2VydmVkIGJ1dCBub3QgYXNzaWduZWQg
eWV0LiAqLwogCQkJcmN1X3JlYWRfdW5sb2NrKCk7Ci0JCQlyZXR1cm4gLUVBR0FJTjsKKwkJCXJl
dHVybiBzZWxmID8gLUVERUFETEsgOiAtRUFHQUlOOwogCQl9CiAKIAkJaWYgKCFwKSB7CkBAIC05
MzgsNyArOTQ3LDggQEAgaW50IHRjZl9pZHJfY2hlY2tfYWxsb2Moc3RydWN0IHRjX2FjdGlvbl9u
ZXQgKnRuLCB1MzIgKmluZGV4LAogCSphID0gTlVMTDsKIAogCW11dGV4X2xvY2soJmlkcmluZm8t
PmxvY2spOwotCXJldCA9IGlkcl9hbGxvY191MzIoJmlkcmluZm8tPmFjdGlvbl9pZHIsIEVSUl9Q
VFIoLUVCVVNZKSwgaW5kZXgsIG1heCwKKwlyZXQgPSBpZHJfYWxsb2NfdTMyKCZpZHJpbmZvLT5h
Y3Rpb25faWRyLAorCQkJICAgIHhhX21rX3ZhbHVlKHRhc2tfcGlkX25yKGN1cnJlbnQpKSwgaW5k
ZXgsIG1heCwKIAkJCSAgICBHRlBfS0VSTkVMKTsKIAltdXRleF91bmxvY2soJmlkcmluZm8tPmxv
Y2spOwogCkBAIC05NjMsNyArOTczLDcgQEAgdm9pZCB0Y2ZfaWRyaW5mb19kZXN0cm95KGNvbnN0
IHN0cnVjdCB0Y19hY3Rpb25fb3BzICpvcHMsCiAJaW50IHJldDsKIAogCWlkcl9mb3JfZWFjaF9l
bnRyeV91bChpZHIsIHAsIHRtcCwgaWQpIHsKLQkJaWYgKElTX0VSUihwKSkKKwkJaWYgKHRjZl9p
ZHJfaXNfcGxhY2Vob2xkZXIocCkpCiAJCQljb250aW51ZTsKIAkJaWYgKHRjX2FjdF9pbl9odyhw
KSAmJiAhbXV0ZXhfdGFrZW4pIHsKIAkJCXJ0bmxfbG9jaygpOwpAQCAtMTM1Miw3ICsxMzYyLDkg
QEAgdm9pZCB0Y2ZfaWRyX2luc2VydF9tYW55KHN0cnVjdCB0Y19hY3Rpb24gKmFjdGlvbnNbXSwg
aW50IGluaXRfcmVzW10pCiAKIAkJaWRyaW5mbyA9IGEtPmlkcmluZm87CiAJCW11dGV4X2xvY2so
JmlkcmluZm8tPmxvY2spOwotCQkvKiBSZXBsYWNlIEVSUl9QVFIoLUVCVVNZKSBhbGxvY2F0ZWQg
YnkgdGNmX2lkcl9jaGVja19hbGxvYyAqLworCQkvKiBSZXBsYWNlIHRoZSByZXNlcnZhdGlvbiBw
bGFjZWhvbGRlciBhbGxvY2F0ZWQgYnkKKwkJICogdGNmX2lkcl9jaGVja19hbGxvYy4KKwkJICov
CiAJCWlkcl9yZXBsYWNlKCZpZHJpbmZvLT5hY3Rpb25faWRyLCBhLCBhLT50Y2ZhX2luZGV4KTsK
IAkJbXV0ZXhfdW5sb2NrKCZpZHJpbmZvLT5sb2NrKTsKIAl9CkBAIC0xNDYzLDYgKzE0NzUsMTEg
QEAgc3RydWN0IHRjX2FjdGlvbiAqdGNmX2FjdGlvbl9pbml0XzEoc3RydWN0IG5ldCAqbmV0LCBz
dHJ1Y3QgdGNmX3Byb3RvICp0cCwKIAkJZXJyID0gYV9vLT5pbml0KG5ldCwgbmxhLCBlc3QsICZh
LCB0cCwgdXNlcmZsYWdzLnZhbHVlIHwgZmxhZ3MsCiAJCQkJZXh0YWNrKTsKIAl9CisJaWYgKGVy
ciA9PSAtRURFQURMSykgeworCQlOTF9TRVRfRVJSX01TR19NT0QoZXh0YWNrLAorCQkJCSAgICJB
Y3Rpb24gaW5kZXggYWxyZWFkeSByZXNlcnZlZCBieSB0aGlzIHJlcXVlc3QiKTsKKwkJZXJyID0g
LUVFWElTVDsKKwl9CiAJaWYgKGVyciA8IDApCiAJCWdvdG8gZXJyX291dDsKIAkqaW5pdF9yZXMg
PSBlcnI7CkBAIC0xOTg1LDcgKzIwMDIsOCBAQCBpbnQgdGNmX2FjdGlvbl9yZW9mZmxvYWRfY2Io
Zmxvd19pbmRyX2Jsb2NrX2JpbmRfY2JfdCAqY2IsCiAJCQltdXRleF9sb2NrKCZpZHJpbmZvLT5s
b2NrKTsKIAkJCWlkciA9ICZpZHJpbmZvLT5hY3Rpb25faWRyOwogCQkJaWRyX2Zvcl9lYWNoX2Vu
dHJ5X3VsKGlkciwgcCwgdG1wLCBpZCkgewotCQkJCWlmIChJU19FUlIocCkgfHwgdGNfYWN0X2Jp
bmQocC0+dGNmYV9mbGFncykpCisJCQkJaWYgKHRjZl9pZHJfaXNfcGxhY2Vob2xkZXIocCkgfHwK
KwkJCQkgICAgdGNfYWN0X2JpbmQocC0+dGNmYV9mbGFncykpCiAJCQkJCWNvbnRpbnVlOwogCQkJ
CWlmIChhZGQpIHsKIAkJCQkJdGNmX2FjdGlvbl9vZmZsb2FkX2FkZF9leChwLCBOVUxMLCBjYiwK
--00000000000013e4f10662d12bbd--
