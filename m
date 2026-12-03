Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796261188;
	b=4gH4TZjuF2Dcfl2R+R1JAQ7SdHUQ93lYGmEg6QbNwMVthl7PJw6fAA6hwNFtFht8eX3D
	 mP0Fgo+m8MTVPoc5hPzxoKokXFbewYkh9qDqZz/FF0VNlVrQmnFBi66SdEwGjgBHLbKHN
	 AfkJxE+M9JSfPlyEysLSmtWe5yLPTXelA3MkYhUWjk0vZc7w/WauILZz1CB+FUZyhB9yy
	 TE2Ymy725UP3ijjTJlDkSfdQ406MZqPCG2/6gfgonoFjKnLTgbZk8TvAG3vBbl5leb/4F
	 4V0LyjsBljIsdeqUf5yNvqRwrshquCeK53I1xaFURq3ogM69sQ2+uNYSjLPtQAMiARw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796261188;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bxwFfpAIg6i4UaSOyDJgacArjk/e9hAWhmoohXU5gLs=;
	b=fNOSI3591gtYm1FbQMHw8bElwK5dhn7vxk0uFStEXpBEGukHZ4qBlWSpGmY2rSyMxTYl
	 0YPRFSRSReby/q0J+SNRPDPVs0vwp+8YGFFcON4YzzIap+jw8UckSZzVCrE/yYks1dARE
	 LcfMvgmsyRCQ8IvVzhWCi+EnnIp5YIea6LmwaoN6ChaN7xmVZ+LrsVLIkCyJU2KnJRF9G
	 IRH1jYAThIXEkD7s9n4DZrxgda+9OXSBUsZX7C6qBIX4WTfWa4v2VU65rgkS1xX2jP0x5
	 MFfSF50gqU7VoWNyH+ueF2kAleoQ1wCLKEovWrDo3lrgH20XthzHmmsXAFSeShMU/xg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MZ0oBk7H;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB285606A322
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 01:26:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB285606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MZ0oBk7H
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38190551625so25465001eec.1
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 17:26:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796261187; cv=none;
        d=google.com; s=arc-20260327;
        b=qY4eIJw9ukjbhHicNN1d8SbdwLiSQoKVRTT/Jr4jqf9gr2MLYI+pdssUi/2JnN2PYY
         F9AGNaH9nZf8fWb9wAbng4paYJ7v8s+LJQyHy25//4oAr/MRI5huWTjW29HJL5+5W0/S
         qvJB4KsKqXkdGhlZwxljVPm3fvDCxsC+8qTAxoOxbqG/tQw2e74AEs5PS75gTu7X0dmK
         Unw/v6J/Kxuc2Dr0X0MM5q1hO7Y8CFZmEzxd4RPXqBNKaye3PMgqf1smHbtlEVMQuGL1
         Jc5B05RMF6mguUGcU8q87HbsVIn97A2J2QEZ9tVPJUOb3+sY8RFM+Dy3xFic5bdYA4gg
         hHMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bxwFfpAIg6i4UaSOyDJgacArjk/e9hAWhmoohXU5gLs=;
        fh=HDor8B32SLKUqJZhjk+LzdfgKYGBS7AqVzAK2pf+kAg=;
        b=s+5z1Wgoi1JrpbIsr9V3uwXwRKwtEFI5iAl0bz9Q+mnKqrqstWI0TFB1Qv41+QjKsE
         sj2UekpNfJw9ZHzs/sVje6jJTtL8mZoDylKeu2kBBPJi4IfmQ3gqc5g8c7BpNWv9O1/0
         U0syb8LwOBt6aawLHpVXV6zNZaa9ZevfImn4Cp1ZhI1+uqQjQp7+tEg4wlNXKyCmHzI9
         MszTMZkKZss3f/4iLft5xjgghdEo0y2hmZp6S74RrgcSuQ90q5V1FEd2jSt9hq6Ico3O
         /5WLFUnNugISmRg/QS5BHtylLlczRC2sQSJFXnF6u/iVZVD72tisRUH3dly0T6418/eM
         7iww==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796261187; x=1796865987; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bxwFfpAIg6i4UaSOyDJgacArjk/e9hAWhmoohXU5gLs=;
        b=MZ0oBk7Hllb3oDBd5heWKwyXqUZdN7BQH7b9MCJ3gBonb7rGB1aVCiM6pNd7JqyaBZ
         CfHRrxXgSoBv7J1xVxwXVyd6+5h15TJBzSX9xHgadFTiWcXCRoA8vppemAIe2kEYtdT3
         g28r+cIwL8U0GoZTPioI7in3W90MeM3uGTq5qNhyvDKV/vYGRCGFpj9vZIreTTMns/4x
         psZnWFI27Kvxdbsf6sbIjk779/ypz7cYj9Bvh822zBM+UPur8BLDwJnqHc9yBj5pvWvz
         zfE40AYRnXG/nPzdl9L3njBsaKymRiz3WC2B4AC9sMjf3d3THzwzWSGi+dWcLQ73WWs0
         LVMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796261187; x=1796865987;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bxwFfpAIg6i4UaSOyDJgacArjk/e9hAWhmoohXU5gLs=;
        b=PmojXl6X3jdfEMtyR/S4dsP6mj+UkWq+eY/6GJVtfKt48FztGCbAVtLNA5f6H54Qxn
         OVonm9U1K7VfV7edGCbd20of34SeeeAaLtAjSYvkjyyTtOgP5v50XM+tTY0cPtIUgRa2
         s6gPkcAyP40K32rTHJIcUyiXuYv5UhOvwqJmvgtSMVAmSvWpIx42IHrESnkaZAJhc9mo
         d1M2ifZFs/RZ+BtXyqyPWsT2GVfYufpV8dqh/hdye9JliRKJcJTMEFBN55nFkUZJVwth
         HRyJBblgN0CssyJmKz5BeFKrFVaaSvnY/XETQd8EXf/rnf0rwdBBALeejLZx41ob9vyJ
         zM4Q==
