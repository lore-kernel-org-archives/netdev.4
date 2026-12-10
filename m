Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796914641;
	b=VFp6JdgBaBwXJ/W4uACawxnezLyMv3IAUh2FxL62BjPmCYClnQhWVj9wWcY2bxPD8nck
	 vdVzAgD33t7XS42PTHQPWkIre1+WMHe5d9j6r4dO7qkhyqG7yqKywX7UMT8ZdAzIFc1+y
	 hSzGkNTR3AnrOaFcjJ2OmpCRe4CKy7hOEkJWemLAE3jK9BwnQv1e2DAK2NwjfqLCx8fx0
	 nN7WhoslEalxMhZ5Cd3Xqk2cLX0XC3W4YtPSy0hqIIWYXrlkcT0SNYhDtaxrxXpxO2xus
	 evYC5ru1bmq0Wr8ABHymg61gLDkSbD51Cr/q3B5hJXbku5AkKUnaMexWdZfDsAVO2IQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914641;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cNx8UGdvVe/Ip6mccBIYkRWp9ABDVmakFpf8mXP3CGY=;
	b=32lxOGzvpYpLuRtXkmhPxQ72yUvRzhcwfR8Z+/DmX54VFOUD/trQUVQlnQkXmXDa7Yyb
	 I/XyLvsU0HFyu+J+FX6d15Pk3DJcTX3fF++XLJLUszbXLpNi4YQUJIlpLhcXHXpRlbw/t
	 rP3LQ9fHz94ZFxczKWAUIMXPhjYSwQsuTpYl1o3pwH1c9YUr5KyZ/sKv/STfua3ZRD0HU
	 ex7MtKohnwZoSa4CtKfof58HuBQq9TBndY1iy4M3uAuU8smIHPaqFlVJrQxSHXTW6f2N1
	 cQymU6whkUBBxMvI15pfRjNZ4nRUapA7cdn2oFTYvBtQ8GJKaXjlLUnzvo3uUU+NrOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rRRrn+sy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96AF1606A325
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 14:57:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96AF1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rRRrn+sy
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b5981c4834so20087427b3.2
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 06:57:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796914639; cv=none;
        d=google.com; s=arc-20260327;
        b=dQYC6oQcYa+DPG3RClxke6F9f15D5cFap5fM2UbHWz5aZ6fejWE2M28mledVT+MbHm
         sxYhKHPyXeGWZpmH77+H/ncmGjQuN3D8zaeLqWc2WN48AUUft+iqCoYvReYNVfImmCT4
         mRgUXfR/xHGPsMb7OWbxP6iGT5lUKtWlEsO+Y02D9vzuBAPOHS3776kX0i4FDZ8brf2a
         zRQKs4uc+FqWf3AwNna6rVm93M8wYvzP9WEU80fbKzFzsOaSOaUcslBcLgowbA9KC6HT
         C+yO6Yp/+H5GwMlXNww15k89W9dx4Zu0KIjY2DWl3hiPafq0M5el80RCpOBJbF8JHnC4
         J3fA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cNx8UGdvVe/Ip6mccBIYkRWp9ABDVmakFpf8mXP3CGY=;
        fh=16pSMVczsi8IvPbegrkSyrZHlCy3VJbitoaQ5Gk7FsI=;
        b=OsU4LnpOmK+UEo3WEUCK3ECNQjivA06Lsod759vLLCsac36qW/q3/vVDwlFfju3OLY
         2q2eduyBCxfzr6023/8mrj/+TjMn6D/z00NxAX7BvhGWo6Ep4Zxf4uEsRrwBGos6sBcL
         6MmIa6LVt5HNzSv0s3roCoTPiAiyFzHn4ppxgn00vfahkMnxdlP0yZfaATva9Dr7UZ7l
         KDJFu6kNo/VZB4v6SeViyA5Ha8Ey0jGH6KRNFqDIhnKUot55ZgEuydWPKrChyrIseMKe
         JAEOqb1YlkdIdY/wo8bHOeMEWgt79faBrQV0LSK16ctWwzot4HQO78r7aU3PmdFMKjnT
         KCtg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914639; x=1797519439; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cNx8UGdvVe/Ip6mccBIYkRWp9ABDVmakFpf8mXP3CGY=;
        b=rRRrn+syebCpdBualk8i4Dq1P4ZNhrJ8AOll2Ryfq8eUoWsrg2kjxHMcsrmgS5sH7c
         mHWtJiQRad7MFh3u+Pg/IXm0nD0GlHzW/BZKFYscVsCfchVWkyhaKiTJ9zx+7gDOFQGO
         sSP0cTtLn0V4B+M54vf28GUD1JxHQygjw5Uv2O3b6i5Dzwp56UyuF/qpIm/2/9G9sGbc
         +9bJbpvkIlDNW39F+3SFPna8NTQQozBg4KMuBfFacFZPxREFpjrsqgpZYiD9E7LO6Bk/
         +WF3v4kPSzWv/j0okmazQoIv+QHIWa0Y7IyEWX2M+2mvto77PzzueL7bt9zmM835sr1d
         A//g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914639; x=1797519439;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cNx8UGdvVe/Ip6mccBIYkRWp9ABDVmakFpf8mXP3CGY=;
        b=r5RtFw2M/IELDzJSvkd7le09Hq/cHz1DtqfTj2YsvgGOJyOMrdCS31iYijFpH7NrOk
         yu3KvFsD3EJ/lGrCA1BbrLglCA0UJ1p848NuLjgPbbdtR67Ige4KKgU0KtY8nNYF1Fu9
         Mh4JeUp4WTxUyQzN+sENTTntk+mIb/7gykqxcdqIFDsW6yJloq3aOFdFVhmnF0+76eOf
         aHW3z/VpYMARwXYkf+gMqvk8ayNQBcIZokxUhtISVw8J4fmrJlZVTf3qpEA91UYfup8t
         nKjqRT38QrMskUBZlLsnmEulJKb77+wWNpTQCo8yRgSLyKtiT1hECAmkEyU2yzkk6lg5
         I3Rw==
