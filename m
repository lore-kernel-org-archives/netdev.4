Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796263008;
	b=ctBa7SBcxam2qnz/BqUZR7TVcm+5OWRuXbOLkfpMKrd43Lja2+lgMKj22chr6rUA4ija
	 u0fzoFfb04ThegIEHGtZ/R7kT3TFgEieeEima/uxQSSwyhn7+PrBUrmxXrfG9efQQT1XA
	 ySov5hNFCJi1Fw0EN5UJxaQmYKnQgXgXgxb42gfd6lCdIGvaD1K4bptHJgXp6icixjVf4
	 cFiXiIGKS2DUqWV2ZPMiM7zTqHaEDyz0OPcomGhArMhLV+LHE064WvhKGqCV4sHHqzJej
	 1pF6WJgI2BgS+m77YUhqSbHv21rY6PdnDPa2V/XmvbAKmg5yvwB7YnSabPuR7CeCV7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263008;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FdUCsaMi9plm1TexoU2CYZMsFPbCoGV27z6j2rXr66g=;
	b=LLLgYiWAG1qrrmBvrOgNPN/P2S+rs8VkWHRzAk5FOrBZPiodLsnxakeQKiUYGVfIhG96
	 NMnt0VbLajqrRicm2/QFnMeEKufTtApCgXzdXW8kVi5dWv+SZEhZE2mivcKN4XTN94nXC
	 80qUau4U47w1EN9bakjtbDj47zl12NTS/comozMuJX+uEGvJsRbWBijMUauyEXYFnUwTn
	 x6RHQqWkABs8MSsSPmXvg9tZyOQPqq+MfZIJ3u4VkF9QCSBlx4s2HK+cLAefclAuDKXc3
	 VBWKHgMrOscCG/FC50vwD0bex+A9LG1d93DTCn8jHJChhJzxFURUa2j1p5RE8NvAKIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ko7aXyZf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9747606A322
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 01:56:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9747606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ko7aXyZf
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so106315985e9.3
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 17:56:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796263006; cv=none;
        d=google.com; s=arc-20260327;
        b=Np1mvle2hm7I8dbVJchmBHTcP2Uu+WJCuZxJ1IYbZ1w3flbFYl2v2IoIqhf8JH1D9V
         bMRQF7SjJ1+AK3jNaD1IfuBpqoMwsu+Uz/JXdnveAn4efwd4LIJjBRXwhQhNJDrtn0w9
         6wzICPC1uZCb8seM6MNoFL9jHSszcL1uAvpAObM9HsZnfXH5s8vswiewafG43lgHiSJq
         GFhEykEPq1BLdPWTcqL6uKMuG6NtwarstPW8qxWoOfERIto4er/Oo+2k14B746FNfPHc
         RscyB+5sNdx8NQi2aQnxljiRqE4yAfm9s/tjc8JXMtN7mWt8RP3Wb/wZWbdEHzmpdvbT
         3lGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FdUCsaMi9plm1TexoU2CYZMsFPbCoGV27z6j2rXr66g=;
        fh=QFRXiVrTgdQm5LDiuZDNc5LvsllHIsRkh0NFP6pj0+I=;
        b=pqSA6Dhoj/ZkOLA6LWfI9Wawbs63l/hiikRa/1Sg9F5ufOcIZGEqkqd0GuLxwa6iMQ
         UuZM35z3IAthLPIUD7Ij3ipQBT04hfOHTHR+3J9VkKSWqaDfKEZmtIM2Dfipa+fLVdiO
         zkVQCxRjmvuPaRyTa5j3wlcsnZ4V3cbToQOvNvk4tH1yX0wAr6qoOkXrY6dwVkoAK+9/
         4JJ3ZgBgoDvK79SM+OEsaO7dmb6IeJ9mu1W0YC9OhceWTrMQVqRiJdtgr0//hUEZezka
         HEkoLw4eR+pMO/HuEugZbmVKA1MPN16qeqLQb3LQJpBFVu42IqQuVvTlaMq/tTROPWDx
         vqng==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796263006; x=1796867806; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FdUCsaMi9plm1TexoU2CYZMsFPbCoGV27z6j2rXr66g=;
        b=ko7aXyZfo0EBGiLB30Iw8EmaFx7+3s0n3wM0BqUInR5PWJKRRFl4UT66GXznxfNmCs
         OUoXt6aH5FzvHG4hsdPi2DZjXJEM+dQHleHyEarfC609a+PJzXbeDoenrjRLgE5Hq8RJ
         cTuEHJ8RWyQ5NLJQKlPYL9QzDFGPdhITvKfgZ/R+tgANWFWODiPtCjrmpYEXayzwHEFl
         QnMyct38X8xahjb4NWHR0r9TBu5ldg3GghHDdWp0KlFE/Yvh1WUaZ00CugYbqMbd5nIQ
         c9Qjg1aj/5o8kLWT5BV0xplLi6R5PZUrrZ4dkAItujb62YuHwiG56ZehnGhboJgVscC9
         CHNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796263006; x=1796867806;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FdUCsaMi9plm1TexoU2CYZMsFPbCoGV27z6j2rXr66g=;
        b=oTqq+xgZQOiowZtMl+Du+54ohG60Ji5EF0ZD0xEB6vmjiO3LspCP44sXPJysJhibwD
         OA/DWCM6HO1Ceq+galN4xff4sxxwiq37ozx0oo7nOnqR+i5mUeu2uvyE9F3pK8A3oJaG
         ub+fX18Rh8PngbzUwIbntubm85Km+Uu6gnDEaddHkj5k0Bl2DkSFGvMctNOdF3MSmGxx
         XIpd1Mc2qGt1VC/U22m0PmutiwwXTVIKRO4k06g8HVmTEcV1GHSIyYTrpWDnO5RX4Jfc
         Cxg2pwMli/F1Hh68adO5gkdy0KJaT8xgPBFtb0fYZepiWEJUx4feklGNGhXtMvIGiHoC
         qM7g==
