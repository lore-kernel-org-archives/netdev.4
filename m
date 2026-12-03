Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796277692;
	b=njW07cu/63QupefinNFITH4/rLRpeLFMdPovdOSp4dIrYgr6Pw9e/qMjlkVTHc/MJHzo
	 sGETVQUoZDWBL8EKQIl0jEF1lodpJr27Z9zvLCXXLjpDovmLLs3ckVzzLMMl+vuaNiqQq
	 DiSVT/wtAq+sRGSwSBVIetWgcgnQx/AETfSBVFvr1/PC+VFCwN29Qxv7dpxVhpdvgUAoW
	 7+4oy/W5WeAZiGvUqVcbhVmbxpIXLH9eXWeJzkUXbHOUpb+5Q0Og4108AavFPk4F5I2lv
	 Q6hkIqjAqcu/x2ZgVTQpAjn19wY3rxTeKyu+dOirw2EpcuY8zx/6vNxkl87Zn/YXGfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796277692;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=p2anrbYOgdeMsN4bRsNrxWmsy/HrVS4CS48Ok5lwSNc=;
	b=s8GXKlyYP4XP2+haOpnX591J4lrQOgc985Q+L9SAV7+ldN597nNsGxfo/bdXDoKPXfn/
	 sEuK4bEvudXDElbjWkF+l64PY3U6oXKVPLhGVsWspvY+8d1wlDfRdRDYl6bQMRyDeeS8z
	 PRisrMqXa66z5jlzgOJQh/3nUHzy1bw7x4GLP/9hEm5jDc3POlSCgW35RwVyhiPC7Yu/b
	 CbJ/njfa6yB3mBiggM4ZOF1cZ6rJXxzuLwSp+mAsNG9Extn3ztE9qtZRsQOIvlWHPckKB
	 0W8UI02I5N2HJpS5yKrB9TxyJgulQLtzYzUIYkVthFSI5XPOhuQlKrN5MvVsDDci2+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=1g4.org;
	spf=pass smtp.mailfrom=1g4.org;
	dkim=pass header.d=1g4.org header.i=@1g4.org header.a=rsa-sha256 header.s=protonmail header.b=byUaY+fF;
	arc=none smtp.remote-ip=79.135.106.25
Received: from mail-10625.protonmail.ch (mail-10625.protonmail.ch [79.135.106.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21D50606A32D
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 06:01:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21D50606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=1g4.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=1g4.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=1g4.org header.i=@1g4.org header.a=rsa-sha256 header.s=protonmail header.b=byUaY+fF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=1g4.org;
	s=protonmail; t=1796277688; x=1796536888;
	bh=p2anrbYOgdeMsN4bRsNrxWmsy/HrVS4CS48Ok5lwSNc=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=byUaY+fFRYB/v55ZHLucURKqRr/dMRWGiCbbBSqdXLfdKCB12eYb/pd5tke2FEE5B
	 P9a1Y8ntqlcTuSQWl4bhXoutKrID8xETCJox9AYN3gjyjOq0/YdThaQvqhYtQDiII3
	 cqrrfks6pPqsxMti4Q1illdwnd+m7m7ajBHV1q72SaGfWqOltRP8NOOqkCExUnufsj
	 G8Hjli75PaYg/QwpACFpxju2NFKTsv2QZcLbBe+6UEchbbbxzzozJGlKQBU7FQ0IO2
	 cHCO8jGHbkmfjX+9MyYAekS93LCnY9Fv0VzioczTXnrFybZsbnpnE+2e6lDNjERKHE
	 QnlShPQuAt6vA==
Date: Thu, 03 Dec 2026 06:01:24 +0000
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, "jiayuan.chen@linux.dev" <jiayuan.chen@linux.dev>
From: Paul Moses <p@1g4.org>
Cc: bpf@vger.kernel.org, netdev@vger.kernel.org, daniel@iogearbox.net, martin.lau@linux.dev, john.fastabend@gmail.com, sdf@fomichev.me
Subject: Re: [PATCH bpf] bpf: Check and set TCP congestion control from the same name
Message-ID: <qVyjBs4fA87qgSvGbo9KspoEi9kwKcz8aWAk0pGKhtcga_57xW_R4fOeieK1HnoWP5TmgZbXBUXzXzk9jFtMvkvoBjLLsuJpnrfIQII52KU=@1g4.org>
In-Reply-To: <DNASOXUN4KAE.1IJL3LGF4E1DO@gmail.com>
References: <20261130065659.621451-1-p@1g4.org> <DNASOXUN4KAE.1IJL3LGF4E1DO@gmail.com>
Feedback-ID: 8253658:user:proton
X-Pm-Message-ID: b61a4bc7b520b53467bc7c022f6ae8325a6bbbd3
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Wednesday, December 2nd, 2026 at 9:59 PM, Alexei Starovoitov <alexei.sta=
rovoitov@gmail.com> wrote:

> On Sun, Nov 29, 2026 at 10:57 PM Paul Moses <p@1g4.org> wrote:
> > BUG: KASAN: invalid-free in tcp_cdg_release+0x38/0xac
>=20
> A route with "congctl cdg" gives the same splat without a race.
> tcp_ca_dst_init() replaces icsk_ca_ops and keeps the state of the old cc:
>=20
> =09=09bpf_module_put(icsk->icsk_ca_ops, icsk->icsk_ca_ops->owner);
> =09=09icsk->icsk_ca_dst_locked =3D tcp_ca_dst_locked(dst);
> =09=09WRITE_ONCE(icsk->icsk_ca_ops, ca);
>=20
> icsk_ca_priv[2] is ca->gradients in cdg.
> With TCP_FASTOPEN_CONNECT and TCP_FASTOPEN_NO_COOKIE:
>=20
>   connect()              TCP_SYN_SENT, tcp_connect() is deferred
>   setsockopt("bpf_cc")   ->init() sets icsk_ca_priv[2] =3D X
>                          icsk_ca_initialized =3D 1
>   write()                tcp_ca_dst_init() sets icsk_ca_ops =3D cdg
>   SYN-ACK                tcp_init_transfer() skips tcp_cdg_init()
>   close()                tcp_cdg_release() does kfree(X)
>=20
> tcp_ca_openreq_child() doesn't clear icsk_ca_priv either.
> bpf_cc->set_state() can write it in tcp_disconnect() before listen().
> The child gets a copy and tcp_cdg_init() doesn't reset ca->tail.
> With tail =3D=3D 255 tcp_cdg_grad() writes past the end of ca->gradients.
>=20
> Both should reset icsk_ca_priv and icsk_ca_initialized like
> tcp_reinit_congestion_control() does.
>=20
> pw-bot: cr
>=20

Oh wow, thanks.=20

tcp_ca_openreq_child fix looks dependent on this, should it be one series o=
r count on
it being merged by the time I finish and describe dependency in cover?

https://lore.kernel.org/bpf/20261130041156.295524-1-jiayuan.chen@linux.dev/

