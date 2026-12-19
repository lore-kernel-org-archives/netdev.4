Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797716557;
	b=eMfFnGWS687kAeibbayhZRbfFS+VJH1UNSIWxsvjeVkQZf3caooWr+y0Ot41Lh+PwH1w
	 Wgu38vUPkzEP7hieZYjXuz5U+28eSMSSx7P0FhD3wQzoH2rkXb0xyPV7FGnsQs1rqK6/I
	 2dwQ9KSYPlUMMv7swoBfRWZWG0Q9cPYmulr7Od7mMSRx1D1LvX+jYsMjNMsIyGQpuhnJ9
	 AsXBFqIr/WOu4lNfmqfPkdx4SHOIjjrb/TRdZ/CwGGSemSZMIZO0tmSlJDNQ/bqVBvuvD
	 0qlmxfHMd+8HiA2Y+oO1OfaGRDuNzohiYHGaVW5MsJXrQK/rKo8d/2Agb/iKwbqeh1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797716557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=vK51EXBoR+3glaEHBr2xf3Ll+Fc4TFrNT6bgZEyu6Mc=;
	b=XrOPCZN0LA2S+5O1FM0PsUeuohC1xX5eKyNg0ABEGm0N6VCjPB4ESvv2UEuzm4/UsVns
	 UvP0fKrpdYDIk3XE47iGTIcBzN83KLMtFMDDF/iKrkNQeTnzgFfUat+i3Qs3fjuOtWxjl
	 s/1sHOJtbZEi3pnNkxjH84dLIa3ReU0WjDncFnfAN62EDBM8hWGef0UURgOfXWWehyZfV
	 fNxJao/B+GBd5hbkpHTT98KFHGliSd3Z/HCGFBpfFvZgmY+M8exG9jlMKtOsEskrrnUrk
	 lRNQWLg8mhK8eMVFvsppDZurgmm7+lKDdfqwdUA4j60db5BSqmGsHatFwTjdeHLNUXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TVfmO17w;
	arc=none smtp.remote-ip=209.85.222.199
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35B66606A333
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 21:42:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35B66606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TVfmO17w
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9496ff065bcso494772985a.3
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 13:42:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797716556; x=1798321356; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vK51EXBoR+3glaEHBr2xf3Ll+Fc4TFrNT6bgZEyu6Mc=;
        b=TVfmO17woLaTZ5HTGmAgqhdYnKNIBHiIpYx3ozLYEnZzcTwtVv78juG/rCvXgXtEur
         lHMqQMaaNFGoWqvpamnsuXVvIo3cr2YuSPgz+cT0i1yCkFI/KU6ilWZbjM54HKCqpZXG
         9mCuU0IeefWFJqBDpGG0wkKBzMviXLLAZdlQxtaiETtcnezAfiYXm1cp8tThdQvfoyHb
         581njnB77tMnttMLhzQIrvJ+iGJsh0ojybPmFi442DrnCAFTAjJ3uNt21Ky8NAcfDysl
         3gh3SlGlcCwcINTsBFE07op43s3rGunKbKSHyIATvbVAuhMb1aLf7i9x7l6Z3UWuxu0m
         eWAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797716556; x=1798321356;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vK51EXBoR+3glaEHBr2xf3Ll+Fc4TFrNT6bgZEyu6Mc=;
        b=hHFuOUFr1FrRQf5Z02Rp948lli8Qfkfc58oaNd3j6vLIlzlvG1Ygl6nP7mof6OPWOJ
         nVqXd0RLTsfWitkbbjg378aRqosX1hvLl37b2GBggl2ISvxMDPmQwK8N8K+l3vrqGN8/
         bGhUNlrfnbjSM2aMkNYy7xVKJqUVEvqsbzSDy+Qj48cZmKuZbQZYIN8UVQHvmWVPPVIu
         YCI5hnhISrXRhs2t0ES9HONLP1U/EiZJstNzTdgkZdtG7ZmeVC0vF8gaJz6qC7jf/3c0
         wGZ7r7U6DGHrtmUxNZlXheFQqZyHGHNflT8ONupwvb2I5uXk8GENmc/NUabt2VcfO83D
         hwCA==
X-Gm-Message-State: AB4q+uGIlgLRtXXdz5jhZ+oGg1KyEKQ+Ljv9xaBvp6EKY4BtzrEfkCtD
	hmJxxaIet5wvFoyhBjitCCRbwRsk2HbcNd36hr9P5w+ftuOPpujTHGxgno7QDcI2dKAKSYybZpD
	VpQrEotCnFw==
X-Received: from qknre12.prod.google.com ([2002:a05:620a:8e0c:b0:952:e292:da86])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:539c:20b0:93e:f0b9:505a
 with SMTP id af79cd13be357-951ddbab0b9mr341869385a.58.1797716555892; Sat, 19
 Dec 2026 13:42:35 -0800 (PST)
Date: Sat, 19 Dec 2026 16:42:35 -0500
In-Reply-To: <11a27e08-4079-4ba2-83cf-c1c3c65c0b01@linux.dev>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217052255.182931-1-jiayuan.chen@linux.dev>
 <179757224991.3147.12855490869561495199@kernel.org> <11a27e08-4079-4ba2-83cf-c1c3c65c0b01@linux.dev>
Message-ID: <willemb.13cdac9141319@google.com>
Subject: Re: [PATCH net-next v1] bpf: tcp: Support MPTCP listener fallback in bpf_sk_assign_tcp_reqsk()
From: Willem de Bruijn <willemb@google.com>
To: Jiayuan Chen <jiayuan.chen@linux.dev>, netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, kuniyu@google.com, 
	matttbe@kernel.org, pabeni@redhat.com, martineau@kernel.org, 
	geliang@kernel.org, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	willemb@google.com, horms@kernel.org, daniel@iogearbox.net, 
	john.fastabend@gmail.com, sdf@fomichev.me, martin.lau@linux.dev, 
	ast@kernel.org, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, 
	song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org, 
	emil@etsalapatis.com, ihor.solodrai@linux.dev, ncardwell@google.com, 
	bpf@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Jiayuan Chen wrote:
