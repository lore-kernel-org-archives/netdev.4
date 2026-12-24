Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798087737;
	b=BEk7xwZutWLYjpf84Xv0FvRMk6GqT6CqDe9t9wduF/I+J4KG+b6snwVLR8a+M0XNFcJz
	 bqdqeV1d4LcTjtbjM3ILRNRPnV2fVZBLiFs62fAlCuSQMTWxScUc9EQoth7V3LbmTK0r9
	 IHPmyHh3oQg+9BTRdV3TVhvMqk+iilFH2Wow9I8MJ1/m9kWVAWoqTiTUimYkoqEbyeJyc
	 Kf49iaKfLUXCaobF24fOl/8TuX7xxr4mO52mlHIHrcPYubUToq1RST8eDWugktoWeo9i0
	 KyWILpoo2MuYFR0ZeuzK3Ws3FBOFNKCPxDHhmCgeaDiURJUGCeSERbZPn3Dw8D3HmFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798087737;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:X-DetectorID-Processed:
	 Content-Type;
	bh=P+5zbcHlqD+XImRIs3Nr3hyW4Ub6wpw/zdzNS1A5Hjk=;
	b=D6a76B628g3Kwprww6cHvUN7xYt+3Gd2Rnq06xBzzflluXFqn5laAShC4qYzh0C/zjn9
	 6/eWaOs3SSEFWjdMZsaJF92WtQgY/YHZ5AO9f3YumNJ86X7xnTK2lXCsKqNMSswSRRIpg
	 VPYhWIjGB9b2u+JPepIjMMVj5FD3VxDyEydOWGlPG5k359vOcy8dm0PZTOKmKhRApEqFB
	 CciJ6JZgmGfBTZC1mc2qzs6UxG1hLpShp9v5lZHEmehwGr86MUh9T1gKL5UDjQskK2lJm
	 vsyvlqpLd7P+L5bZfUL+OoqYD1Ab1RZEFGQRVKDzJ/yUKeENPKSql1MgugSpIEJi5TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=KPeDKLlp;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35200606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 04:48:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35200606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=KPeDKLlp
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3bbfd658606so553182a91.0
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 20:48:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798087736; x=1798692536;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=P+5zbcHlqD+XImRIs3Nr3hyW4Ub6wpw/zdzNS1A5Hjk=;
        b=Y8mOSMmSiD6yLPU96/kAh/kXsdwoBxOi8lTqWBj9vLIz+5cDH/qrMRZNPsN0ZhPzrG
         GpuMM+BxJVZUn8xLc+ShBjHk9IzSZ4+z0kE+mUXxmdqBrFRRIS98oogTrHozSZUmdEE8
         SggSStqoyyoX1gmHbFlJ77NIyZF2SG1dHtOaTooyZJkxWL0ZAqwUpskQYWvx8XePdnRx
         +U6q0xL1mOJU/B9AvKJADAbzmNxluqC8esHpDfdGl4Z8gDaiS5GsnHCVwuyVN49FTiUj
         BXAMUpwZg7yekNKP3cFeZtdDxrynPPyyLvbvRI+74V2pT0XahvWnJOf75e/An+E9PAyL
         4nqg==
X-Forwarded-Encrypted: i=1; AL+hErGg/XI0NDKqXoH9hngXkHNicvRcbPlT6kABbD/JkYaj8Du9vfh15NTyBXd0PdsMQYR2uS3WPzM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfmg5yWWkr31olrdbVT/N5b0eacI5m6xGsIaX/LOzqVHmHo90I
	1EZJ3vvwZi9zp2OGCJvVvgkS4EIl6c1vYag9cRZnnH+gUAAnE4BIdAvXnydlO5WkNzUO8TIfAGc
	GBsY3HmhvTE67ZHfY6hvs9vRIwL6WQUcE8COHZZKlXluScqYG4ZVTixWz0auA4VKymnBjv6ZqGt
	YMy9y7hM1+Dj1OJDuHP38Htf4m+TFm7Hsr55xszZIqCLgAuATeXTT3WCGL9BxLSfjEiqPtAIHfb
	izI3xpk2Nw=
