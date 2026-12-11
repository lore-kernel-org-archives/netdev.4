Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796997013;
	b=HOVcl7SqTVEI4t+LI1zdl9+KelporP1LuOhk5QTuOdOIQXazFoViE7oNIqUWb7s+jT0K
	 m5ZpWQGMBjJSi9LLCKKpwMeguOjJiPLiyynRKjapaKYkpO8oa4ZZZasRx1tf9TkynGcpl
	 PqqqRkQkW6q0B0d1MMUvb2OmzRcYQCaEgtSmoAPIbMb/dfWFWYKQVpnNxo7J/Bn+rLH+T
	 adBozucf8D0SvfV91GcWt9GkkA4hDP7uFbyMA7+cRknHb4yTWO1D5c32yolYmh3b+54qU
	 9KKsleu31QQlWuNhLuEGOn7AFqFJUuG+8mfNboVN9zp2ut22hPc8ddetklK3s/cI+Ww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997013;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=LyUPHndIxNZ6E8RnqFRmd9xb7bwcuA69IGXk5qjvUx8=;
	b=4Puh3xz8o0hxMOgXvRIF0lyn0Mp/V81GJ7pASgg9wx2z3foVJzP+ic6UO4Put/6sSysi
	 Z5V+00J7lbJgyi3Vhq4NSvsPxlZZ+844RFpWuCnNkc0OuPiDjaKFmth7EL7nzLz2/+/2/
	 jqihcIVtgBPbSh3EzP7QNjmi2O4FSDhv1ZorpQZayycuPaSO0RDSh4vwfl8e/NglsDlyJ
	 h6sgKtFKWYcR4RuDQJdGmX1Sg3mtqmv15jBrHBdNksQY1s+AkCYnJVdvD2hTgwO5jbHMA
	 OWrG3qHswruNMROJUv07wmdrw75evLNulcGQPIMZiLsAdlhmLPVDVc1XC3pX/v48KLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G6G52zan;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D8E2606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 13:50:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D8E2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G6G52zan
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3ae854fd0f5so7207151fa.3
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 05:50:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796997011; cv=none;
        d=google.com; s=arc-20260327;
        b=MDAr1iYGdygy7LMt0ttK19zVU4H7TV+ht89u+PMKaGB/LlgqyL/JOUpgfbb2dO+ayN
         cxTCjgbwWBxbAtHl5xKE8/eiRhYYWIsyzU6zUsWjP3XeGX6fwlG4eN4hSuZhcyU7v6M+
         Ga+mv+ivW0m9D5U8tE2PyuYtFgzZg1e8keAuUpn2/e9MAx7yTWyrAqO3r4PNBohiH2e4
         p65+2q0NWmrCO/o6Q35eITHRPyn1LgG9hyL6BqGEyzbeMgAs68CpOZoVzbTOivImJ1oM
         y5Ce8EWKR+jUIklHBFxh91rxCXbIKPr992X9LD1usvULNXjSY5NITuHDdXwn8UEQj4JU
         CJ5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LyUPHndIxNZ6E8RnqFRmd9xb7bwcuA69IGXk5qjvUx8=;
        fh=fZ1WzLJH2fztrpdnW3SmeZhKcJ0UNRgfpS91P1vj41s=;
        b=Aju00sHvrY2XihWvL7xrbnCR9retrblD8xFIslfZ6SNa5MIF6XXNmY858P9JuNO0Nj
         1c4/yMaGHPW6qDib5/jf8fUQAKYZa+t3uN7M6I8hqrzrdYOjaZiuGOXI8h4E8p/204tt
         RMn7H1dqfPDMElWGWeteqA3szLtan5rV4xhaZE7M85YSWp6T2pBuyDsyjUPwgTpRmhuv
         L52UsTLNnS5MXGxM748OZa2Bq8fNjwfkdy8NS/dGxw7fKj2Bgbcw0lTswKgvmklpFYQ/
         H+qrbfqdaW+v/5ISE8qF95Zyekc2Pm3P2wF9LKIbTnaaynlLsHZypx/vkTeykIfif4dV
         LX2Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997011; x=1797601811; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LyUPHndIxNZ6E8RnqFRmd9xb7bwcuA69IGXk5qjvUx8=;
        b=G6G52zanqb3vNxCrGBTNFwjb/sTNZjcP4yQTZOo6h9elOueB0wZ2YpTRMpYLehrkD/
         mIpZ7LhequdnNWCPi6P6EWTGviusncGLc7CunAD3ZM2h3tgNqrEgk8c8NZbFIc1ZFjbv
         R2cRPSFolygtZoAlpsZKDhk0Gqul4q7/NLorVVhmQZvbCIVDCIDSnFloftLP0ztp7o4L
         oxzJ7uNq/O+nT8FH6i1KvugzcQgDcUf7ZqU2U7eqrpx+Cud4Ji2B8BOwW6E5jlGCS5MZ
         jyecODvMqjwz8hnxbDmdW58FIXHWPZkBKfwr3/aZujtUcs4Aw+NcjZbXfWlxh8CLh229
         wWMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997011; x=1797601811;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LyUPHndIxNZ6E8RnqFRmd9xb7bwcuA69IGXk5qjvUx8=;
        b=lgemYZSNiZtrMIbSZD8HrjtN9H+2xgcfw2hP/2jOT9rFTXJeG6GXJbvu0wl63i7Tdy
         gvON6eIC91puWTvcmS+e8mlsvB5Y4lB8J9MIkn3qHKEIIvFIKxllvbyXvFfBU4fbsB+F
         N5/6lkw7neo5x3gbrSEvACUB7a3iysCYwOcDDyG2+PGbpytVQu9FAfPFXu7xuoQ9muxh
         k8oAx3UKKmzPj2VpOpZT/p7qPpyBnXNiv2yQ+1xsjm0X/nYy1nFbyNJQ0mti/1djS4ra
         92/FsuiSO8lE+zLRXmbWoPpnM6/zlsQOfeXiWrurl7enfVdJnnv088CEW62ytLmCJYIf
         k7zw==
