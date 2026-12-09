Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796847445;
	b=RCryIAxAfzO46fqGUaX6qozsCU9zdy8zbjQdGoEbfH5sA3wicSgT327W2Ej+7bpTkRyb
	 vP5Q6riNfVvJ2L7DbXB8z0EgpMJG/JmJDyi66LJzWvH8uhGLdxXuT86eNEssF+3tdakhu
	 CsGK/QURIPayb2XToHeqbYpQ7Szk4aTsAsPlI0rL+kHS88HHIMib7phZ+v1dGx4ix6ct3
	 7Nc8z/WmI6lDl4Zsa2AueOJ6QvOhiB5KGD1OwpbcN3wtphc1TL+hU4OiZH3zNsmTgP2IY
	 PfzhI+Ny78QmSY1WM4KhEbVfAMaOusjfEG1QGIicivsPq3S3Le2LTx8L1f283w83WdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847445;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:X-DetectorID-Processed:
	 Content-Type;
	bh=7p5rkA3i8BCY4K0rGxIMT9YRpRyMH6ETX53gLcqCNcs=;
	b=oWl1jZ0d8mrzrEMkHQdUqnC8GWLPCVj+fc37z4VpqlMnvBwPljPzo1nxKL6dIeO9vOwT
	 YOKSXUgldrWmWgD1Urxl32TWU1dShli5cn8asOiqKxcA7P3RO0Yn2cYAtSIshQOYSplh/
	 wgTWRT146A38YZNHeQ7QZP8eadTcJFKVjtIP9Z86HkhJ5yh0rgH2sb+uzgMWQEoxBuHi3
	 NhsewPYoyK9VMlGVRonsnc608nTinjGTXuAX3yyQgw3FRGEkQ2/GYCylSVOR4am6DE/gE
	 E5v3c8qW11PG7ei4ALbP6P1EWJTSwnTHngPI4SsqcgPwZGWvD2A6/8o5GlV6rF0yn/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=h5LAEYmg;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39CCA606A33C
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 20:17:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39CCA606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=h5LAEYmg
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so901361a91.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 12:17:24 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796847444; x=1797452244;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7p5rkA3i8BCY4K0rGxIMT9YRpRyMH6ETX53gLcqCNcs=;
        b=orbPgKcgDCZeLb/M28si/0AAft8h9JPxkr2f51AJW97PQzGzSZ5iSW8FFiwQ7eleLR
         HQh1wPZXpFZDge1YtzCdzkytV+YtdH34Wf0kimo0W4l7nIwT3YlgKvJSrDLgFakyjl5D
         VfjD1UMoP8/7zXLiY+oEnPa2xB+JwYuEeISuslSlOxb+zikvo/izYt58j3F3m/8ajrKy
         11H6XQpZFo8uGoHofF9JzMSsb68VQ7DoLhTODaVzplHBGM2vhXiaUnPWDIggVbZVS95M
         JApjexLBvrxz3eISTEiyAhpmy5PMI35vHDW4D1SHiNoTXKb04iILdU95NDz94DXbDxp8
         TyTA==
X-Forwarded-Encrypted: i=1; AL+hErFLFB7WXsfCZKYM2e7090dh1TX+6CJDH2K8tFnMtycqnSpXQ7Z707omaZQ+wpDGTLMrvkCiV+k=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8bGwSqlphiDfg/oCl+nKmD+/kSLEEdziXVK18tHrK29fT0nYb
	CBfktIIVTUlmEY4bmStqve0nWCSe3dcbY2IOvgmRh0R8ENgERmNkbH6YNyBagCGHaRv87d3jm9g
	dI/Xb5kHKeKWwnZulJIOI4PEQhFUsU4ZFE2+q13MuYy52tzl//g9HqywO9TMOPSxleQ0chGYPMI
	s0pteMYQU2Fiam+/0vW8uP9YCJ9SU3xP3U6LQDgcI9jJ7JsNosUcYF52poWAZnxsphsTlIiGwhN
	tUtCu12UWM=