X-Gm-Gg: AZFdTZdCvwIpQAa6rNYpCVVL/lNkwkjIgdSXyDIwjo1EIEUDfv4wSCANI7oW/F+R6Bt
	gaJRBwbCFlcDLdw6HIVwwtNIlAxaWgxAxot+KSUAd+ALGRFLzjx8oOq9V5TUjLUVKbopF1wBxCY
	TDAFRAS0SLyRln2XLn0w0hTJf/o7FussD8m9RNKNBdPIxXJq1+IjSZtBzjXi97wyROkEhj3MDCP
	/hWexLvTHPAc9TGEaxmwD3QSAlf+9E2HHLERRYnd1pVDqYB7pRWb/kK7V4+MZoH4LjSmKxDdrzr
	AO4Yy49Lx3Fk8a5QtclINvhuP+ELmoQs9VI2LiHuZj/gQ8eWPrsM01EP7z1xMzkFVWroXnfsuaQ
	u2ROpjAkLb0Qh7hdvQn/rnXaiByuhJVMi2FvU2R/+HSUAZ1fAf+kO544wvHQNIkEqMu2e8ZlKH0
	3xg28W6W2K+UP+bMRSvQhcyAUe9v/AFEy1/89I6h5luM8QOCA0
X-Received: by 2002:a17:90b:2b50:b0:3b7:e55d:a1a5 with SMTP id 98e67ed59e1d1-3bbbb6b58e0mr7619796a91.29.1798087736248;
        Wed, 23 Dec 2026 20:48:56 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9afd95b1fsm9507577a91.0.2026.12.23.20.48.55
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 23 Dec 2026 20:48:56 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdb45b4ed6bso2834013a12.3
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 20:48:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798087735; x=1798692535; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P+5zbcHlqD+XImRIs3Nr3hyW4Ub6wpw/zdzNS1A5Hjk=;
        b=KPeDKLlpMyNsbkriafeMk0PENpz8/giGaKnk6W96F8pKbI7LvRLhqo/Zy2u3rSqYxX
         MJDsO7zubFrrMUxuLGoQ0x6+pF0wRwvpnUWcemZCoVkSOHRRu89n1O4zsI74dSu/pQsj
         saNYK7axHFH8hl89paYGDXjDgXlX26RK9iDao=
X-Forwarded-Encrypted: i=1; AL+hErESd0fgarTMhafmrU48FMnk3eoGBQ/u88nt/HZ8yTyDJHLGRwl9hqNX1ILGC1xHFKqqUq0AMOw=@vger.kernel.org
X-Received: by 2002:a17:90b:48:b0:3b4:f457:9e5d with SMTP id 98e67ed59e1d1-3bbbaf8e514mr6460557a91.9.1798087734576;
        Wed, 23 Dec 2026 20:48:54 -0800 (PST)
X-Received: by 2002:a17:90b:48:b0:3b4:f457:9e5d with SMTP id
 98e67ed59e1d1-3bbbaf8e514mr6460542a91.9.1798087734104; Wed, 23 Dec 2026
 20:48:54 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222081921.2190218-1-pavan.chebbi@broadcom.com>
 <20261222081921.2190218-3-pavan.chebbi@broadcom.com> <aywWxlLo+WJ+ZyYa@devvm20253.cco0.facebook.com>
In-Reply-To: <aywWxlLo+WJ+ZyYa@devvm20253.cco0.facebook.com>
From: Pavan Chebbi <pavan.chebbi@broadcom.com>
Date: Thu, 24 Dec 2026 10:18:41 +0530
X-Gm-Features: Aa3M54oPdZ7cNJ7AAB3NA_11ylM0OtExgb_oEU-13mt04MGThp8PEjvKviFgYm4
Message-ID: <CALs4sv02hMwwj3GTmwhhPwTTnTbsmg7hky5b+oTfA0drEC3ipA@mail.gmail.com>
Subject: Re: [PATCH net v3 2/4] bnxt_en: Unwind queue start instead of closing
 the device
To: Joe Damato <joe@dama.to>, Pavan Chebbi <pavan.chebbi@broadcom.com>, michael.chan@broadcom.com, 
	kuba@kernel.org, andrew+netdev@lunn.ch, andrew.gospodarek@broadcom.com, 
	davem@davemloft.net, edumazet@kernel.org, netdev@vger.kernel.org, 
	pabeni@redhat.com
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="000000000000b85e00066359ece7"

--000000000000b85e00066359ece7
Content-Type: text/plain; charset="UTF-8"

<-->
>
> a lot going on in one patch
>

Hi Joe! thanks for the review and the ack..
Yes, it did start as a simple patch in my sandbox, but Sashiko kept
pushing me to harden all the unwind cases, so it has grown somewhat.
Let me make the commit message better, that should help.

<-->

