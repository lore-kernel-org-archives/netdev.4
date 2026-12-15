Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797352937;
	b=TVsIC4f0w5hympLUoMsFT1N0Og7biQgqyoRvUvQdmHAQ5xLgkZzw3v11ipqlKDQJnLeW
	 nDCEq7VQ91I7JmtpRY3FeSq1a+jbESOLJ25lVh0f/4PFotG4ffnjZ6J8D9O9Tfla3wQ1K
	 WINkoxjemzMwhfElCpclRhxTp8QJvd5lGsWTmz4QHzQoXwFZ+H2Wsj2AUtANZhrqkLsIb
	 Y/8mJPJvstm7X2sN1/qHKwWvKDiPf9eNYr+HlLUJ1I3JOyy3mN4pFtW/Bud9tSQM7wJnU
	 K6DPDo1cB5yKcKnLQvMvKc9aa0MGn33jj20762vsCD8pDMb3i4l6YI64ZwmD9Lusd6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352937;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EIOxq0isT7zar4O2iotzXAQ7ExnNzoXaf1wS7YNqFDU=;
	b=SV+UyPbI1XqFzhNsyFpuFdmxWUeAF4fJbXVoZCwPXbUVQwiON/bwNNMgMZMb90PAPbeu
	 nkQP0B2lff43e4tAYGTD15CZeXFIOd2FKsNs/XCmAipe2/G61yiK/u1JLZt1zdEx7RUGH
	 z5sS4SY5jBf8X1MnAhw9C+9T98yZ4m007Ut9o2CgXRDesMQSryfeFk2y6MqIUeJ2+Pr0b
	 Ty4oc8oUVVXtoTutdL4RdSnygMZlHH682jTLngpwvpGGQhWezBcco/dDeQR2TPf/xbzdI
	 ZMIPjYGEIpfYmZT006NLbsc+TYdRJKBUPSMbsxY/CKXDRdUN+ukKiBvuao1PkkLSpmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MM9YWNgd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5AF7606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 16:42:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5AF7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MM9YWNgd
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c3a381c84eso650429e87.3
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 08:42:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797352935; cv=none;
        d=google.com; s=arc-20260327;
        b=roHgVcpl1arUMyBzRlaBkbe8vbwEEvNnN41ZnpbTjulaZswS9sNNT+bFCpn8+AFSQW
         I4pp/2/a23Jjzpa5UpD1oDbJVDBAH+CqyQGF2Bqk9PxS0R7ldbcOWMIXWfOtLsN2gTKB
         6rTMhdf+meqtk3LJm+gKRzuh9KAZiyefq7TnZWfjOsTIssS0cPtRxrCtkknLZ+GkQYbq
         gfSDAtCNKVEYeAKE+O/vpX+j8VNcRHYrHMyTj6kHn7LeacTyfW1ffdTDinBFFIYYQgXP
         OfjGIbNgh6wzFP5T/HRNMUUI9w13LaYO61rOh8c/ZHVFCKm14gHjopyL1IYZBT4/O3i+
         pWLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EIOxq0isT7zar4O2iotzXAQ7ExnNzoXaf1wS7YNqFDU=;
        fh=VCMvzvqHvqmsbnG+ZQCegQ+6Sm8G1N8PsAQOGKqQLw0=;
        b=Eh6wCtZgQfOrnFkKAGU6FbpqbmEyzLtsjoUq/YmDelvvCCQz3Seu84DkeHSKIsye0+
         FQA9PiPaDAn1CE60LxyDof2cnCKe1UnFJwxdzrj9zKz5Oyfp5VXB2mUya2nRPR4NoVL2
         MvDTj3cAGEXIncrEoCon2qGF0W+GyCzoAUzkNWfBEC0LTwtSIQXrp+wdecCfwdB4Qp96
         ub8fCyz9w+3c5oiOfQtgm8TuxIiNQxPJLP+siCDzsHmpyAz8czcIbxEhE7gpyFdPF1xs
         2a6C8xjDFjR/cUGO9E08uVJLIMFHDgN/CBpUBGw6p69s3Sd1qdYLQAjXCBandCMOz9ae
         fjpg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797352935; x=1797957735; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EIOxq0isT7zar4O2iotzXAQ7ExnNzoXaf1wS7YNqFDU=;
        b=MM9YWNgdI6zCxCPIDD9Zeq2djmt1DjmJkmoVMWuxKLdHKJE8TRv3hs5qnaEOtA2xwQ
         X1whYnJUf2wpflPwhxFgRXyg/zf3gDmOKAKGeUYzRuEx1TSG4P6CV4ejGlQ3bZc0QAr9
         FGldrszENxjytphA17QOg1vMmjC+c5eyP3rx7gEukC1wyG0o2W/fDtQr4dYkoxTUwSCV
         o19/KPSAtcVO0i+oSB+ASss7PJI1GJU96CDhzWY+ZAUyIwa8NSolhBmpbzsdLt4baIsw
         xtfQr1A0Zzdae+OJJIapD3Gxh8QT7OBInrDjxbTxzwAggliTHeLaqBAQBN8yJqoVkNpj
         wKcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797352935; x=1797957735;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EIOxq0isT7zar4O2iotzXAQ7ExnNzoXaf1wS7YNqFDU=;
        b=B+8cOxUk5Oev9aSfajy2Z6K8jT6QabOdHT/IpKh5czeuMTApzF5QVSzXWfPEdmBHVs
         iNl0r+C0Vy1mnMl4TOZ9WkJ8XDqVNhpySaXc0MxNHym56+mNOsAM9HDVutKaPnWtL+GE
         aGUosVsqyF/0xsS765w/VAdsuEQXXlhNs51xDBwR71uaOgk82wTu9wsTUF+2/hPK51NU
         YLA9RNdRq3mMk9OkhJnkljG/gqLxZIFmhFzmTTe/uSJ79Gla1D8c65qxX28Stqw0/fs3
         XlhPcRKQTcf0wwXaWG/Hr4234O1OBNrHHMMWMEMCQ9wzTrURSnXMf4vjw8kdsi1Ae4Ga
         fjCQ==
