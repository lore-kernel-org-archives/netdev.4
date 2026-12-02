Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796247160;
	b=es8XKT5/j3GcqFuFw3NLTpJnGbp2ZOpepWbix6KgielJ+4JRkDnLZoxCMyf8LG80WUP4
	 7MUIanQookGWATQbfGGnjrEU3NVB1u71G54EvBuKiy7//Qgk5+kS3nsqcICJKrx3OyNc7
	 lw75recLESrkQgZPbh/QSq9QEdP3xBIAGCA767TfL6JZGs/2Jz2GB15qdVkAhPfGobpoN
	 aDkqElCs1j1BquSPGbULNkwq73MCu0dtUpVDqHrtjjb8JueroHq1hIu9/mH44lFHtQ0Y8
	 rEd681+yvdnSuVluvwpRKR321jrwsh+xVJ4nNa0tiG5UK7r77DhLuO26nsNQdlYghvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796247160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=a9WeLwVOGp3E9yENNSaRUv33ukAVr6OK3732CfC+c70=;
	b=MTB/NGZWVWk9TJErqE+B9eunr5x/Y0a2bj59wFfXG3lVi77OQe5dqvrzRjNQY+e939nR
	 /G9eqGG2WzeRI27QsfiHjTjjUW1VJm80DtaTljPx67p2vqA4RrW2TzjEPCikolOtIcg8q
	 4KeHErt5hh+JbSIN27Poew6kDJaAhNmlYgMjC0P4qMK9EArCykvg48LiyO2OukU4/q2P5
	 lU8WQz8KAe92cuZ1xvvvYIm4ge0EMXV+slXJgVgJA+jwYy1E3Ccb3HyJ1QpMmOowic+yv
	 Ixptp8TI2152W74XkNiUx1iEu3eYGxkznxGd04UX7j3qMQzwOFnu7n2UFK8sZ5I1nHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qrator.net;
	spf=pass smtp.mailfrom=qrator.net;
	dkim=pass header.d=qrator.net header.i=@qrator.net header.a=rsa-sha256 header.s=google header.b=FpdRjToG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8494A606A322
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 21:32:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8494A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qrator.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qrator.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qrator.net header.i=@qrator.net header.a=rsa-sha256 header.s=google header.b=FpdRjToG
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386c4d2e2ccso14532118eec.0
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 13:32:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796247158; cv=none;
        d=google.com; s=arc-20260327;
        b=YLkZ2XIDr9ecL6QY9+NeLGU3y5p0LEPYi/qUhezDBUcy2Pd4bnXgm/nmp6x7CV7Z+G
         CkHODBW9J6UmhK/4liaeqjrRYO1Ddj26MlyECtWS8zwH14/0JM10WS7/weGlbVYeqTs5
         Ck1gR+f5jJoHf/wz/0fkpIqPKs4RC2PjZvJmrQMkx3V8V3OalvEPEiQfIDgA29j9aPvC
         4WmB/3AyogyI0t7MmcgDnFFTIvmnLUUuiPNGsIQX2amnIhjMwzxlX/SKA/OClXe8mXJ0
         zg0vwmab1InU7wNk5OoVv/mXLiwLkf98gWPC1wIsjfd/rz1q2APc3FqNmOTkK325KJVs
         8wlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=a9WeLwVOGp3E9yENNSaRUv33ukAVr6OK3732CfC+c70=;
        fh=YYrWdH1UQGUpmYqBNI2jHWR7yXanqTHP6Q5NEB3RuUg=;
        b=Hdj6dUwVGHy4kos/M3j5Y5IyOwVi6thGWVOWtUtIabZ/KKmkUczP4JutXe2t3VA3L1
         XHJ5x/S/Tt8bl02tdd7RUax9FLeA8t2n3MH+rANXKYJmcCCueHHWDyUTjs+uZnCoAFYQ
         K9PKN23l2cEdUufUUNEqMLvSss3cFdmHXMMj5tirbL924wUcPzoslw/ZUE/OboQi6f0j
         hLcT0gm3DhMv4IxdLxwHZHYek1txzKm80O7VI96WDHHy1jlyYGCH0A8ko0ZzdrTyX5/d
         w+Ia5KU1NfwEEt1oOTXgQ3EjraG0pWjOmSavscdKXfhf6lWa1jK/L5N5vmmxp0zbF2sx
         X5qQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=qrator.net; s=google; t=1796247158; x=1796851958; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=a9WeLwVOGp3E9yENNSaRUv33ukAVr6OK3732CfC+c70=;
        b=FpdRjToGd577XvD3k066Qvpd8PMJ614vLeyisQcXMdfSBzzfDSaxG0pbK/QwQoJEL8
         Kd5Bmzbt/T4jWrbk09ayXvLz3AxUK3VUk9BwvZKn6Brgd0Xkj3h19Zvu8koGTXm41zdi
         0bwZUFWSviknySJbEIvfH7kgeZbFd6ZjLU8zg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796247158; x=1796851958;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a9WeLwVOGp3E9yENNSaRUv33ukAVr6OK3732CfC+c70=;
        b=zOHG/XZ+W7SyPzIzdCiZ/EpMPsuW/HFzICTEsRwfy6aRuAk40DictGFgscINzIjLpI
         QDg3Dit8H8wrAuLKhxs1NbJ4CjEWchYQ5Pm4CZUyt1kHNwIWbRR2kJw/8zLMc2v5NfIj
         G2p/t9gtB8ZNuN7D3KffLdsvtV1ptLEWv2ERY72dc3Y9CKKHvE+/uM0rjylpAaZhQU6u
         UvdduPnvEyJZXoYcWrwGYCaZtJoBITmQ0GvTin22XWzbEkrib0rqtwgSUrVShi+SQpc3
         s0Yhsytr42ujx9Zc3SZW1cPayfFwu0KouyzgYxKZKFn71AiZNLk4IavMNfGTKlHIq5v6
         vK3w==