X-Gm-Message-State: AB4q+uEPcWVgmgsc5CaQmLPyqzyl6+DTu7MoJhTpAQSW9SFg4GtE5PJV
	oHTyy+uD+vZtrFnGkjGwsFGAaeZOgDH0iUJMmP81BVmN/VjrR/WTrduYlbuyx1Deezv6TDuPAz2
	9TZk2M4wQgE8di255PGwJ90IwYvPHITsDFxFj
X-Gm-Gg: AZFdTZcbJw7703akk5K/TzHD3KJreFGM+mtUFqvOo9hBtw7NSCmdUzQIZFLkQGwjUSA
	8cGG0mcKxZUWEZzHSFQQ1hDkB8zW9SIM9WM9gbjhsKDLHB3oXNGn2dVv/tiIBF7XjOV9l+z7+bl
	+uXwwAawXJrUQ3wqtGhi87HOMg/tuClepjFYFJcmduARRHgsVmSeDo3Uq9lCPPilpHw5X4LBgof
	fn2rH7tzrkvV3OvgO/SKqZiwaKfAflgjEDrSSDVQPCEIvaDNjNhz90aPakukNXa3+o3f/66wbQJ
	SR8X5M2L0TXxXVqENb+J+FNDByYZJvYz+IBBhKGbAVisXoqyrokzPUOEEiRFKw+KPGfCTEqnvxi
	ypjmpYKdcMEfWz/RXfvW3TsnCJKEPdxSL+d4TgQ==
X-Received: by 2002:a2e:bd85:0:b0:3ac:48a0:e253 with SMTP id
 38308e7fff4ca-3b2ad7d1742mr7052111fa.23.1796997010432; Fri, 11 Dec 2026
 05:50:10 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210101617.40182-1-rlaguswns901@gmail.com> <ad4b61e8413d90632bdf7d77793e63f84bf0b16d.camel@codeconstruct.com.au>
In-Reply-To: <ad4b61e8413d90632bdf7d77793e63f84bf0b16d.camel@codeconstruct.com.au>
From: =?UTF-8?B?6rmA7ZiE7KSA?= <rlaguswns901@gmail.com>
Date: Fri, 11 Dec 2026 22:49:59 +0900
X-Gm-Features: Aa3M54pmgZJNK6PRdttBJ7Mp002AG-ElcMO_sNxfw69Abu_ip1_ducRdl7vWvmM
Message-ID: <CABuxg+inof95ByugLK8VX4qn+nboNbTAUgJNYjU8C8r5-eUjdQ@mail.gmail.com>
Subject: Re: [PATCH net v2] net: mctp: propagate local route creation errors
To: Jeremy Kerr <jk@codeconstruct.com.au>
Cc: netdev@vger.kernel.org, matt@codeconstruct.com.au
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jeremy,

I'll make the validation, RTNL and ownership requirements explicit in v3.
The assertions can't detect dropping and reacquiring RTNL between the two
calls. I'll use this comment above mctp_route_publish():

  /*
   * @rt must have been successfully validated for @net.
   * Hold RTNL continuously from before validation through publication.
   * The route table takes ownership of @rt and any device reference it hol=
ds.
   * Publication must not fail. RTM_NEWADDR has already installed the addre=
ss.
   */

I'll also make the caller's obligation explicit in mctp_route_prepare_local=
():

  /*
   * On success, store a validated route in *@rtp. The caller must publish =
it
   * before releasing RTNL.
   */