> > +     /* The saved queue was stopped with its ring partly consumed, but the
> > +      * new hardware ring starts at index 0. Post its buffers again from
> > +      * index 0, as bnxt_rx_ring_reset() does.
> > +      */
> > +     if (clone->saved_queue) {
> > +             bnxt_free_one_rx_ring_skbs(bp, rxr);
> > +             rxr->rx_prod = 0;
> > +             rxr->rx_agg_prod = 0;
> > +             rxr->rx_sw_agg_prod = 0;
> > +             rxr->rx_next_cons = 0;
> > +             rc = bnxt_alloc_one_rx_ring(bp, idx);
> > +             if (rc)
> > +                     goto err_reset;
> > +     }
>
> i looked at bnxt_rx_ring_reset (as the comment above mentioned it). got me
> wondering if it's worth refactoring the repeated logic above and in
> bnxt_rx_ring_reset into its own helper instead of repeating it?

Yes, I can add a helper for the repeated code.

<-->

> > +     /* The core has no queue left to restart. The ring memory stays with
> > +      * the driver, so clear the core's copy to have the reset free it
> > +      * once. Release the buffers now, as a memory provider may unmap them
> > +      * as soon as this returns, and discard any completion still pending
> > +      * for them. Enable NAPI again, as the reset disables it.
> > +      */
> > +     memset(clone, 0, sizeof(*clone));
>
> seems like bnxt_queue_mem_alloc also zeros out the clone. idk. maybe it
> doesn't matter, but it feels like reducing the duplicated code might be good.
>

The memset is different from the zeroing in bnxt_queue_mem_alloc().
There, the clone starts as a copy of the live ring, and only the
fields a new queue
must not inherit are reset before it gets its own rings and page pool. Here the
whole copy is cleared so that bnxt_queue_mem_free() skips it because the
driver still uses that ring memory and the reset will free it.