X-Gm-Message-State: APuU4Z/Fg2W5P2DYbskS4jTYO7/6ucBXuw07vEnUjbDN2bhG8x0zj7GY
	JN59Jx84+KXq7t+KFUxFdkAVpZXh87p5UPdLk8FntO3KacERzFFqpCd72qes9vu83MFnIxD4yUu
	+8p7McAcQppgIvmw4yecRING0q974qTcr1oNAHwmQ8f9+TZrvUNe1
X-Gm-Gg: AZFdTZeUSh7js+tFINQNnY+5mEDnjtzavd+aNtzotHySAzHCXADv3+s3JYKPm7rz7hT
	LIOBoWv/6geyz+uG+FThGLAr5ZWJOVi2cY6KPp+MloTNArMjhjYqQwbZS3+sRPQmtY0wfk5hSrz
	OW2A29WV7mc6xzD35VjcqtBZ34XD3yjxo9ZaVS3jcGBo6pqpYFEVPhjj1WGfwhma8w6ZnLqrqBr
	FOfsafCi0Ni4ir01PjELeCBeQzDUxz7FGvqLomtdAVTb8mZcxnxMFc1fLgNdxHV2CWBSa7PRytu
	hi1vRiH+bahoM0L8gvWDNurWOTVUu59/VVEV40tlE4MGe0IemtMZ4gm3hE6Bu10iFATu5oEaWMr
	bYtFcNwp/zZSq2QCUJu5UYQzn+gOt8OohKaHKTfAS8gFlMkBa3ZrDzSuMsP5ltwvw57/sWheeOn
	d+ZftPqEBSt1L45WxLdGX9cLoc14D41/5C+l0gfw98b7RbENH86xh/SVA=
X-Received: by 2002:a05:7301:a0d:b0:369:fa21:ba0b with SMTP id
 5a478bee46e88-38570847a85mr43491159eec.33.1796247158430; Wed, 02 Dec 2026
 13:32:38 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260926193136.9715-1-green@qrator.net> <CABr+u0Z+iYwnEoSZLW80Buq7y0B2kXi8EJ84oQhzmCLY6sadyw@mail.gmail.com>
