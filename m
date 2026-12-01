Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796146147;
	b=U/B6iSg7NrC93Z+tSIarjX5YIbG2pfghtfDp5mjGZcPTsK5JUoqAayvkg0n4k8fqnOUX
	 l3H+ur2ycfVZdoKKNuFD4fK47hVLx4oMuyqxqNwAPzqmZ4NHB6OwCHEGAJTO67NoqsTYj
	 oiwjymds4HfdWaWOhOX442QTn3ef+nagSYTUcn5Q+ZmkIXpALWp6Jn0dgh7J9BbzwwESw
	 9ADKRQB4Ex8NY3Y/LICohS8fu5jMMHkjToUK1UuxzfNMSayXhAbAPZcryCb3nCW7+Ibyk
	 QyFFkAzOOIlmrp2Mo02AdCTOYqN0o4j+pP+rGMzEkYWUJeF+v1JpYVa9trQxUEISNXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5yrWoOkp0xAz0Tqs6VlhMteSDlvPLw5wOFhq4Ht/UXQ=;
	b=VjUnEfKRCCVhvbv7m65ceo7EaCywIfNfWvzeWd5vw8HuhDg9Zc5OxpRmiNF97qreSnII
	 sEQadW4iNdbSKQHdP3VWGVd8R0CxmIMDLBWJVVI+hoFe0nb7Uk7IsBQgeDUz6b66X4lAQ
	 Soj7sVUmx8IYB4P1zjaU2gwfXxvCaEmPdrZD1GtFt1yus2yjteV3GU/eoKokxG4e+FW84
	 haeuWwRvdSnFWioPN4pybRokX5Uf38vRdogovMkLsZ9DGOs2xf3ralhIySNwdXs8dgrGR
	 VlsmZz8UpFT+J/zTQmVhOFBXtxyGqf2ADNMxNz2Rvp7zC23kKtuqTnjWuUZ8SERvR1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="J+2iE/GD";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24067606A31A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 17:29:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24067606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=J+2iE/GD
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6bc4867022dso931565a12.1
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 09:29:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796146145; cv=none;
        d=google.com; s=arc-20260327;
        b=NUxvQX4QcpiKrmcYdI48LjosDG+EcK88Hb9ott4rns23tI2Laq8fPxwpz6yXlwnrMV
         M6kUSKvoIizDW020KDMBBmW42bp9pADlWvbghhYij/yp9A9F1ZwIb9bP1iyRL0SZcUFe
         mINuXJl1/8ugon4V4hPODgNEDd/KYPlnU8wcw+jNzIX+cqbrJMQv/iEVkdLkRWQLhDTf
         TQNjq/NaH9K6fEju/cguYCgqmLfEPl7k96qTRp0GAMCGqqV2FOiT2FgDLGMXFcQgXOTS
         CNu8fZgWSqiFCnDWapKObBDurFHO8S8IudngxT3N9S35ysWSb2JT+KGqc0RkYJlJEFvT
         0BxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5yrWoOkp0xAz0Tqs6VlhMteSDlvPLw5wOFhq4Ht/UXQ=;
        fh=l2Hv5jJzy1pDpwQs3ui4JCE11i3BenypbaXZYtEQnOY=;
        b=nHPbLS3X1hr7lxfcOq3xtGOkX4duK68qvmiwtYziKsgKv7KXngPwSidUY/xAL41DXz
         W2547tUZb+QADzulPv/Q1g1H6clzjE64tGopNvz1J8qu/r2M/TWO1RhAj75AV4mxsCqY
         YpFaGMc8T4U8EkXX+MzJW5srbVKUt7de1m9hTRzDyjNdq8a6VDA6tp+Xwpit8OP4XbZg
         UrhEcwedVRlCmHXNKjIjN8f6/ACH8q3747gjYjJ9k1AZ0mtVBsx5X4rLrHQMQ3gYEcZZ
         QK+Jg/ufaMofLI+H7HCIwZjKsA7SNewbzHAjJeUOHTMw2aQX7NteOVV1bi4Vp/QsYUCs
         FclA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796146145; x=1796750945; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5yrWoOkp0xAz0Tqs6VlhMteSDlvPLw5wOFhq4Ht/UXQ=;
        b=J+2iE/GDwZscLiThHolb5E8LJdXgssLin377K1tle8sOdzbim5hxbprzBM0+a/jocc
         ZIZ7FX4GT+ybyvG33bP25TVHcXYnpEMN1X7pUDFkWlX9oCD3dy1FJBccxpYv04IdHUMP
         U5O4Ke6DmF10dWMXmtTC7MnNXqqtw9I5ErYcYHdmR4PXM4OFFycsMlRrmG9oGmLKDDCv
         94yEM6JIf6wp0leRR/1ijatYot1cxwgwKuwxXodPYpg4PtDjD93iaxwc04b4UwZW+65+
         ChJHzQ8TT1XEKy+5BStrp04RkKe3mp3aaWbtszKq2XS5Djh0MVKrjdYOdvyix+3OJbeu
         4OAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796146145; x=1796750945;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5yrWoOkp0xAz0Tqs6VlhMteSDlvPLw5wOFhq4Ht/UXQ=;
        b=ykmYsre4XC/b+DWgkui1t7Jdd8K+3bvHxVXQBul9lcTIiA3s6ZGzHRfPhxfTA/5Ain
         /tSA6tP+MwQOjLGdl6LHjcpaLZCdXXu2oVHnrY19vhJhg2KJhJwcsUreBJYH3qK8M4RR
         dorkZFXQx6emeDAvaclvPwLqkct5QurrB8bAdmbOuxZ6jppr93eeCGEHiexOvDr3QAte
         QgygZKUsscLeZuNuCDvW86F6HA9IEWu37myuM2fFbzQ+RIJZGjhNHhY61K1zRllHf7PU
         DBgSKAPI/j3Gd4QCzSuksWQk1Jw3n0hV564RUkICoXZD1edG2yyP7KFlXlZrJUZtKG4V
         d/ig==
