Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798530285;
	b=2OXo5+08pgv26PZo5SfnXzBQ7XP41qDZXOJEB3Nv1u2/YzqD5aWy87PCeLxs2x55hYzc
	 lmaCat2Z75UmGxn9ppTQmtyUyZ2Ww0vxTMDPEW3xeI2BLZua7pWFxJyLXY07w53Mic+BK
	 TtlTZtA2HPjjGou0+pFb9bXrnwaFSy4RL/ell1B2+u3Xg9MMdXvUaLfUkmcFodNfwgrul
	 32K1VeYdARTqysV2TKv/uwhNwm7ZuDzRB4ach1zeDYPv1UZLKcplI7yQOIIdZQz+fOGad
	 7UTh2OUzTHa/2rF8nhBTO4vDVOrYRnwhR+X5jhbmdCkqKAxUnC48KNmrZcIFrF6yQyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798530285;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=7vdCMU98DNKd8FZ7Xk0YknWzi11YqkiKpSBr7SB/pGQ=;
	b=nSZD4O7vIy8u/XFwXHoyuq+4iJiLfcYVYTLmvRoQFo4TWGMaSZ8Bi/wsT1lSRTQTMFBI
	 tsSdniGwiiKeS5SdQF/XlC+1nNBPBOT2Q4iib0PcrvO2eX3DNDx0Klo5YhIS714P+7J/Z
	 0Km4VHrIbxUO+GuqUc4S9CsEFKMha0T4Qd8FqixHJCRcZ4YQpH4k4KwPWmzI2pBhbfMSv
	 Rab7oHJmtG/q3Za4Oru5lzFrxAVMQK+OcfyN7ogEzHVSe0+74wX1bG9OuBfOQqkoEADQO
	 fkuzhG3O4gkKok/PbAUO/ad/taN7bnJ1rVvYXSyByOGuA9ebST1RZPfeR5Uunbrxwkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=gDCDIxVN;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7435606A69E
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 07:44:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7435606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=gDCDIxVN
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b9c2ca9474so2681803a91.0
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 23:44:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798530284; x=1799135084;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7vdCMU98DNKd8FZ7Xk0YknWzi11YqkiKpSBr7SB/pGQ=;
        b=kv8RD1mZc0thiHrhhdZysp6wMnmK7WvNkeAmHW0iQp6L9SZhZdEWZhkBbv96OC+Srx
         pl7OK4yJgz33nP9XYiQ0aJUDTwQEw1ekGFCgwzTcYFgj32k6sRincQI1sBHMAJkaZFnH
         a+xPa+SF3Zp0yY+uB+eF7IUnhonUcPnLTsp04xFuqwb06/SsqEK5QdXF/SDyxtbna5Ui
         PpcYwjzz27iE5+RLoClyZ1X8TBl88u9tux6KxbDy4M9HPSaClWWOk0sVs+vW2A+MYiWH
         TExRaO6kpXivMUVxPmBn9JpM7GZYwAJnaDBci6rlSQ5BuQfJGCCCsRIWuG8rn4TlVzWq
         30lw==
X-Forwarded-Encrypted: i=1; AL+hErG7yxVlMO7ROX9s7N9mqYhzcD26DlQGZTWmvbwjgZ528eVKpb+AN9tH84SEe+nD5zSmp6fPc4k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSDlQ9IJGYswJBnRx4XTh7ZW+IsyBXYFNlRu/EZlF48dvN7M2W
	ui1GAK8X8y/4BBlrD2E7mJx2l6EuZaGlC77aAgkPAqg0mjsoosRazltwKWHCn/JhnyDiJI9pE2N
	HTQlVNhQmY/HNGMHKPCAaiJHq1JiHs8XEnY/CIVwKaE/8eS9G6MeYF56bIRz2pwd5s0ufuAevu1
	heo56ZazybEro3njx8HIZ7v01Oznfawh7Q/Srcr0+1P/Fjx1neYCsu9w5Kt6MshF90VOcPPRXgD
	RqFi+zMyHI=
