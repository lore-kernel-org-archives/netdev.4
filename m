Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797300133;
	b=mFJA5JETm2YJ9SCjXbteN1sm1s85wtrWQP86ZzeGMTSp0Ov/tFy0EI44NGqF068+Rurx
	 ndbwZAekZ7v1aTb3DmRImFmN/dcbAY47T+zvYnWZWfM1eJ2YmO3X7NoTyCTCEyCvsnFy9
	 3sIly7zxT1cuBZPvnWvC+Q2wZtx+UVM+8fCm2E+1lGmomP4KbffweqVPN21j6KIkqc6fq
	 pZ9e6sKTDNqxWhytgmqCuSasZETS6iAgVynTRHtQZN3WtUg3bOb1+hl6kCk45azbVMCUX
	 ZF03lxI1ieAkXlycbq2gR/nu70bD4D34i1Qx4zrpva3kDDk/iSiT7WIuPNFvGIrrnoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797300133;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=WXQsVijDuggXxRj03B4bUHzP/nIdwF+wfrxUHuenEUU=;
	b=YbQw3XmbsvUc0fUiwiriwpEfCd7l1EDh03V86CfT5p/vvb3TwstHXxAEQhTfzcTiHh6c
	 gzCfG24QDporqRNPA3e1IGGd1dGGAEYgeyB0wMwYlTSwU3OJkKjYCwAQRHbBo0bVtB+/L
	 Yhvr8H4I3ZZys0Pf0dVTwNgn04oiiJWiQvbxydjyhJOo0nJwKd1p/cNxK9HkJrPiicZXK
	 sVL5odwXTWpIhpz49ApIYj9zEAuOESScZicZauzSQ78cSf3wmX13GCAEAty9mjiwyLgf8
	 f9DRRNfE/N4JIPEfA58hkDTNpwHqlOqY9B2FLvrXv4EbWGR2IwYb9iVe+u9bHI8RkTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ou7HqjI3;
	arc=none smtp.remote-ip=209.85.222.198
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D949606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 02:02:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D949606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ou7HqjI3
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94a7d3639f5so53302985a.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 18:02:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797300132; x=1797904932; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WXQsVijDuggXxRj03B4bUHzP/nIdwF+wfrxUHuenEUU=;
        b=Ou7HqjI3q2z7ptDuOCp3YPUUTDB4pxsGuZh/X+wtUlra82dZKZ3hAbZQQZfbzJV9Zm
         qQGN8ClkPdjRcr3NWibGbbkpaDe7x4cdBUR07bopKI2hSzIUWWmZsBLpDAoWNvMJKfbn
         MD3TdtE8iWBsqtj90Lv+8bsf/ENbzADScsL+VCtFHc73WnSbm8CVLzBKhTlDHqugEUHy
         uFeMAJe+KuX/5mPzotZwxWrtFZeeG0vljtiVc0mI0uUbL4sF5+bTgS79JKUugJQvqxNf
         PCHWN7DxLFB57yo7GAeRyTP6mH8LPmH+Nj28Ztq+CHN8fMF2e2pA+Bhr+bX1M6K82pme
         Xvow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797300132; x=1797904932;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WXQsVijDuggXxRj03B4bUHzP/nIdwF+wfrxUHuenEUU=;
        b=r1p5hetq62h+/uuxvYuc1NP9DxCKPnpkVhLxZqFbHIpwQjkjqSsqj0j7PkfcRlJgGL
         yNhR58umI/EGFQz2B9fUFCO7KUN1BimmjDqiOUEHkKCoAkSdbnSukA9RIA/SmYCvj6uF
         c8d5UjWxsJqvg9vwGpnmWNuOk9EJFii3pT0LXG9VXNIuMSMa0NjG5YPRVBBQDAPD/AYp
         xGGEEH3F+OlDl1dmZg2cw6YafXbQ5WrDFQQTkBJxXcgBJFvCyw9cXcysihVdFcv6g9lA
         vLAEWPvZAL4FV9/nHXxeLMvkM/M+H4EWDqzy4qyEfqvQiUDKZMIIYwmzq+Xzlab4UZbS
         twmw==
X-Forwarded-Encrypted: i=1; AL+hErF9ptzk2lfXu/Y8yNwAQuENgQCkIJE8nBEcadtRV/u7+eI83xgw+7LiYIwzEtvPyEdS7mbPNfM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+wZ/jr+bpYa4bzEYfQBbfK7MAbAOUeI08SnDMDWWr5NOR6C3ZD
	5JnBTmme5/zRpNqWrrrhy24uWsJHeuzOBMHqIl1+fyNrgV/LWjl6GzBpxveR0YGyYq9BJEUe1+D
	DHW0HVWXSbA==
X-Received: from qkgf23.prod.google.com ([2002:ae9:ea17:0:b0:94a:521e:4a3a])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:a292:20b0:94b:880:1cb3
 with SMTP id af79cd13be357-94b08802423mr1115162385a.46.1797300131703; Mon, 14
 Dec 2026 18:02:11 -0800 (PST)
Date: Mon, 14 Dec 2026 21:02:10 -0500
In-Reply-To: <179683635216.3148.3502435503695202801@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207171102.3101477-1-bestswngs@gmail.com> <179683635216.3148.3502435503695202801@kernel.org>
Message-ID: <willemb.2173878dbfddf@google.com>
Subject: Re: [PATCH net v3] net: move security_sk_clone() out of sock_copy()
From: Willem de Bruijn <willemb@google.com>
To: netdev-bot+sashiko@kernel.org, bestswngs@gmail.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, horms@kernel.org, kuniyu@google.com, willemb@google.com, 
	ncardwell@google.com, matttbe@kernel.org, martineau@kernel.org, 
	geliang@kernel.org, marcelo.leitner@gmail.com, lucien.xin@gmail.com, 
	netdev@vger.kernel.org, mptcp@lists.linux.dev, linux-sctp@vger.kernel.org, 
	bpf@vger.kernel.org, co+c4bff1ab7d214997@bugs.sh, xmei5@asu.edu
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

netdev-bot+sashiko@ wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>=20
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 0
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>=20
> - [High] The patch moves only the lsm/sk_clone_security call site.
>=20
> --
>=20
> net: move security_sk_clone() out of sock_copy()
>=20
> This patch takes the security_sk_clone() call out of sock_copy(). The
> call now happens once the new socket is initialized, in
> inet_csk_clone_lock(), mptcp_sk_clone_init() and sctp_clone_sock(). The
> goal is to stop a BPF LSM program from creating sk storage on a
> half-initialized clone, because sk_clone() later orphans that storage.
>=20
> > diff --git a/net/core/sock.c b/net/core/sock.c
> > index 5ed63d2d8976f..71096e2700317 100644
> > --- a/net/core/sock.c
> > +++ b/net/core/sock.c
> > @@ -2262,7 +2262,6 @@ static void sock_copy(struct sock *nsk, const str=
uct sock *osk)
> > =20
> >  #ifdef CONFIG_SECURITY_NETWORK
> >  	nsk->sk_security =3D sptr;
> > -	security_sk_clone(osk, nsk);
> >  #endif
> >  }
>=20
> [Severity: High]
> This moves the sk_clone_security hook. Can the same use-after-free still
> be reached through lsm/sk_alloc_security on the clone path?

Please respond to or address the sashiko finding.
