Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797502208;
	b=fYJ+rKcOQ4gYg4XU+HhGdrWdxr5/CffvYAxqYILiAEQnMZIlIWcaixhwnU/koBEUXKXp
	 yjEbITi8iRIqBoKO13ptdez3xVvcsStRguWHGF4lDfgc8WLMnpCFH/IGgJMViLj+ddVJG
	 7LSfnGWGjAqri37EfjZAaLlnaAHQjaR2jtc9QUQd4xhWi9v1YSuaPbhK5cQo5v3J/+MGq
	 pZAvmCvNtS0JhxYdVjtN0XFp0fnrh4sNL4qwKXLVaHfRzPTddad6sslpfw20smSaLiVzy
	 +WtI3ZJLRifrkIsVkGUGhJBMSYANrRFITCWDGs8GnNb+Imn9tUehzY8Gzxd7xr1xnIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Fr+NDKdrr1gyTycghawJ3Zg1s6Z6CJA7juO0VUUL3Xo=;
	b=KlSKsZ4pZqyvxlethmxDAUKQxrEM87JlXN8gxYUHSi4+8CgsiHLrZEIva+T4X9YA5yp8
	 2e1kx6UPPDWLj79cLbwqoRXzIX38B+RpmWuRFaRswV0ElGTxtMyZeIIbRt/1yUNTmFbhN
	 6GvgK//6QJZS3S6WanPLv7YWf5oMWxQlOnYdJnHqId/XpkeGK13l73gUYzge5xi2ZXVOl
	 l5JCvjCLsxB+MNyhrDmD2Hz/oJqQ1equyZkbCKLc/jwIsn2RfgZWPlCiiZSNtPvtviL3V
	 JR1iyWCzKl+SpR7wWq/U/ZNPdnzT2Spj2ASzdp2X6P1ucAygsyAsFb2iZ8a9cnn6rjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tccp6QC+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C2FB606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 10:10:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C2FB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tccp6QC+
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b315dd057bso3297747b3.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 02:10:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797502207; cv=none;
        d=google.com; s=arc-20260327;
        b=pjNG8jY78nOZXYD52EQq6Zrs0ybjoP9y0vRwyhkwxx5xKTLhHgQa7e3UjMX0vXi+wC
         Sg+dm1MUoPJrJKusZeMQyQlnjMB2u8iBWE/cDIrmtpOs9430KkQi2Mi78BNzebLTj1fJ
         Zq2zu0/xFXo1xgbYyLBEvPtzRgSd49G6x+ncAx5RjrLQA9SpG+2QgJTC5xlLpmA60hX/
         haslnE+EfCqPDyZ8bfnO4eOPRZjBHcnFjAZJs6HpihSmJJeqJX9HTAibyWWSMpAQE8KX
         Qcv22ad1dCrRb+gqxCYXS9EXgIdV4hvbW+2cyTX3CCBONipOEsYkTgSHkE0wkkVl4Hn7
         cowQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Fr+NDKdrr1gyTycghawJ3Zg1s6Z6CJA7juO0VUUL3Xo=;
        fh=KHyHVYAIZ8Nub9rzosULpJ5/CcdRHc0CVHgo134cvuU=;
        b=OLYOm6QbO3iZrIAhHvTBLijQLgy8pn3gMlh+gJTARhKo7FpcMawnKFmDItq3SDdkGD
         IuwzP/5K36jPnE9ymDR5/+APZuyysLOAikaKYN9nLHHJkiL5r8XYKz1lskTLxvjndJv5
         RuOcuPDX/IIYfnNFP1kkl8cPT3bOFv+sZJLWIIQqiOgbTdBFZtartLFqRfJ5W7yP61V0
         T+UZpoGaib6Zoum0U5XCAcg/JMKVDoxDwP2taQP116R0nXvYJ2U4lAXAi/TF+/mLNH6d
         uAAjsSi6QjMoEHqr5DGGsl8Wu+Sx/3fGLVGtROPFUWHFwMeg5AA/aRSS13s1FZQvzrAh
         /2BQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797502207; x=1798107007; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Fr+NDKdrr1gyTycghawJ3Zg1s6Z6CJA7juO0VUUL3Xo=;
        b=Tccp6QC+1uxFkcvrJ54maPuokzqbJCqgGOooj4oZopRr05QRrK/FjP8QvzFBLiZOoN
         oB/giblj8RmWM8A8F27ttGXXL0iCsfVFf0MJRuVfwKpG3H17vrULOgmpTiJSiMl+Ypfb
         ltp69zm5Rj9E9fTWF8x2ovDbksWxWB5v/+AY0E5JCzrv0igHPYXDbk9225ILED+kgfnS
         BfSi/Gf/tJtoeefjhUkQz29mmsCp+MRn75OO4mcVDq/nYgkSmgorULmx5ipiQFFH8p4J
         gLky9eetw4aJoaZIucSVvk7Wik/bX3k1UBLuaO6lhNGB56HK+Ol42+3DbFp1+geXVCnp
         8ZZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502207; x=1798107007;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fr+NDKdrr1gyTycghawJ3Zg1s6Z6CJA7juO0VUUL3Xo=;
        b=MJzHDLf1i/kQvta7r+R7L8JJgxCW648Q2wO5EsRYoKw0LGDNw9h+dZWqBhX1qh9yJG
         pQ/Q/WejM4YrMGS4a/bOtSgKd0FsB7k+EUIvYHGIJwm+C3UBPx4cIGe9HJp/T9cX7FyE
         crtOCjZhT82Guv4U6i3Qa8DbD5031yS/ixh+WGYOSxy2DHQCioNPGyrWTy6xSVqdv4EG
         SJEgnxh/Lr53SPMRNMWNvp49wb4yAAE8zcxqF+chQiGchtzezvlxwNIWXCGFv6gp91Uw
         MinDp6SWOm1hzBITl2CGOe1MyetVGuam020oQtZfVtvxVR/o2poKoAFpEkdhWKyDZJxJ
         Q15Q==
