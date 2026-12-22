Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.137
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797903181;
	b=yar8c5tcf8mg6piA+kMLIyOXlIma/1BXRkJ3aihIG7PpxDJFSqXtcH54S5hKr25N3OdC
	 JasheQHtcwa/pX704nTVu99DF1bYlwWF04wIjcoUVtoza4X8r+en50ZpScPXOYYAvhLVV
	 Io5kxxAXr+WdWYDHiP7b8djVQajx3iWwx+c+Gvvy9CFgkntut2JbIzCJLbfk4Xtul6oAz
	 DXeUl/bZRTEihhZGBUgqdu/SXjh+DYhVK1JefqmBj1cfWi/KzuicCZw7yiobFxwzj/hmj
	 O6wcqaeB4Jku7YJ90iViaCh8RlRQK0Oi+HvZE0r81ZFd5VbEiWl6EBeyctMGoRaF5Hg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797903181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ApArB23hwYhY8Mz2HV6xFVJpUXW2d7THdIYHNZSwYCI=;
	b=AEkhABsLtZglCU8YGGchVuPOaltC/piwCxeQZJPYGEaUbIH0pgTSt9+aDUYiG+0VkIFI
	 2rSTBwNpViz68DZ2W9xvtOb794W8x4jfkTpHMNWd+zrpnNB/eN7BW0aMDwAf0Qlb4aDWy
	 RYU6VD7AMmztW4dBpNGWqS2tsj1N9DL91CyzKU9Swt9o7VYbClH3smXeuOwdUPFClGIu2
	 QzUbXbMCJn4AaLmocGmq0DnPcVO9q+a9cOys3tEokOlY6AuMSoA2wZjvDLTl5NsMLDRDs
	 9v4sR2S6/QCE1I6HPSTyojXlsQYmG1Eky25DT0WtSPWTxixEa++WawB67o2j4cHZ40A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kj5dcAWD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.137