--000000000000b85e00066359ece7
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
AwIBAgIMClwVCDIzIfrgd31IMA0GCSqGSIb3DQEBCwUAMFIxCzAJBgNVBAYTAkJFMRkwFwYDVQQK
ExBHbG9iYWxTaWduIG52LXNhMSgwJgYDVQQDEx9HbG9iYWxTaWduIEdDQyBSNiBTTUlNRSBDQSAy
MDIzMB4XDTI1MDYyMDEzNTM1MloXDTI3MDYyMTEzNTM1MlowgdcxCzAJBgNVBAYTAlVTMRMwEQYD
VQQIEwpDYWxpZm9ybmlhMREwDwYDVQQHEwhTYW4gSm9zZTEZMBcGA1UEYRMQTlRSVVMrREUtNjYx
MDExNzEPMA0GA1UEBBMGQ2hlYmJpMQ4wDAYDVQQqEwVQYXZhbjEWMBQGA1UEChMNQlJPQURDT00g
SU5DLjEiMCAGA1UEAwwZcGF2YW4uY2hlYmJpQGJyb2FkY29tLmNvbTEoMCYGCSqGSIb3DQEJARYZ
cGF2YW4uY2hlYmJpQGJyb2FkY29tLmNvbTCCASIwDQYJKoZIhvcNAQEBBQADggEPADCCAQoCggEB
ANGpTISzTrmZguibdFYqGCCUbwwdtM+YnwrLTw7HCfW+biD/WfxA5JKBJm81QJINtFKEiB/AKz2a
/HTPxpDrr4vzZL0yoc9XefyCbdiwfyFl99oBekp+1ZxXc5bZsVhRPVyEWFtCys66nqu5cU2GPT3a
ySQEHOtIKyGGgzMVvitOzO2suQkoMvu/swsftfgCY/PObdlBZhv0BD97+WwR6CQJh/YEuDDEHYCy
NDeiVtF3/jwT04bHB7lR9n+AiCSLr9wlgBHGdBFIOmT/XMX3K8fuMMGLq9PpGQEMvYa9QTkE9+zc
MddiNNh1xtCTG0+kC7KIttdXTnffisXKsX44B8ECAwEAAaOCAd0wggHZMA4GA1UdDwEB/wQEAwIF
oDAMBgNVHRMBAf8EAjAAMIGTBggrBgEFBQcBAQSBhjCBgzBGBggrBgEFBQcwAoY6aHR0cDovL3Nl
Y3VyZS5nbG9iYWxzaWduLmNvbS9jYWNlcnQvZ3NnY2NyNnNtaW1lY2EyMDIzLmNydDA5BggrBgEF
BQcwAYYtaHR0cDovL29jc3AuZ2xvYmFsc2lnbi5jb20vZ3NnY2NyNnNtaW1lY2EyMDIzMGUGA1Ud
IAReMFwwCQYHZ4EMAQUDAzALBgkrBgEEAaAyASgwQgYKKwYBBAGgMgoDAjA0MDIGCCsGAQUFBwIB
FiZodHRwczovL3d3dy5nbG9iYWxzaWduLmNvbS9yZXBvc2l0b3J5LzBBBgNVHR8EOjA4MDagNKAy
hjBodHRwOi8vY3JsLmdsb2JhbHNpZ24uY29tL2dzZ2NjcjZzbWltZWNhMjAyMy5jcmwwJAYDVR0R
BB0wG4EZcGF2YW4uY2hlYmJpQGJyb2FkY29tLmNvbTATBgNVHSUEDDAKBggrBgEFBQcDBDAfBgNV
HSMEGDAWgBQAKTaeXHq6D68tUC3boCOFGLCgkjAdBgNVHQ4EFgQUxJ6fps/yOGneJRYDWUKPuLPk
miYwDQYJKoZIhvcNAQELBQADggIBAI2j2qBMKYV8SLK1ysjOOS54Lpm3geezjBYrWor/BAKGP7kT
QN61VWg3QlZqiX21KLNeBWzJH7r+zWiS8ykHApTnBlTjfNGF8ihZz7GkpBTa3xDW5rT/oLfyVQ5k
Wr2OZ268FfZPyAgHYnrfhmojupPS4c7bT9fQyep3P0sAm6TQxmhLDh/HcsloIn7w1QywGRyesbRw
CFkRbTnhhTS9Tz3pYs5kHbphHY5oF3HNdKgFPrfpF9ei6dL4LlwvQgNlRB6PhdUBL80CJ0UlY2Oz
jIAKPusiSluFH+NvwqsI8VuId34ug+B5VOM2dWXR/jY0as0Va5Fpjpn1G+jG2pzr1FQu2OHR5GAh
6Uw50Yh3H77mYK67fCzQVcHrl0qdOLSZVsz/T3qjRGjAZlIDyFRjewxLNunJl/TGtu1jk1ij7Uzh
PtF4nfZaVnWJowp/gE+Hr21BXA1nj+wBINHA0eufDHd/Y0/MLK+++i3gPTermGBIfadXUj8NGCGe
eIj4fd2b29HwMCvfX78QR4JQM9dkDoD1ZFClV17bxRPtxhwEU8DzzcGlLfKJhj8IxkLoww9hqNul
Md+LwA5kUTLPBBl9irP7Rn3jfftdK1MgrNyomyZUZSI1pisbv0Zn/ru3KD3QZLE17esvHAqCfXAZ
a2vE+o+ZbomB5XkihtQpb/DYrfjAMYICVzCCAlMCAQEwYjBSMQswCQYDVQQGEwJCRTEZMBcGA1UE
ChMQR2xvYmFsU2lnbiBudi1zYTEoMCYGA1UEAxMfR2xvYmFsU2lnbiBHQ0MgUjYgU01JTUUgQ0Eg
MjAyMwIMClwVCDIzIfrgd31IMA0GCWCGSAFlAwQCAQUAoIHHMC8GCSqGSIb3DQEJBDEiBCBCTu8M
P9HFE0xo71mGVqjLpX1ZiSlMp5npsCUlQXUkCTAYBgkqhkiG9w0BCQMxCwYJKoZIhvcNAQcBMBwG
CSqGSIb3DQEJBTEPFw0yNjEyMjQwNDQ4NTVaMFwGCSqGSIb3DQEJDzFPME0wCwYJYIZIAWUDBAEq
MAsGCWCGSAFlAwQBFjALBglghkgBZQMEAQIwCgYIKoZIhvcNAwcwCwYJKoZIhvcNAQEHMAsGCWCG
SAFlAwQCATANBgkqhkiG9w0BAQEFAASCAQBtND76DV68jIgmxc8ZMbiiBnF93mMUV8htxrUK+eeA
00hbqg6b98m+GHbyS69hk/ohF92ebMgbor/nWoO1CBc+0ui74E5pX+IvXxMFijjBeHNj72IoOvbF
0GF6mbnqSsWXViRmlTAv7I1l9z1x0QO5QlgBKvJn1OJKWORe9D3eFniHbBskCg20Pq1xyUK71M7k
O88cDM6j+RXdA3F0JsPpK/O1xH/edKrvYOwFjszw3RpT00YJfUOca6BisZZkwVjiIZtvzigqRsb5
O0lwSV4QFNncAKA38L25ETnd6lCWEUwGcydEaH9rfHqBc4B+ayyaDV8kEphie0GK2VPP5G1p
--000000000000b85e00066359ece7--