X-Gm-Gg: AZFdTZeqf41Dp0xooRuHI8cs4hN2QNhhHq6QqNuePe4lCvULdrLIt6eXuDL00YBn0A2
	NIY7h+b6JQNKQtlQOEcUgXJN6BW6oxpX3L766bvfNMd+5ualTuKu8v39u6q7aoHtNB+mo81CoPp
	OUIyosbginhAkQoNkQTyK6EIm0MW0Bne+mQYMOoz3VWMj0Whym3uxtfixrU2+hqjGCiJ8kwvHYv
	fSgxc4c+P36zTV2asnC0fyW2mBAac4e1/Zc9DQUwuLrfdbhV54mlVoqB3TwkQtR3IvdbvnAYeKo
	XMBkwJa5ee9sGb4bMuzgD5OxSEVlwtbHwvhohzVwIYFwJQ/WhxaqMBE+dDYxYRFB4rx7bv5xS+e
	/bN/OZ/2H3NRYTEo4QW1HA/ds5dXRcp/NBVbgzlS47ZjDaanI40p67NdZEIWJ8h9bZgSHHJchAZ
	aZfVxVZDEZYPr0JRaXfD/utjgLOQjAwoAcMjubUPLef7tsPA==
X-Received: by 2002:a17:90a:6c90:b0:3bb:bc5b:a344 with SMTP id 98e67ed59e1d1-3bbbc6ae7d3mr11855863a91.44.1798530284034;
        Mon, 28 Dec 2026 23:44:44 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bb6b9960absm19943405a91.5.2026.12.28.23.44.43
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 28 Dec 2026 23:44:44 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cd60e4e8bc3so4660107a12.1
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 23:44:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798530282; x=1799135082; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7vdCMU98DNKd8FZ7Xk0YknWzi11YqkiKpSBr7SB/pGQ=;
        b=gDCDIxVNnA/+XzDGybfKLYuDO6jSzU7r312VgHcQr24K4/XBOdkantPqxm+5uKSe+G
         dlth7MVH8ZT5gfH5RLvLSxVXybSejt94vb0QHnVxjsikBiJ21lMh6U/cUgpxeMab34+/
         FngIEN7iv+UmDF82fPJva0sbrPZ6gsuDn3IO4=
X-Forwarded-Encrypted: i=1; AL+hErHqHYKHC12f1vG8Va90s+CB/9mswWFM8nTNuF4r9l9z+MMQWTXyyjD9GVoCDAB8BP6K5Nsaz4I=@vger.kernel.org
X-Received: by 2002:a05:6a00:1495:b0:8e3:d926:3bee with SMTP id d2e1a72fcca58-8f274c6505emr19220131b3a.19.1798530282170;
        Mon, 28 Dec 2026 23:44:42 -0800 (PST)
X-Received: by 2002:a05:6a00:1495:b0:8e3:d926:3bee with SMTP id
 d2e1a72fcca58-8f274c6505emr19220115b3a.19.1798530281658; Mon, 28 Dec 2026
 23:44:41 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261225054647.2304552-4-pavan.chebbi@broadcom.com> <179852427461.2435140.11265935870371514301@kernel.org>
In-Reply-To: <179852427461.2435140.11265935870371514301@kernel.org>
From: Pavan Chebbi <pavan.chebbi@broadcom.com>
Date: Tue, 29 Dec 2026 13:14:30 +0530
X-Gm-Features: Aa3M54pAdABVI_jNMseQ5txHV-eeI5CTyOGeK8VXGpJcbCqxXtrx6UIn6plhLaA
Message-ID: <CALs4sv3kKFX_TZGoQLzGruEFxh-cnr-PX3AEX0-7QGLC4TXdHQ@mail.gmail.com>
Subject: Re: [PATCH net v4 3/4] bnxt_en: Propagate MRU update errors in queue
 stop and start
To: netdev-bot+sashiko@kernel.org
Cc: michael.chan@broadcom.com, kuba@kernel.org, andrew+netdev@lunn.ch, 
	andrew.gospodarek@broadcom.com, davem@davemloft.net, edumazet@kernel.org, 
	netdev@vger.kernel.org, pabeni@redhat.com
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="0000000000009cd0230663c0f6ae"