In-Reply-To: <CABr+u0Z+iYwnEoSZLW80Buq7y0B2kXi8EJ84oQhzmCLY6sadyw@mail.gmail.com>
From: Alexander Zubkov <green@qrator.net>
Date: Wed, 2 Dec 2026 22:32:11 +0100
X-Gm-Features: Aa3M54r4Pr88XJfXmLNqHJn-LHusrxkkcER0EppbjRQ89L8_uGiwImejXT1ABBM
Message-ID: <CABr+u0Z+4pM92M=2+_N1mOQ7UJEOSqA-wQjU3SZ5YWmp6xeQvA@mail.gmail.com>
Subject: Re: [PATCH iproute2 v4] ip: ipstats: Merge statistics split across
 several netlink messages
To: netdev@vger.kernel.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, Petr Machata <me@pmachata.org>, 
	Ido Schimmel <idosch@nvidia.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi. Bumping this one again. Or should I try to make the patch more compact?

On Thu, Oct 22, 2026 at 8:44=E2=80=AFAM Alexander Zubkov <green@qrator.net>=
 wrote:
>
> Hi Stephen,
>
> Have you had a chance to look at the updated patch?
>
> PS. Some recepients might have already received the copy of this
> message, but it contained HTML elements and was rejected by the
> mailing list. I'm sorry for that.
>
> Regards,
> Alexander
>
> On Sat, Sep 26, 2026 at 9:32=E2=80=AFPM Alexander Zubkov <green@qrator.ne=
t> wrote:
> >
> > The kernel can split the statistics of one interface across several
> > netlink messages. ipstats_dump_one() formats every message on its
> > own, so the interface is shown twice and the attributes of the second
> > message are dropped:
> >
> >     109: vlan859: group offload subgroup l3_stats on used on
> >
> >     109: vlan859: group offload subgroup l3_stats
> >
> > Buffer the message instead, merge into it the following messages with
> > the same ifindex, and format it once another ifindex shows up or the
> > dump ends.
> >
> > Fixes: 54d82b0699a0 ("ip: Add a new family of commands, "stats"")
> > Assisted-by: Claude:claude-opus-5
> > Signed-off-by: Alexander Zubkov <green@qrator.net>
> > ---
> >
> > v4:
> >  - Fix the truncated message guard, NLMSG_PAYLOAD() is unsigned so
> >    the test never fired.
> >  - Return -ENOMEM, not an errno the fprintf() may have clobbered.
> >  - Drop patch 2, unreachable once this one is applied.
> > v3: https://lore.kernel.org/netdev/20260910092057.3980-1-green@qrator.n=
et/
> >  - Merge rewritten along the lines Stephen suggested: no attribute
> >    counting, no classifier, no refusal. Only the top-level nest and,
> >    for bridge xstats, the one inside it can be reopened.
> >  - The invariants moved from the cover letter into the comment above
> >    ipstats_merge_attrs().
> >  - Mask rta_type with NLA_TYPE_MASK, drop the dead addattr_nest() NULL
> >    checks, malloc instead of calloc, no err out-parameter and no
> >    separate ipstats_msg_merge().
> >  - One deviation from suggested version: the depth =3D=3D 2 test is mov=
ed
> >    above the two scans. At that depth there might be no nested
> >    attributes.
> > v2: https://lore.kernel.org/netdev/20260908181225.31712-1-green@qrator.=
net/
> >  - Trimmed the comments and the commit message.
> >  - Dropped IPSTATS_MERGE_MAX_DEPTH.
> >  - Only the boundary attributes are merged.
> >  - All of the merging decision is in ipstats_merge_classify().
> >  - Do not index ipstats_stat_ifla_max[] with attribute type 0 (padding)=
.
> >  - Use addraw_l() to copy attributes.
> > v1: https://lore.kernel.org/netdev/20260830181949.1096-1-green@qrator.n=
et/
> >
> > Notes:
> >  - Reproduced on Linux 7.1.5 / iproute2-7.0.0, Mellanox MSN4600C with 1=
21
> >    netdevices, 31 with l3_stats; the split is visible in strace sa two
> >    RTM_NEWSTATS messages with the same ifindex.
> >  - The merge was also exercised by Claude out of tree against offload
> >    xstats cut between HW_S_INFO and L3_STATS, bridge per-VLAN xstats cu=
t
> >    between two BRIDGE_XSTATS_VLAN entries, and a leaf attribute in both
> >    messages.
> >
> >  ip/ipstats.c | 140 ++++++++++++++++++++++++++++++++++++++++++++++++---
> >  1 file changed, 133 insertions(+), 7 deletions(-)
> >
> > diff --git a/ip/ipstats.c b/ip/ipstats.c
> > index 8a2ac85e..47fdce2e 100644
> > --- a/ip/ipstats.c
> > +++ b/ip/ipstats.c
> > @@ -850,12 +850,68 @@ ipstats_show_one(int ifindex, struct ipstats_stat=
_enabled *enabled)
> >         return err;
> >  }
> >
> > -static int ipstats_dump_one(struct nlmsghdr *n, void *arg)
> > +/* The kernel resumes a split dump by reopening the top-level nest it =
stopped
> > + * in and, for bridge xstats, the nest inside that. Everything below i=
s whole
> > + * and nothing at those two levels repeats, so join the two halves at =
the
> > + * boundary and copy the rest.
> > + */
> > +static int ipstats_merge_attrs(struct nlmsghdr *n, int maxlen,
> > +                              struct rtattr *a, int alen,
> > +                              struct rtattr *b, int blen, int depth)
> > +{
> > +       struct rtattr *last =3D NULL, *rta, *nest;
> > +       unsigned short type;
> > +       int rem;
> > +
> > +       if (depth =3D=3D 2)
> > +               goto copy;
> > +
> > +       /* type 0 is 64-bit padding, possibly on either side of the spl=
it */
> > +       for (rta =3D a, rem =3D alen; RTA_OK(rta, rem); rta =3D RTA_NEX=
T(rta, rem))
> > +               if (rta->rta_type)
> > +                       last =3D rta;
> > +       while (RTA_OK(b, blen) && !b->rta_type)
> > +               b =3D RTA_NEXT(b, blen);
> > +       if (!last || !RTA_OK(b, blen))
> > +               goto copy;
> > +
> > +       type =3D last->rta_type & NLA_TYPE_MASK;
> > +       if (type !=3D (b->rta_type & NLA_TYPE_MASK) ||
> > +           (!depth && (type > IFLA_STATS_MAX || !ipstats_stat_ifla_max=
[type])))
> > +               goto copy;
> > +
> > +       if (addraw_l(n, maxlen, a, (char *)last - (char *)a))
> > +               return -EMSGSIZE;
> > +
> > +       nest =3D addattr_nest(n, maxlen, last->rta_type);
> > +       if (ipstats_merge_attrs(n, maxlen, RTA_DATA(last), RTA_PAYLOAD(=
last),
> > +                               RTA_DATA(b), RTA_PAYLOAD(b), depth + 1)=
)
> > +               return -EMSGSIZE;
> > +       addattr_nest_end(n, nest);
> > +
> > +       b =3D RTA_NEXT(b, blen);
> > +       return addraw_l(n, maxlen, b, blen) ? -EMSGSIZE : 0;
> > +copy:
> > +       if (addraw_l(n, maxlen, a, alen) || addraw_l(n, maxlen, b, blen=
))
> > +               return -EMSGSIZE;
> > +       return 0;
> > +}
> > +
> > +struct ipstats_dump_ctx {
> > +       struct ipstats_stat_enabled *enabled;
> > +       struct nlmsghdr *pending;
> > +};
> > +
> > +static int ipstats_dump_pending(struct ipstats_dump_ctx *ctx)
> >  {
> > -       struct ipstats_stat_enabled *enabled =3D arg;
> >         int rc;
> >
> > -       rc =3D ipstats_process_ifsm(stdout, n, enabled);
> > +       if (ctx->pending =3D=3D NULL)
> > +               return 0;
> > +
> > +       rc =3D ipstats_process_ifsm(stdout, ctx->pending, ctx->enabled)=
;
> > +       free(ctx->pending);
> > +       ctx->pending =3D NULL;
> >         if (rc)
> >                 return rc;
> >
> > @@ -863,9 +919,78 @@ static int ipstats_dump_one(struct nlmsghdr *n, vo=
id *arg)
> >         return 0;
> >  }
> >
> > +#define IFSM_PAYLOAD(n) NLMSG_PAYLOAD(n, sizeof(struct if_stats_msg))
> > +
> > +static int ipstats_dump_merge(struct ipstats_dump_ctx *ctx, struct nlm=
sghdr *n)
> > +{
> > +       int hdrlen =3D NLMSG_LENGTH(sizeof(struct if_stats_msg));
> > +       int maxlen =3D ctx->pending->nlmsg_len + n->nlmsg_len;
> > +       struct nlmsghdr *merged;
> > +       int rc;
> > +
> > +       merged =3D malloc(maxlen);
> > +       if (merged =3D=3D NULL) {
> > +               fprintf(stderr, "Error merging netlink answer: %s\n",
> > +                       strerror(errno));
> > +               return -ENOMEM;
> > +       }
> > +
> > +       memcpy(merged, ctx->pending, hdrlen);
> > +       merged->nlmsg_len =3D hdrlen;
> > +
> > +       rc =3D ipstats_merge_attrs(merged, maxlen,
> > +                                IFLA_STATS_RTA(NLMSG_DATA(ctx->pending=
)),
> > +                                IFSM_PAYLOAD(ctx->pending),
> > +                                IFLA_STATS_RTA(NLMSG_DATA(n)),
> > +                                IFSM_PAYLOAD(n), 0);
> > +       if (rc) {
> > +               free(merged);
> > +               return rc;
> > +       }
> > +
> > +       free(ctx->pending);
> > +       ctx->pending =3D merged;
> > +       return 0;
> > +}
> > +
> > +static int ipstats_dump_one(struct nlmsghdr *n, void *arg)
> > +{
> > +       struct ipstats_dump_ctx *ctx =3D arg;
> > +       int rc;
> > +
> > +       if (n->nlmsg_len < NLMSG_LENGTH(sizeof(struct if_stats_msg))) {
> > +               fprintf(stderr, "BUG: wrong nlmsg len %d\n", n->nlmsg_l=
en);
> > +               return -EINVAL;
> > +       }
> > +
> > +       if (ctx->pending !=3D NULL) {
> > +               const struct if_stats_msg *pending =3D NLMSG_DATA(ctx->=
pending);
> > +               const struct if_stats_msg *ifsm =3D NLMSG_DATA(n);
> > +
> > +               if (pending->ifindex =3D=3D ifsm->ifindex)
> > +                       return ipstats_dump_merge(ctx, n);
> > +
> > +               rc =3D ipstats_dump_pending(ctx);
> > +               if (rc)
> > +                       return rc;
> > +       }
> > +
> > +       ctx->pending =3D malloc(n->nlmsg_len);
> > +       if (ctx->pending =3D=3D NULL) {
> > +               fprintf(stderr, "Error saving netlink answer: %s\n",
> > +                       strerror(errno));
> > +               return -ENOMEM;
> > +       }
> > +
> > +       memcpy(ctx->pending, n, n->nlmsg_len);
> > +       return 0;
> > +}
> > +
> >  static int ipstats_dump(struct ipstats_stat_enabled *enabled)
> >  {
> > -       int rc =3D 0;
> > +       struct ipstats_dump_ctx ctx =3D {
> > +               .enabled =3D enabled,
> > +       };
> >
> >         if (rtnl_statsdump_req_filter(&rth, PF_UNSPEC, 0,
> >                                       ipstats_req_add_filters,
> > @@ -874,12 +999,13 @@ static int ipstats_dump(struct ipstats_stat_enabl=
ed *enabled)
> >                 return -2;
> >         }
> >
> > -       if (rtnl_dump_filter(&rth, ipstats_dump_one, enabled) < 0) {
> > +       if (rtnl_dump_filter(&rth, ipstats_dump_one, &ctx) < 0) {
> >                 fprintf(stderr, "Dump terminated\n");
> > -               rc =3D -2;
> > +               free(ctx.pending);
> > +               return -2;
> >         }
> >
> > -       return rc;
> > +       return ipstats_dump_pending(&ctx);
> >  }
> >
> >  static int
> >
> > base-commit: ac0b672924c8993a2da2cb9b6f97908967095a97
> > --
> > 2.55.0
> >
