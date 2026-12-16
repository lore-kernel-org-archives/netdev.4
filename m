Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797458529;
	b=i+znW3Q94zd3rcE7BA5XxpJP/mjcygwQm8IuqSL0I1JiRsrt5BnrRu7DRPjSYqWDh/Cn
	 spwsbE3vXE4z9Ro4RWX3mDgHOP7Q5O5G4UeetK6xlrE6D6q92dxpl6uJReQ/cfSTjefFs
	 uT8n8T43SjOezuFB9AXPymNrD+ax8dGBP5WVg7of9Kj0NnuiuEY3Dw1JMUyPIYuA27Wsn
	 nRTgNdlQGy1MAIc5KfsOWGJNbCvWMqCNxXEDF3omlnztS1I5cGvBd8271hKjU4LNFtjy9
	 +yT99WOB5QnnUK3852p/dTH2LesRaYcI2thZ2pO+axRbMG3Q/DBVGfF8UCm+goAlzTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=BVcsPeCclHW2DFnwRxzoIMoGQtZBzGMdbJ3+vagdwvc=;
	b=KG0wzX8IIdyvcAKaPAkaP+8LdAnvGaAxnYp0YrsH9/203BgigBIZ5FYCMi0WoA40df0C
	 ihghAmkmSZuA6w/EJ9NyT5JucXfLdhXNMlsHeQjslby874M7aTaIvRKGz0pWWeKj2zkOd
	 bgHUSxfNvhJ6G6Vlm3rn3pcSPcAvCRMlI6yVgDdpOwo8i9aU+i/4ibSKbpSAPKMrwDdKn
	 al/JWv8UmPdeNi6lM4Z16mLSxvFJnZAB/cHtl87HZepWz3FHjlWhHOzPpjQLPQhpv8Wdj
	 i9YIm4+wzne5Ts16ls1oxAUNBr/SvSYOfjCz0JKSFD1XdKs0YcoCXGoKC/Qshf9JCEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=zUI+nSH2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.180
