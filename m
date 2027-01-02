Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798903910;
	b=G63/o1lww4xw5NO66XfskXoQaEUs4D5pAOxr18sfSXkW4Kzjl5V/e2bdMXmCbnItaFDn
	 SEfAb6OOQSrV2Vjo9Rvu1xuLcj219sS5/RUKRezQah+aGAtgLMa6aIEdT6QkJHXiQrh/C
	 /jvbbvp8Qb725p0/EuBVcJzVayyRuA0/njADBYJURozuLuN3U+cEL2ZpsY1rlzQjtQ7us
	 pm39gYNlZn9leHOFhREATGRjq+La+UJQBTa/VzFwGsdCYxHAAT06GEVC6m0XzVXMC1kFU
	 uQW7urm0ioqwCKCczXOIv1IE0g62zKwgxsVk5mnRZ2ZZ+w/ALCy5IEsH3c92CZMDcTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798903910;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=aDXUZ5z01EfyymcpL6X3XUz5fFBbhLp6cRlzg8acStk=;
	b=Hz5tCP9WkWxJWzCQmT67SuOXQ7m9qQ6BmyQsDLlXg9J3Bm/iJhellSarYnVlEu862wbH
	 YIRoLroeeFVf1oQC7m+3V2U9cWPKYuuoqDMkOxSgl7VsQLiOVJEgxO65n2a1pkor5cRu8
	 nw42d6Kk0cwqn+bILkYYE7ddzsCb3RGSRQVrgowjPlpNemxCegUxESXoC0YTN4azAQjrc
	 lnjbtjmUu3txOBFTdsAyTjken5a1OpFCJZxQI1WdAujVYTyC7+9d6oNxMVtpZKGWPfQck
	 6LkucxBgL4VAwuZ+/MDCkmLP/GYjxVczfSooZfVyAy7XW392Q+mRr1OUTpdseEkjDVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=AJbAPFDt;
	arc=none smtp.remote-ip=209.85.215.225