X-Gm-Gg: AZFdTZc1jJuKY41x52OYeeKAtXxKyfR0DJz48/26zzlTd3ISMlLe+EfoioVxJxv0bkH
	YlYB/+IiWCLJNg0aiCSHLy9yMpfDGIQRisYWM2WuLYOBhOf8DOag3F2+kOF/aqB996NXWgqh6dt
	weJflKpoxqX3+H6qdta8N/u7r/+m0OlL7e4kZcuVRQxLRjP3n66JM7dAEA2zAGoweGqmKdqXPij
	ebGVcKjtKxiW4W7JfBvgt3R5kWQ2cPNbvUts99vvFBZ9u91lRyK0iT9Z35vDeWgrP9Ll2BsDrTH
	eJF8pwtZ/F6hl0enycaKVzbrKIMmCQNW5QVw09pZthIqec72Mf7/uLiA6zqgDzGELJLTDjsuA6n
	2U9UfXtceCuc9K00qX09X6d9UG1sjG/8d5T5aaXErx+6sWwRtwy6KbsnlFuHgCsVITCntWTn3nW
	/usJxgcZGADcgNsNMi5RlrgzVSZkzn2lBjZmspJw==
X-Received: by 2002:a17:90b:3b47:b0:3b0:ab34:afc8 with SMTP id 98e67ed59e1d1-3b86f3cccccmr4177864a91.20.1796847444368;
        Wed, 09 Dec 2026 12:17:24 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-125.dlp.protect.broadcom.com. [144.49.247.125])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b89cf61dc8sm265881a91.0.2026.12.09.12.17.23
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
        Wed, 09 Dec 2026 12:17:24 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c52763ecaa5so81194666b.3
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 12:17:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796847442; x=1797452242; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7p5rkA3i8BCY4K0rGxIMT9YRpRyMH6ETX53gLcqCNcs=;
        b=h5LAEYmgFhtful6ktsreROSNZCnI3ViPLOCgxOBQiBIhJlH0IDWNffI28KxYXXTo7f
         8tlj3MK4Tiyglu/MVAR/0SWWNkiMgKNzoqdwAA6u/s71cePlVi9gwK+C00LNS5h/INm/
         1MA5FUSi1HX1qYGRT4MT/GI0eLsSKE7sdaf/8=
X-Forwarded-Encrypted: i=1; AL+hErEvVpXSAO4RDiMIjbgzWjuCZ5iL0EXjeXhENmKnXqzwT1TtYsPUjxZ4S2l2RunZzTMyCdMW7rU=@vger.kernel.org
X-Received: by 2002:a17:907:60d1:b0:c25:504a:1e25 with SMTP id a640c23a62f3a-c559644b93emr294852166b.13.1796847442221;
        Wed, 09 Dec 2026 12:17:22 -0800 (PST)
X-Received: by 2002:a17:907:60d1:b0:c25:504a:1e25 with SMTP id
 a640c23a62f3a-c559644b93emr294851166b.13.1796847441814; Wed, 09 Dec 2026
 12:17:21 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207223627.1713589-1-joe@dama.to> <179677014147.3148.6877685575941883901@kernel.org>
 <axmY34PbZOk3zLq2@devvm20253.cco0.facebook.com>
In-Reply-To: <axmY34PbZOk3zLq2@devvm20253.cco0.facebook.com>
From: Michael Chan <michael.chan@broadcom.com>
Date: Wed, 9 Dec 2026 12:17:10 -0800
X-Gm-Features: Aa3M54onLDC0EmQZyD6WD1C-Z9pm4yXOxt84OVsSHjtIQwvodGedSWSHtUqO0GQ
Message-ID: <CACKFLimRaUpfmEzbLNSBPV+mwXs9Kxrvj5A893R4qc40mwWxig@mail.gmail.com>
Subject: Re: [PATCH net] bnxt_en: Re-arm the NQ after a netpoll poll
To: Joe Damato <joe@dama.to>, netdev-bot+sashiko@kernel.org, netdev@vger.kernel.org, 
	michael.chan@broadcom.com, pavan.chebbi@broadcom.com, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, bjorn@kernel.org
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="000000000000872b190662392547"