X-Forwarded-Encrypted: i=1; AL+hErGwjIpIBu/c9+YRgBTdDoZa+JzoMdCpIKah6vlr4JByzNfESMRUq2Af6csC3EldMM1Hr+QEPI8=@vger.kernel.org
X-Gm-Message-State: APuU4Z93LStDA0w3jJlp/R4HBWlpjs2QIijFtWKPMf2XZTprd78NeUr7
	AR+wNBpSgXh/pdXf2lXcw4SzVWBu7qdNnMxKNU+EDDajmVSuu38MnDYBUbCPbT18dVUjpWKgitg
	NvE69ZTFyhq4UoDQqqVfdqbvFUMRz7/jjFucyQNCx
X-Gm-Gg: AZFdTZevumEBJ0eD5BqVARMEojT85SstIw1G3g1K/xSQfjv2qiRp2GxUmF4TzK1NS1I
	LcjXps6VGxrt2SsTE5g4gkXLiUVOoOqhAgstMCN0rVA3X4Gy1pS/a1bD76dim6zPj1KgWFXEq6n
	iiJ6gRTLbNxNqOnpmNZdv36f7UsC39moy/Oe023PDRQKy4MoLHLTvJJz9lk/AiOPPX5dcwq5JGg
	k7ak1o7a01ylw9RJBvvwzi8h3Qxy8zzzavrsxcvLTWBy3G9EjfOH5zXF50VaiQWjws6604+IKPU
	UhWUEVS/RbCsO90dZdppax9+I7bLc0Id3Vm0bexCTyHPry3rfaVZvsNx0t9Xq/qy6TJD9ssjpNy
	659dQu6aONxuvOPFyg6U9alUyfJJ+QynH8Q2GgjQca2CG8ibdRy2ZPcZJuY1t5ZzwETQ/+usViX
	cXJqGJUKyUHgQG5/rel8EwTdzEpIMxE3I24PiwR+MaGX1tEOip
X-Received: by 2002:a05:7301:182d:b0:386:b801:cd06 with SMTP id
 5a478bee46e88-386b801cd3bmr29626865eec.40.1796261185640; Wed, 02 Dec 2026
 17:26:25 -0800 (PST)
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
In-Reply-To: <CAK6E8=dZbWL9cQMcarZpbz4syjuz89PMH6vgGyRXdskTMe8Ggw@mail.gmail.com>
From: Kuniyuki Iwashima <kuniyu@google.com>
Date: Wed, 2 Dec 2026 17:26:13 -0800
X-Gm-Features: Aa3M54o-hhCMGyKXI996Jm_609u8cDNzfNj8UFJpmYkjZxdwKLxzjStb62ir7oQ
Message-ID: <CAAVpQUDsQ=fxf_vMWsvNk3z16CMMgi6VLdJrQLPkfc5hzhgVeg@mail.gmail.com>
Subject: Re: [PATCH v1 net] tcp: Skip active TFO blackhole detection for
 passive sockets.
