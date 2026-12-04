Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796387614;
	b=qkzGNflHldCaOHm387IQcnYdkTRhZKwt5wpSLeem566ybtTP0yfR9XVEEjZi/SeAUnFv
	 t67AFSGMpdJVtC1UbK7N/cKwMR+9x8MFcGiYND1jZAn/Tpfek7eEESRiL2I3vgar3Vlgb
	 I9FJH0y/e4OeI/7LzEJf8phZitXt4QEBy1WEUbXadQCSlVxxBZ5+6Zg2bF53zc4RnNqTo
	 XXT4KcJGsjLyc3UF6aXIhJDDp7d4RdjF5gARbrQPmG991cNY6OumI2i+k+lTTX7PzMmbS
	 I7QiJbNcRd18dRrP8HNQdXAGHAUPwGEzNJfVnvx3R4dSXW+biOfWJhGdSQCqcAy0NDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=QznVN1yjdoTO7BevrYWhq3w+jwQNjhdUAMI6r4s3iqQ=;
	b=5ECQE6XaB0/+fbD0mWcnGTSkO2W2tTmQi58HMpApTcga00FqmV5M5rq8dpQ5+wY4t2SZ
	 c06KycsGFoANTAUzi5kv2RK63Yx2RBrluHzEcfUdK5CziYuqnWEB94RLHjs/rb92ez4rz
	 oKZWL+obi28pi6fTBd2jAuKErlZjl33UcSVeQRr8pwCUhFjwx25+Qr+7Ws5B5hwXPb+/W
	 MN7QZ42ot1ATRL5NwWx6wH91fN1QyrrtvmgEfOSZuUUrUOflqJzQA2OuHwlJxBAbVHAhK
	 b31/RAc5z8ALs0yPSChM1l2g2MDJlpLtIT8EDDIKZq+7Nbta/pRl4p+M9JDVUTzBdJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BkUVC148;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4BDA606A32C
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 12:33:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4BDA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BkUVC148
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386d1859e1cso881374eec.0
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 04:33:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796387613; cv=none;
        d=google.com; s=arc-20260327;
        b=k4xAvXTHeWO64Vwe+CrGk1Z4oj+x2/SsE8bDfhoUZKJkhxCSbVO89omu6qZZVkawVM
         asw9nNteevHuQm/Q127Q0Dz7kBK7wEtTokL7V87UOYDhHRG9VClpkMwmfrNTYw868toT
         9L2CAjGraqhZxL5CZfZX3b46/8cTP38oxryegqJT5HipCMmf8pJVKvoRAVz52g3+oFlR
         xz36uKZWuR/LuQUMFMxZxJJuTkhnyjOA0SaW5VpMiJg0FUIo0e9ziMVx+i2h35fGafDJ
         Itz4HLmHH3zI+yu6wS50ahLJGtL/y9p3eK1Z93aBn7fTDJCV/wUqZGS0uRKLKJuqd8fc
         2Ftg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QznVN1yjdoTO7BevrYWhq3w+jwQNjhdUAMI6r4s3iqQ=;
        fh=HQRw5WNkJew4SFLMRZmDsIEMhDg0x4RrHzoZ2ucepgk=;
        b=TQE24WmFgdySWy8OyW7Yl2rIBFfr1iwDzZU0EZ+H6G8vIps54aRYZ/K1W1fR/cD/nl
         hPsIVaBiGxhWNKRtzWcdHulz9FKXYVzKNqpmRR4yXMLGHcXLstIwTYl8gLJTsYqNavtp
         /p8UEO3Q8vPsfmZlsWUC3YgXy3OFCQejdr9Hj2mPRMTS5dQ/e/6MBbfq/WnTAmlLNR4E
         WlVUDRx8pjD/x/eyii3+PIulZwDQQSHkEc/iuCRYwHwPitBDBn9pBXLZKRVT+LDP+Y4G
         uyzJbuuN/xflFDNnOIOj9x467uZUdyE37DA24crNpr+evsEkTEDA9zjLXa1sUp+JlexV
         a/bA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796387613; x=1796992413; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QznVN1yjdoTO7BevrYWhq3w+jwQNjhdUAMI6r4s3iqQ=;
        b=BkUVC148rz0v0WPiJihAkSb4zDMw29h7TLqAj7vzgtfDfABHOBRi8+OyP0RjIRP/gy
         BqDlyLdKe/HrH75GUWlDMcXTBmKfcnjz0grPRaPx59xmLkaLy054nxiccdOBTfR9T3qQ
         hlAXaWLi0iBBphmYCHJuNpVyGendnznAtRC+nstypzlCfyb4d/0D402GDhOot7w4iyV2
         KeVYMNiABMdmZCQnnWG3OsVCy/reZt4cCndnycYyV2xNqEX3/Tj1CivcXgZZ3haaXGaj
         hUALJx25KVlj+ynCw5QxCOzsSGdJZmR0UD8swNxrgbRqSMizDfPoLg1ueodcb1jFMTJC
         wXXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796387613; x=1796992413;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QznVN1yjdoTO7BevrYWhq3w+jwQNjhdUAMI6r4s3iqQ=;
        b=ioYcHHZop1BeAKeNzY2NO0uUQ3Imr/3nRRlSshcqEHgnWTCtJE5msBOaGgbR7m4Jo9
         5xCK6AWLfaCU+gFCOSFwYCQW8ABLHtxV8ZhzzgS0rRZJHy1SITxj4O0h/escOQglrrgi
         SEaw5SXMYoSRWvfkW3g8aFEFzKZDEYcab2jNbcr/EJVLZCZjB9bMNV9iWDsCQnMm7QFv
         +GuMRuF4XoZakzUHTsNMIZirETRpOtOmtk8HUH6Bv1g6zD8R60zcVtf+zgptqwkQVICj
         hSqN/ZU4DDIxKQ2g1r3SQF8fMibiNAHwTYtITHhnkiKTlOANKSuZM5O0WCKPyvzUFEV9
         BmuA==