--000000000000872b190662392547
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 10:07=E2=80=AFAM Joe Damato <joe@dama.to> wrote:
>
> On Tue, Dec 08, 2026 at 10:49:01PM +0000, netdev-bot+sashiko@kernel.org w=
rote:
> > [Severity: Medium]
> > Does this arm the NQ on every netpoll poll, including idle polls where
> > raw_cons =3D=3D cpr->cp_raw_cons? Before this patch, an idle budget 0 p=
oll
> > wrote no NQ doorbell at all.
> >
> > This could matter in the driver-internal close path. __bnxt_close_nic()
> > stops TX first, then tears down the rings, and only disables NAPI after
> > that:
> >
> > __bnxt_close_nic()
> >     bnxt_tx_disable(bp);
> >     ...
> >     bnxt_shutdown_nic(bp, irq_re_init);
> >         bnxt_hwrm_ring_free()
> >             bnxt_disable_int_sync(bp);
> >             /* NQs are then freed in firmware */
> >     ...
> >     bnxt_disable_napi(bp);
> >
> > This close path runs from the reset task, from ethtool ring and channel
> > changes, and from the FW reset close. None of these take
> > npinfo->dev_lock, and netif_running() stays true throughout.
> >
> > With a netconsole bound to a P5+ device, the TX queues are stopped at
> > this point. __netpoll_send_skb() then calls netpoll_poll_dev() over and
> > over, which reaches bnxt_poll_p5(napi, 0) while NAPI is still enabled.
> >
> > Could a netpoll poll in that window re-arm an NQ that
> > bnxt_disable_int_sync() has just disarmed?

I think this is actually not an issue for TX/RX rings.  When we call
bnxt_disable_int_sync() in bnxt_hwrm_ring_free(), the TX/RX/RX AGG
rings have been freed already.  That means we have seen the last entry
(HWRM_DONE) in the corresponding completion rings.  These completion
rings will not generate any more NQEs, so netpoll should not see any
more NQEs at this point.

The one remaining source of NQEs is the async events from the FW.  I
need to check if async events are still possible at this point.  Async
events only go to the first NQ.