--0000000000009cd0230663c0f6ae
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 11:34=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wr=
ote:
>
> Thank you for your contribution! Sashiko AI review found 7 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 2 =C2=B7 Medium: 3 (2) =C2=B7 Low: 2
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> New issues:
> - [High] A transient VNIC_UPDATE failure while a memory provider is being
>   removed can put the old provider-backed queue back into service after=
=E2=80=A6

Same as the Critical one on the unwind patch. Restarting the saved queue
when the new one fails is what netdev_rx_queue_reconfig() does for every
driver. io_close_queue() ignoring the error from netif_mp_close_rxq() and
unmapping anyway is not specific to bnxt. Before this patch, a failed
VNIC_UPDATE was silently ignored and left RX dead on that VNIC.

> - [High] After a failed MRU clamp, bnxt_queue_stop() releases the queue
>   on the stated basis that this stops the ring from posting the caller's=
=E2=80=A6

As in the review of the DMA stop patch, this follows the close-path
handling from commit a21be382802e, which also stops DMA only on -EBUSY.

> - [Medium] The second cancel_work_sync(&cpr->dim.work) in
>   bnxt_queue_stop() does not guarantee that DIM work can no longer be=E2=
=80=A6

The second cancel narrows the window, it does not claim to close it.
Before this patch there was only the cancel while NAPI was still enabled,
and the close path does not cancel after disabling NAPI at all. Running
net_dim() after napi_complete_done() is how bnxt_poll_p5() has always
worked

> - [Medium] bnxt_set_queue_vnics_mru() returns at the first VNIC whose
>   clamp fails, and bnxt_queue_stop() then frees the RX and AGG rings=E2=
=80=A6

Stopping at the first failure when clamping was changed in v4 after
review. A failed clamp already schedules a reset, which reprograms the
VNICs, so clamping the rest gains little.

> - [Low] The commit message says a failed clamp schedules "a reset that
>   restores every VNIC", and the comment in bnxt_queue_stop() says the=E2=
=80=A6
> - [Low] The comment above synchronize_net() in bnxt_queue_stop(), "Make
>   sure NAPI sees that the VNIC is disabled", no longer matches the code.

v5 will take care.

>
> Confirmed issues, not fixed yet:
> - [Medium] In this patch, the second cancel_work_sync(&cpr->dim.work) in
>   bnxt_queue_stop() can drop DIM work that is queued but has not run,=E2=
=80=A6

As noted in the review itself, this is fixed by the next patch in the
series, "bnxt_en: Restart DIM after cancelling its work".

--0000000000009cd0230663c0f6ae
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
MjAyMwIMClwVCDIzIfrgd31IMA0GCWCGSAFlAwQCAQUAoIHHMC8GCSqGSIb3DQEJBDEiBCDWXWBM
PofPc+xMyHvOFQAjyHfcOnx8MB3+89sV+DVI6DAYBgkqhkiG9w0BCQMxCwYJKoZIhvcNAQcBMBwG
CSqGSIb3DQEJBTEPFw0yNjEyMjkwNzQ0NDJaMFwGCSqGSIb3DQEJDzFPME0wCwYJYIZIAWUDBAEq
MAsGCWCGSAFlAwQBFjALBglghkgBZQMEAQIwCgYIKoZIhvcNAwcwCwYJKoZIhvcNAQEHMAsGCWCG
SAFlAwQCATANBgkqhkiG9w0BAQEFAASCAQCQ706xjBrU20ngwuri0GCkd/R+fgNU5kopes0UHW0n
H1ah6EkfLy7a0ba5w7rOHzWZH/Epq5CEz7SfaaNsfpPXBrQBlEtLmFl0V3cpLFqLvRG3kcZIS55B
+qBZCWYu0l8tdDZDhlBS73VCfwjONjGNfrxTxIDcZhsnv5TYtTgyq9WNj2mS1plu6plNGizCv/ot
ycjfgycgyvb8cMR4w03KY1OgQ+hdSHjxXY16faQY8dhOHcUSd4+NW2uc/TThXFDf11vK4Vk+cps7
pxojB3V4AuU8hCiZnkU/cGcF+o1cPIwj6uDQyl4AV1kstXJlKsC1+tMPVt4arUWJBBI4l3K7
--0000000000009cd0230663c0f6ae--