Received: from mail-yx2-f9.google.com (mail-yx2-f9.google.com [74.125.224.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45D4E606A336
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 01:33:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45D4E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kj5dcAWD
Received: by mail-yx2-f9.google.com with SMTP id 00721157ae682-8b90fc27f7bso758417b3.1
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 17:33:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797903180; cv=none;
        d=google.com; s=arc-20260327;
        b=ltoTBPrNW68Ut/vEA/1qv9Ybs73f0oyxe6a1S69bY3a7wCISRhaOI0G1cC2soDAiK5
         z1NMdTgiW5oMhkSE67rx3Ku3aleMLqJGeVbaBp398EjyUiUyRifGxgPfoAEbNFnagc0u
         B24DNEjeHsKyBMjZI2YIbh+woflgpRZQeHmLdwQzGlxzubHqf505+tU9chE0wzNL4HVM
         5Vk8m3DUgYk5lj+JwNWGD9MpQC4DR1ycxt2RfUo7voiqtaaofvpN1kxjy//2kNDzpT/V
         UNhQVpUAmHFW1UXl2KosbwKya4eAjdxopG0D5DA6h4GYydjXznn997nZGkNWOhIvYu/J
         I+ug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ApArB23hwYhY8Mz2HV6xFVJpUXW2d7THdIYHNZSwYCI=;
        fh=tvSd5sryoUZplobTvkpqbaM1zFw7x1uCKXuU6OpGkXg=;
        b=QoGSAx45CNS+lKMG8DnoCLakNFs8G0WXjmFMEEBUCa3eNLnvGJOD/eMilUFr078Bwm
         5B1V3Nfm5Eqbp0S2c5iSCVaQK3uN8SUs2JUVQBODldFliZJExip5217caKC90aUMNVBW
         cLXy5Rg5WSmQ07k80qN5guOyHaB3/yOlFhC5267mhEloQfvNRanBYuMnz2UQQ6ZVeYz5
         z/j6k3xDBZnCfzkg80eAxB7Y+E+uBfJtAkMpckj9XLn9sR/E8Ic//94THDK/AH0p4R3t
         yJDlhw9pxYGDngBMsQVBd1KJ7jpkhwdzLbxhqMPA6dPhA9CKSM29xB7jvKcZVZtqimzx
         oKBA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797903180; x=1798507980; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ApArB23hwYhY8Mz2HV6xFVJpUXW2d7THdIYHNZSwYCI=;
        b=Kj5dcAWD5L6+siJ33SoLNbpENm70IBJiUS//LExVQTRBfO1ctHK2n6VtTpoEvCmoLe
         4zr//AD36gvzxw6AOz341+QR4U+EDlYjbvQ3Lcl6HeCF2cErypqOT4vTelwlnv3VVYJe
         15KzYJilwVV5/2aRv9wgV1gygf0tYVbSLIduwNMnDUaE93+bXg0NgGlcoawcaWcDenwV
         z2Sx5ot/E16uoxthB+MLXPxMgxWmRLD9kA84x9mv9xmjvzAuJ+Ny7NDW3a7fP4Ek+GZk
         MOMss8Ab4VxK+RArA2p+F4HWyj6oK7/uOZ7Z17aAIH956l7QMiN2iC+8mNZuRbLG7MHg
         Gs1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797903180; x=1798507980;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ApArB23hwYhY8Mz2HV6xFVJpUXW2d7THdIYHNZSwYCI=;
        b=ubks08QpvLdDK8ILxWeVDuSZVKonv3zdn4OmXbfH396VUuSlVg9Re5A2CKV2cUbjjf
         MsNxTKUIQfcjr96q1i2U6x0kRqLWFS/msAPyK4BvKpfOneCGKmt6QFqE/b8uvo/597nU
         pgUtq5I3RGLdn8NvU3QX4Y+tES4OocGzk2W/oI6Nd01xEkhgpK2YklrtSIoZ+M5EDBFp
         kCcgXkXMtCEECYnuFIr0eSIS75ga8kO9p9WLS2lQP4DUMo9FLiomppoL+MunAk/EGlRJ
         LliUQTmEEdT0yVKSc70tMxnStJ/VvmtfNVJMhXpQTk09wMnPimY67fWhkXNCV8Ro7bS8
         oUQg==
X-Forwarded-Encrypted: i=1; AL+hErF8oYPK7L2X+d9rfSE6VKytHWqQrQ1MrcqpYtWXP+KwHDXdBH+gSwJRX4BsCeY4GWBsbfFZXwo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQtBPm5bVVJwucm4++L3HT1ycDufXEW6/ikCRssB4cHChFL6oj
	khHQRHJ57r4uiGyXRgenmv7AArPylg0ue5Ew/U2NozXf25u3VO7vL496B5f33v4tXFsZ0KlrCSE
	DyWFWW+TzsplBK9A5jHxRhTg86RnjbDs=
X-Gm-Gg: AZFdTZe9Cp8H0OKmGPdaII/nH9CCRTQgq49Rfolz7k9GsplC99aIcQbjWBZDpaAMcgC
	peKTNtxAJmM7RTrhLav+nW4nZrByXGVzCblG6MMsvieIwlZJ5bgACn/w2SapoMUe0rDgGCAubDS
	jNDbtfQi/6YYjE8iObAeuP7W2JhMAGIMpgAG8oFqefcQE6st9hCkWrYpHssLkZrnyLu/iUwXR/2
	9U/l5VixfZ5LvD38BfZhng3xdkst8/qurkyVpqNM3eTSR9anoSL0++u/ciwZd4ia+tU+dMLADHc
	rJ5N2Gpe/ibjToXvP0erP9pHwtfc7CZWW8y5+qivUxGCwQ+15raDMRdNfYMl0Y3UrSxfdydehdV
	GxpYl+J/suDJqR2pQ4f61jtp2D+W7D5miOXQNiNEoRNukUugaoyH7l/Yef8JWHPks94TWyfBWlY
	YWr/w/
X-Received: by 2002:a05:690c:6f85:b0:8b9:2a4:373 with SMTP id
 00721157ae682-8b9192ca520mr1582687b3.39.1797903179900; Mon, 21 Dec 2026
 17:32:59 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221112817.585657-1-l1za0.sec@gmail.com> <87a4lyiyc1.fsf@bytheb.org>
In-Reply-To: <87a4lyiyc1.fsf@bytheb.org>
From: Li Zao <l1za0.sec@gmail.com>
Date: Tue, 22 Dec 2026 09:32:48 +0800
X-Gm-Features: Aa3M54rZ1GL88snHPz9RTG9fpyx_jy2gsaAwD8qQMz5jeeF3-UtYc1hXQQOUsy8
Message-ID: <CAAwbnpeK=LsF65W1o5SpF86tTnt4FDhG3RKhD8fa4t9XODXsYQ@mail.gmail.com>
Subject: Re: [ovs-dev] [PATCH v2] net: openvswitch: only export ND data for
 zero ICMPv6 code
To: Aaron Conole <aconole@ovn.org>
Cc: "l1za0.sec--- via dev" <ovs-dev@openvswitch.org>, aconole@redhat.com, echaudro@redhat.com, 
	i.maximets@ovn.org, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, horms@kernel.org, netdev@vger.kernel.org, 
	dev@openvswitch.org, linux-kernel@vger.kernel.org, 
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 8:59=E2=80=AFPM Aaron Conole <aconole@ovn.org> wrot=
e:
>
> "l1za0.sec--- via dev" <ovs-dev@openvswitch.org> writes:
>
> > From: Haocheng Yu <l1za0.sec@gmail.com>
> >
> > The packet parser initializes the neighbor discovery fields only for
> > solicitation and advertisement messages with code zero. The netlink
> > serializer currently emits those fields based on the type alone, so an
> > upcall for a nonzero code can expose uninitialized key data.
> >
> > Use the same neighbor discovery predicate as the parser when deciding
> > whether to emit the ND attribute.
> >
> > Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> > Fixes: 7c988176b6c1 ("net: openvswitch: fix overwriting ct original tup=
le for ICMPv6")
>
> This is only partially right.  It is what was explicitly zeroing the
> data fields, but the actual issue where we aren't checking ICMP6 code
> value is much older, all the way to
> ccb1352e76cf ("net: Add Open vSwitch kernel components.") in
> `ovs_flow_to_nlattrs()`.  I think it is probably worth flagging (I don't
> think you need to make any changes) since it isn't strictly-speaking
> correct behavior.
>
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
> > ---
>
> Thanks.  I think we similarly have a point in the netlink parser where we
> don't care about having the code =3D=3D 0 as well, but I'm not as concern=
ed
> about that since it is just checking predicates, and it won't
> meaningfully change anything.
>
> In future, if no code is being changed, and there isn't a need to
> rebase, it probably doesn't make sense to post a new version.  Just
> posting a new version to include a reproducer that won't be used in tree
> is excess load on the CI infrastructure.  You can just post a follow up
> email with the reproducer.
>
> Reviewed-by: Aaron Conole <aconole@ovn.org>

Understood. I'll keep this in mind for future patches.

Thanks for your review and feedback!

Best regards,
Haocheng, Yihe
