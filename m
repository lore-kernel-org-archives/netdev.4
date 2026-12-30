Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798647212;
	b=2whpTqijhjSwUbQ4Es05uNhFD3eUipIs15hLCczC3UPSutpROYeeSKiRz+iFVxL6wWZM
	 hGu0CsZXjr6mKp8E5FXCUFFte9NY4GWbqXdVew09RqP/FXzabbdHjP+TXPmzhVJIdaBO0
	 Q5b5smAhgLShkPJyMtX5sAP0NxksVJJSJb5ZSylaz+RNmZ+xss+HWRpHrNMbRUWzCuFPk
	 j9hxD6l40AUfofc1uZ/AqTeuQc0q+ZkzThGL4n6VvwFR6UZ0JvWNPt0IOcsfqLqRLB9aS
	 Bb6Alukg0mr8Uxlfzg9Dm+ykuIiKkQ+KVRK8SLV63uMbzSh/+K5PaehmaaPF85+rTTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798647212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=E9ePpsBVb/PA4fY0OWtbyGKC2VnQB2noOT9aRDcW+8c=;
	b=aVWTG2HIrVUMbQSs1GRzOy62wKo87G5ZRnGQAxUVQBjbSwrYIeCcIzUu1YX+pIrGR13v
	 wP87EqkLtX8qpuKnHun9oHOTfonsnB4W1BMhYeTnTru1ezkPGoR+SgjCDVfTRkaw3y0Az
	 NuYQzM+7PMhGzrE5tNHjFylNZuTlSPo1n8gU4Of5mwshRS/qL/5VtSykuiNS952Kddc4I
	 yis+QpRstiC0sXSZoeOMADnOP8wjYRwdHgGb4llYIqf7z2NBqoAen9aipjmzJ9ju+cXG5
	 Uo+luMTfF6SwCyxGMdkG4l89xdBBJzcA6Jzj1VtsVImhNBp/u7FMzYJXQyOcsZXii2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KdJr38+B;
	arc=none smtp.remote-ip=209.85.219.72
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D06C606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 16:13:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D06C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KdJr38+B
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9248cdb1a9dso145368556d6.1
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 08:13:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798647210; x=1799252010; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=E9ePpsBVb/PA4fY0OWtbyGKC2VnQB2noOT9aRDcW+8c=;
        b=KdJr38+BqY1Yh05vV0sF5KXY68ij1ZRhTOaMBL3X4JztkfGd7DnOdSNczmoQ4KQgG4
         oYDQMRucucZGWTKhr0Yde9SXVbgycNASf0fgDkb4Bkfe2TSLeqfwvSB9ijm9XasIrXpE
         gVm23sSZMJmAnXjijdEE5f299i/eH6ndpHvCQjJoCZqg+sjG+5RSA2FED3T+7CMNHbSY
         SlVe+48eO02TKm4WrxdR1P/2dp9z1GOSGaTtYXFJPY04XrUJ589vKMDVaqqXxj2z+JG5
         BuTPmZX9756bltSOUWlkhxtjUTAJvQSpRFr7dVqItt4VGaQmzw01XaU799D8tFwQdVrG
         nDXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798647210; x=1799252010;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E9ePpsBVb/PA4fY0OWtbyGKC2VnQB2noOT9aRDcW+8c=;
        b=RTKrWvOWuHIiWm2GAjNqH7jx3T+8UzlybRgVCSoiLnESprA959PAywHACcaiAzP7RW
         sNcOXpiC1h325aPfgvsf2IIq0zXWiYOeycqmm8Uu7Coab0fE/9F4IppT2AKm2zSA5woR
         QG3+pvLhdyt5dv9/u4Krl6RB5lhZ9bg4x8Chvz8yRdfED4pau71rVXZLpGtIBiBpHqhW
         5ORsYqq23NvVHrl2qGIervwqlJ+q6ScRTxFPM0qqo23AUMmcgx+S7luxtTo8FNLii2fW
         j5CR5PRWX082wlZVDjUde/8KSkCv/SE4pk+tuFAnyRC2h1aAptIYF82ZvvQvGu3gNHoh
         r4xA==
X-Gm-Message-State: AB4q+uHu2V6A0qcQwzbtTlAQFcRiz1wsMZz9dqc/Wo9PChyysafx441w
	+RlGrl//0Ofd3ATpSzKKegMmWJWle6krv3Tq/adZedMWfGvP5ByBklUcvZ7PVUF+fjL3MSRWAVm
	M71L9ZuEhfg==
X-Received: from qvnz13.prod.google.com ([2002:a0c:e98d:0:b0:924:bc59:6830])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:508b:b0:924:7a7f:c826
 with SMTP id 6a1803df08f44-9249fb797eamr488216506d6.7.1798647209886; Wed, 30
 Dec 2026 08:13:29 -0800 (PST)
Date: Wed, 30 Dec 2026 11:13:29 -0500
In-Reply-To: <179811789614.179043.14579059464262118124@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261222010842.74289-1-juanagusnicco@gmail.com> <179811789614.179043.14579059464262118124@kernel.org>
Message-ID: <willemb.14d821a89f200@google.com>
Subject: Re: [PATCH net v2] l2tp: fix UAF of the tunnel socket's cached route
From: Willem de Bruijn <willemb@google.com>
To: netdev-bot+sashiko@kernel.org, juanagusnicco@gmail.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	gnault@redhat.com, nicoyip.dev@gmail.com, bcrl@kvack.org, 
	jchapman@katalix.com, lucien.xin@gmail.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

netdev-bot+sashiko@ wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>=20
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 (1) =C2=B7 Low: 1 (1)
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>=20
> - [Medium] l2tp: per-packet atomic dst refcounting in
>   l2tp_xmit_ipv4/ipv6()

This issue is real, but also present in standard udp_sendmsg and L2TP
already holds bh_lock_sock.

It can be avoided with a noref RCU approach, but that is not without
complexity and slightly different downstream behavior (e.g., when
encountering dst_hold_safe(). Better left as optional follow-on for
net-next.

    rcu_read_lock();
    dst =3D rcu_dereference(sk->sk_dst_cache);
    if (dst && READ_ONCE(dst->obsolete) &&
        dst->ops->check(dst, cookie) =3D=3D NULL) {
        sk_dst_reset(sk); /* atomic xchg(sk_dst_cache, NULL) + dst_release(=
old) */
        dst =3D NULL;
    }
    if (!dst) {
        /* slow path: route lookup + atomic sk_dst_set() / ip6_dst_store() =
*/
        ...
        skb_dst_set(skb, dst);
    } else {
        /* fast path: zero atomics */
        skb_dst_set_noref(skb, dst);
    }
    err =3D ip_queue_xmit(sk, skb, fl); /* or ip6_xmit(...) */
    rcu_read_unlock();


> - [Low] l2tp: unconditional security_sk_classify_flow() in
>   l2tp_xmit_ipv6()

This can easily be addressed. In particular security_sk_classify_flow()
can trigger an unnecessary LSM hook call on every cache hit too.

Juan, can you respin by moving that out of the hot path?

