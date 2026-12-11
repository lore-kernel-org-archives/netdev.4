Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796950398;
	b=yMdu5b1JNb9yMshP7THv9dr5+xq3EeZbGDHOO8yMnpVtcXuKt1xB2q820O720s4GwTVh
	 dnCgClX/6GFUQmobRrgVLPBOoWMX7WDysM9VSkdbT3upVoiWdYvhlqz8wL9D+fa4ioHJe
	 VfXpkZMr0w6s7VgoTWhlgxqlgRe1/VSbQ+2ntFXQrfA4rUP0sPAE1jBB3NfPlvUE/C2sr
	 syQ8phmTtb4yVPx6DowOTJRI/OduCwpB1+X1fMumiTFBom0lK+yw8SL9YEuLA4cAGtSpg
	 uz6Zb6CAh4v8hiTGsdR/HzF71ATSYRq+ldvGc8PShzGlxzRi0N3UbGTlilaQOpkRVKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YIthA8q+mFufyB9w/5wTcwmwT5GGFNY9eg4fyVNFw2Y=;
	b=nDMGMCmE8CaMkRn0mE/A8/bpXrTOceNmHkUAy02JFw72z6LrSngJn7Vq02BXPdtNwJ1E
	 EppWCvwVPIGxW25FHnukeKPRUxKMfy+SjFUA+2E+0hDqgMOo6+7VEU8ksqMlAGecp/IR5
	 OooegBIWqPmL7RFk3FViBRBWg/v6F+UQ/tn+4mh72/mrPWK391H33lCp3FxLad31l0+mI
	 DmghKaBVpnlOuKCvidlUUv9IJcaxXCKq68XkVQtlUUpFzn+hE1Wp3VrRquJPB9gpv17Z8
	 XYTY7iXP6AB0df9mv6zZ/bukKEicYdLQHXseAOOaluy7VWauHVFuTQHp1MIqPNsbCPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VfU7iaJz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46D4F606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 00:53:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46D4F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VfU7iaJz
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-498f5fa5103so181358f8f.2
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 16:53:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796950397; cv=none;
        d=google.com; s=arc-20260327;
        b=UMk2bqPPAw7wo+Jpmw7mB7KZlI/9ZdzakJoU3LpvyxpbGUMMzeRXKe+5CvgviEpsIS
         JRmT9i3+a+oAJaV3SwNd1brPhD3MHU2BeIT+xA3wxSPfqqZ0lHCruOjV08mfkBFC1sJE
         hh9858W8tFN0IQsw8qU/p1MwJgYRgosF8RZkJeuh+YRjeirGGm1nRw23JfTUmSE4ZQNh
         YEO8eiuoRvbmkycRIxRBCvy+evAeLgCQ97rbgdC/7QTAE6SMz5of+KnZzPoe2YzzCtHH
         UR4ZJSZONirZmGmHYHKYJogSe8XEJ+vycVSOKGon0zTtpGEJCYmtkjdZVxiuzGpmO92A
         wDmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YIthA8q+mFufyB9w/5wTcwmwT5GGFNY9eg4fyVNFw2Y=;
        fh=xgu01eqFlDcjKDTzGdwKPLOkjjOwzoSPbeDeuOEzPVg=;
        b=SFJvFWor3UH0IxS/YbMeuHai5qJqzrJI3Z3MbOkm4p/xvzA7uuA6hzV1DjtswcqLMG
         7VOxY1lAP6ZU4K55SXRNv1Dt1iGElt8AZiXUMDmkcl69VVlYU+23cHD2DklKJG4380GG
         2cdyeuvLP6eJi03hM1KADsdDj22XANayRob6vtzlIv7ID1JpibHa2GUsGaVUISRX92q5
         3yjMtrlvkZlWG1SnTNc6iwXSIn//MJ1fH7jKmoSD5tkkTPRVbkqXswhmTNtEEDLyxHKa
         fSvQKcRDERIzKvBJGt2EDYJ/gEZpwfdj1j5GhXt6wxF32jRjRTPAplae4sKJsj3/vXPz
         6eug==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796950397; x=1797555197; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YIthA8q+mFufyB9w/5wTcwmwT5GGFNY9eg4fyVNFw2Y=;
        b=VfU7iaJz4F7wuxGNqbxFqVwDStfvLh6cGpA51qvQz01NudcjlpmzhZwibSa54hFTt5
         CqndZNhN4oOoECbLAMJJ2Ch96TEVbvcoMeLjYgLmTEtL4M6yu1T/G0q112/u1T8euEz9
         xGEsj+7VIeuZ5hTAHtE5cCapTfM1zRqTHRBD8fgGSyajp15Wf94XxF4jC8QSU4SOVtFu
         BZdOwjMuhZyWrp1teFEYhEzKFCwiySahRKWSPLN+Ps3ZhMO3Gck4uVRArBbzytcxZgFV
         ORsjVjDUppuNhBFMqn1kzMKy97m1iAceoGPAeV/ULU43PIiHLel/hn1S+VH3JXXg6lZ4
         R9CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796950397; x=1797555197;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YIthA8q+mFufyB9w/5wTcwmwT5GGFNY9eg4fyVNFw2Y=;
        b=TAY1XzN8CTUntrHDYdrf+3XtGwirSE2Wo4qt2xKw8QpiSJv/6szCz+ZocEY6rg06Ny
         2t1lL7p8JxjwQNSyLKIJI7yN5qKwB6xXhK56V72NA61k+RVELRhRB02mI1XeFce2OEp8
         OAIAfacGtES/qL+zpIwiWGn/JFBfh5vktD1A1zrSfVPvi29kZda+kEUIpkMvvdITcLPB
         CsOS3Veo0DoLShh/Ub5X8La1qpagCBnQNqU5jiCX9AnYuOJ6f1xiH82xyE4oVIiUOwYt
         SIuazQX9ZjyZYVIQv0OkgF5Kg/j8X6zp5a7KiuU3+0cufRk9RrtrFn98rLzmd0ILPdcG
         iWGw==