X-Forwarded-Encrypted: i=1; AL+hErHfVbA62TQQXckMaBPuUcQRkAJ93Mptd9tAEzKSy0YQJ5NwOfIynBirH6Q9s4+0NB962klQp0U=@vger.kernel.org
X-Gm-Message-State: APuU4Z/mclEJSeLITiIQyROV/sPsw1EtAzkDZltHYydUn+k/vFw0ObHB
	AAJZoHw1vcgHM1QS6mTpWTSUNSuLhT3zjoThP9nJNSgOuLByxezLaiQ58OUoTeoDJxA2kO+5vD8
	3tkSzQCQWIvqpMiAEBA42yXIHkF0G/d5eF0E219Eu
X-Gm-Gg: AZFdTZc+tM3n3gOfz3gYsdtCMCYa7DITr2FdO1d0q9ckAw7N78YM6VLC4GaL5FD/x6g
	wJuiEYhxOGOB2Ubx+jNoBotH3vin73G3OMuJpqw3zXmNpRKX5QSLK1gEu5cQJdVhKy9+hbXt9Ya
	ANjqGVjRKBbwCEc9Z4D4gSXsVogLyYsFCaxMo8vvbzpbSaiccnTI68gts+ISWiC8DXepOL5PDNg
	1wMdleF/lVcCmKIbJo3NsEY3M9PRWo9HcJZuao9+Ov8mBD38eyo3xqW7GfOZp6IlZk7bSpCH9UD
	F1/QTT8h0aoqwsn86T6wLdMV+/HaGMtFXpwmBZq0GQ5a6nriD5QZYKo+OgsPJNiizS+gOwhPZGo
	TqXGvERqgT8Le/WFYgMRhyz1d24SJW5DpDDJ+MLsW4sP5QkLmD6knwCu49SvD24j1kuHmXlsH/D
	lbHXbFu9XD3txrIw==
X-Received: by 2002:a05:600c:8888:b0:4bb:aa4f:c022 with SMTP id
 5b1f17b1804b1-4bbaa4fc136mr377466805e9.2.1796263005612; Wed, 02 Dec 2026
 17:56:45 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201104011.2286047-1-kuniyu@google.com> <CAK6E8=dZbWL9cQMcarZpbz4syjuz89PMH6vgGyRXdskTMe8Ggw@mail.gmail.com>
 <CAAVpQUDsQ=fxf_vMWsvNk3z16CMMgi6VLdJrQLPkfc5hzhgVeg@mail.gmail.com>
In-Reply-To: <CAAVpQUDsQ=fxf_vMWsvNk3z16CMMgi6VLdJrQLPkfc5hzhgVeg@mail.gmail.com>
From: Yuchung Cheng <ycheng@google.com>
Date: Wed, 2 Dec 2026 17:56:09 -0800
X-Gm-Features: Aa3M54oIIP4fOl1D1cfsF_6RzQtKU64PCuCdfxhKxzBd9VfoeDTQ0zPRtflSEbg
Message-ID: <CAK6E8=csdwWaZ0AxVoEB7HjARqBn83bP8VamuNfyHf2cnx=w=w@mail.gmail.com>
Subject: Re: [PATCH v1 net] tcp: Skip active TFO blackhole detection for
 passive sockets.
To: Kuniyuki Iwashima <kuniyu@google.com>
Cc: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Kuniyuki Iwashima <kuni1840@gmail.com>, netdev <netdev@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Ah yes, good catch! Reviewed-by: Yuchung Cheng ycheng@google.com