X-Forwarded-Encrypted: i=1; AL+hErHqLn/AYmoy8KR3Nc13gyss1cicRx5YAOwc7krcO611BrpVZfuk/wbky/iXy7KQr4ME8mmCZwc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/iEhlEhuBQoFEUbJmUYif/Z6AIDR99HCr6OWgjczfaxez3nVrD
	F42nb61tJ5EDssz8e6T1mxMs2AP7plHEWbw2VoVuUzsJ+vZpSKo+G3yfs+lVEcOaeRT5qPQWfUU
	QSyHV4fPNV7Myi9j49T/pljv+SMhahG0kwl4HITn0
X-Gm-Gg: AZFdTZdt+Ds+w90/PB9G7cYCbcePl28bHJxAv7U/deQFDlT3IRb+6yyai30xkJUt8kq
	4+0XexfoBg59XuNgOD/2CMiN63Sek3Povi0ynnz+jm6TYslRWamurNi4GtIWYSpdkw2Y58HJiho
	Ya8pYMm/aOGtEVrifNfMXDOTxy00zFTuJyQncx8szrxEQ9kD7KQUxt7bO/AzoDXUJX2RiwaUpxz
	J9W/Okmj97b1QOf4yXxGCnzAfccoRmd8MkQ2N0/udVuxEW0Yl4awd2aZl9kAqnmt0VTAAQ/VnHr
	IAD2oNR1XxExytugpPKPOtHvZmi9c22fie3eC9VgDQ/+T8rKA7cNlqTYnhe+bGLU71j+89LCVkF
	Hp29doyaj7gy8qPUwoet1iD1PfBSszyofA50RKITbw85LkhCD6cP4QyLjNCgTtINtzlOO/sn22p
	4yZsFSbXLq3xFA9z3NZS7AYcpTynyzRAk5tLeS0IZcZRgqOAd4n/2T0aOKqOgo1Wi9dKhF0w==
X-Received: by 2002:a05:7301:4d02:b0:36c:a3ae:936e with SMTP id
 5a478bee46e88-38742cf7cfdmr4797162eec.5.1796387611627; Fri, 04 Dec 2026
 04:33:31 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204085551.1518105-1-kuniyu@google.com> <20261204085551.1518105-4-kuniyu@google.com>
 <20261204103413.42cea795@pumpkin>