X-Forwarded-Encrypted: i=1; AL+hErFxlRrhw6CLiquYfXuf5WJnw3vwWQZBAQsUVmOyyJhNAgXKuY8I8x4spiqkb/si38PbEwGES8Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4tb1YRyFQ69sVUUmKUBMZrBs//r+q+/5RHEscvrF+6vilKaLP
	OPUuttarv4Mvs50F5Y+gkEP+62kQYilS7+igHKFCto9OCbvEpq6ZJRXPDlwuCWNMuFO0bCfXf5L
	aL9DKur7demdNvKanYapYX/YUwxaI7eA=
X-Gm-Gg: AZFdTZe08ob8waFTs5Iu3FP/vkRZrWwHmwvRbYRvSsmtz9oRD7Qq+oLv+umwoGofjU3
	q+c5XggqCNWewreDWTIx0F/t5nf7adQw5yVp+xcsmPzGMNtUrofD3NxEp9kFzDkusaO5F7DU1we
	WryL5lGLufcNr2fv46/JcZsKKLVKqLDM60D2AvAigm7j8yKsec/ZeiWt236c9BhKIpzq5tBg/Yn
	bbR+oXdE0WCWLf7kzR9hLC8V634nZDqNE57DFFw5QMdDN49M+0Q99E4H0mgvq0FUFYOeFt2C1D5
	xRRI7FCuVRhzm2pISKqLyaPrxFMW+Lf+9pnrmjX5C/1EujyHcTgB3PqsESAe9UkshOlvWBrlB76
	aUwdhcVFDwoESca6iaUW6L+gNEcu+kQ4BNoBDAw1ugzbFfPc=
X-Received: by 2002:a5d:6603:0:b0:4a8:dbbd:69ab with SMTP id
 ffacd0b85a97d-4e33f31677emr1151315f8f.27.1796950396566; Thu, 10 Dec 2026
 16:53:16 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207220307.67956-1-ahacigu.linux@gmail.com> <179689700660.3148.13588326488873993285@kernel.org>
In-Reply-To: <179689700660.3148.13588326488873993285@kernel.org>
From: Altan Hacigumus <ahacigu.linux@gmail.com>
Date: Thu, 10 Dec 2026 18:53:03 -0600
X-Gm-Features: Aa3M54qOIqY326DsTYusgvWVxqs30rN9Ajbi-FKUOj3jvgAvpf7u4Ctiwq6FIyA
Message-ID: <CALjTKDmOyqruxsj2spm-_aqkwjrmXrUh8T1sYGRj=cQJ095oJg@mail.gmail.com>
Subject: Re: [PATCH net] udp: avoid creating duplicate reuseport groups
To: netdev-bot+sashiko@kernel.org
Cc: willemdebruijn.kernel@gmail.com, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, fred.cc@alibaba-inc.com, 
	cambda@linux.alibaba.com, lulie@linux.alibaba.com, 
	yubing.qiuyubing@alibaba-inc.com, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 4:03=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] The Fixes: tag and the commit message tie the duplicate-
