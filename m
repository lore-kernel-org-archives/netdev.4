Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796483998;
	b=3qQ5vJZU59kHbfLUVeWR0cKVkJ147+PtWOcJc0qxp07tI6ULCEDBimBHENheMiwwo9P1
	 NtC2xUBt2my91sSHB29yS8EpBhS4tinWhZ6Np7xfdN3L2WyRbdR8PRfB0KT98n4y8bXtz
	 qAWznBBZGLxkGGZgSwbOtk/ry5CDdF2p8WJjRvK3rKjrzY0hhvb9w1zj5gD4RGw0xJKIS
	 W4q4SlVQNCi9Mtp2/lRtrN6RlL4Jp+7MFasuX6enfl4nryORvqe8HlIB8V4/L2dz9kqE6
	 QpBMwbvgIfKNOMX6Ys4GXRpbgsRTVsmESkMFuRDXjfE6qT7ttyAnnIH74NlUFmskx9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796483998;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:X-DetectorID-Processed:
	 Content-Type;
	bh=alItNgRuLFblpy/3qhYzlahEhByoknEhGixeJIYmJow=;
	b=Ibz5dZ+EuQnSYqWSmN9lroVuBH6R3QRU5GxOO5Z/lzRHTkQolmM+RCqA5gp820b67aBJ
	 gNBvbc4wqd2Ckkwb4ZAuP4hculb6gao0yap0MWgmwfQh2P76e2IOiT4VyRJ5Jxl5cNyul
	 cKxzqdytEWaZVWDhP/5IVZQknMYtZbcQ//DcdIYfddXr2u6Y6AvfjXESIRxw5oen3I7p8
	 9JAjsvvKi6Le46jQoHcNsC18Dq2D8ENNlK+iCsobnLy5CcKvDH8vb6vOKiMYs19HIK7k5
	 p+obyzFl3q0DyVX40QdIwnqkOUb4lT10sArVuxXuSrObqgUl5A7etJZERLsDlOIicvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=I01bbaRp;
	arc=none smtp.remote-ip=209.85.215.225
