Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797109135;
	b=XBLvecHlY5Bh7wT6Ey7ng149ZrvQYgOgP86ETsVCHbR/j8QbXelPtoieGy742uT3EZcR
	 6AYCbimRDXimFCW5rbaEXgetadX5fT3NlKd+hLKLC4Jw2WOiPnonJouvO6pxzejS9Sljt
	 l7pMXlpBv1XFfbFd4jfHmDAN11eHguDiiyZK/AEWyN1hFwYzUuwCDnBvI1LN4gsKTNuJx
	 GF54dYVk66jOvf1hgsg+bU3Vnf4kccwVcN7okwbftPQHzvDYwaacBdgIjK/5i2/Xj7o9n
	 3F57IqLYdWKuWWqixtjFVPhw7y5mUirO4NP5KEzGvxTjO/guAlb0PZluX50oYbWbo8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797109135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=f63Mv8W+4qQLOccjGEi71gmvKlpMjMlQTxjOg/090Ig=;
	b=J3CXMqZh6r84rbGBodEY09xzHbHwxUzNTznWqljEfAFfoLqV4Zn4CCmo1CWWlis14nL+
	 HqTZNQz1mK7MoyHLiGnRbg968MC3kVQE7AcUJwiTcjBQwfk47pZMb7XB4o+Y2FqR9rbWD
	 SMTVRNOcXED8oLizCwlfBBMEqdBnRBcjsQMr6FiyfDfcjHTyfqdjGldVxu8Ybx578BLw1
	 DNFJboiBdnqwb0AF5x7ZRR/BcURwx5ytEFN89nxQmAFEpE3hf/25pXtFuCx5ieVP0YpYP
	 fGNjP1CTLOWfaFkiOQw0Yz5sfW7LcftyGK/cKlIeXNv798lyihow4dJTtaq44/u/eMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wjyum9MM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86084606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 20:58:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86084606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wjyum9MM
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c55ee895fc8so86561066b.0
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 12:58:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797109134; cv=none;
        d=google.com; s=arc-20260327;
        b=LvVSCmPg8XbJKfrL9oLIh/qUutTLZR6/QdnjfuEqVXuFUuzovFtkFDvO2QfKwnos4d
         nAcnqEkY2hjc1oae8y/JBonE3nhNONSZOI1rLZhv7Q98agrWRZYG5/t/ply/sL+DfKQa
         3dL092wE/jGd/ETTV4X9jwuwbtZrOm1tG/db5huo5nV3/odsZ95X8PWBgBjv1X6hPwxU
         b2GLK1sZ/Dgp2b99TDYYgHGeIwwBReZfstWRazjUJhvKfSroDiB3zX9DZGUxngahxfUo
         BZYs9gISmNRjVVIuLIh8ntOcMVl6wXlTQvGM4EmQB/dLpeKXfh4oX2lexXlv8pg4BR0n
         sMXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=f63Mv8W+4qQLOccjGEi71gmvKlpMjMlQTxjOg/090Ig=;
        fh=2O3QdupiuE1yCkPI3qybjyDVU0qxolF8B6HIQ1IzWTg=;
        b=YqQGsLZobLb1Dn5RXZDaOUD4QNxo3ajtPmiodzp+LhlU/TGfRlOFp8QnOlHSro7GkV
         U4O7iP762EQT0kZQlVrJ/dNKSOXOnwmzWS77M/Y0ES63OPtA8lkBgImh27n/RVcqq/g7
         tJ5J1l2hhQ0Tn5N16+l0TEZ0w68wIy0NuuJWsc/edJMML6DiFsrg010R9RvOby12VA/L
         HS5ybeskikZmLLbuti6qGRovOR/fwAH9eoqaUSFya836BJItWIWU71a51K4Ta9Q4K+YC
         REFJqR8fwvIPEfSPfAtuR9wDmBHQ4tQtZdqb+cC9WLFB++gKMk8eHgt9eki9HS/qbiK4
         aTvw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797109134; x=1797713934; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f63Mv8W+4qQLOccjGEi71gmvKlpMjMlQTxjOg/090Ig=;
        b=wjyum9MMatsoSyK2lN+uuEiTcKl+OsZzQz5wCLyLYdb5sANAMSTX61ytv9BChtsy7G
         mAsYQ8wlEKgrUlX2HKhq72LaPdsekniGKae61jMg3/uIKlcKR7febhWy82YXkyJlcBBh
         gTK1VYU1EvkOJwBWokDgDxqS2tR+apyYHYHmVDZamnOb5dMF1CAxp1uUtTkV2FgYy6OG
         Dgt89md/haUcEFaJn59kdIKwZURx/2ank4lX0WPOs0mH6sS77XGUfQw2/pKCJ9j8awAA
         5wDmplfpYUNpLjI9Zawwgo/nWHk5V8FUq2xXGy9oTRpsUf5EuOpXqCsP+GmNc35UqfdA
         fetA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797109134; x=1797713934;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=f63Mv8W+4qQLOccjGEi71gmvKlpMjMlQTxjOg/090Ig=;
        b=P2fk1iHTRbsQOXL5LojxraOBt9SBY9lcpAuHw8M6pYSpsAnM8+O8KP968eJc1pyMzq
         xNbZr9FcA27BIX6PqelwKrXRtu8aSDaZopWJlZNBRsqnDamnTgOS9xzX0sjuRCo3ve46
         KyWraGkLXbmneU2Nll3N0E1g8f13lXulQL/AhjO38iUt41Lk9YIaVNpL57IWjK9nBD1N
         CLliNs1QUAcUXp4uI9Xue0N1T2lDAI4Xb/Q+10ETZ2EThZAH0W5rQT91XNzkPB/yRjFF
         Mcj1E14yerDJSugtVfvfKH1OGunuHXUjpqjhRTM0vAgm1tEeL/yorELZvNwMzdIemui/
         3wOw==
