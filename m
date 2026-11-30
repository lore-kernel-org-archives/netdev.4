Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796082681;
	b=wQPAWOtsx5Afm7BFtv4Egb7GN4wj1KUJIHGQbA/tbw6XRDUwXyeLinn9hSPbxhj0HKCO
	 ogt0rk8cxgQnr2H65RYcuOeTXsOjXmRZE3oDcd6+GQt28xOUFSBokefP9LQCKXLUlcMh/
	 RjOvEHsiESp34aVoMs28QsL+wUXwOXJ/CZbuf6Rv1tvbBByLCN5UBArzF6SGfSWB3f35C
	 amG7hpaTygPi0xmPR6YyI3yc/YrQlnINd3wsCZ7pIJs+kZ8t5v508oZS+ONR3EWNUPXXD
	 IGYQCQYPmMs9mX9db1tvBPsgg4U+1M0WAKNRrUb0znJuzSQ8Y9jVVLFyyq/Dd0SZZsQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796082681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=LKWO79Cu6igKtE22MtT95SUVCQYTHKDLx28e3ypSBn0=;
	b=wa1RNGQ1/Wevnz9pE4fOkj/ZOXqAbtCKLS1LfH4qC1fNH4bI9AUf01VqU4Vwl/+kT2y8
	 Wv3A3c6EX1NoMh9hQHeJxdEHJAYEQK93CvHmCZr/Swyt8mLbWGE38+LaFd1H6PhAt/F3D
	 e9e0vqnmg2KKuqr8lvP0dyxIX+cqp7o7mA61sdSbrZ7qX2hjXuaH/1vT3TOPXuiS5EejE
	 ydexgkk0XRlRTqklua9qV7FBUnhegnB28iWMggNTmYlGHA6W2CCt2DgaDBn07KgMuVFwH
	 u5/5ALgDIgW3LFUSEfSp5Tru296wjRVZqhF7Tkc8hA6m7/MqxkIQnDfwpDKYOCuikrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HNlytd8F;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 675EA606A31A
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 23:51:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 675EA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HNlytd8F
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5133831027so1547562566b.2
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 15:51:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796082680; cv=none;
        d=google.com; s=arc-20260327;
        b=NARoR5iUyrX3OKOz2Ap5hwrghiFmXNR2fMYKTkk9PFQyiNqR18TBHPCbTNyICYMbro
         oiehhJoZEvUl7vv8LYUkIG7ER1noiaLbZBRn0EvK6yLXHUW3JF6II5E6pQHWKgCjbTv+
         OhTCp3hwrj0g1gy9itUfAZii7xiwNYU5yNM2HL2brjKpO5y70ShJ7sjdTP1HtVOwzkpy
         qxjNI0ztTJcqR0q9uGnRrMRfmf6EqTBqZYKwm3Xv2C6qhzMwLN1tNvt3n82I1iQR0frT
         MWcOAgTMpsQlFs/AFLpPAjOQhVmrsLQm8gt+klN5jGbfM4pb8VMTuzlJQ5HlFJiXZfGN
         TevA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LKWO79Cu6igKtE22MtT95SUVCQYTHKDLx28e3ypSBn0=;
        fh=vkW7RQ3UbE0dHb9FMx6SLPeEVIObTf+15l37k9WCxQs=;
        b=XNBixfSLscclzqlDWcMTpFIp3E7WjG57AoPy4s34NC5z+Zm5NHCOzGC7BLV9sQMZ1a
         yT4pKHPvXjC0OEAWqo/RQPHmphEAQD2qBaQsfnaVlS/2vKwEsvmpUh0vTbegnteAqpf3
         69IuMQ49M+QHY5ALRRywusycNd+Fp4B688cox/O+57y1rFnD+qbCw/9zBgRA1Ftau6x/
         NuY/HjEJ572BDKdsNd5Kt+gm0+2dKagVVVQnXPOEqjW3M0ujUThdOdwlMTcIpzaVJgDT
         AfVv20b/AeDTPX2aZiWSahQOKTzvX4FmdWvM3P5gF/Y/hhoUnGm885sZvwyPdXBsnbKA
         hPqg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796082680; x=1796687480; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LKWO79Cu6igKtE22MtT95SUVCQYTHKDLx28e3ypSBn0=;
        b=HNlytd8F164SGKEQ94fPiC+ZaCM/mambNbNdYRxbny57QePHlMdv9u0B1jjm/uWvz7
         1keb+h6HnQPsFraX/+aKbXpAFHGWIowHzgvze5RIL2cq88KtbfPLAiKNpnt176MNVDgR
         OFx3OakBeN00ppX4/2hKtJWEntIh0RqKo4Cj83uaHWvEOfP8iOLRr7aqsMQiWG6nxPpf
         HQO0FolIt5pobLylTE4ZELBi+67djmPZYSRcJsAR6AU4flNVrLIymiNJ2RtVrhXHR1Rn
         EQZP92MH1Hex1gCyvkWl/qslyoqluDxHXq9pwFpJbHRr7BnoT6os0q+/mMknOM7tzJC+
         BvGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796082680; x=1796687480;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LKWO79Cu6igKtE22MtT95SUVCQYTHKDLx28e3ypSBn0=;
        b=2YYqqnNFfX76B8zGLefSgxu1S2pHpXxG0iXFc2wi6xCFl1MSICX99Ie6jANVYE1fGP
         JgdX4Ua+BLZFudejBUZ/r6cXKoThVGYfYjkk1YDZk4a8xCy+OOdGsQ0Rhp8oedE1Ld4G
         PnFWyIu0Rw3UzBtKm4GcVXzvCzUFBTb8ktKFJqt9fRvUrIbjR79eEtj2eQaePe/j0A7m
         uEmo26h0yokmBeTglm/HxG7FdLeG9+VuzsdwSVgceW18e7Fepol3dFwlQ/9bEkXrvwi3
         L5w4UzDX1ENrXdBFm+3EhlJV9fGhr47HuUdFfRIuwT71wwtdzf2xfD1qSFHIk6rDcJlw
         d0rQ==