X-Forwarded-Encrypted: i=1; AL+hErGWS9/doLxSrXsD9WQadrcVA8luSB81gtu6K6djULXaFApNFOClWlzk2UupoZE7FIAMis9QQUM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/BdUQJsWE4FFK854b/2re8zr5557dOsBikdXW1sqSIkUyLHXQ
	BMlRCrv9i4CfxQQWY3BPOZUGSieVHD4c+B6oDYeroYVFcwqjcmWbc4Wsg6R9yNVRN/Ze/nohzHD
	3CQ+452nFY+9s8P9N6wBrUlfg0G2HZAvgzbKp
X-Gm-Gg: AZFdTZc+sWYWXtD2em1LHz8zrSqAyMzk+EE9MnADyzkqGcdjjJgCcGl6KHtneIlXfWT
	ejPEGr8L7DD/GmeNNhdoSYzZqOTGdZTp5zrY/IDHGlQYnWf2OqrzeT1DbNsxW35juSJ3VQaoGuB
	nCK2qiLdc0DEsjfm3+L4tVadkhP8sTRe7HWOmvgYq0rCwjQD+GMz+QxCjtmvBhnDXIqaOqwuORO
	/4JcIS3LLqjScBQOPr65Tv9KeazsvzFUVmWDX3ZD3GL244XauXc9JUC19OTaAylOkfiCx0HcvRc
	7WJCiv5YTHi/otn++AuurDwAUTUWvytXp8t/mAsbewbvbuKLIal25z2hT4wBu5aHNGLLYNECd+h
	3/oLf+pkHkubEuYvQNUV0f7YYzyqSvmyQBIhLsw==
X-Received: by 2002:a05:6512:4020:b0:5c3:3b1a:1c9 with SMTP id
 2adb3069b0e04-5c518977679mr2895917e87.50.1797352934757; Tue, 15 Dec 2026
 08:42:14 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211140139.10887-1-rlaguswns901@gmail.com> <4b3aaa053f1de8dbae8bcaf1e4f00bbc.ndokutovich@gmail.com>