The split relies on allocation and validation finishing before address
installation. Publication then only links the prepared route into the
table. The RTM_NEWROUTE notification you mentioned can follow publication
without making route installation depend on notification delivery. Any work
that can prevent route installation belongs in preparation, before the
address is installed.

I'll restore the initialization and cleanup requirements above
mctp_route_add():

  /*
   * Allocate @rt with mctp_route_alloc() and set type, dst_type, min, max =
and
   * mtu. For a direct route, set dev and hold a device reference. For a
   * gateway route, set gateway.
   *
   * On success, the route table takes ownership of @rt and any device
   * reference it holds. On failure, release @rt with mctp_route_release().
   */

Thanks,
Hyunjun


2026=EB=85=84 12=EC=9B=94 11=EC=9D=BC (=EA=B8=88) =EC=98=A4=ED=9B=84 12:05,=
 Jeremy Kerr <jk@codeconstruct.com.au>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1=
:
>
> Hy Hyunjun,
>
> > RTM_NEWADDR can return success and leave an EID without a local route
> > if route allocation fails. Prepare the route before installing the
> > address and publish it afterward.
> >
> > Found during a Codex-assisted code review and reproduced in QEMU using
> > a test-only hook to inject -ENOMEM during local route allocation.
> > Codex also assisted with implementation and validation.
> >
> > With the fix, RTM_NEWADDR returned -ENOMEM and left the address and
> > route tables unchanged. A normal MCTP request/reply also passed in QEMU=
.
> >
> > Fixes: 889b7da23abf ("mctp: Add initial routing framework")
> > Signed-off-by: Hyunjun Kim <rlaguswns901@gmail.com>
> > ---
> >
> > Changes in v2:
> > - Prepare and validate the route before installing the EID.
> > - Publish the route after installing the EID so it is available as a
> >   source address when the receive path can see the new route.
> >
> >  include/net/mctp.h |  4 +++-
> >  net/mctp/device.c  | 11 ++++++++++-
> >  net/mctp/route.c   | 46 ++++++++++++++++++++++++++++++----------------
> >  3 files changed, 43 insertions(+), 18 deletions(-)
> >
> > diff --git a/include/net/mctp.h b/include/net/mctp.h
> > index d8bf90741..604462ceb 100644
> > --- a/include/net/mctp.h
> > +++ b/include/net/mctp.h
> > @@ -304,7 +304,9 @@ struct mctp_sk_key *mctp_alloc_local_tag(struct mct=
p_sock *msk,
> >  /* routing <--> device interface */
> >  unsigned int mctp_default_net(struct net *net);
> >  int mctp_default_net_set(struct net *net, unsigned int index);
> > -int mctp_route_add_local(struct mctp_dev *mdev, mctp_eid_t addr);
> > +int mctp_route_prepare_local(struct mctp_dev *mdev, mctp_eid_t addr,
> > +                          struct mctp_route **rtp);
> > +void mctp_route_publish(struct net *net, struct mctp_route *rt);
>
> My (slight) concern here is the safety of this split API, in that the
> two calls must be within the same RTNL critical section. I can't see any
> facilities to enforce that, so we're relying on documentation - we would
> want this clearly noted, except that the wording in the comment:
>
> > +/* Take ownership of a route validated in the same RTNL critical secti=
on. */
> > +void mctp_route_publish(struct net *net, struct mctp_route *rt)
>
> is merging three requirements into one sentence:
>
>  - that the route must have been validated before calling
>  - that the validation needs to occur in the same RTNL critical section
>  - that it takes ownership of the route
>
> Can you make this more explicit?
>
> > +{
> > +     ASSERT_RTNL();
> >       list_add_rcu(&rt->list, &net->mctp.routes);
> > +}
>
> Is there any assurance that the publish will remain infallible, with
> likely future changes? If not, we would need to undo this work, and have
> callers perform cleanup.
>
> [As a side note: we should probably be doing a RTM_NEWROUTE notify here
> too, but that's for a separate change. This would not introduce a
> failure case though.]
>
> > -/* mctp_route_add(): Add the provided route, previously allocated via
> > - * mctp_route_alloc(). On success, takes ownership of @rt, which inclu=
des a
> > - * hold on rt->dev for usage in the route table. On failure a caller w=
ill want
> > - * to mctp_route_release().
> > - *
> > - * We expect that the caller has set rt->type, rt->dst_type, rt->min, =
rt->max,
> > - * rt->mtu and either rt->dev (with a reference held appropriately) or
> > - * rt->gateway. Other fields will be populated.
> > - */
>
> There are a few requirements documented here that we are losing with
> this change, can those be reinstated?
>
> I think the approach makes sense, we just need to be careful about the
> changes to the route management API here.
>
> Cheers,
>
>
> Jeremy