X-Forwarded-Encrypted: i=1; AL+hErGUGZ2uoyEEyIyHfKGWNVVyNdCN93qr/JvcEgq8Yy2CFWe8OR3TmbND4LcsQPDSiJsKV9ZxHfk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/tVrJe+G9ps17CfSbVG3z7mdiYQeg73DhuDx31xwlErtmnPUY3
	ab1w6JGIDRmlsQoSpny3K7SnsR5Hdx7Q/bN9KzZRMdKINLm2Exg4VBW9loaWH1Tut1OOtkU9N1L
	26ol39S3l3ZNtdATGbHiBMWpbwKQj8c4ltRDzNJyL
X-Gm-Gg: AZFdTZcwnv0Bp+aPVsLoHsHIrY5oDpoYum+tiQ4RNIcN10orZu01PLNny56S6rSihzF
	v7JKQWdpc0wEkcxTYs8sNtibKu/towy4ZVLIzp764sx1EZlHFchhBQ39NVoQIyoPRAULpImxRVS
	OQK0jlsbKpSB9Qc9/NR4OaYiZa6IgnIfxgdZQE9XKQ8FxGbKs+EzKGnR058x1YBu64wLwn84tak
	TCPnTL4+Fzk95AjLEXGn3eBCJfxPUWWQ4zcZF0GjCWc3YBJOm2pQ4HwjPkYPLnP3V68gkkj9HSu
	OWcOf1KjvKXZJTZrFXve1n50QGTKLvWYa5uy8RkZoHEOXxx7zxdZ9so+Yzht+HYM5W4+AAf40YI
	wt/nSo2173zPrMa+gF2BDC+N6a/MzhkWwKYMC7xnitVftDMlUDoTstX6JZbzjiMFyVDX0IG/XY9
	zeY+J/4XnD9MxQfmTz/8RxSDs=
X-Received: by 2002:aa7:c689:0:b0:6b5:8695:f838 with SMTP id
 4fb4d7f45d1cf-6ba37ec7e1cmr21248368a12.39.1796146144956; Tue, 01 Dec 2026
 09:29:04 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201104011.2286047-1-kuniyu@google.com>
In-Reply-To: <20261201104011.2286047-1-kuniyu@google.com>
From: Yuchung Cheng <ycheng@google.com>
Date: Tue, 1 Dec 2026 09:28:26 -0800
X-Gm-Features: Aa3M54pWdd44umVepg9UxtQZcyQ-pvL9pQfxB1rGU2Bh2yHMalUrTYPIwvINlVY
Message-ID: <CAK6E8=dZbWL9cQMcarZpbz4syjuz89PMH6vgGyRXdskTMe8Ggw@mail.gmail.com>
Subject: Re: [PATCH v1 net] tcp: Skip active TFO blackhole detection for
 passive sockets.