>   reuseport-group bug only to udp_lib_hash4() (78c91ae2c6de, v6.13), but=
=E2=80=A6
>
> --
>
> udp: avoid creating duplicate reuseport groups
>
> This patch changes udp_reuseport_add_sock() so that, when several bound
> sockets match, it prefers one that already belongs to a reuseport group.
> Before, it used the first match. This stops a socket that was detached
> from its group on connect() from starting a second group that takes all
> unconnected traffic away from the existing one.
>
> > When a UDP socket bound to a specific address connects,
> > udp_lib_hash4() calls reuseport_detach_sock(), removing it from its
> > reuseport group. The socket remains in the port hash chain, though.
>
> [ ... ]
>
> > Fixes: 78c91ae2c6de ("ipv4/udp: Add 4-tuple hash for connected socket")
>
> [Severity: Medium]
> Is udp_lib_hash4() the only way to reach this state? An older path seems
> to leave a socket in the same condition: sk_reuseport set, still in the
> port hash, and no sk_reuseport_cb.
>
> Since e32ea7e74727 ("soreuseport: fast reuseport UDP socket selection"),
> udp_lib_rehash() detaches any socket that has a reuseport group:
>
> net/ipv4/udp.c:udp_lib_rehash() {
>     ...
>                 if (hslot2 !=3D nhslot2 ||
>                     rcu_access_pointer(sk->sk_reuseport_cb)) {
>                         /* we must lock primary chain too */
>                         spin_lock_bh(&hslot->lock);
>                         if (rcu_access_pointer(sk->sk_reuseport_cb))
>                                 reuseport_detach_sock(sk);
>     ...
> }
>
> __ip4_datagram_connect() calls rehash when the socket was bound to the
> wildcard address:
>
> net/ipv4/datagram.c:__ip4_datagram_connect() {
>     ...
>         if (!inet->inet_rcv_saddr) {
>                 WRITE_ONCE(inet->inet_rcv_saddr, fl4->saddr);
>                 if (sk->sk_prot->rehash)
>                         sk->sk_prot->rehash(sk);
>         }
>     ...
> }
>
> IPv6 does the same through ip6_datagram_connect().
>
> Here is one possible sequence that does not involve hash4:
>
>   group G is bound to 10.0.0.1:P with SO_REUSEPORT
>
>   socket X binds 0.0.0.0:P with SO_REUSEPORT and the same uid
>     (udp_lib_lport_inuse() allows this because
>      inet_rcv_saddr_equal(..., false) does not match G's members)
>
>   X calls connect(), and its rcv_saddr becomes 10.0.0.1
>     __ip4_datagram_connect()->udp_lib_rehash()->reuseport_detach_sock()
>
>   X stays in the primary port hslot ahead of G's members, since
>   udp_lib_get_port() inserts with sk_add_node_rcu()
>
>   socket Y binds 10.0.0.1:P
>     the old udp_reuseport_add_sock() picks X first
>     reuseport_add_sock(Y, X)->reuseport_alloc(X) creates group {X, Y}
>
> Y sits at the head of hslot2. In udp4_lib_lookup2() it wins reuseport
> selection. Because has_conns is 0 for the new group, Y is returned
> immediately, and G gets no unconnected traffic.
>
> That is the symptom described in the commit message. It can happen on
> kernels that predate 78c91ae2c6de (v6.13).
>
> The new code checks sk_reuseport_cb rather than hash4 state, so it also
> fixes this case. With only the 78c91ae2c6de tag, though, stable trees
> older than v6.13 (6.12, 6.6, 6.1, 5.15, ...) won't pick up the fix
> through the Fixes: tag.
>
> Could the commit message mention the udp_lib_rehash() detach path? And
> could the Fixes: tag point at e32ea7e74727, or could a second Fixes: tag
> be added?
>

Okay, that path appears to exist and is older than the 4-tuple hash.
On a 6.12 stable, Sashiko's described sequence leaves the existing group
without traffic as well.

The patch covers it as posted, since the check is on sk_reuseport_cb.

The existing tag still applies since the case in the changelog is new
with the 4-tuple hash (before it such a socket stayed in its group).

And this tag can also be added for the wildcard path.

Fixes: e32ea7e74727 ("soreuseport: fast reuseport UDP socket selection")