X-Forwarded-Encrypted: i=1; AL+hErEdg7zHQupdLDr9rIw6oRpY3guTvTVuHYpq+gIYiDaLHu0c/DqM4/KhJHPDF8UfLvH1Mbj+M1A=@vger.kernel.org
X-Gm-Message-State: APuU4Z9VrFpR5t9bwh16EFuYeuEZTcC4j3pG6LkJcrMPGfNpnBwhLf+T
	kj5Ver9vfPstu5B9LPjVWwgc8z6XvhwP/mg6Bdv6V8ec1SqzcO8n2uXppM4LlFYc9KTpiozuJNC
	2yMMdRLchz2ruB70/MINSEnlIvPDOooR/Z/y7ckmxww==
X-Gm-Gg: AZFdTZfvIpcNyDIQWzpx/VvRa6yQWx+fEa4idb5mbZ3oFLqgJRe7CLNjo6HNVVsOHlY
	IXmdD+9a0v/lDaKFi8ohILnddfZGa2JQbcyce+MsSk5/noR2a1PHuR8vojUI0YCPQhrh6RCk/hb
	JCUbAiKvRhu3oE7VcItidHvx6UVJDlAy48NjZS/Z4ModvesBvKBrlBEweX31ZCWyi7+u9ZW4cTY
	O/QV48XhNRADRcoexC2ujGCth8Ng8RsX2lacg64/U2qX5FeIpIY2RHWlacN3P3CLP5tCxhzZymf
	wCN5RyQp3lArTTv9mZcpUNOwHC7xMENwkC1kyiV8x608tkDz+2ST1S/TBoYFw/6+GGgGYYFRUgl
	mxzgJYp7yoDwjtQemaFIQqHHDamHDXKr/rNPWoH+ELAR+xlKslJO4EaFO/rVLjKltYssjBE6IUA
	IxGqZQOsA1fZQOL/6vN5uQ/72mG8QMZb4Zs2tELmK2o4fW8Xa2as/cd822M+2RDVEFYEiTFMN+3
	SYzG0PJ/4fBSPzIODKP/9FarEpMTdyu5AnEP5pP