To: Kuniyuki Iwashima <kuniyu@google.com>
Cc: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 2:40=E2=80=AFAM Kuniyuki Iwashima <kuniyu@google.com=
> wrote:
>
> tcp_fastopen_active_detect_blackhole() checks tp->syn_fastopen,
> tp->syn_data, and tp->syn_data_acked to pause active Fast Open
> globally when an outbound TFO connection hits consecutive timeouts.
>
> However, tcp_fastopen_add_skb() also sets tp->syn_data_acked
> to 1 on passive child sockets when accepting data in SYN.
>
> When such a passive socket later hits consecutive RTOs,
> tcp_fastopen_active_detect_blackhole() misidentifies it as an
> active client socket and calls tcp_fastopen_active_disable(),
> disabling active TFO for the entire netns.
>
> This can be reproduced with the script below:
>
>     0 `sysctl -q net.ipv4.tcp_fastopen=3D0x203 \
>        net.ipv4.tcp_fastopen_blackhole_timeout_sec=3D3600 \
>        net.ipv4.tcp_early_retrans=3D0`
>    +0 socket(..., SOCK_STREAM|SOCK_NONBLOCK, IPPROTO_TCP) =3D 3
>    +0 setsockopt(3, SOL_SOCKET, SO_REUSEADDR, [1], 4) =3D 0
>    +0 bind(3, ..., ...) =3D 0
>    +0 listen(3, 1) =3D 0
>    +0 setsockopt(3, SOL_TCP, TCP_FASTOPEN, [1], 4) =3D 0
>    +0 < S 0:1000(1000) win 32792 <mss 1460,sackOK,nop,nop>
>    +0 > S. 0:0(0) ack 1001 <...>
>    +0 accept(3, ..., ...) =3D 4
>    +0 %{ assert (tcpi_options & TCPI_OPT_SYN_DATA) !=3D 0, tcpi_options }=
%
>    +0 read(4, ..., 1024) =3D 1000
>    +0 < . 1001:1001(0) ack 1 win 5840
>    +0 write(4, ..., 1000) =3D 1000
>    +0 > P. 1:1001(1000) ack 1001
>   +.2 > P. 1:1001(1000) ack 1001
>   +.4 > P. 1:1001(1000) ack 1001
>   +.8 > P. 1:1001(1000) ack 1001
>    +0 `nstat -z -a TcpExtTCPFastOpenBlackhole TcpExtTCPFastOpenActiveFail=
 \
>        | grep -E "TcpExtTCPFastOpen(Blackhole|ActiveFail)\s+1"`
>
> Without the fix, the last nstat shows these incremented by
> a passive TFO sk:
>
>   TcpExtTCPFastOpenActiveFail     1                  0.0
>   TcpExtTCPFastOpenBlackhole      1                  0.0
>
> Let's skip passive TFO sk in tcp_fastopen_active_detect_blackhole().
>
> Note that tcp_rcv_fastopen_synack() sets tp->syn_data_acked to
> tp->syn_data so there is no path where only tp->syn_data_acked
> is set to 1 on the active side.
>
> We could check tp->syn_fastopen_child and return early but removing
> tp->syn_data_acked check is stable-friendly.
>
> Fixes: 7268586baa53 ("tcp: pause Fast Open globally after third consecuti=
ve timeout")
> Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
Signed-off-by: Yuchung Cheng <ycheng@google.com>

Great catch!

> ---
> Found by LLM with packetdrill
> ---
>  net/ipv4/tcp_fastopen.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/net/ipv4/tcp_fastopen.c b/net/ipv4/tcp_fastopen.c
> index 7f7eb3cc1c04..61e57f21e4e4 100644
> --- a/net/ipv4/tcp_fastopen.c
> +++ b/net/ipv4/tcp_fastopen.c
> @@ -685,7 +685,7 @@ void tcp_fastopen_active_detect_blackhole(struct sock=
 *sk, bool expired)
>          * Fast Open globally after hitting the third consecutive timeout=
 or
>          * exceeding the configured timeout limit.
>          */
> -       if ((tp->syn_fastopen || tp->syn_data || tp->syn_data_acked) &&
> +       if ((tp->syn_fastopen || tp->syn_data) &&
>             (timeouts =3D=3D 2 || (timeouts < 2 && expired))) {
>                 tcp_fastopen_active_disable(sk);
>                 NET_INC_STATS(sock_net(sk), LINUX_MIB_TCPFASTOPENACTIVEFA=
IL);
> --
> 2.56.1.839.g22a8290db9-goog
>