Received: from mail-pg1-f225.google.com (mail-pg1-f225.google.com [209.85.215.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72AB2606A31F
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 15:31:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72AB2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=AJbAPFDt
Received: by mail-pg1-f225.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso4800297a12.0
        for <netdev@vger.kernel.org>; Sat, 02 Jan 2027 07:31:49 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798903909; x=1799508709;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aDXUZ5z01EfyymcpL6X3XUz5fFBbhLp6cRlzg8acStk=;
        b=mUdcB1tY+2VWp/drKQp2fnvDPI6yE2nTx32T2vICnQ5ZsIMRe/QbYZsBGw8+efWA/e
         nyKEdjMilzSB8Ds/XfH70gH5U9RlKrgB83OZNd/Ji4sE9N6xU06arYrNklQAm1T27ZTJ
         i0QBJYCjnd8zemPrOydjXsIrwjcmO0Vlhlj+LMKGlbsoRquHKURDCPk0S4s/UQgmXac7
         RUFSHAIQ9Y+idk/z+A9kLiUV9eyjw7P020rsi2PtS4VP0vUQglpo742f9U9O8wV8azu4
         KaRZPRaR6UwtZs24qeaA6CCU249YuVtmgA6er7zNusAwF/JWXZ5e/KZUEgKWfGxsd/kk
         O2EQ==
X-Forwarded-Encrypted: i=1; AL+hErErN8X+1AJxeW4CJQ2cZ1w25JfX3Zh81MAdJM2D9Nrd1C6W+aOM9ovmf4/2i3sNkfDLYwC34pY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFD0/3d4jferpJpnW7bWtBhXkZtwo7KZy9m0nybfortM3BYhTKp
	9onfxNjuCF5Zz62AnsVHsVBbAty9lpRAjUloPypR0t/u9JJLcsqzmh20Qc8c2V3iRZNJwY/5B0L
	SOjkkAzBAzn7qntf/WDx2hMhn+nq/TsexJKv02xoNV0Gwv+vf1ucBw0PsFffN07dwLjB4RIO0K1
	nZgiEq5Oa0l2lmC7f2qvyZn2DG72IRdl6yKQVE/O/UMKFEc2qAf7Nhi6a0sLVqWJyZVyhO3/Akd
	VdkzRJFSglAcA==
X-Gm-Gg: AZFdTZfdB5qIOaju3fzh4RS8n4oV4tk42lOQUCMj+alVp/l1wLdTb6i0LIG4jhNwkeR
	jAFL1c/0Wld/RxAOHLugSqn0TAHUeHcYtGIrL/xNknUKxn5G3BWuWWEaMY48OBUw6wXNEDSpEQ0
	D55vQk0yu//Rmi/Fz07kpsGvTMvdKjIFG/R25wBTeNFKeSlQ+/KHgN7PzVatfyIxeebujCb2ff4
	IsLhZN6R5LCRZc8iM24WJeCMDXZumGchYgPqjDYhPPv9YSd2LN4ZZJE4zmacKosSq5wQzwj5Bcf
	3X2v/gd/X7y4E0v+VMD9F5DYNe73h4o81wuqKu9YosF8/S8KNTuG7gLQEqdRPQ1LbG+T4p8j8+Y
	LnhEqHp2DJzS0FRpSC0Rx/yUjo5jmeRX0ylnSo2+/DSajY/DzhPD3Bd+qL2bH0RpD9jYJ6sNhMX
	9l7/TO4bvro/ktiiX5yuCY8evp8Mo7X5fo+0Co0RPkH8M=
X-Received: by 2002:a17:90b:1a82:b0:3ab:36c4:b4ff with SMTP id 98e67ed59e1d1-3bbbb4c6810mr27735376a91.24.1798903908491;
        Sat, 02 Jan 2027 07:31:48 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-0.dlp.protect.broadcom.com. [144.49.247.0])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bd0160e0e6sm4217357a91.3.2027.01.02.07.31.48
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sat, 02 Jan 2027 07:31:48 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bcaa0b4972so3472641a91.2
        for <netdev@vger.kernel.org>; Sat, 02 Jan 2027 07:31:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798903907; x=1799508707; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aDXUZ5z01EfyymcpL6X3XUz5fFBbhLp6cRlzg8acStk=;
        b=AJbAPFDtMzQJiHhaihl3a4koA8LOQp+c7Pj4BbbQjtXrECAq4+0h0dLHJghelmcB7Q
         NWxR4NlUglf0ED0P34wDo0VFCRjLb7KhqMegB+bX5qcZMFh1L+N2W3nsg8iyYrG4stbU
         Id5iugX/U5JEEeoG9m++Wek/NFnHpVwXKNoBY=
X-Forwarded-Encrypted: i=1; AL+hErG7/fVP/30XlxeXDIhSootqC62upVgEOa4/92F2/CIST3QUXD28nPZHjXv4X4oB9AY6lCe5Aiw=@vger.kernel.org
X-Received: by 2002:a17:90b:4f88:b0:3be:ee49:f187 with SMTP id 98e67ed59e1d1-3beee49f439mr860774a91.34.1798903906737;
        Sat, 02 Jan 2027 07:31:46 -0800 (PST)
X-Received: by 2002:a17:90b:4f88:b0:3be:ee49:f187 with SMTP id
 98e67ed59e1d1-3beee49f439mr860748a91.34.1798903906137; Sat, 02 Jan 2027
 07:31:46 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229095315.2367916-4-pavan.chebbi@broadcom.com> <179879722039.2435140.12797444048998810455@kernel.org>
In-Reply-To: <179879722039.2435140.12797444048998810455@kernel.org>
From: Pavan Chebbi <pavan.chebbi@broadcom.com>
Date: Sat, 2 Jan 2027 21:01:34 +0530
X-Gm-Features: Aa3M54ovKPOjiO-P5Zt1DSHAgFm8PYAgNr5ORcnPPQppfUHRLzUwbAkU6KBTS_E
Message-ID: <CALs4sv3fSe-j1ciSe0iaD0=8um4Fx6p0UKEX5+iaDqufL0GTGg@mail.gmail.com>
Subject: Re: [PATCH net v5 3/4] bnxt_en: Propagate MRU update errors in queue
 stop and start
To: netdev-bot+sashiko@kernel.org
Cc: michael.chan@broadcom.com, kuba@kernel.org, andrew+netdev@lunn.ch, 
	andrew.gospodarek@broadcom.com, davem@davemloft.net, edumazet@kernel.org, 
	netdev@vger.kernel.org, pabeni@redhat.com
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="00000000000060be9f066417f459"

--00000000000060be9f066417f459
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Jan 1, 2027 at 3:23=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wrot=
e:
>
> Thank you for your contribution! Sashiko AI review found 7 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 4 (1) =C2=B7 Medium: 2 =C2=B7 Low: 1 (1)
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
> - [High] When the clamp fails because BNXT_STATE_FW_FATAL_COND is set,
>   bnxt_queue_stop() releases the queue without anything having stopped=E2=
=80=A6

Same as in the review of the DMA stop patch. With
BNXT_STATE_FW_FATAL_COND set, hwrm_ring_free_send_msg() skips the
firmware and bnxt_stop_dma() returns early, in the close path as well.
Before this patch, queue stop released the queue in the same state, only
without noticing the failed clamp. As noted in my reply to the unwind
patch, this is part of the missing synchronization between firmware
reset handling and the driver's other paths..

> - [Low] The two error messages added to bnxt_set_vnic_mru_p5() print
>   vnic->vnic_id.

They follow the existing message in the same function and the other VNIC
error messages, which also print vnic->vnic_id..

>
> Unanswered issues:
> - [High] A failed clamp always queues BNXT_RESET_TASK_SP_EVENT, even when
>   it failed because BNXT_STATE_FW_FATAL_COND is set and firmware=E2=80=A6

This predates the series. bnxt_tx_timeout() and the ring error paths
already schedule the same reset without checking for a fatal condition,
and the order of the events in bnxt_sp_task() is better fixed
separately.

>
> Confirmed issues, not fixed yet:
> - [Medium] At this commit, the second cancel_work_sync(&cpr->dim.work) in
>   bnxt_queue_stop() can drop a DIM work item that is still pending, and=
=E2=80=A6

As noted in the review itself, this is fixed by the next patch in the
series. It also fixes the same problem in bnxt_cancel_dim(), which predates
the series, so it is kept as a separate patch.

>
> Disputed issues:
> - [High] A failed MRU restore while a memory provider is being removed
>   can bring the provider-backed queue back to life just before its=E2=80=
=A6

Same as in the earlier review. Restarting the saved queue when the new
one fails is what netdev_rx_queue_reconfig() does for every driver.
io_close_queue() ignoring the error from netif_mp_close_rxq() and
unmapping anyway is not specific to bnxt. Before this patch, a failed
VNIC_UPDATE was silently ignored and left RX dead on that VNIC.

> - [High] When the MRU clamp fails, bnxt_queue_stop() releases the queue
>   anyway and relies on HWRM_RING_FREE to stop the hardware from posting=
=E2=80=A6

Same as in the earlier review. This follows the close-path handling from
commit a21be382802e, which also stops DMA only on -EBUSY. Changing that
belongs in a follow-up for both paths.

> - [Medium] The second cancel_work_sync() in bnxt_queue_stop() does not
>   fully stop DIM work from being queued after queue stop.

Yes, it may. The second cancel was added in v2 in response to review, to
narrow the window once NAPI is disabled. bnxt_poll_p5() ran net_dim()
after napi_complete_done() long before this series, and the close path
does not cancel after disabling NAPI at all. Closing the window fully
warrants its own fix, so I'll look at that area separately rather than
extend this series further.

>
> Pre-existing issues:
> - [High] This problem wasn't introduced by this patch, but DIM work can
>   outlive the bnxt_napi memory it is embedded in on the firmware-fatal=E2=
=80=A6

Same as in the earlier review of the DIM patch. This predates the series
and is not changed by it.

> - [Low] This problem wasn't introduced by this patch, but
>   bnxt_vnic_is_active() still reads vnic->fw_vnic_id with a plain load=E2=
=80=A6

This predates the series. yea.. it can be annotated separately, together wi=
th
its writers.

--00000000000060be9f066417f459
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
MjAyMwIMClwVCDIzIfrgd31IMA0GCWCGSAFlAwQCAQUAoIHHMC8GCSqGSIb3DQEJBDEiBCArZc6z
VWN2vojOZvkI4GdWnQvwVHEWdq9dP/+uoxgODTAYBgkqhkiG9w0BCQMxCwYJKoZIhvcNAQcBMBwG
CSqGSIb3DQEJBTEPFw0yNzAxMDIxNTMxNDdaMFwGCSqGSIb3DQEJDzFPME0wCwYJYIZIAWUDBAEq
MAsGCWCGSAFlAwQBFjALBglghkgBZQMEAQIwCgYIKoZIhvcNAwcwCwYJKoZIhvcNAQEHMAsGCWCG
SAFlAwQCATANBgkqhkiG9w0BAQEFAASCAQBDLtk85jXKm2fCX6Nnmy+rwg2h+0Wrzf6GjG9iC/y9
THTCU4oHZtN7wgjwTbgDsPIlohgkpKZq3CCUNkMimmS2+n0xsZliKCFrJs6pDxPdxSWlzv4eUScM
aPrKVRCthzRT7e3rQpVcvoWSDfHqMFwNovA2fTPip8v6oQQs/LVBD8JuxwzkatKQYIdWSdb7eBAK
eFlAOfJrsghUIVBYkjoB5/QhTy92nNWoSLlYLnu/vmlGaQJgStNJjkoWGMUGJfvdR8J+4VxCpl2i
ndIE1Wakzl+6T6XXaty8Nl2sPZtJhSZQvypzMYRHN7Lk9nEw2iprKG/qYY8rOlv08Zfkxsav
--00000000000060be9f066417f459--