X-Received: by 2002:a17:907:96a1:b0:c49:c76f:dad4 with SMTP id
 a640c23a62f3a-c55f3969279mr121923966b.31.1797109133644; Sat, 12 Dec 2026
 12:58:53 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209120952.64730-1-dennylin0707@gmail.com>
In-Reply-To: <20261209120952.64730-1-dennylin0707@gmail.com>
From: Dmitry Safonov <0x7f454c46@gmail.com>
Date: Sat, 12 Dec 2026 20:58:42 +0000
X-Gm-Features: Aa3M54peNo64HoSUGvJo9TGa1AAvxfc-UVEkUH1bnbxwCSAdEB2h823Yrbe1DCc
Message-ID: <CAJwJo6bkACpi5k2=v1id3EgVtYpONUw66fi7P7=d0=OG_9wn2Q@mail.gmail.com>
Subject: Re: [PATCH net-next] net: apply the time namespace offset to SCM_TXTIME
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: Eric Dumazet <edumazet@kernel.org>, Kuniyuki Iwashima <kuniyu@google.com>, 
	Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Simon Horman <horms@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Andrei Vagin <avagin@openvz.org>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 9 Dec 2026 at 12:10, Hungyu Lin <dennylin0707@gmail.com> wrote:
>
> With SO_TXTIME on CLOCK_MONOTONIC, the SCM_TXTIME value is an absolute
> transmit time that sch_fq compares with ktime_get_ns(). A sender in a
> time namespace reads CLOCK_MONOTONIC with the namespace offset added, so
> the time it computes is off by that offset. With a positive offset the
> packet is held back by the offset, or dropped when that puts it beyond
> the fq horizon (10 seconds by default).
>
> For example, in a time namespace with a monotonic offset of 3 seconds,
> a UDP packet sent with a transmit time of now + 200ms through fq leaves
> after 3.2 seconds. With an offset of 100 seconds it is dropped and
> counted in horizon_drops.
>
> clock_nanosleep(), timer_settime(), timerfd_settime(), futexes and
> io_uring convert absolute CLOCK_MONOTONIC times with
> timens_ktime_to_host(). Do the same for SCM_TXTIME. A time before the
> offset becomes 0 there and is then raised to the existing minimum of 1,
> so it is sent without delay like any other time in the past.
>
> Fixes: 5a590f35add9 ("posix-clocks: Wire up clock_gettime() with timens offsets")
> Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>

Looks sensible to me,
Reviewed-by: Dmitry Safonov <0x7f454c46@gmail.com>

Worth adding a selftest to tools/testing/selftests/timens/ maybe?

> ---
>  net/core/sock.c | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/net/core/sock.c b/net/core/sock.c
> index aa2fc17b78ef..3dbb240db536 100644
> --- a/net/core/sock.c
> +++ b/net/core/sock.c
> @@ -111,6 +111,7 @@
>  #include <linux/init.h>
>  #include <linux/highmem.h>
>  #include <linux/user_namespace.h>
> +#include <linux/time_namespace.h>
>  #include <linux/static_key.h>
>  #include <linux/memcontrol.h>
>  #include <linux/prefetch.h>
> @@ -3147,6 +3148,7 @@ int __sock_cmsg_send(struct sock *sk, struct cmsghdr *cmsg,
>
>                 switch (sk->sk_clockid) {
>                 case CLOCK_MONOTONIC:
> +                       txtime = timens_ktime_to_host(CLOCK_MONOTONIC, txtime);
>                         tmin = 1;
>                         break;
>                 case CLOCK_REALTIME:
> --
> 2.43.0
>

Thanks,
             Dmitry