>=20
>=20
> On 12/18/26 1:37 PM, netdev-bot+sashiko@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue(s) to consider.
> >=20
> > Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 0
> >=20
> > If you believe none of the issues are legitimate, please reply to each
> > issue of Medium severity or higher and explain why the AI is wrong.
> > If any of them are legitimate and you plan to respin, please let patchw=
ork
> > know by including "pw-bot: cr" as a separate line at the end of your re=
ply
> > (one such reply per series is enough).
> >=20
> > - [High] bpf_sk_assign_tcp_reqsk() in net/core/filter.c checks only
> >   `sk->sk_type !=3D SOCK_STREAM || sk->sk_state !=3D TCP_LISTEN`.
>=20
>=20
>=20
> Same report as sashiko.
>=20
> This is not introduced by this patch.

The potential NULL dereference is introduced by this patch, right?

  Can a TC BPF program pass a listening struct mptcp_sock here and trigger =
a
  NULL pointer dereference in mptcp_subflow_pm_listener()
=20
> There are other known ways for a malicious BPF prog to crash the
> kernel through bpf_sk_assign_tcp_reqsk/bpf_sk_assign, and they cannot be =
fully
> prevented.=20

That is no reason to add new avenues, esp. ones that are easy to mitigate.

Can the above be avoided with a simple check.

And if so, should a check be added for the !tcp sock issue that Matthieu
raised too?

Will be for when the net-next window reopens.

pw-bot: cr

> This one, which Matthieu also pointed out, is a separate
> issue from this patch.
>=20
> >=20
> > --
> >=20
> > bpf: tcp: Support MPTCP listener fallback in bpf_sk_assign_tcp_reqsk()
> >=20
> > This patch lets bpf_sk_assign_tcp_reqsk() accept MPTCP listeners, but n=
ot
> > listeners created by the in-kernel PM, and it still allocates a plain T=
CP
> > reqsk. For a BPF reqsk, cookie_tcp_reqsk_init() now leaves is_mptcp at =
0,
> > so the child falls back to TCP. The patch also removes the MPTCP listen=
er
> > drop in cookie_bpf_check().
> >=20
> >> diff --git a/net/core/filter.c b/net/core/filter.c
> >> index 0b53d44f6f26d..a12d51aba9f34 100644
> >> --- a/net/core/filter.c
> >> +++ b/net/core/filter.c
> >> @@ -12710,8 +12710,11 @@ __bpf_kfunc int bpf_sk_assign_tcp_reqsk(struc=
t __sk_buff *s, struct sock *sk,
> >>  		return -EINVAL;
> >>  	}
> >> =20
> >> -	if (sk->sk_type !=3D SOCK_STREAM || sk->sk_state !=3D TCP_LISTEN ||
> >> -	    sk_is_mptcp(sk))
> >> +	if (sk->sk_type !=3D SOCK_STREAM || sk->sk_state !=3D TCP_LISTEN)
> >> +		return -EINVAL;
> >> +
> >> +	/* PM listener is only for MP_JOIN */
> >> +	if (sk_is_mptcp(sk) && mptcp_subflow_pm_listener(sk))
> >=20
> > [Severity: High]
> >=20
> > Can a SCHED_CLS program pass the listening msk here instead of the
> > listener subflow?
> >=20
> > The kfunc only checks sk_type and sk_state, and a listening mptcp_sock
> > passes both. mptcp_listen() calls mptcp_set_state(sk, TCP_LISTEN), and
> > the socket is SOCK_STREAM.
> >=20
> > A tc program could get the msk like this:
> >=20
> >   bpf_skc_lookup_tcp()            /* listener subflow, acquired ref */
> >   bpf_skc_to_mptcp_sock()
> >     bpf_mptcp_sock_from_subflow()
> >       return mptcp_sk(mptcp_subflow_ctx(sk)->conn);
> >   bpf_sk_assign_tcp_reqsk(skb, msk, ...)
> >=20
> > bpf_skc_to_mptcp_sock() is listed in is_ptr_cast_function(), so its
> > result inherits the reference and is treated as trusted. The non-strict
> > btf_struct_ids_match() walks mptcp_sock -> inet_connection_sock ->
> > inet_sock -> sock, so the verifier accepts the msk as a struct sock *.
> >=20
> > For the msk, sk_is_mptcp() reads tcp_sk(msk)->is_mptcp. The mptcp_sock
> > does not own that byte, and for a v4 msk it can lie past the end of the
> > object.
> >=20
> > Before this patch, a non-zero byte there only made the kfunc return
> > -EINVAL. Now it leads into the new helper:
> >=20
> > net/mptcp/subflow.c:mptcp_subflow_pm_listener() {
> > 	return READ_ONCE(mptcp_subflow_ctx(ssk)->pm_listener);
> > }
> >=20
> > An msk never attaches a ULP, so inet_csk(msk)->icsk_ulp_data is NULL.
> > Would this dereference a NULL pointer in tc ingress softirq context?
> >=20
> > Would rejecting !sk_is_tcp(sk) before the sk_is_mptcp() check be enough
> > to tell a subflow listener apart from an msk?
> >=20
> >>  		return -EINVAL;
> >> =20
> >>  	if (attrs->mss < min_mss)
> >=20
> > [ ... ]
> >=20
>=20