X-Forwarded-Encrypted: i=1; AL+hErHLYUqKtvUISiLMclGidZ55ewwr8suvz8/uAoYbzTc4sESy25b9jfKXVLET2YjUJy3Wiw50L6o=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnt4d02ORE0AamADJi/IZ0m+V85Lr6pb+0kug8wOk5CgXXORU0
	xEcAqxzrYpnmLwAiDApgMNnijfvGmBYIQQTZEa/uYuhC2IlUaT7tLg/XZzbeBJ2ChxhWPLSX+Ho
	GqXJIYoZi36rWKBbd31+K+ps73inyHac=
X-Gm-Gg: AZFdTZeN5Lo89iFHvFnG7JyGxerRjQAbN+XBElfoElaFJ7BWPZRSZGglt9TWcw86SZn
	TB3mktj2bOe/jnRpZnyyxM/ur5pYx6rwKEWJ4OAi7FL1pbhoZwMdH/tiUnRV7zVZa26wYqbbbRk
	bxqK7oEWB0acSyn7fwvUg1HfuVi+uHEsZfk9L+SV2N+4oPcvjiF3NqAsa0nHdbBOGG0dehM65jT
	CTjDse3nahnqV2FzbQuS1l6Ymr5cuifgVO5urjVpQbzgjfTMUEUT73VRIDTUhcO/QwzsCaxCcke
	lEHeetEGyvkajwztV0gHDOYAXDYp7phjyeJGXXJIcOr8CHobs/It7cycTlAd6g3wRyXqd5umYKS
	tACaLCZdQyraz5Ay51i84R6lSk7Yu0+n5K1+IQWLD2GDcF47ZO0DmEejsqhmPqkLBMflJd7l1eq
	j+0pm+yhNbl8B8pq4QXJnD5Zm5eehuLZEd3XKj
X-Received: by 2002:a05:690c:e3e2:b0:8b4:deb1:4b19 with SMTP id
 00721157ae682-8b7d88cfb15mr4296457b3.7.1797502206897; Thu, 17 Dec 2026
 02:10:06 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207171102.3101477-1-bestswngs@gmail.com> <179683635216.3148.3502435503695202801@kernel.org>
 <willemb.2173878dbfddf@google.com> <CANgPUi19__NT_bkjWhDvHEcoxyNSf3529uoMjAGEdp9iW7bOCQ@mail.gmail.com>
 <CAAVpQUC_7Rcv+B5Z46aa-T+DB0ZhXcXM=fyv3U-aRTJmX8ws2Q@mail.gmail.com>