X-Gm-Message-State: APuU4Z/RgBMMx1BzEJDssVEYV+EROlWWecakmbamYEobfJfnsrl3cYq0
	8zXxgSfrvcPxj+j+r2CkEWyBW3O/DDk0UpoeQOeaXhd8lxHdvYuaNMi+ECT+DLB7O1Qz4uY/3Ic
	FuvyyDRCzLx+1qMgWxFcpIg0MbpJlcbw=
X-Gm-Gg: AZFdTZeDfyr5KpWCeoXC4PVLCpJBQ445gCFeAx9/5JwXU9PssGnv89kTz87xV8N8KvX
	jgZiGdB3C6+GSEmWNpt7cSCmR4P16g37P7exG51cLTLzjKFSpIsYnUu9nraq73zwyUHs/JJtZqE
	n+sSIheqMnJ89WTbc4WMgKsGMXSw98pQTaLOKlTpbZDLRDyCwwhssFE8+UFoOd2TjI+OiA1eGio
	sjY7ermxb7eU5ynrc20Jj0dW8TQ6K8f0MuAbYnMUegdbPrH1HXj3uz2yGcIPL9azwAbYOHtyTmM
	RbKvtYe5GwXA5bbvHOJMWKyF2tCKyoJijgdkd4kqcQ6cnL5FtWJFgycn8k0ggxojOziSL7Gl2E0
	0uS1NIewINlecdYDKPkpfeAC3FKtXAcboqXWs15lC7RtZPG5SrPrQjRBXnKvLCvJ2TdNxhhuVNP
	cHPi/TBEnPGDt64X+reS6b2XLc2K/syBC+WowQkDOJhVDWD8hxF0TSMLKSCWwDhbmJwV15LD8ih
	+5foiNnkyQzBtHZ