In-Reply-To: <20261204103413.42cea795@pumpkin>
From: Kuniyuki Iwashima <kuniyu@google.com>
Date: Fri, 4 Dec 2026 04:33:20 -0800
X-Gm-Features: Aa3M54pN0k7hYdn9eC5gO2IMej-tqOnFfJ1kDvqFDLfZhTcPfI8bwS8PpSlpgVQ
Message-ID: <CAAVpQUBqtzQ=_BKyvoNS0zyCWx2iSGEi0smcmu_1UcnpAXQonw@mail.gmail.com>
Subject: Re: [PATCH v1 net-next 03/10] tcp: Move struct tcp_plb_state to
 struct tcp_sock.
To: David Laight <david.laight.linux@gmail.com>
Cc: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Yuchung Cheng <ycheng@google.com>, 
	Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 2:34=E2=80=AFAM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Fri,  4 Dec 2026 17:54:33 +0900
> Kuniyuki Iwashima <kuniyu@google.com> wrote:
>
> > Currently, PLB is only used by DCTCP, but we will generalise
> > it for other CCs.
> >
> > struct tcp_plb_state is 5 bytes and moving it to tcp_sock
> > creates a hole after the struct without __packed.
> >
> > Let's inline consec_cong_rounds and pause_until to tcp_sock.
> >
> > plb_consec_cong_rounds uses 8 bits because compilers had to
> > generate inefficient RMW for consec_cong_rounds:5 to preserve
> > unused:3.
> >
> > Note that dctcp_init() no longer clears plb_pause_until so that
> > an active RTO pause is preserved across handshake SYN RTOs and
> > CC changes.  tcp_disconnect() clears both fields.
> >
> > Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
> > ---
> >  .../networking/net_cachelines/tcp_sock.rst    |  2 +
> >  include/linux/tcp.h                           |  4 ++
> >  include/net/tcp.h                             | 20 ++--------
> >  net/ipv4/tcp.c                                |  2 +
> >  net/ipv4/tcp_dctcp.c                          | 18 ++++-----
> >  net/ipv4/tcp_plb.c                            | 40 ++++++++++---------
> >  6 files changed, 39 insertions(+), 47 deletions(-)
> >
> > diff --git a/Documentation/networking/net_cachelines/tcp_sock.rst b/Doc=
umentation/networking/net_cachelines/tcp_sock.rst
> > index 78f74eb76990..6eb058478665 100644
> > --- a/Documentation/networking/net_cachelines/tcp_sock.rst
> > +++ b/Documentation/networking/net_cachelines/tcp_sock.rst
> > @@ -158,6 +158,8 @@ u32                           bpf_tcp_ops_flags    =
   read_mostly         read_m
> >  u8                            bpf_sock_ops_cb_flags
> >  u8:1                          bpf_chg_cc_inprogress
> >  u16                           timeout_rehash
> > +u8                            plb_consec_cong_rounds
> > +u32                           plb_pause_until
> >  u32                           rcv_ooopack
> >  u32                           rcv_rtt_last_tsecr
> >  struct                        rcv_rtt_est                             =
    read_write          tcp_rcv_space_adjust,tcp_rcv_established