X-Forwarded-Encrypted: i=1; AL+hErFMP600a/kFG8KvLrKzZRUY/AHi9wA98A3tXdDI58nrfwcNylbOdDvAcJg6lPsJLMGAhAZ4xsg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/uBZdoSPA523sNZTrmA/tFjqL+GVuuuLYLJnbPtZF4rPs1JOnx
	FoVaFsRoFPpo5CxHwRRzUNLIFhGhRQ8LK1uxMa7fK4ns7YTAxpIM+FrZr8jZ7kffEGpisNgHBVJ
	g84E2K47BCU/opDMW11n1kBfVeoVmQq8=
X-Gm-Gg: AZFdTZf/NO1rJtG72YHm8ZXqgzQ2y0ZPHwItByZdFFGBtqAOI95nDtf8neXtXkB+qH0
	uvvTHRvJVlM3yOwc0wCfGx3oNYQHNJ/w1MA1vpA9hSmbbUTsOdyhC3WwNbwRTquwsVRNPq+2S5+
	FkzQtrXAefC8xtcAkjgClWKulu9ktaLOm7B49NeIInASdZy/o6Pa5wlxeuaB3j78Y8h2RXYi01o
	UYUPVbMPBgzIfyX14BKwEPlVoKI0Y7tq47KgVbQYnr2yaOZr7LULBSztLLguctcuDzdAAqYK17U
	KQqiHnvZ6trVcYQJTFC5bXZE+bSx4FKcqMzKb/OYDZQBWmjFP7FZRDQDtNUAyGP6bVGF6+qUc80
	iI0VApBXigoTb1TUHVRv20e26Umpnx+OExiZP0QnRzT2asNoej2Hz7BEqdM8ox/YIuBByudtU7e
	RRme1jTX60KgN2RW7CVu46zLnxGcAo9tt+a24oMFavHj9aou/hNP5HWqRvFvo=
X-Received: by 2002:a05:690c:6989:b0:8b4:dc5f:a85a with SMTP id
 00721157ae682-8b735b2f0d1mr32015607b3.63.1796914639500; Thu, 10 Dec 2026
 06:57:19 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207195347.2245531-1-luiz.dentz@gmail.com>
 <7fc63004-e227-49cc-934e-30aa728e1590@redhat.com> <CABBYNZKGqrkua8r-xogACNNGCMPpa4OUzNLxt-YjiARnt5VQhw@mail.gmail.com>
 <bd017487-bc0c-4dba-a3ff-0742c05a304e@redhat.com> <bde750ac-a8cf-452f-9b20-7c918b3f6b90@redhat.com>
In-Reply-To: <bde750ac-a8cf-452f-9b20-7c918b3f6b90@redhat.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Thu, 10 Dec 2026 09:57:08 -0500
X-Gm-Features: Aa3M54r-f5CgkTVdpFAvdZelet2OtFhWcYFu8FG2r7r0FEoUd05T-HzrgAG3YbI
Message-ID: <CABBYNZKCE-11D+4AN_2pC+e5izXV-vegWY4gPbfE+CoLd3_0xw@mail.gmail.com>
Subject: Re: [GIT PULL] bluetooth 2026-12-07
To: Paolo Abeni <pabeni@redhat.com>
Cc: davem@davemloft.net, kuba@kernel.org, linux-bluetooth@vger.kernel.org, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Paolo,

On Thu, Dec 10, 2026 at 6:32=E2=80=AFAM Paolo Abeni <pabeni@redhat.com> wro=
te:
>
> On 12/9/26 08:51, Paolo Abeni wrote:
> > On 12/8/26 16:20, Luiz Augusto von Dentz wrote:
> >> On Tue, Dec 8, 2026 at 3:33=E2=80=AFAM Paolo Abeni <pabeni@redhat.com>=
 wrote:
> >>> Also this is quite large for rc7, is there anything that could be
> >>> postponed to net-next? i.e. lowpan issues present from day 1 and
> >>> triggered at device removal time could be candidates for that.
> >>
> >> Yeah, well I included every patch with a Fixes tag. We could drop some
> >> or skip them and include them in the net-next branch, which I should
> >> be sending next.
> >
> > I think it would be helpful it you could. If you can do that soon we
> > should still be able to hit tomorrow net PR.
>
> I see you moved some fixes into:
>
> https://lore.kernel.org/netdev/20261207195347.2245531-1-luiz.dentz@gmail.=
com/
>
> I guess a new iteration of this one is needed, right?

No, the for-net-next set contains everything, including these fixes.

> Thanks,
>
> Paolo
>
>
>


--=20
Luiz Augusto von Dentz