Received: from mail-pg1-f225.google.com (mail-pg1-f225.google.com [209.85.215.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C59F606A322
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 15:19:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C59F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=I01bbaRp
Received: by mail-pg1-f225.google.com with SMTP id 41be03b00d2f7-ccca948203aso1118495a12.3
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 07:19:57 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796483997; x=1797088797;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=alItNgRuLFblpy/3qhYzlahEhByoknEhGixeJIYmJow=;
        b=xkFytTXSplYO4pz19zu12Hf+QF74m/Q9ZikU4TqLQC3Q9YCtX+GynkZLoKLRyHfgKU
         3HhHH4dAAfDZZAQD0M/cXENawa2ldH5x4blygKBrOJRk3u5WOfHgqrD9DWxrlE7X4Clt
         9EnGgZvO0OTgapvUJyQfgHyBlM9TtpSZpxszfa/uBhmypTe70QzVWn83ipu3cIP8Vc0v
         EtocussQ3mW/m1OPX7RRE/Cb1Jphb4kBYfrvUN3eaQ4a12PxoiMRM5WH/jNiliFnWKUl
         j+0CtoBFexRZZmUwtV+saZuy3pdyurEGDU7eW5VyOyu8VJ7s+qXHbsgyKhtTdf8TDfLE
         j67Q==
X-Forwarded-Encrypted: i=1; AL+hErH6am4o3WzsyQjn9dfGiwH+HeJQfo72gS7ENOiMAUuMeols30OUcZfbKbJrZLTSZC6474CK0O0=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7bXl4dILvUIWrYxEzPU05a+ghyoPK2Kw3vyCywYG3fib0JYer
	1kbJ3+9BbtRC+5Gv4ZRW9Ct5XWrG+qaU3DrGvu8CoPabd2zozDw2Uc6ZzWACrfMIizSZPcsG13J
	UAW5ygLAZYUtj+0QHJKSyDEEya/oQO3u7jAlLhg/LNIsktTqWlmESGaAOPtT3kjB27dS5RUpHQO
	oKKuZMokL0u/SpbdwsuXrxBtlB9gbW2vo+qp1sKHccCB0atbOGwh1UkKlXSj6L/cZ+5/yLm/1Rx
	Of0X3NeU2Dw1A==
X-Gm-Gg: AZFdTZdky9J3Cq0DhwchH3ACTlHf2woBJaFv/vZEm0eStt5JsI5SJHKLZ8iIAfalTE5
	89y2nn9VNWFrlBCgjBOi6uY0QqQul9yqwcuNfAUS1M5OJ9cU6p9xF4h2qETVcadKyZOFVJBsMoc
	8i1XC/JNhZQPOdQf1nLoIrYy49h5ZDiCgDvgU3Ihgl3rRzvmqrwc8p062QOs88YCuMmJ1Ft4Zwu
	yhVqCYjEUG703V1zcCBxanX+GO6jTGFDjc3xaRwbsdS7emaYMUUEk7VDlW44kV+sNqViIdJoqDL
	3k7SOQJPeirODHaL5SYVWTWfHf7OfHLqr3Rqr/O84uXtFoFFMbfRY9YH3muQuqPb5F2kCupbpsL
	fXZiGZGwKvtD52MIUs/4HktxyYjq0/Lbn+gFu8F9ewFr2iarVJ4xz5zH+VX4MOaQ9SoNTrgMoyq
	xqqaeeJa9aSMUzdFFEKvcjtj6G+Mfvbl8Tm7s=
X-Received: by 2002:a17:90b:560e:b0:3b0:a757:e372 with SMTP id 98e67ed59e1d1-3b5e068db22mr4883625a91.47.1796483996622;
        Sat, 05 Dec 2026 07:19:56 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-27.dlp.protect.broadcom.com. [144.49.247.27])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5ddabf677sm3659576a91.0.2026.12.05.07.19.56
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sat, 05 Dec 2026 07:19:56 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b3a74ee77fso1094985a91.0
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 07:19:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796483995; x=1797088795; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=alItNgRuLFblpy/3qhYzlahEhByoknEhGixeJIYmJow=;
        b=I01bbaRpwrHBTdxLVPCCBzTYF4/mBaMpLaFwYBVe+erPj8UC8wevRxM/V/StUClsw1
         RgQTKXzddoWXMxryJsU39EGlmDLdyKhfYCYSlyqK+o5I5vvBLwmfYmBS2ODa1+70VTXN
         NqMm30MQNQ6biswCAyxxYy67e9hsMJYYFilHQ=
X-Forwarded-Encrypted: i=1; AL+hErEEAoXnR1wKPUKf/cPsASloEo7AxzY33l/aOS9b2TO79nwmzA70OjsFeB3UVmxNHPmD/lJ3TEA=@vger.kernel.org
X-Received: by 2002:a17:90b:4b8a:b0:3b5:7edc:2f7b with SMTP id 98e67ed59e1d1-3b5e0688960mr4689938a91.45.1796483994939;
        Sat, 05 Dec 2026 07:19:54 -0800 (PST)
X-Received: by 2002:a17:90b:4b8a:b0:3b5:7edc:2f7b with SMTP id
 98e67ed59e1d1-3b5e0688960mr4689914a91.45.1796483994501; Sat, 05 Dec 2026
 07:19:54 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204200334.2294555-1-joe@dama.to> <CACKFLikOPYrjKj1dBo=3MD0oeQcqCBu02n6=JvZ8uK4FeNfdkw@mail.gmail.com>
 <axNFstlJtPCuGzI/@devvm20253.cco0.facebook.com>
In-Reply-To: <axNFstlJtPCuGzI/@devvm20253.cco0.facebook.com>
From: Pavan Chebbi <pavan.chebbi@broadcom.com>
Date: Sat, 5 Dec 2026 20:49:42 +0530
X-Gm-Features: Aa3M54rZKDVFXs8PsEqCpaPo59S_mZUClhvpXzFePuYXO0NGJoTfqLtvUTvFu4w
Message-ID: <CALs4sv3ncRw0jWDe99stU_9qMMyb8Ju1cfH9YXWkpciQGoqy=g@mail.gmail.com>
Subject: Re: [PATCH net] bnxt_en: Fix NIC lockup caused by stale NQ consumer index
To: Joe Damato <joe@dama.to>, Michael Chan <michael.chan@broadcom.com>, netdev@vger.kernel.org, 
	Pavan Chebbi <pavan.chebbi@broadcom.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="0000000000006333b10661e4866a"

--0000000000006333b10661e4866a
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 4:29=E2=80=AFAM Joe Damato <joe@dama.to> wrote:
>
> On Fri, Dec 04, 2026 at 02:22:49PM -0800, Michael Chan wrote:
> > On Fri, Dec 4, 2026 at 12:03=E2=80=AFPM Joe Damato <joe@dama.to> wrote:
> >
> > > @@ -3419,10 +3420,18 @@ static int bnxt_poll_p5(struct napi_struct *n=
api, int budget)
> > >
> > >                         __bnxt_poll_cqs_done(bp, bnapi, DBR_TYPE_CQ_A=
RMALL,
> > >                                              budget);
> > > +                       nq_moved =3D raw_cons !=3D cpr->cp_raw_cons;
> > >                         cpr->cp_raw_cons =3D raw_cons;
> > > -                       if (napi_complete_done(napi, work_done))
> > > +                       if (napi_complete_done(napi, work_done)) {
> > >                                 BNXT_DB_NQ_ARM_P5(&cpr->cp_db,
> > >                                                   cpr->cp_raw_cons);
> > > +                       } else if (nq_moved) {
> > > +                               /* NAPI stays scheduled (IRQ deferral=
 or busy
> > > +                                * poll) and the NQ is not re-armed, =
but the
> > > +                                * HW must still learn how far it was=
 consumed.
> > > +                                */
> > > +                               BNXT_DB_NQ_P5(&cpr->cp_db, cpr->cp_ra=
w_cons);
> >
> > I will check with the HW/FW teams to understand why this is needed.
> > If we finish polling within budget, the completion rings should be
> > armed and our NQ should be big enough for any new entries without
> > updating the NQ doorbell.  I'll get back to you in a few days.
> > Thanks.
>
> Thanks for taking a look and following up internally.
>
> I agree that a single poll can't overflow the NQ. The problem is that man=
y
> polls in a row can skip the NQ doorbell write.
>
> With defer_hard_irqs, any poll with work_done > 0 resets the defer
> count, so napi_complete_done() keeps returning false under steady
> traffic. Busy poll always returns false. Each of those polls re-arms
> the CQs and consumes the new NQEs, but the consumer index the HW sees
> never moves.
>

I see Bj=C3=B6rn is trying to solve the same problem here:
https://patchwork.kernel.org/project/netdevbpf/patch/20261203112343.3524699=
-1-bjorn@kernel.org/
Michael, should that patch also wait? We should let Bj=C3=B6rn know if so..

--0000000000006333b10661e4866a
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
MjAyMwIMClwVCDIzIfrgd31IMA0GCWCGSAFlAwQCAQUAoIHHMC8GCSqGSIb3DQEJBDEiBCCskZs9
se8aJTUr6A4cRPrEAPDqYxbq5h3V6PmEpNTZ/TAYBgkqhkiG9w0BCQMxCwYJKoZIhvcNAQcBMBwG
CSqGSIb3DQEJBTEPFw0yNjEyMDUxNTE5NTVaMFwGCSqGSIb3DQEJDzFPME0wCwYJYIZIAWUDBAEq
MAsGCWCGSAFlAwQBFjALBglghkgBZQMEAQIwCgYIKoZIhvcNAwcwCwYJKoZIhvcNAQEHMAsGCWCG
SAFlAwQCATANBgkqhkiG9w0BAQEFAASCAQA79gNy6dldu0Fo2tHSihz0Jj22ioqF7QpvhxeB33L3
PSZZccmxGrAjM7gT140we4uZU66gIWBjKXEcpgqOXOhWLMaGSsHrT9cNytw1lQ4UFocdDOBpXE0o
6bJsmvg1FnGV8RBY5pmpa0+cOAYhRVJX3QtWLkNykDCmkjKdYLx6NSy2payU0/1bbPj0qXtCPX+f
wmzRRc7gzhY4wWecS3c3lmWvTWt8mN34Gi0y8syACR+b/jMaYNXNuj1hyfams5Deh34Bf7RFKz+U
VjyM+P5mqG353dalIgwU+UaTldFXFHuQ7TJ/zTObEGuAjqi9yVjuVmZWDcFEFoxPCYSon8IX
--0000000000006333b10661e4866a--