In-Reply-To: <CAAVpQUC_7Rcv+B5Z46aa-T+DB0ZhXcXM=fyv3U-aRTJmX8ws2Q@mail.gmail.com>
From: Weiming Shi <bestswngs@gmail.com>
Date: Thu, 17 Dec 2026 18:09:29 +0800
X-Gm-Features: Aa3M54pMsTnZ1MN4GIrw9jhXAmVYCOrllEsJSzrIavm7eiha-FtugwNVryNh22o
Message-ID: <CANgPUi2uD9SnDWVg5d7=PL7FO0nBBr7yWkZm5tT5HeBt63wPtA@mail.gmail.com>
Subject: Re: [PATCH net v3] net: move security_sk_clone() out of sock_copy()
To: Kuniyuki Iwashima <kuniyu@google.com>
Cc: Willem de Bruijn <willemb@google.com>, netdev-bot+sashiko@kernel.org, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	ncardwell@google.com, matttbe@kernel.org, martineau@kernel.org, 
	geliang@kernel.org, marcelo.leitner@gmail.com, lucien.xin@gmail.com, 
	netdev@vger.kernel.org, mptcp@lists.linux.dev, linux-sctp@vger.kernel.org, 
	bpf@vger.kernel.org, co+c4bff1ab7d214997@bugs.sh, xmei5@asu.edu
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 9:42=E2=80=AFAM Kuniyuki Iwashima <kuniyu@google.co=
m> wrote:
>
> On Mon, Dec 14, 2026 at 8:35=E2=80=AFPM Weiming Shi <bestswngs@gmail.com>=
 wrote:
> >
> > On Tue, Dec 15, 2026 at 10:02=E2=80=AFAM Willem de Bruijn <willemb@goog=
le.com> wrote:
> > >
> > > netdev-bot+sashiko@ wrote:
> > > > Thank you for your contribution! Sashiko AI review found 1 potentia=
l
> > > > issue(s) to consider.
> > > >
> > > > Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 0
> > > >
> > > > If you believe none of the issues are legitimate, please reply to e=
ach
> > > > issue of Medium severity or higher and explain why the AI is wrong.
> > > > If any of them are legitimate and you plan to respin, please let pa=
tchwork
> > > > know by including "pw-bot: cr" as a separate line at the end of you=
r reply
> > > > (one such reply per series is enough).
> > > >
> > > > - [High] The patch moves only the lsm/sk_clone_security call site.
> > > >
> > > > --
> > > >
> > > > net: move security_sk_clone() out of sock_copy()
> > > >
> > > > This patch takes the security_sk_clone() call out of sock_copy(). T=
he
> > > > call now happens once the new socket is initialized, in
> > > > inet_csk_clone_lock(), mptcp_sk_clone_init() and sctp_clone_sock().=
 The
> > > > goal is to stop a BPF LSM program from creating sk storage on a
> > > > half-initialized clone, because sk_clone() later orphans that stora=
ge.
> > > >
> > > > > diff --git a/net/core/sock.c b/net/core/sock.c
> > > > > index 5ed63d2d8976f..71096e2700317 100644
> > > > > --- a/net/core/sock.c
> > > > > +++ b/net/core/sock.c
> > > > > @@ -2262,7 +2262,6 @@ static void sock_copy(struct sock *nsk, con=
st struct sock *osk)
> > > > >
> > > > >  #ifdef CONFIG_SECURITY_NETWORK
> > > > >     nsk->sk_security =3D sptr;
> > > > > -   security_sk_clone(osk, nsk);
> > > > >  #endif
> > > > >  }
> > > >
> > > > [Severity: High]
> > > > This moves the sk_clone_security hook. Can the same use-after-free =
still
> > > > be reached through lsm/sk_alloc_security on the clone path?
> > >
> > > Please respond to or address the sashiko finding.
> >
> > Sorry for the late reply.
> >
> > In v2, Kuniyuki suggested dropping the sk_prot_alloc() changes and
> > blocking bpf_sk_storage_get() from those hooks in the verifier instead:
> > https://lore.kernel.org/netdev/CAAVpQUDdvhwZDaji2e8HgeBzC9Gwp0Gjs0g0nPj=
hpUkFV0=3D1QQ@mail.gmail.com/
>
> Sorry, but I meant to forbid both _clone() and _alloc() hook"s" ;)
>
> Since sk_storage_get() has never worked on the hooks, no reason
> to support it unless there arises a real use case.
>
> >
> > sk_alloc_security and sk_free_security are already in
> > untrusted_lsm_hooks in kernel/bpf/bpf_lsm.c, so we can reject
> > bpf_sk_storage_get/delete for untrusted LSM hooks in
> > bpf_lsm_func_proto().  I can send a separate patch to bpf if needed.
> >
> > Thanks,
> > Weiming Shi

Got it, thanks for clarifying. I'll drop this net patch and send a bpf
series rejecting bpf_sk_storage_get/delete on untrusted LSM hooks
(including sk_clone_security) and on sk_clone() tracing hooks.

Thanks,
Weiming

pw-bot: cr