X-Received: by 2002:a17:906:c114:b0:c51:baf0:f9a with SMTP id
 a640c23a62f3a-c51baf010eemr1345634366b.15.1796082679441; Mon, 30 Nov 2026
 15:51:19 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130231412.1104721-1-stephen@networkplumber.org>
In-Reply-To: <20261130231412.1104721-1-stephen@networkplumber.org>
From: dave seddon <dave.seddon.ca@gmail.com>
Date: Mon, 30 Nov 2026 15:51:08 -0800
X-Gm-Features: Aa3M54oQpMEdNw_l0x3Lrq-x2inn5PQ06BDeOSRx3-l-MJpkao_LFLV67zRKMx4
Message-ID: <CANypexRtHUFQaVhO_9J+cvfQeY8tps+vHbsYNHsGCXLUXBi78Q@mail.gmail.com>
Subject: Re: [PATCH iproute2] ip xfrm: fix buffer overrun in deleteall
To: Stephen Hemminger <stephen@networkplumber.org>
Cc: netdev@vger.kernel.org, dsahern@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks.  Looks good to me.

On Mon, Nov 30, 2026 at 3:14=E2=80=AFPM Stephen Hemminger
<stephen@networkplumber.org> wrote:
>
> Deleteall packs delete requests into a fixed size stack buffer. The
> state side only checks (xb->offset > xb->size), which ignores the
> message about to be written, so a full buffer is overrun by the next
> delete request.
>
> The addattr_l() calls cannot catch this either. They passed xb->size
> as maxlen, but the bound is on nlmsg_len, which is relative to new_n
> at xb->buf + xb->offset, so the check passes however full the buffer.
>
> Pass the space remaining as maxlen and reserve room for the attributes
> up front, so a message that does not fit waits for the next round.
>
> Fixes: 0c7d651b38d6 ("xfrm_{state, policy}: Allow to deleteall polices/st=
ates with marks")
> Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
> ---
>  ip/xfrm_policy.c | 15 +++++++++++----
>  ip/xfrm_state.c  | 19 ++++++++++++-------
>  2 files changed, 23 insertions(+), 11 deletions(-)
>
> diff --git a/ip/xfrm_policy.c b/ip/xfrm_policy.c
> index ba6f9718..8c25cb98 100644
> --- a/ip/xfrm_policy.c
> +++ b/ip/xfrm_policy.c
> @@ -734,6 +734,7 @@ static int xfrm_policy_keep(struct nlmsghdr *n, void =
*arg)
>         __u8 ptype =3D XFRM_POLICY_TYPE_MAIN;
>         struct nlmsghdr *new_n;
>         struct xfrm_userpolicy_id *xpid;
> +       int avail;
>
>         if (n->nlmsg_type !=3D XFRM_MSG_NEWPOLICY) {
>                 fprintf(stderr, "Not a policy: %08x %08x %08x\n",
> @@ -767,7 +768,10 @@ static int xfrm_policy_keep(struct nlmsghdr *n, void=
 *arg)
>         if (xpinfo->dir >=3D XFRM_POLICY_MAX)
>                 return 0;
>
> -       if (xb->offset + NLMSG_LENGTH(sizeof(*xpid)) > xb->size)
> +       /* make sure there is space left in the buffer for whole message =
*/
> +       avail =3D xb->size - xb->offset;
> +       if (NLMSG_LENGTH(sizeof(*xpid)) + RTA_SPACE(sizeof(struct xfrm_ma=
rk)) +
> +           RTA_SPACE(sizeof(__u32)) > avail)
>                 return 0;
>
>         new_n =3D (struct nlmsghdr *)(xb->buf + xb->offset);
> @@ -782,7 +786,7 @@ static int xfrm_policy_keep(struct nlmsghdr *n, void =
*arg)
>         xpid->index =3D xpinfo->index;
>
>         if (tb[XFRMA_MARK]) {
> -               int r =3D addattr_l(new_n, xb->size, XFRMA_MARK,
> +               int r =3D addattr_l(new_n, avail, XFRMA_MARK,
>                                   RTA_DATA(tb[XFRMA_MARK]), RTA_PAYLOAD(t=
b[XFRMA_MARK]));
>                 if (r < 0) {
>                         fprintf(stderr, "%s: XFRMA_MARK failed\n", __func=
__);
> @@ -791,8 +795,11 @@ static int xfrm_policy_keep(struct nlmsghdr *n, void=
 *arg)
>         }
>
>         if (tb[XFRMA_IF_ID]) {
> -               addattr32(new_n, xb->size, XFRMA_IF_ID,
> -                         rta_getattr_u32(tb[XFRMA_IF_ID]));
> +               if (addattr32(new_n, avail, XFRMA_IF_ID,
> +                             rta_getattr_u32(tb[XFRMA_IF_ID]))) {
> +                       fprintf(stderr, "%s: XFRMA_IF_ID failed\n", __fun=
c__);
> +                       exit(1);
> +               }
>         }
>
>         xb->offset +=3D new_n->nlmsg_len;
> diff --git a/ip/xfrm_state.c b/ip/xfrm_state.c
> index cbbdae99..e61d479e 100644
> --- a/ip/xfrm_state.c
> +++ b/ip/xfrm_state.c
> @@ -1159,6 +1159,7 @@ static int xfrm_state_keep(struct nlmsghdr *n, void=
 *arg)
>         struct nlmsghdr *new_n;
>         struct xfrm_usersa_id *xsid;
>         struct rtattr *tb[XFRMA_MAX+1];
> +       int avail;
>
>         if (n->nlmsg_type !=3D XFRM_MSG_NEWSA) {
>                 fprintf(stderr, "Not a state: %08x %08x %08x\n",
> @@ -1179,10 +1180,11 @@ static int xfrm_state_keep(struct nlmsghdr *n, vo=
id *arg)
>             xsinfo->id.proto =3D=3D IPPROTO_IPV6)
>                 return 0;
>
> -       if (xb->offset > xb->size) {
> -               fprintf(stderr, "State buffer overflow\n");
> -               return -1;
> -       }
> +       /* make sure there is space left in the buffer for whole message =
*/
> +       avail =3D xb->size - xb->offset;
> +       if (NLMSG_LENGTH(sizeof(*xsid)) + RTA_SPACE(sizeof(xsid->daddr)) =
+
> +           RTA_SPACE(sizeof(struct xfrm_mark)) > avail)
> +               return 0;
>
>         new_n =3D (struct nlmsghdr *)(xb->buf + xb->offset);
>         new_n->nlmsg_len =3D NLMSG_LENGTH(sizeof(*xsid));
> @@ -1196,13 +1198,16 @@ static int xfrm_state_keep(struct nlmsghdr *n, vo=
id *arg)
>         xsid->spi =3D xsinfo->id.spi;
>         xsid->proto =3D xsinfo->id.proto;
>
> -       addattr_l(new_n, xb->size, XFRMA_SRCADDR, &xsinfo->saddr,
> -                 sizeof(xsid->daddr));
> +       if (addattr_l(new_n, avail, XFRMA_SRCADDR, &xsinfo->saddr,
> +                     sizeof(xsid->daddr))) {
> +               fprintf(stderr, "%s: XFRMA_SRCADDR failed\n", __func__);
> +               exit(1);
> +       }
>
>         parse_rtattr(tb, XFRMA_MAX, XFRMS_RTA(xsinfo), len);
>
>         if (tb[XFRMA_MARK]) {
> -               int r =3D addattr_l(new_n, xb->size, XFRMA_MARK,
> +               int r =3D addattr_l(new_n, avail, XFRMA_MARK,
>                                   RTA_DATA(tb[XFRMA_MARK]), RTA_PAYLOAD(t=
b[XFRMA_MARK]));
>                 if (r < 0) {
>                         fprintf(stderr, "%s: XFRMA_MARK failed\n", __func=
__);
> --
> 2.53.0
>


--=20
Regards,
Dave Seddon
+1 415 857 5102