On Wed, Dec 2, 2026 at 5:26=E2=80=AFPM Kuniyuki Iwashima <kuniyu@google.com=
> wrote:
>
> On Tue, Dec 1, 2026 at 9:29=E2=80=AFAM Yuchung Cheng <ycheng@google.com> =
wrote:
> >
> > On Tue, Dec 1, 2026 at 2:40=E2=80=AFAM Kuniyuki Iwashima <kuniyu@google=
.com> wrote:
> > >
> > > tcp_fastopen_active_detect_blackhole() checks tp->syn_fastopen,
> > > tp->syn_data, and tp->syn_data_acked to pause active Fast Open
> > > globally when an outbound TFO connection hits consecutive timeouts.
> > >
> > > However, tcp_fastopen_add_skb() also sets tp->syn_data_acked
> > > to 1 on passive child sockets when accepting data in SYN.
> > >
> > > When such a passive socket later hits consecutive RTOs,
> > > tcp_fastopen_active_detect_blackhole() misidentifies it as an
> > > active client socket and calls tcp_fastopen_active_disable(),
> > > disabling active TFO for the entire netns.
> > >
> > > This can be reproduced with the script below:
> > >
> > >     0 `sysctl -q net.ipv4.tcp_fastopen=3D0x203 \
> > >        net.ipv4.tcp_fastopen_blackhole_timeout_sec=3D3600 \
> > >        net.ipv4.tcp_early_retrans=3D0`
> > >    +0 socket(..., SOCK_STREAM|SOCK_NONBLOCK, IPPROTO_TCP) =3D 3
> > >    +0 setsockopt(3, SOL_SOCKET, SO_REUSEADDR, [1], 4) =3D 0
> > >    +0 bind(3, ..., ...) =3D 0
> > >    +0 listen(3, 1) =3D 0
> > >    +0 setsockopt(3, SOL_TCP, TCP_FASTOPEN, [1], 4) =3D 0
> > >    +0 < S 0:1000(1000) win 32792 <mss 1460,sackOK,nop,nop>
> > >    +0 > S. 0:0(0) ack 1001 <...>
> > >    +0 accept(3, ..., ...) =3D 4
> > >    +0 %{ assert (tcpi_options & TCPI_OPT_SYN_DATA) !=3D 0, tcpi_optio=
ns }%
> > >    +0 read(4, ..., 1024) =3D 1000
> > >    +0 < . 1001:1001(0) ack 1 win 5840
> > >    +0 write(4, ..., 1000) =3D 1000
> > >    +0 > P. 1:1001(1000) ack 1001
> > >   +.2 > P. 1:1001(1000) ack 1001
> > >   +.4 > P. 1:1001(1000) ack 1001
> > >   +.8 > P. 1:1001(1000) ack 1001
> > >    +0 `nstat -z -a TcpExtTCPFastOpenBlackhole TcpExtTCPFastOpenActive=
Fail \
> > >        | grep -E "TcpExtTCPFastOpen(Blackhole|ActiveFail)\s+1"`
> > >
> > > Without the fix, the last nstat shows these incremented by
> > > a passive TFO sk:
> > >
> > >   TcpExtTCPFastOpenActiveFail     1                  0.0
> > >   TcpExtTCPFastOpenBlackhole      1                  0.0
> > >
> > > Let's skip passive TFO sk in tcp_fastopen_active_detect_blackhole().
> > >
> > > Note that tcp_rcv_fastopen_synack() sets tp->syn_data_acked to
> > > tp->syn_data so there is no path where only tp->syn_data_acked
> > > is set to 1 on the active side.
> > >
> > > We could check tp->syn_fastopen_child and return early but removing
> > > tp->syn_data_acked check is stable-friendly.
> > >
> > > Fixes: 7268586baa53 ("tcp: pause Fast Open globally after third conse=
cutive timeout")
> > > Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
> > Signed-off-by: Yuchung Cheng <ycheng@google.com>
> >
> > Great catch!
>
> Thanks Yuchung, I think s/Signed-off-by/Reviewed-by/ ? :)

Reviewed-by: Yuchung Cheng <ycheng@google.com>
>
>
> >
> > > ---
> > > Found by LLM with packetdrill
> > > ---
> > >  net/ipv4/tcp_fastopen.c | 2 +-
> > >  1 file changed, 1 insertion(+), 1 deletion(-)
> > >
> > > diff --git a/net/ipv4/tcp_fastopen.c b/net/ipv4/tcp_fastopen.c
> > > index 7f7eb3cc1c04..61e57f21e4e4 100644
> > > --- a/net/ipv4/tcp_fastopen.c
> > > +++ b/net/ipv4/tcp_fastopen.c
> > > @@ -685,7 +685,7 @@ void tcp_fastopen_active_detect_blackhole(struct =
sock *sk, bool expired)
> > >          * Fast Open globally after hitting the third consecutive tim=
eout or
> > >          * exceeding the configured timeout limit.
> > >          */
> > > -       if ((tp->syn_fastopen || tp->syn_data || tp->syn_data_acked) =
&&
> > > +       if ((tp->syn_fastopen || tp->syn_data) &&
> > >             (timeouts =3D=3D 2 || (timeouts < 2 && expired))) {
> > >                 tcp_fastopen_active_disable(sk);
> > >                 NET_INC_STATS(sock_net(sk), LINUX_MIB_TCPFASTOPENACTI=
VEFAIL);
> > > --
> > > 2.56.1.839.g22a8290db9-goog
> > >