>
> I think this is real. I dunno. Maybe a v2 would look like:
>
>   if (raw_cons !=3D cpr->cp_raw_cons) {
>           cpr->cp_raw_cons =3D raw_cons;
> -         BNXT_DB_NQ_P5(&cpr->cp_db, raw_cons);
> +         if (budget)
> +                 BNXT_DB_NQ_P5(&cpr->cp_db, raw_cons);
> +         else
> +                 BNXT_DB_NQ_ARM_P5(&cpr->cp_db, raw_cons);

I think this looks right mainly to fix Sashiko's first issue.  We
don't want to arm the NQ if IRQs aren't supposed to be enabled (e.g.
in busy polling mode).  I think this is the right fix, regardless of
whether we still get async events on NQ 0 during close.

--000000000000872b190662392547
Content-Type: application/pkcs7-signature; name="smime.p7s"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="smime.p7s"
Content-Description: S/MIME Cryptographic Signature

MIIVWQYJKoZIhvcNAQcCoIIVSjCCFUYCAQExDzANBglghkgBZQMEAgEFADALBgkqhkiG9w0BBwGg
ghLGMIIGqDCCBJCgAwIBAgIQfofDCS7XZu8vIeKo0KeY9DANBgkqhkiG9w0BAQwFADBMMSAwHgYD
VQQLExdHbG9iYWxTaWduIFJvb3QgQ0EgLSBSNjETMBEGA1UEChMKR2xvYmFsU2lnbjETMBEGA1UE
AxMKR2xvYmFsU2lnbjAeFw0yMzA0MTkwMzUzNTNaFw0yOTA0MTkwMDAwMDBaMFIxCzAJBgNVBAYT
AkJFMRkwFwYDVQQKExBHbG9iYWxTaWduIG52LXNhMSgwJgYDVQQDEx9HbG9iYWxTaWduIEdDQyBS
NiBTTUlNRSBDQSAyMDIzMIICIjANBgkqhkiG9w0BAQEFAAOCAg8AMIICCgKCAgEAwjAEbSkPcSyn
26Zn9VtoE/xBvzYmNW29bW1pJZ7jrzKwPJm/GakCvy0IIgObMsx9bpFaq30X1kEJZnLUzuE1/hlc
hatYqyORVBeHlv5V0QRSXY4faR0dCkIhXhoGknZ2O0bUJithcN1IsEADNizZ1AJIaWsWbQ4tYEYj
ytEdvfkxz1WtX3SjtecZR+9wLJLt6HNa4sC//QKdjyfr/NhDCzYrdIzAssoXFnp4t+HcMyQTrj0r
pD8KkPj96sy9axzegLbzte7wgTHbWBeJGp0sKg7BAu+G0Rk6teO1yPd75arbCvfY/NaRRQHk6tmG
71gpLdB1ZhP9IcNYyeTKXIgfMh2tVK9DnXGaksYCyi6WisJa1Oa+poUroX2ESXO6o03lVxiA1xyf
G8lUzpUNZonGVrUjhG5+MdY16/6b0uKejZCLbgu6HLPvIyqdTb9XqF4XWWKu+OMDs/rWyQ64v3mv
Sa0te5Q5tchm4m9K0Pe9LlIKBk/gsgfaOHJDp4hYx4wocDr8DeCZe5d5wCFkxoGc1ckM8ZoMgpUc
4pgkQE5ShxYMmKbPvNRPa5YFzbFtcFn5RMr1Mju8gt8J0c+dxYco2hi7dEW391KKxGhv7MJBcc+0
x3FFTnmhU+5t6+CnkKMlrmzyaoeVryRTvOiH4FnTNHtVKUYDsCM0CLDdMNgoxgkCAwEAAaOCAX4w
ggF6MA4GA1UdDwEB/wQEAwIBhjBMBgNVHSUERTBDBggrBgEFBQcDAgYIKwYBBQUHAwQGCisGAQQB
gjcUAgIGCisGAQQBgjcKAwwGCisGAQQBgjcKAwQGCSsGAQQBgjcVBjASBgNVHRMBAf8ECDAGAQH/
AgEAMB0GA1UdDgQWBBQAKTaeXHq6D68tUC3boCOFGLCgkjAfBgNVHSMEGDAWgBSubAWjkxPioufi
1xzWx/B/yGdToDB7BggrBgEFBQcBAQRvMG0wLgYIKwYBBQUHMAGGImh0dHA6Ly9vY3NwMi5nbG9i
YWxzaWduLmNvbS9yb290cjYwOwYIKwYBBQUHMAKGL2h0dHA6Ly9zZWN1cmUuZ2xvYmFsc2lnbi5j
b20vY2FjZXJ0L3Jvb3QtcjYuY3J0MDYGA1UdHwQvMC0wK6ApoCeGJWh0dHA6Ly9jcmwuZ2xvYmFs
c2lnbi5jb20vcm9vdC1yNi5jcmwwEQYDVR0gBAowCDAGBgRVHSAAMA0GCSqGSIb3DQEBDAUAA4IC
AQCRkUdr1aIDRmkNI5jx5ggapGUThq0KcM2dzpMu314mJne8yKVXwzfKBtqbBjbUNMODnBkhvZcn
bHUStur2/nt1tP3ee8KyNhYxzv4DkI0NbV93JChXipfsan7YjdfEk5vI2Fq+wpbGALyyWBgfy79Y
IgbYWATB158tvEh5UO8kpGpjY95xv+070X3FYuGyeZyIvao26mN872FuxRxYhNLwGHIy38N9ASa1
Q3BTNKSrHrZngadofHglG5W3TMFR11JOEOAUHhUgpbVVvgCYgGA6dSX0y5z7k3rXVyjFOs7KBSXr
dJPKadpl4vqYphH7+P40nzBRcxJHrv5FeXlTrb+drjyXNjZSCmzfkOuCqPspBuJ7vab0/9oeNERg
nz6SLCjLKcDXbMbKcRXgNhFBlzN4OUBqieSBXk80w2Nzx12KvNj758WavxOsXIbX0Zxwo1h3uw75
AI2v8qwFWXNclO8qW2VXoq6kihWpeiuvDmFfSAwRLxwwIjgUuzG9SaQ+pOomuaC7QTKWMI0hL0b4
mEPq9GsPPQq1UmwkcYFJ/Z4I93DZuKcXmKMmuANTS6wxwIEw8Q5MQ6y9fbJxGEOgOgYL4QIqNULb
5CYPnt2LeiIiEnh8Uuh8tawqSjnR0h7Bv5q4mgo3L1Z9QQuexUntWD96t4o0q1jXWLyrpgP7Zcnu
CzCCBYMwggNroAMCAQICDkXmuwODM8OFZUjm/0VRMA0GCSqGSIb3DQEBDAUAMEwxIDAeBgNVBAsT
F0dsb2JhbFNpZ24gUm9vdCBDQSAtIFI2MRMwEQYDVQQKEwpHbG9iYWxTaWduMRMwEQYDVQQDEwpH
bG9iYWxTaWduMB4XDTE0MTIxMDAwMDAwMFoXDTM0MTIxMDAwMDAwMFowTDEgMB4GA1UECxMXR2xv
YmFsU2lnbiBSb290IENBIC0gUjYxEzARBgNVBAoTCkdsb2JhbFNpZ24xEzARBgNVBAMTCkdsb2Jh
bFNpZ24wggIiMA0GCSqGSIb3DQEBAQUAA4ICDwAwggIKAoICAQCVB+hzymb57BTKezz3DQjxtEUL
LIK0SMbrWzyug7hBkjMUpG9/6SrMxrCIa8W2idHGsv8UzlEUIexK3RtaxtaH7k06FQbtZGYLkoDK
RN5zlE7zp4l/T3hjCMgSUG1CZi9NuXkoTVIaihqAtxmBDn7EirxkTCEcQ2jXPTyKxbJm1ZCatzEG
xb7ibTIGph75ueuqo7i/voJjUNDwGInf5A959eqiHyrScC5757yTu21T4kh8jBAHOP9msndhfuDq
jDyqtKT285VKEgdt/Yyyic/QoGF3yFh0sNQjOvddOsqi250J3l1ELZDxgc1Xkvp+vFAEYzTfa5MY
vms2sjnkrCQ2t/DvthwTV5O23rL44oW3c6K4NapF8uCdNqFvVIrxclZuLojFUUJEFZTuo8U4lptO
TloLR/MGNkl3MLxxN+Wm7CEIdfzmYRY/d9XZkZeECmzUAk10wBTt/Tn7g/JeFKEEsAvp/u6P4W4L
sgizYWYJarEGOmWWWcDwNf3J2iiNGhGHcIEKqJp1HZ46hgUAntuA1iX53AWeJ1lMdjlb6vmlodiD
D9H/3zAR+YXPM0j1ym1kFCx6WE/TSwhJxZVkGmMOeT31s4zKWK2cQkV5bg6HGVxUsWW2v4yb3BPp
DW+4LtxnbsmLEbWEFIoAGXCDeZGXkdQaJ783HjIH2BRjPChMrwIDAQABo2MwYTAOBgNVHQ8BAf8E
BAMCAQYwDwYDVR0TAQH/BAUwAwEB/zAdBgNVHQ4EFgQUrmwFo5MT4qLn4tcc1sfwf8hnU6AwHwYD
VR0jBBgwFoAUrmwFo5MT4qLn4tcc1sfwf8hnU6AwDQYJKoZIhvcNAQEMBQADggIBAIMl7ejR/ZVS
zZ7ABKCRaeZc0ITe3K2iT+hHeNZlmKlbqDyHfAKK0W63FnPmX8BUmNV0vsHN4hGRrSMYPd3hckSW
tJVewHuOmXgWQxNWV7Oiszu1d9xAcqyj65s1PrEIIaHnxEM3eTK+teecLEy8QymZjjDTrCHg4x36
2AczdlQAIiq5TSAucGja5VP8g1zTnfL/RAxEZvLS471GABptArolXY2hMVHdVEYcTduZlu8aHARc
phXveOB5/l3bPqpMVf2aFalv4ab733Aw6cPuQkbtwpMFifp9Y3s/0HGBfADomK4OeDTDJfuvCp8g
a907E48SjOJBGkh6c6B3ace2XH+CyB7+WBsoK6hsrV5twAXSe7frgP4lN/4Cm2isQl3D7vXM3PBQ
ddI2aZzmewTfbgZptt4KCUhZh+t7FGB6ZKppQ++Rx0zsGN1s71MtjJnhXvJyPs9UyL1n7KQPTEX/
07kwIwdMjxC/hpbZmVq0mVccpMy7FYlTuiwFD+TEnhmxGDTVTJ267fcfrySVBHioA7vugeXaX3yL
SqGQdCWnsz5LyCxWvcfI7zjiXJLwefechLp0LWEBIH5+0fJPB1lfiy1DUutGDJTh9WZHeXfVVFsf
rSQ3y0VaTqBESMjYsJnFFYQJ9tZJScBluOYacW6gqPGC6EU+bNYC1wpngwVayaQQMIIGjzCCBHeg
AwIBAgIMZh03KTi4m/vsqWZxMA0GCSqGSIb3DQEBCwUAMFIxCzAJBgNVBAYTAkJFMRkwFwYDVQQK
ExBHbG9iYWxTaWduIG52LXNhMSgwJgYDVQQDEx9HbG9iYWxTaWduIEdDQyBSNiBTTUlNRSBDQSAy
MDIzMB4XDTI1MDYyMDEzNDk1NloXDTI3MDYyMTEzNDk1NlowgdcxCzAJBgNVBAYTAlVTMRMwEQYD
VQQIEwpDYWxpZm9ybmlhMREwDwYDVQQHEwhTYW4gSm9zZTEZMBcGA1UEYRMQTlRSVVMrREUtNjYx
MDExNzENMAsGA1UEBBMEQ2hhbjEQMA4GA1UEKhMHTWljaGFlbDEWMBQGA1UEChMNQlJPQURDT00g
SU5DLjEiMCAGA1UEAwwZbWljaGFlbC5jaGFuQGJyb2FkY29tLmNvbTEoMCYGCSqGSIb3DQEJARYZ
bWljaGFlbC5jaGFuQGJyb2FkY29tLmNvbTCCASIwDQYJKoZIhvcNAQEBBQADggEPADCCAQoCggEB
AKkz4mIH6ZNbrDUlrqM0H0NE6zHUgmbgNWPEYa5BWtS4f4fvWkb+cmAlD+3OIpq0NlrhapVR2ENf
DPVtLUtep/P3evQuAtTQRaKedjamBcUpJ7qUhBuv/Z07LlLIlB/vfNSPWe1V+njTezc8m3VfvNEC
qEpXasPSfDgfcuUhcPR+7++oUDaTt9iqGFOjwiURxx08pL6ogSuiT41O4Xu7msabnUE6RY0O0xR5
5UGwbpC1QSmnBq7TAy8oQg/nNw4vowEh3S2lmjdHCOdR270Ygd7jet8WQKa5ia4ZK4QdkS8+5uLt
rMMRyM3QurndiZZJBipjPvEWJR/+jod8867f3n0CAwEAAaOCAd0wggHZMA4GA1UdDwEB/wQEAwIF
oDAMBgNVHRMBAf8EAjAAMIGTBggrBgEFBQcBAQSBhjCBgzBGBggrBgEFBQcwAoY6aHR0cDovL3Nl
Y3VyZS5nbG9iYWxzaWduLmNvbS9jYWNlcnQvZ3NnY2NyNnNtaW1lY2EyMDIzLmNydDA5BggrBgEF
BQcwAYYtaHR0cDovL29jc3AuZ2xvYmFsc2lnbi5jb20vZ3NnY2NyNnNtaW1lY2EyMDIzMGUGA1Ud
IAReMFwwCQYHZ4EMAQUDAzALBgkrBgEEAaAyASgwQgYKKwYBBAGgMgoDAjA0MDIGCCsGAQUFBwIB
FiZodHRwczovL3d3dy5nbG9iYWxzaWduLmNvbS9yZXBvc2l0b3J5LzBBBgNVHR8EOjA4MDagNKAy
hjBodHRwOi8vY3JsLmdsb2JhbHNpZ24uY29tL2dzZ2NjcjZzbWltZWNhMjAyMy5jcmwwJAYDVR0R
BB0wG4EZbWljaGFlbC5jaGFuQGJyb2FkY29tLmNvbTATBgNVHSUEDDAKBggrBgEFBQcDBDAfBgNV
HSMEGDAWgBQAKTaeXHq6D68tUC3boCOFGLCgkjAdBgNVHQ4EFgQUJbO/Fi7RhZHYmATVQf6NlAH2
qUcwDQYJKoZIhvcNAQELBQADggIBABcLQEF8mPE9o6GHJd52vmHFsKsf8vRmdMEouFxrW+GhXXzg
2/AqqhXeeFZki82D6/5VAPkeVcgDeGZ43Bv89GHnjh/Vv0iCUGHgClZezpWdKCAXkn698xoh1+Wx
K/c/SHMqGWfBSVm1ygKAWkmzJLF/rd4vUE0pjvZVBpNSVkjXgc80dTZcs7OvoFnt14UgvjuYe+Ia
H/ux6819kbi0Tmmj5LwSZW8GXw3zcPmAyEYc0ZDCZk9QckL5yPzMlTAsy0Q+NMVpJ8onLj/mHgTk
Ev8zt1OUE8MlXZj2+wgVY+az2T8rGmqRU2iOzRlJnc86qVwuwjL9AA9v4R13Yt8zYyA7jL0NiBNP
WaOSajKBB5Z/4ZVtcvOMILD1+G+CVZX7GUWERT9NRXw/SyIEMU59lFbuvy4zxe3+RbOleCgp3pze
q8HE2p9rkOJT3MkCNLxe+ij4RytIvPQXACsZeLdfTDUnjeXCDDJ9KugVhuqMelAZc4NissPz8FOn
2NK++r5/QamlFqYRhsFxSBIvhkh2Q/hD3/zy4j17Yf/FUje5uyg03FblSBOk2WYpRpXEuCpyn5pb
bYVIzfhQJgwGfO+L8BAeZIFjO1QL3s/zzn+RBlTl4wdDzh8L9eS+QEDhMcSsqb4fFRDbsoVuRjpx
R5MunSUzk4GcmmM19m7oHhPGeKwIMYICVzCCAlMCAQEwYjBSMQswCQYDVQQGEwJCRTEZMBcGA1UE
ChMQR2xvYmFsU2lnbiBudi1zYTEoMCYGA1UEAxMfR2xvYmFsU2lnbiBHQ0MgUjYgU01JTUUgQ0Eg
MjAyMwIMZh03KTi4m/vsqWZxMA0GCWCGSAFlAwQCAQUAoIHHMC8GCSqGSIb3DQEJBDEiBCAgEQwn
HB78oihQ5tSYF2vGkZhoj3ewq9Et4KnAiAgl6TAYBgkqhkiG9w0BCQMxCwYJKoZIhvcNAQcBMBwG
CSqGSIb3DQEJBTEPFw0yNjEyMDkyMDE3MjJaMFwGCSqGSIb3DQEJDzFPME0wCwYJYIZIAWUDBAEq
MAsGCWCGSAFlAwQBFjALBglghkgBZQMEAQIwCgYIKoZIhvcNAwcwCwYJKoZIhvcNAQEHMAsGCWCG
SAFlAwQCATANBgkqhkiG9w0BAQEFAASCAQBuxmiNTFbhLU1ZNQn/rG1rUd8tCmfJvV8sZwSzvuPx
FxQEVDdWDKKNNQ8MOxMgmzmlsyfmB1BuNCMInD9pXcCZRwdzcYKg9WqxPnosqJdE9+EAq/MKP2bD
6zB/yiUfFrVjYYCuCzq8eVvpi9Z4OXqBIcYx3fml9zNv3YeKD1SA9in4x69c0WeqsjfoXcnkT90i
8lBPOfnM/TGYjCd6CmOZJ5jRDEPTWAeyJLxVXWMOYJNHz+R1yXnvTn5INBdD7HtAB/0H7hOpDaTR
ZIoJh8u6SchLad+4KFLrrnU2QYgGDIhitb0fmfOZsrvG6vLJu8MVc48tv1hHG+tMYVXTyUWi
--000000000000872b190662392547--