Received: from mail-vk1-f180.google.com (mail-vk1-f180.google.com [209.85.221.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F371B606A320
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 22:02:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F371B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=zUI+nSH2
Received: by mail-vk1-f180.google.com with SMTP id 71dfb90a1353d-5f0207f83a3so343538e0c.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 14:02:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797458527; cv=none;
        d=google.com; s=arc-20260327;
        b=sym8beD+NDTKxwmf36A5vItNF1yWMYHkaLSi63DRmoV2QR8rWJcsVJI7GXjfuOGWXJ
         PF29PqUGgP6VTKvTsRW9t3I5kn1PwKx3msZImwicwq5RFJV6Xl/clfJimKL0P3VinObF
         QMnnuGX0PQvDlbpZw3k3mr2fWqlPSn+MDLKLBIsvxzArVU9IBc4hBTkvRGnUxu+MohDj
         apv4IAz2Szt8eN6lFoZvMIS7/s10JUEPLrhS0CG4z7U6GwlRFlGiQlCs7jvmTXWwpQHC
         sf4zr3+SrTWJyilX3g5wxSjmUt/xBs+GQ7Zw84eEoT/BicC3X8deH7G1sOEuxzINOcsw
         A0bQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BVcsPeCclHW2DFnwRxzoIMoGQtZBzGMdbJ3+vagdwvc=;
        fh=OK+zpul97wxrN9QQxxZzTlR4YkfetZP7Od8GWe1ujDY=;
        b=hadd4UOIo7ZzrFmGk6FHxuA2Jnf1bxws+xBGc+0dVrbjpYxBSYamCusbKkmzD0rXnp
         V5uzGSp3cS0Y9qeBFsJgoq+0zdy5o+MdSl4vdXDei1XZQbRe2U4x1jqZ/xx1gqdHmBaT
         1glvZoGu4NhDPm7+sR2xyIPTmihhvBwyYOl0FLMpBrfhFhSssFtDeaYVcgCC21zeHf5p
         zxhxHQ37DHiAkUCjF7flA9UyEzSgnf+gjoNilqqJX/WY4cfAP805dNPPNJuhGqp0Tz4j
         A9twawasBazWQZyMhEy6llaN9PzzaRDQ+yATtxBK6SB4Etrhtbu2vwaM6cRMd45ktNAa
         j6Eg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797458527; x=1798063327; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BVcsPeCclHW2DFnwRxzoIMoGQtZBzGMdbJ3+vagdwvc=;
        b=zUI+nSH2bYxikKZzxIE4KxbXDKuDwO65Zm5V3m+UNq+/e+cWcM4rk/9aOF+ZHgfcy/
         KSN9MW2AQcJqpvlfXJs8u/BeX9M8Z6O37iNYTazj8O9XHCUVJ638pVs+UxPKcs1jeAa2
         hl30WKhqvv+qbd1oUJGU849eUTS709yQf2yq9YxFGT6XP/bnXemKlay4UelUTwljF1Ht
         YIUnaZ//JJM16Fe16dV7MAOttCLwoxJsk6zXOVUZ+TtOKy+q+6DscHcAiw5c4Ixvypje
         +CuRC9m/7+58N84v6q7oWsKAM1hKGx5XH0z6YHttDc5W5hfKL2h5Ctu6mYfLIdk/FkmH
         Gz7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797458527; x=1798063327;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BVcsPeCclHW2DFnwRxzoIMoGQtZBzGMdbJ3+vagdwvc=;
        b=JuxY7m5V/LD/bNpuFylcZtduJLic3gLz1XFiFqvJLOJDKAoMmyfjTLbYen/zkspK9k
         t+ELKWGxLa8OVKMD6a6r5FltGdfj6QlScrk2g98QLJ4L1AtnfceShXGVFahwZWs2pGwJ
         ebPsDQ78Ot6YbUAr2UxnzwJ//40YYfuwQd8h3LALUoNEYgo9cuVVcUIWwgfLaYs/Oic0
         iarYWAGfmEjCeHxhyywcfwTCQHMeMcYvxbdOpYD2wSP6jE+zq77FLAKCZ4cyHYxtabh+
         Pobv8XIU0mgJmfw83sC2vKbV2L60kEnmhKVgZ22UotRLksI9B/eLwqV1zssLHSTm2512
         +ZDQ==
X-Gm-Message-State: AB4q+uH0M6eKkFOzKHtLozSQCPN5f/Qsl/kb1iMeUMDyjbVSNrlWagL6
	d3oJTy4H0/YyBAK0NH0WKb7k70RvIhybenU9O/lgsorBouT+RfoEAQOgpYUcLonxm9UPWm1RZmc
	Q0ugaMBry09fGqZyltwGUbM1CaDuYbSQ+hh+LM9nO7g==
X-Gm-Gg: AZFdTZcBwFyQpj71+ZuoCWYYK0QXvWGX5Talk+rEh+vRsS0GZAmxOdzegvZtGWA7AcR
	ncobblBUd+Gx5kDG5OdCkuXQbwxqYkGiqz3Hy4ZY67Tkjo5ZEOtslRpGS2vh6RouV0Fg9zbhSQM
	2cmay9gi+VJu0ANeLAaJtOgapORh2G6Oj3oNHtqGp1BtisxQpT0TFJJC7vsWwZWvv6qmOS3S7RJ
	bFbu3jxuN6s6gC9FCRFK19kJlpS9dARKONLCCXijCGekfnanZE11LGzWo7ADsoxRTecuLYXkZzM
	5IDs9A0zk1JByieFct3CsY3P4nDs71H4Iq5x4852PU+OQzLscEsNgKbH62cEzgw4BoAEkSoJ6yr
	Wj8slfyhkwJzTHdYP3XN4rZJWX+xTfFpwsTMc11PlCMlAUoc9bjK7T8Ty+Tgfkt36A/Op7VjABW
	uNMkurigP3r+n4NeOVDC0n4P0CeEC9OHWBRsijti91+AwFmL5PR08gNiDgOiE5Ciat60uOn9pkd
	Ok8ZC8JNd8BJ3wpSdo9ESpWfpxoKTk/kR5Kbl9CH/ZXTg==
X-Received: by 2002:a05:6122:7cc:b0:5f0:4596:8a50 with SMTP id
 71dfb90a1353d-5f1b8242322mr583357e0c.5.1797458526775; Wed, 16 Dec 2026
 14:02:06 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210184843.1791918-3-rjethwani@purestorage.com> <179727713228.3136.12331926405787023867@kernel.org>
In-Reply-To: <179727713228.3136.12331926405787023867@kernel.org>
From: Rishikesh Jethwani <rjethwani@everpuredata.com>
Date: Wed, 16 Dec 2026 14:01:55 -0800
X-Gm-Features: Aa3M54on826mwtZ2Ix1PpcBWTk4UBXMnIhOSN-L-wrwaMmqlDC7wWOod1_XG8B4
Message-ID: <CAKaoeS2=crMdu-7=1=8Wigw-wzkH5XfeL4LWZD5+nD=LumsNyA@mail.gmail.com>
Subject: Re: [PATCH net v5 2/8] tls: device: keep tls_sw_fallback() from
 encrypting its own output
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, kuba@kernel.org, sd@queasysnail.net, 
	john.fastabend@gmail.com, davem@davemloft.net, edumazet@kernel.org, 
	pabeni@redhat.com, horms@kernel.org, andrew+netdev@lunn.ch, 
	willemb@google.com, tariqt@nvidia.com, skhan@linuxfoundation.org, 
	corbet@lwn.net, sdf@fomichev.me, joe@dama.to, alice.kernel@fastmail.im, 
	rdunlap@infradead.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, shuah@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 11:38=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wr=
ote:
>
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in ca=
se
> you want to address the nit picks below when you respin.
>
> Low priority / nit picks for your consideration:
>
> - [Low] The commit message of "tls: device: keep tls_sw_fallback() from
>   encrypting its own output" gives two different prerequisite lists.
> - [Low] The patch adds an early return to tls_sw_fallback() with the
>   comment "Pre-offload data and fallback ciphertext need no encryption".
>
> --
>
> tls: device: keep tls_sw_fallback() from encrypting its own output
>
> With this patch, tls_sw_fallback() returns skbs that do not have
> skb->decrypted set without touching them. complete_skb() now clears
> nskb->decrypted on the fallback output. The goal is to stop the bond and
> its slave from both running software fallback on the same skb after the
> TLS device goes down.
>
> > Backport "tcp: don't add TLS offload data to an unmarked skb" and
> > commit 7a4b2f431908 ("net: don't fragment decrypted skbs") first. Both
> > are needed to keep offload plaintext marked.
>
> [ ... ]
>
> > Cc: <stable@vger.kernel.org> # 5.10.x: 7a4b2f431908: net: don't fragmen=
t decrypted skbs
> > Cc: <stable@vger.kernel.org> # 5.10.x: fc6d80eb5044: tcp: prevent colla=
psing skbs across boundary in rtx queue
>
> [Severity: Low]
>
> Should the body also mention fc6d80eb5044? The body and the trailers give
> different prerequisite lists. The body names the in-series tcp patch and
> 7a4b2f431908 and says "Both are needed". The Cc: stable trailers list
> 7a4b2f431908 and fc6d80eb5044.

Yes. Without fc6d80eb5044 a retransmit collapse can merge post-switch
records into an earlier unmarked skb, and the new early return would
send them in the clear. v6 lists all three in the body:

  Backport "tcp: don't add TLS offload data to an unmarked skb",
  commit 7a4b2f431908 ("net: don't fragment decrypted skbs") and commit
  fc6d80eb5044 ("tcp: prevent collapsing skbs across boundary in rtx
  queue") first. All three are needed to keep offload plaintext marked.

fc6d80eb5044 is already in 5.10.y, 5.15.y and 6.1.y, but the body
should still match the trailers.

> Without fc6d80eb5044, tcp_retrans_try_collapse() or tcp_shift_skb_data()
> can merge an skb queued after the TLS_TX switch into an earlier unmarked
> skb in the rtx queue. The message of that commit says "The merged skb
> keeps decrypted =3D 0 from the earlier skb".
>
> Before this patch, fill_sg_in() failed on such an skb because sync_size
> is negative against the start marker, and the skb was dropped. With the
> new early return in tls_sw_fallback():
>
>         if (!skb_is_decrypted(skb))
>                 return skb;
>
> the merged skb would go out without encryption, and the TLS record
> plaintext would be on the wire.
>
> Mainline already has all three prerequisites, so this only affects
> backports. Could a backporter who reads only the "Both are needed" list
> in the body ship that plaintext leak?
>
> > diff --git a/net/tls/tls_device_fallback.c b/net/tls/tls_device_fallbac=
k.c
> > index b547027cc879f..80732be9a6ba9 100644
> > --- a/net/tls/tls_device_fallback.c
> > +++ b/net/tls/tls_device_fallback.c
>
> [ ... ]
>
> > @@ -371,6 +373,10 @@ static struct sk_buff *tls_sw_fallback(struct sock=
 *sk, struct sk_buff *skb)
> >       s32 sync_size =3D 0;
> >       u64 rcd_sn;
> >
> > +     /* Pre-offload data and fallback ciphertext need no encryption. *=
/
> > +     if (!skb_is_decrypted(skb))
> > +             return skb;
> > +
>
> [Severity: Low]
>
> This isn't a bug, but is the older bypass branch later in
> tls_sw_fallback() still needed?

No, it is unreachable now, for the reasons you give. v4 of this series
had a patch that removed it, together with the start marker special
case in fill_sg_in() that only keeps sync_size for it. I dropped that
patch from the net series because it changes no behaviour and makes
the stable backport bigger. I'll send it to net-next once this lands,
and it removes the stale comment too.

> net/tls/tls_device_fallback.c:tls_sw_fallback() {
>     ...
>         if (fill_sg_in(sg_in, skb, ctx, &rcd_sn, &sync_size, &resync_sgs)=
) {
>                 /* bypass packets before kernel TLS socket option was set=
 */
>                 if (sync_size < 0 && payload_len <=3D -sync_size)
>                         nskb =3D skb_get(skb);
>                 goto put_sg;
>         }
>     ...
> }
>
> After the new early return, only skbs with decrypted=3D1 can get there. O=
n
> a TLS socket, only tcp_sendmsg_locked() sets decrypted=3D1, for
> MSG_SENDPAGE_DECRYPTED. By then tls_set_device_offload() has already
> placed the start marker at write_seq.
>
> tcp_skb_can_collapse() and the check in tcp_sendmsg_locked() refuse to
> mix marked and unmarked data. PSP and the TLS ULP rule each other out via
> sk_has_decrypt_user(). So a marked skb never seems to lie entirely before
> the start marker.
>
> Both comments now say they handle pre-offload data. If the old branch
> were ever reached, it would return an skb that still has decrypted set to
> 1. That contradicts the rule this patch adds in complete_skb(), which
> clears nskb->decrypted on fallback output.
>
> Could that branch be removed, or its comment updated?
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261210184843.1791918-1-rjethwani%40purestorage.com