In-Reply-To: <4b3aaa053f1de8dbae8bcaf1e4f00bbc.ndokutovich@gmail.com>
From: =?UTF-8?B?6rmA7ZiE7KSA?= <rlaguswns901@gmail.com>
Date: Wed, 16 Dec 2026 01:42:03 +0900
X-Gm-Features: Aa3M54rBiqWJVjYa8UsBPyFvjpGdHymB0eFoJYhtxt-VWuN9c6Mq8058uu3Fv9Q
Message-ID: <CABuxg+htwhZ96R3KiEQuNFnpOAbx3RxDdjnHRvy3BE-oyZH5Dw@mail.gmail.com>
Subject: Re: [PATCH net v3] net: mctp: propagate local route creation errors
To: Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: Jeremy Kerr <jk@codeconstruct.com.au>, Matt Johnston <matt@codeconstruct.com.au>, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Nikolai,

Thanks for reproducing these cases and for the detailed analysis.

I agree that Sashiko's concerns are valid. I kept the -EEXIST
exception to preserve existing userspace behaviour. Given the
single-endpoint bridge configuration described in DSP0236 v1.4.0,
Section 9.1.3, Figure 11(A), I'm inclined to retain support for shared
local EIDs.

I'd prefer to clarify this exception in the commit message and address
the route lifetime and RTN_UNICAST conflict issues in a separate
follow-up series.

Would that be reasonable, or would you prefer that I address them in this p=
atch?

Thanks,
Hyunjun

2026=EB=85=84 12=EC=9B=94 15=EC=9D=BC (=ED=99=94) =EC=98=A4=ED=9B=84 12:05,=
 Nikolai Dokutovich <ndokutovich@gmail.com>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=
=84=B1:
>
> Hi Hyunjun,
>
> On 4ec72f133408 (v7.4-rc6+), I reproduced the case Sashiko mentioned
> on v2 where two devices share a local EID, using two TUN devices
> (ARPHRD_NONE) in the same MCTP net:
>
>   RTM_NEWADDR dev0 eid 9 -> 0, local routes for eid 9: 1
>   RTM_NEWADDR dev1 eid 9 -> 0, local routes for eid 9: 1
>   RTM_DELADDR dev1 eid 9 -> 0, local routes for eid 9: 0
>
> dev0 still has EID 9 in its address list, but its RTN_LOCAL route is gone=
.
> mctp_route_remove_local() calls mctp_route_remove(net, mdev->net, 9, 0,
> RTN_LOCAL), which matches on netid, EID range and type only and never che=
cks
> rt->dev.
>
> The same can happen without assigning the EID on two devices in the same
> net: add EID 22 to dev0 in net 1 and to dev1 in net 2, then move dev1 to
> net 1 with IFLA_MCTP_NET=3D1 via RTM_SETLINK. mctp_route_netid() reads th=
e
> current value of rt->dev->net, so both local routes now match net 1 (two
> local routes were visible in RTM_GETROUTE) and RTM_DELADDR on dev1 remove=
d
> both.
>
> The -EEXIST carve-out also covers a conflicting RTN_UNICAST route for
> [X, X]: RTM_NEWADDR X returns success, no RTN_LOCAL route is published, a=
nd
> traffic to X is routed out instead of delivered locally. In that case, th=
e
> address is installed and an RTM_NEWADDR notification is sent, but no loca=
l
> route is published.
>
> Note that shared local EIDs may be in use today: mctp_dev_saddr() picks t=
he
> egress interface's dev->addrs[0] as the source EID, so a multi-bus host t=
hat
> uses one local EID across interfaces in the same net currently adds that =
EID
> to each device. Returning -EEXIST from RTM_NEWADDR would therefore be a U=
API
> behaviour change to weigh.
>
> If shared local EIDs on several devices in one net are intended, I think
> removal and teardown need the same rule: either keep or re-home the
> RTN_LOCAL route while another mdev in the same network still owns the EID
> (in mctp_route_remove_local() and mctp_route_remove_dev()), or give each
> device its own RTN_LOCAL route and match rt->dev on removal. Without that=
,
> removing or unregistering the device that owns the route leaves another
> device holding the EID with no local route. If duplicate local EIDs shoul=
d
> instead be rejected, RTM_NEWADDR should return -EEXIST before installing
> the address or sending a notification.
>
> I don't have a patch in flight, just the reproducer and analysis.
> Please feel free to fold any of it into the series.
>
> Thanks,
> Nikolai
