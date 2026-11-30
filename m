Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796003254;
	b=mM3gyk6OnZqJs81MTkuovVYEeDalNZD0ogeN6l7axqgefO0n3dPTH1dCt39Sy0dDZRae
	 gmdaJXiuQ/hTW91T/E3XiXDUQGD88LrvSKr+/3DilAcsZsrp8iE7haTRem3TIA7jEUML/
	 7wLEEZKiXI9NdTe8pjhgjqjNELrMZ/wdJ0zEbXnl/KhSxz2zMvaqYX2zvKA+sVPoNUMTp
	 6zR+wk+TZNIu6odAWfoU7RCbuxztuj6vc4dA4j56uAdMKbnqvt6RSOLuZ5/wM/OHZVlTi
	 JlvmlTVvvJXLdXQU4ozfqIuVOjRsfrIMV4f/SlMAHCie/BvwpmKm0Ki6MOOiO6LHM6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796003254;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=wOeKbKSe+K8cU3rtpdZLbJL3QwTKWBqDxIAftX9zvmc=;
	b=BkSoFuU+3QlKI7xeYWB6U59fpt0YBO1WeV4+zfbPW5RNSztLqLfkN3s1DfHUDC7/Rh7K
	 +zGK/t7L5k2hkAiawzt+ySx9lNxma6cMgKMSlTam+nmUWzcBREylcQezkI18CoFukXfkS
	 GW/0ukrhJXn3EBfj4+Z1QybuuSbRkxtTV7Fj8jiEwQljKHTAnjVw/0ECZwA3mTRT5Ux+0
	 nMeMOYjhvBU3LpTvJlBCwmYB6WbiKNFf0n6CkZMRMdBRcQL9cWtVqKxjKUHX8Sfs+bdg2
	 T9LNl3jsDQ74t7irKwx3QlICSnldb3DM8RU5GeE68mGTtA5NC1qDCGk9/KMAWMgzGRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="L4b/exHh";
	arc=none smtp.remote-ip=209.85.215.225