> > diff --git a/include/linux/tcp.h b/include/linux/tcp.h
> > index 3d6eb6c8681d..3f275ac8e512 100644
> > --- a/include/linux/tcp.h
> > +++ b/include/linux/tcp.h
> > @@ -506,6 +506,10 @@ struct tcp_sock {
> >
> >       u16 timeout_rehash;     /* Timeout-triggered rehash attempts */
> >
> > +     /* State for PLB (Protective Load Balancing) for a single TCP con=
nection. */
> > +     u8      plb_consec_cong_rounds; /* consecutive congested rounds *=
/
> > +     u32     plb_pause_until; /* jiffies32 when PLB can resume rerouti=
ng */
> > +
>
> There are probably better places to put those fields to avoid the 3 byte =
pad.
> Possibly reorder the fields so that plb_consec_cong_rounds can share a by=
te
> with bpf_chg_cc_inprogress?

The hole is used by a later patch.

Thanks.


>
> David
>
> >       u32 rcv_ooopack; /* Received out-of-order packets, for tcpinfo */
> >
> >  /* TCP-specific MTU probe information. */
> > diff --git a/include/net/tcp.h b/include/net/tcp.h
> > index 68a60268d19d..bcff640c16a1 100644
> > --- a/include/net/tcp.h
> > +++ b/include/net/tcp.h
> > @@ -2735,23 +2735,9 @@ extern void tcp_rack_reo_timeout(struct sock *sk=
);
> >   */
> >  #define TCP_PLB_SCALE 8
> >
> > -/* State for PLB (Protective Load Balancing) for a single TCP connecti=
on. */
> > -struct tcp_plb_state {
> > -     u8      consec_cong_rounds:5, /* consecutive congested rounds */
> > -             unused:3;
> > -     u32     pause_until; /* jiffies32 when PLB can resume rerouting *=
/
> > -};
> > -
> > -static inline void tcp_plb_init(const struct sock *sk,
> > -                             struct tcp_plb_state *plb)
> > -{
> > -     plb->consec_cong_rounds =3D 0;
> > -     plb->pause_until =3D 0;
> > -}
> > -void tcp_plb_update_state(const struct sock *sk, struct tcp_plb_state =
*plb,
> > -                       const int cong_ratio);
> > -void tcp_plb_check_rehash(struct sock *sk, struct tcp_plb_state *plb);
> > -void tcp_plb_update_state_upon_rto(struct sock *sk, struct tcp_plb_sta=
te *plb);
> > +void tcp_plb_update_state(struct sock *sk, const int cong_ratio);
> > +void tcp_plb_check_rehash(struct sock *sk);
> > +void tcp_plb_update_state_upon_rto(struct sock *sk);
> >
> >  static inline void tcp_warn_once(const struct sock *sk, bool cond, con=
st char *str)
> >  {
> > diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
> > index 58767b3b1b9a..002eaca58c46 100644
> > --- a/net/ipv4/tcp.c
> > +++ b/net/ipv4/tcp.c
> > @@ -3488,6 +3488,8 @@ int tcp_disconnect(struct sock *sk, int flags)
> >       tp->tlp_high_seq =3D 0;
> >       tp->last_oow_ack_time =3D 0;
> >       tp->plb_rehash =3D 0;
> > +     tp->plb_consec_cong_rounds =3D 0;
> > +     tp->plb_pause_until =3D 0;
> >       /* There's a bubble in the pipe until at least the first ACK. */
> >       tp->app_limited =3D ~0U;
> >       tp->rate_app_limited =3D 1;
> > diff --git a/net/ipv4/tcp_dctcp.c b/net/ipv4/tcp_dctcp.c
> > index 5b457f68a581..bc3724d1da90 100644
> > --- a/net/ipv4/tcp_dctcp.c
> > +++ b/net/ipv4/tcp_dctcp.c
> > @@ -54,7 +54,6 @@ struct dctcp {
> >       u32 next_seq;
> >       u32 ce_state;
> >       u32 loss_cwnd;
> > -     struct tcp_plb_state plb;
> >  };
> >
> >  static unsigned int dctcp_shift_g __read_mostly =3D 4; /* g =3D 1/2^4 =
*/
> > @@ -88,7 +87,7 @@ static void dctcp_reset(const struct tcp_sock *tp, st=
ruct dctcp *ca)
> >
> >  __bpf_kfunc static void dctcp_init(struct sock *sk)
> >  {
> > -     const struct tcp_sock *tp =3D tcp_sk(sk);
> > +     struct tcp_sock *tp =3D tcp_sk(sk);
> >
> >       if (tcp_ecn_mode_any(tp) ||
> >           (sk->sk_state =3D=3D TCP_LISTEN ||
> > @@ -103,8 +102,7 @@ __bpf_kfunc static void dctcp_init(struct sock *sk)
> >               ca->ce_state =3D 0;
> >
> >               dctcp_reset(tp, ca);
> > -             tcp_plb_init(sk, &ca->plb);
> > -
> > +             tp->plb_consec_cong_rounds =3D 0;
> >               return;
> >       }
> >
> > @@ -126,8 +124,8 @@ __bpf_kfunc static u32 dctcp_ssthresh(struct sock *=
sk)
> >
> >  __bpf_kfunc static void dctcp_update_alpha(struct sock *sk, u32 flags)
> >  {
> > -     const struct tcp_sock *tp =3D tcp_sk(sk);
> >       struct dctcp *ca =3D inet_csk_ca(sk);
> > +     struct tcp_sock *tp =3D tcp_sk(sk);
> >
> >       /* Expired RTT */
> >       if (!before(tp->snd_una, ca->next_seq)) {
> > @@ -145,8 +143,8 @@ __bpf_kfunc static void dctcp_update_alpha(struct s=
ock *sk, u32 flags)
> >                        */
> >                       if (delivered_ce > 0)
> >                               ce_ratio =3D (delivered_ce << TCP_PLB_SCA=
LE) / delivered;
> > -                     tcp_plb_update_state(sk, &ca->plb, (int)ce_ratio)=
;
> > -                     tcp_plb_check_rehash(sk, &ca->plb);
> > +                     tcp_plb_update_state(sk, (int)ce_ratio);
> > +                     tcp_plb_check_rehash(sk);
> >               }
> >
> >               /* alpha =3D (1 - g) * alpha + g * F */
> > @@ -200,7 +198,7 @@ __bpf_kfunc static void dctcp_cwnd_event(struct soc=
k *sk, enum tcp_ca_event ev)
> >               dctcp_ece_ack_update(sk, ev, &ca->prior_rcv_nxt, &ca->ce_=
state);
> >               break;
> >       case CA_EVENT_LOSS:
> > -             tcp_plb_update_state_upon_rto(sk, &ca->plb);
> > +             tcp_plb_update_state_upon_rto(sk);
> >               dctcp_react_to_loss(sk);
> >               break;
> >       default:
> > @@ -211,9 +209,7 @@ __bpf_kfunc static void dctcp_cwnd_event(struct soc=
k *sk, enum tcp_ca_event ev)
> >
> >  __bpf_kfunc static void dctcp_cwnd_event_tx_start(struct sock *sk)
> >  {
> > -     struct dctcp *ca =3D inet_csk_ca(sk);
> > -
> > -     tcp_plb_check_rehash(sk, &ca->plb); /* Maybe rehash when inflight=
 is 0 */
> > +     tcp_plb_check_rehash(sk); /* Maybe rehash when inflight is 0 */
> >  }
> >
> >  static size_t dctcp_get_info(struct sock *sk, u32 ext, int *attr,
> > diff --git a/net/ipv4/tcp_plb.c b/net/ipv4/tcp_plb.c
> > index d101a424c444..26ca53d6fb9d 100644
> > --- a/net/ipv4/tcp_plb.c
> > +++ b/net/ipv4/tcp_plb.c
> > @@ -23,9 +23,9 @@
> >  #include <net/tcp.h>
> >
> >  /* Called once per round-trip to update PLB state for a connection. */
> > -void tcp_plb_update_state(const struct sock *sk, struct tcp_plb_state =
*plb,
> > -                       const int cong_ratio)
> > +void tcp_plb_update_state(struct sock *sk, const int cong_ratio)
> >  {
> > +     struct tcp_sock *tp =3D tcp_sk(sk);
> >       struct net *net =3D sock_net(sk);
> >
> >       if (!READ_ONCE(net->ipv4.sysctl_tcp_plb_enabled))
> > @@ -33,10 +33,10 @@ void tcp_plb_update_state(const struct sock *sk, st=
ruct tcp_plb_state *plb,
> >
> >       if (cong_ratio >=3D 0) {
> >               if (cong_ratio < READ_ONCE(net->ipv4.sysctl_tcp_plb_cong_=
thresh))
> > -                     plb->consec_cong_rounds =3D 0;
> > -             else if (plb->consec_cong_rounds <
> > +                     tp->plb_consec_cong_rounds =3D 0;
> > +             else if (tp->plb_consec_cong_rounds <
> >                        READ_ONCE(net->ipv4.sysctl_tcp_plb_rehash_rounds=
))
> > -                     plb->consec_cong_rounds++;
> > +                     tp->plb_consec_cong_rounds++;
> >       }
> >  }
> >  EXPORT_SYMBOL_GPL(tcp_plb_update_state);
> > @@ -44,21 +44,22 @@ EXPORT_SYMBOL_GPL(tcp_plb_update_state);
> >  /* Check whether recent congestion has been persistent enough to warra=
nt
> >   * a load balancing decision that switches the connection to another p=
ath.
> >   */
> > -void tcp_plb_check_rehash(struct sock *sk, struct tcp_plb_state *plb)
> > +void tcp_plb_check_rehash(struct sock *sk)
> >  {
> > +     bool forced_rehash =3D false, idle_rehash =3D false;
> > +     struct tcp_sock *tp =3D tcp_sk(sk);
> >       struct net *net =3D sock_net(sk);
> >       u32 max_suspend;
> > -     bool forced_rehash =3D false, idle_rehash =3D false;
> >
> >       if (!READ_ONCE(net->ipv4.sysctl_tcp_plb_enabled))
> >               return;
> >
> > -     forced_rehash =3D plb->consec_cong_rounds >=3D
> > +     forced_rehash =3D tp->plb_consec_cong_rounds >=3D
> >                       READ_ONCE(net->ipv4.sysctl_tcp_plb_rehash_rounds)=
;
> >       /* If sender goes idle then we check whether to rehash. */
> >       idle_rehash =3D READ_ONCE(net->ipv4.sysctl_tcp_plb_idle_rehash_ro=
unds) &&
> >                     !tcp_sk(sk)->packets_out &&
> > -                   plb->consec_cong_rounds >=3D
> > +                   tp->plb_consec_cong_rounds >=3D
> >                     READ_ONCE(net->ipv4.sysctl_tcp_plb_idle_rehash_roun=
ds);
> >
> >       if (!forced_rehash && !idle_rehash)
> > @@ -70,19 +71,19 @@ void tcp_plb_check_rehash(struct sock *sk, struct t=
cp_plb_state *plb)
> >        * RTO event that constrains PLB rehashing.
> >        */
> >       max_suspend =3D 2 * READ_ONCE(net->ipv4.sysctl_tcp_plb_suspend_rt=
o_sec) * HZ;
> > -     if (plb->pause_until &&
> > -         (!before(tcp_jiffies32, plb->pause_until) ||
> > -          before(tcp_jiffies32 + max_suspend, plb->pause_until)))
> > -             plb->pause_until =3D 0;
> > +     if (tp->plb_pause_until &&
> > +         (!before(tcp_jiffies32, tp->plb_pause_until) ||
> > +          before(tcp_jiffies32 + max_suspend, tp->plb_pause_until)))
> > +             tp->plb_pause_until =3D 0;
> >
> > -     if (plb->pause_until)
> > +     if (tp->plb_pause_until)
> >               return;
> >
> >       if (!__sk_rethink_txhash_reset_dst(sk))
> >               return;
> >
> > -     plb->consec_cong_rounds =3D 0;
> > -     WRITE_ONCE(tcp_sk(sk)->plb_rehash, tcp_sk(sk)->plb_rehash + 1);
> > +     tp->plb_consec_cong_rounds =3D 0;
> > +     WRITE_ONCE(tp->plb_rehash, tp->plb_rehash + 1);
> >       NET_INC_STATS(sock_net(sk), LINUX_MIB_TCPPLBREHASH);
> >  }
> >  EXPORT_SYMBOL_GPL(tcp_plb_check_rehash);
> > @@ -91,8 +92,9 @@ EXPORT_SYMBOL_GPL(tcp_plb_check_rehash);
> >   * balancing decisions switch traffic to a black-holed path that was
> >   * previously avoided with a sk_rethink_txhash() call at RTO time.
> >   */
> > -void tcp_plb_update_state_upon_rto(struct sock *sk, struct tcp_plb_sta=
te *plb)
> > +void tcp_plb_update_state_upon_rto(struct sock *sk)
> >  {
> > +     struct tcp_sock *tp =3D tcp_sk(sk);
> >       struct net *net =3D sock_net(sk);
> >       u32 pause;
> >
> > @@ -102,13 +104,13 @@ void tcp_plb_update_state_upon_rto(struct sock *s=
k, struct tcp_plb_state *plb)
> >       pause =3D READ_ONCE(net->ipv4.sysctl_tcp_plb_suspend_rto_sec) * H=
Z;
> >       if (pause) {
> >               pause +=3D get_random_u32_below(pause);
> > -             plb->pause_until =3D tcp_jiffies32 + pause;
> > +             tp->plb_pause_until =3D tcp_jiffies32 + pause;
> >       }
> >
> >       /* Reset PLB state upon RTO, since an RTO causes a sk_rethink_txh=
ash() call
> >        * that may switch this connection to a path with completely diff=
erent
> >        * congestion characteristics.
> >        */
> > -     plb->consec_cong_rounds =3D 0;
> > +     tp->plb_consec_cong_rounds =3D 0;
> >  }
> >  EXPORT_SYMBOL_GPL(tcp_plb_update_state_upon_rto);
>