To: Yuchung Cheng <ycheng@google.com>
Cc: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 9:29=E2=80=AFAM Yuchung Cheng <ycheng@google.com> wr=
ote:
>
> On Tue, Dec 1, 2026 at 2:40=E2=80=AFAM Kuniyuki Iwashima <kuniyu@google.c=
om> wrote:
> >
> > tcp_fastopen_active_detect_blackhole() checks tp->syn_fastopen,
> > tp->syn_data, and tp->syn_data_acked to pause active Fast Open
> > globally when an outbound TFO connection hits consecutive timeouts.
> >
> > However, tcp_fastopen_add_skb() also sets tp->syn_data_acked
> > to 1 on passive child sockets when accepting data in SYN.
> >
> > When such a passive socket later hits consecutive RTOs,
> > tcp_fastopen_active_detect_blackhole() misidentifies it as an
> > active client socket and calls tcp_fastopen_active_disable(),
> > disabling active TFO for the entire netns.
> >
> > This can be reproduced with the script below:
> >
> >     0 `sysctl -q net.ipv4.tcp_fastopen=3D0x203 \
> >        net.ipv4.tcp_fastopen_blackhole_timeout_sec=3D3600 \
> >        net.ipv4.tcp_early_retrans=3D0`
> >    +0 socket(..., SOCK_STREAM|SOCK_NONBLOCK, IPPROTO_TCP) =3D 3
> >    +0 setsockopt(3, SOL_SOCKET, SO_REUSEADDR, [1], 4) =3D 0
> >    +0 bind(3, ..., ...) =3D 0
> >    +0 listen(3, 1) =3D 0
> >    +0 setsockopt(3, SOL_TCP, TCP_FASTOPEN, [1], 4) =3D 0
> >    +0 < S 0:1000(1000) win 32792 <mss 1460,sackOK,nop,nop>
> >    +0 > S. 0:0(0) ack 1001 <...>
> >    +0 accept(3, ..., ...) =3D 4
> >    +0 %{ assert (tcpi_options & TCPI_OPT_SYN_DATA) !=3D 0, tcpi_options=
 }%
> >    +0 read(4, ..., 1024) =3D 1000
> >    +0 < . 1001:1001(0) ack 1 win 5840
> >    +0 write(4, ..., 1000) =3D 1000
> >    +0 > P. 1:1001(1000) ack 1001
> >   +.2 > P. 1:1001(1000) ack 1001
> >   +.4 > P. 1:1001(1000) ack 1001
> >   +.8 > P. 1:1001(1000) ack 1001
> >    +0 `nstat -z -a TcpExtTCPFastOpenBlackhole TcpExtTCPFastOpenActiveFa=
il \
> >        | grep -E "TcpExtTCPFastOpen(Blackhole|ActiveFail)\s+1"`
> >
> > Without the fix, the last nstat shows these incremented by
> > a passive TFO sk:
> >
> >   TcpExtTCPFastOpenActiveFail     1                  0.0
> >   TcpExtTCPFastOpenBlackhole      1                  0.0
> >
> > Let's skip passive TFO sk in tcp_fastopen_active_detect_blackhole().
> >
> > Note that tcp_rcv_fastopen_synack() sets tp->syn_data_acked to
> > tp->syn_data so there is no path where only tp->syn_data_acked
> > is set to 1 on the active side.
> >
> > We could check tp->syn_fastopen_child and return early but removing
> > tp->syn_data_acked check is stable-friendly.
> >
> > Fixes: 7268586baa53 ("tcp: pause Fast Open globally after third consecu=
tive timeout")
> > Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
> Signed-off-by: Yuchung Cheng <ycheng@google.com>
>
> Great catch!

Thanks Yuchung, I think s/Signed-off-by/Reviewed-by/ ? :)


>
> > ---
> > Found by LLM with packetdrill
> > ---
> >  net/ipv4/tcp_fastopen.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/net/ipv4/tcp_fastopen.c b/net/ipv4/tcp_fastopen.c
> > index 7f7eb3cc1c04..61e57f21e4e4 100644
> > --- a/net/ipv4/tcp_fastopen.c
> > +++ b/net/ipv4/tcp_fastopen.c
> > @@ -685,7 +685,7 @@ void tcp_fastopen_active_detect_blackhole(struct so=
ck *sk, bool expired)
> >          * Fast Open globally after hitting the third consecutive timeo=
ut or
> >          * exceeding the configured timeout limit.
> >          */
> > -       if ((tp->syn_fastopen || tp->syn_data || tp->syn_data_acked) &&
> > +       if ((tp->syn_fastopen || tp->syn_data) &&
> >             (timeouts =3D=3D 2 || (timeouts < 2 && expired))) {
> >                 tcp_fastopen_active_disable(sk);
> >                 NET_INC_STATS(sock_net(sk), LINUX_MIB_TCPFASTOPENACTIVE=
FAIL);
> > --
> > 2.56.1.839.g22a8290db9-goog
> >