Received: from mail-pg1-f225.google.com (mail-pg1-f225.google.com [209.85.215.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 700BD606A31C
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 01:47:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 700BD606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=L4b/exHh
Received: by mail-pg1-f225.google.com with SMTP id 41be03b00d2f7-cde5a7d7849so4238106a12.0
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 17:47:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796003253; x=1796608053;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wOeKbKSe+K8cU3rtpdZLbJL3QwTKWBqDxIAftX9zvmc=;
        b=0yXgbE7K43F8EVCzr6EhUb2BeQBopSiROSeSxKjbBp0psE+mQ5Wm3+oYgUp4dM5HYy
         r0njPFdzLYpRWoqp7du+qlUREZ/OO8/2dI0Lh4MoL5fT/sXZ0B/WOQooTzAfjoSCazEO
         nVBsIeQlFE4aiSzta9+Jt2klw/CiBqVGhmk7IVfLpHQ8JOSydVGCdeYtdqeJl4Dq/1gQ
         rou0A1OB0KdRo+QNGhF9UH8osGxTLcNRfqi/vRxtw12kAHpJ1v9sqecdazKrrWsQDhcL
         1v9CI7fY/8dKGDNKtUjLQwbJgePhxYq0n8eicsYqhOqGZ99VTp/aYsVNTZIzFU5PSnSu
         ePKg==
X-Forwarded-Encrypted: i=1; AL+hErGVRTS9jU4NSCONruguA9kRKsVhjmhRsB5bpvJhmu8cQQQFTBeCB0oKCZetovpyCKlCOIntlyk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/0U4MmM9pZUZiHTjuSfD8NTYz4Djkehc+PYFUzLD9P+ZQffONe
	DimTC3LIfh++x7XgRGLFiUF1rbuiO1Ia24L1bKwHjjArTpAPLqpJvHHlTO0kHrkHK+fBNjzZk6V
	72OBF95L8u8pyuub2yetDeccWhV48Qtw4idKo0IpOzw6XAIzniAAshEX5h3WN3kYCHqdW7/0QCY
	aOnGRdMuYTfOoAkdRX8swcDMhyxuT3b69HPQXO6zjWSDlFNizalqgvtzxHj6IvX1GBnmXCxMCmt
	KypXouy4Q==
X-Gm-Gg: AZFdTZfU1QAjjq0WABPirvXSbrsbimKZLjXDoEN4ipOYj6HD+w1prs9EY9B96lklt2M
	WIRxlVQenOvD7p+7QdHUuj10wkMGKGlJ9tuw5h68ueuysBSHRIqVjCjsu3w29VGgIpaS725xwb+
	E+z2pHA+kGUcTc2Ef0Qj4v2/DI7b22Ng/7O2oaulday8LT2XSHFIFqqIRy9JlNIH5vgVcZBpQJR
	QN/Ij9Z7SS34Mbj7svC3e75hJJaEK/M8iHOClPGf60xKLuB9x/QZ+B+3NcwiFqJfa3hSmTnyOdt
	jUGaBAV3FkMFR/yXtqeD3jiySKkTevMdr47IugxEd/z7IVXNS4vmb+KxD7QMwzrfNxml3yIgYZD
	dOt8mBWkQYOjb1jSKlhfk5Ztg1y0uSeUsdsbwjIEhEbNsHhdTmBbSmKjrcjgqKL8ZCAtGLapNtf
	GaMGB2oV+DOosIvGMOU/5JOwooWRvZsMaXXA==
X-Received: by 2002:a17:90b:388b:b0:3b4:574:3bd6 with SMTP id 98e67ed59e1d1-3b41c982e09mr31725385a91.66.1796003252721;
        Sun, 29 Nov 2026 17:47:32 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b41ff67243sm10531164a91.3.2026.11.29.17.47.32
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 29 Nov 2026 17:47:32 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5eab0467c89so10907894e0c.2
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 17:47:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796003251; x=1796608051; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wOeKbKSe+K8cU3rtpdZLbJL3QwTKWBqDxIAftX9zvmc=;
        b=L4b/exHh8oBy/F47rxV54KKR2v275g7fpDYGm37gAnrwN+NiwqGG4/YW1z3Jpy/3Dn
         47QSPetkJ6BfANWb5NhcQ6icz0PkNwMvsSIJBs+3egptSio9PMSck0s2T8ozqCKxQsJ0
         T8m4iXG0VzvzrNtRuBOMQD0OGH0IfEhsAiAnM=
X-Forwarded-Encrypted: i=1; AL+hErEEg1bEenr37TvfKj70ARB7IZEaNakdi9MCfty6bjQ6kns9s+RtRbGr8e8CbtJW+F8WGIzQYb8=@vger.kernel.org
X-Received: by 2002:a05:6122:2192:b0:5ec:7589:f9e0 with SMTP id 71dfb90a1353d-5ee8af4a3d9mr21162116e0c.11.1796003251404;
        Sun, 29 Nov 2026 17:47:31 -0800 (PST)
X-Received: by 2002:a05:6122:2192:b0:5ec:7589:f9e0 with SMTP id
 71dfb90a1353d-5ee8af4a3d9mr21162115e0c.11.1796003251008; Sun, 29 Nov 2026
 17:47:31 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125115434.2080590-11-vikas.gupta@broadcom.com> <179595640978.3146.2248814989251776899@kernel.org>
In-Reply-To: <179595640978.3146.2248814989251776899@kernel.org>
From: Vikas Gupta <vikas.gupta@broadcom.com>
Date: Mon, 30 Nov 2026 07:17:19 +0530
X-Gm-Features: Aa3M54qBi5FkvoHQmxA-_vGV-K2FwMBXSoH0GX4BX23ssiXHNNe0mUErxfo2toc
Message-ID: <CAHLZf_tbkX8GWLJjfg2s1R0+1OVLG5uYFpEOQuuPKS2vYCZ9Dg@mail.gmail.com>
Subject: Re: [PATCH net-next v10 10/10] bnge: add cpu_rmap support for IRQ affinity
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, edumazet@google.com, kuba@kernel.org, 
	pabeni@redhat.com, andrew+netdev@lunn.ch, horms@kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	bhargava.marreddy@broadcom.com, rahul-rg.gupta@broadcom.com, 
	vsrama-krishna.nemani@broadcom.com, rajashekar.hudumula@broadcom.com, 
	dharmender.garg@broadcom.com, ajit.khaparde@broadcom.com
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="000000000000d6066006617497bd"

--000000000000d6066006617497bd
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,
  There is a valid issue (High) in this patch so I will send v11.

Thanks,
Vikas

On Sun, Nov 29, 2026 at 6:16=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 1 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [High] RX ring 0's slot in the aRFS cpu_rmap is never filled, so aRFS
>   still steers flows on ring 0's CPU to the wrong RX queue.
> - [Medium] The teardown in bnge_free_cpu_rmap() assumes each reader loads
>   rx_cpu_rmap once, but set_rps_cpu() loads it twice.
>
> --
>
> bnge: add cpu_rmap support for IRQ affinity
>
> When CONFIG_RFS_ACCEL and NTUPLE are enabled, this patch allocates a
> cpu_rmap for the RX IRQ vectors, which turns aRFS on for bnge. At open,
> NQ0 (requested at probe) is added to the rmap first, so each vector's
> rmap index matches its RX ring index. If adding an IRQ to the rmap fails,
> aRFS is turned off for all rings.
>
> > diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c b/drivers=
/net/ethernet/broadcom/bnge/bnge_netdev.c
> > index de7320521a3e0..b031b3c0af0b4 100644
> > --- a/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c
> > +++ b/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c
>
> [ ... ]
>
> > @@ -2569,6 +2583,50 @@ static void bnge_nq_free_irq(struct bnge_net *bn=
, struct bnge_napi *bnapi)
> >       irq->requested =3D 0;
> >  }
> >
> > +#ifdef CONFIG_RFS_ACCEL
> > +/* set_rps_cpu() reads rx_cpu_rmap under rcu_read_lock(). Hide the poi=
nter and
> > + * wait for readers that already loaded it before the rmap is freed.
> > + */
> > +static void bnge_free_cpu_rmap(struct bnge_net *bn)
> > +{
> > +     struct cpu_rmap *rmap =3D bn->netdev->rx_cpu_rmap;
> > +
> > +     if (!rmap)
> > +             return;
> > +
> > +     WRITE_ONCE(bn->netdev->rx_cpu_rmap, NULL);
> > +     synchronize_net();
> > +     free_irq_cpu_rmap(rmap);
> > +}
>
> [Severity: Medium]
> Does this sequence give the protection the comment describes?
>
> set_rps_cpu() in net/core/dev.c loads dev->rx_cpu_rmap twice, with two
> separate plain loads:
>
> net/core/dev.c:set_rps_cpu() {
>     ...
>         if (!skb_rx_queue_recorded(skb) || !dev->rx_cpu_rmap ||
>     ...
>         rxq_index =3D cpu_rmap_lookup_index(dev->rx_cpu_rmap, next_cpu);
>     ...
> }
>
> Suppose the WRITE_ONCE(..., NULL) above lands on another CPU between
> those two loads. The reader passes the NULL check, then reloads NULL, and
> cpu_rmap_lookup_index() dereferences a NULL rmap. Because
> synchronize_net() runs after the store, it can't prevent this.
>
> To hit this, a reader has to be in set_rps_cpu() for this netdev while
> bnge_free_cpu_rmap() runs. That can happen from
> bnge_close_core()->bnge_free_irq(), or from the irq_cpu_rmap_add()
> failure path in bnge_nq_add_cpu_rmap().
>
> bnge's own NAPI is already disabled by then. Skbs injected into the
> device with a recorded rx queue can still reach get_rps_cpu(), though.
> One example is a TC bpf_redirect() with BPF_F_INGRESS into bnge, which
> goes through __dev_forward_skb()->netif_rx(). is_skb_forwardable() only
> checks IFF_UP, and __dev_close_many() clears that flag only after
> ndo_stop returns. This also needs RPS/RFS and NTUPLE to be configured,
> and the window is narrow.
>
> The double load is in core code. Would set_rps_cpu() need to read
> rx_cpu_rmap once with READ_ONCE() for this teardown to be safe? If not,
> should the comment here be changed so it doesn't overstate what the
> sequence guarantees?
>
> [ ... ]
>
> > @@ -2616,6 +2678,13 @@ static int bnge_request_irq(struct bnge_net *bn)
> >               netdev_err(bn->netdev, "bnge_setup_interrupts err: %d\n",=
 rc);
> >               return rc;
> >       }
> > +
> > +     /* NQ0 is requested at probe, before the rmap exists, and is not =
one
> > +      * of the open NQs below. Add it first, so that the rmap index of
> > +      * every vector is its RX ring index.
> > +      */
> > +     bnge_nq_add_cpu_rmap(bn, bn->bnapi[0]);
>
> [Severity: High]
> Does RX ring 0's slot in the rmap ever get filled in?
>
> NQ0's vector was bound and given its affinity hint at probe, while
> dev->rx_cpu_rmap was still NULL:
>
> bnge_nq0_init()
>   bnge_nq_request_irq()
>     bnge_nq_add_cpu_rmap()      <- returns early, rmap is NULL
>     request_irq()
>     irq_set_affinity_hint(irq->vector, irq->cpu_mask)
>
> At open, irq_cpu_rmap_add() only calls cpu_rmap_add() and
> irq_set_affinity_notifier(). irq_set_affinity_notifier() installs
> desc->affinity_notify but does not schedule an initial notification.
> irq_set_affinity_locked() schedules one only when the affinity changes.
> So it looks like cpu_rmap_update(rmap, 0, ...) never runs for NQ0.
>
> This also goes against the kernel-doc for irq_cpu_rmap_add():
>
>   Must be called in process context, after the IRQ is allocated but
>   before it is bound with request_irq().
>
> The open NQs avoid this, because bnge_nq_request_irq() adds the notifier
> before it calls irq_set_affinity_hint().
>
> alloc_irq_cpu_rmap() starts every CPU at CPU_RMAP_DIST_INF. When rings
> 1..N-1 get their notifications, NQ0's CPU would therefore be assigned to
> the nearest other ring.
>
> For flows consumed on ring 0's CPU, wouldn't
> set_rps_cpu()->cpu_rmap_lookup_index() then return some ring k !=3D 0?
> bnge_rx_flow_steer() would then program the NTUPLE filter for that other
> ring.
>
> free_irq_cpu_rmap() removes NQ0's notifier at close. That means this
> would happen again on every open, unless something outside the driver
> changes NQ0's affinity (irqbalance, or a write to /proc/irq).
>
> The comment above and the commit message say the NQ0 handling stops aRFS
> from steering flows to the wrong RX queue. The slot order looks right,
> but slot 0 doesn't seem to get populated.
>
> Could NQ0's affinity be applied again after irq_cpu_rmap_add() succeeds?
> One option is to call irq_set_affinity_hint() again for NQ0's vector.
> Another is to seed slot 0 directly with cpu_rmap_update() from the IRQ's
> current affinity.
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261125115434.2080590-1-vikas.gupta%40broadcom.com

pw-bot: cr

--000000000000d6066006617497bd
Content-Type: application/pkcs7-signature; name="smime.p7s"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="smime.p7s"
Content-Description: S/MIME Cryptographic Signature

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
ZKzsTDzWEhPsCM5DcbMg/B7eD9n+rBWHxsk+yKJKdkLpkpTKdxxTd1Y5Ln+k5KCTjxlCUQQ7Q2Zz
qYU8bfRq5ZMwUVJD3NZCqEKbEIgSX2vXFS61zdPwnLyHyaC/erAWmgHLu4kzpk/V10NcnUjX9FYK
f/Ggi9MeMNG20gEIUbCg3RgYf89YLXUJDOuoz/Yajw/VuiVlwS81wF44DmJhAVcGzrI00uydpksG
oQY2qVlhYsvNTqU2V/uaBrKQnyM0PkU140cCAwEAAaOCAdwwggHYMA4GA1UdDwEB/wQEAwIFoDAM
BgNVHRMBAf8EAjAAMIGTBggrBgEFBQcBAQSBhjCBgzBGBggrBgEFBQcwAoY6aHR0cDovL3NlY3Vy
ZS5nbG9iYWxzaWduLmNvbS9jYWNlcnQvZ3NnY2NyNnNtaW1lY2EyMDIzLmNydDA5BggrBgEFBQcw
AYYtaHR0cDovL29jc3AuZ2xvYmFsc2lnbi5jb20vZ3NnY2NyNnNtaW1lY2EyMDIzMGUGA1UdIARe
MFwwCQYHZ4EMAQUDAzALBgkrBgEEAaAyASgwQgYKKwYBBAGgMgoDAjA0MDIGCCsGAQUFBwIBFiZo
dHRwczovL3d3dy5nbG9iYWxzaWduLmNvbS9yZXBvc2l0b3J5LzBBBgNVHR8EOjA4MDagNKAyhjBo
dHRwOi8vY3JsLmdsb2JhbHNpZ24uY29tL2dzZ2NjcjZzbWltZWNhMjAyMy5jcmwwIwYDVR0RBBww
GoEYdmlrYXMuZ3VwdGFAYnJvYWRjb20uY29tMBMGA1UdJQQMMAoGCCsGAQUFBwMEMB8GA1UdIwQY
MBaAFAApNp5ceroPry1QLdugI4UYsKCSMB0GA1UdDgQWBBQI6pBWVwIN47wGrC1m7lYfqN94QjAN
BgkqhkiG9w0BAQsFAAOCAgEAOdSnSEyuTvTtsnmEilB0JfgRKx1MM7kNdv0pfWcINJhssfHD8Fc5
wm+JzenYR9yJAkntX0Lr9yv+OG0Jqhvy7u9gKljfI4jXO4qxZ2jf1YvI+fDK29/NV3JAQuipT3Vs
IxBI73CQO11VwMePOTsUNM1s+9cWT5zLuqOEEu+95jRo5KEtH1/4nahrToLU1Y+flylsBaAUhB72
KoBBzdewa+psa32lY8X23AWDoczIlUBmPt0hmApBvHOUCYszSiBu4/VhVDuq2iMBtnYAj2j9Q7Ct
pZHPj6fQv247S9dTDDym05r8arHAsUw7B29KvPfxeaqexL4gwQQjIsfdZeh88XYLXA+mvEej6OlO
YO3546G7bczFxIjO6V9RrvYEeAb+n7udXYymuIm02XtxIkr/Uk0gRuFoOpG2Dw1OH8xsOUER1+16
qGb2QKMgaKL/IIM3gXAuCxNVBOT+Fj/wh5hw7MFvTTXPFA8IKusoHZYpxdrr9xjoJ/wt6j4/E6K4
IO/WuSc4nM6kshiwIu5c6r97213ZtJFOrjoITiBIYFP0WQsTsEbWvaBX/7daT5IVr9rvCOCk2JA8
bOWwP4OYXCKJY5nZOntb0ECSI7RM0kGelGY4MAD42+OBWHxKU1Qvt5WK4kIXdKpdFp9Drv17PyCU
dR4AvAJyWnkqZyi5QuRg/hMxggJXMIICUwIBATBiMFIxCzAJBgNVBAYTAkJFMRkwFwYDVQQKExBH
bG9iYWxTaWduIG52LXNhMSgwJgYDVQQDEx9HbG9iYWxTaWduIEdDQyBSNiBTTUlNRSBDQSAyMDIz
Agxt8eaxmNwH4eu5pUowDQYJYIZIAWUDBAIBBQCggccwLwYJKoZIhvcNAQkEMSIEIEfNtj7cmXlB
BcY1OoBLFugOsMlnWlAA+Y0OBzIAPO4nMBgGCSqGSIb3DQEJAzELBgkqhkiG9w0BBwEwHAYJKoZI
hvcNAQkFMQ8XDTI2MTEzMDAxNDczMVowXAYJKoZIhvcNAQkPMU8wTTALBglghkgBZQMEASowCwYJ
YIZIAWUDBAEWMAsGCWCGSAFlAwQBAjAKBggqhkiG9w0DBzALBgkqhkiG9w0BAQcwCwYJYIZIAWUD
BAIBMA0GCSqGSIb3DQEBAQUABIIBABNOUzvZNy2Sh2LsUUbzYIDBVHtA7E17u6Y2YGTji4BO+UeU
Z3oG3g4gNGsdVCSe6qt4TUcEprV8bzWo6C8kXwouqCIVyXsSs0+kkfcI+EDu5Ma5qf/6YBmHIwBP
EuvujUdgMjLH+t8ZDWzhbMjBbtJGUxNFuzySim8gIOA9XiWs4qg2uuKW3NgZHxH5ThnZVcfp0eG+
UBuWVP6tH2qewJnEfMRstKDD9MV6jxw2oyg23tFoeb/pMv1yont8XQSiEQoWAF0xmzSYqP1TQEgR
a8/KkvoVgTA7r+S8/+GUPi+N5+iLbpmmJ2A5FUFsbczn6kZCrBFYC1fcXrgvxQ1xSk8=
--000000000000d6066006617497bd--
