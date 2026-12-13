Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797174094;
	b=FTtRRncxHkyvXNiBHSLbycPd3/sEspQubY57/j5E+C+LP+7yFt8k+b8Kbsp5hSHRNzVc
	 /mwZeCwBhIQX9EVUAnxmlasTd0RpES0tpQ6TxIM1ST1ttE8NHXMg3rQnzv+hBqMHaPn72
	 rGCtX1P4NzbkHZMxo/T6b7RAZMcoRmu5s9zk7NGeSDMBRnnlZNPc/j2CnLEpG4fuToGEZ
	 lEceYy+r3zwDNmneszjvCRAHVZe89NvHWPcqHsxwdvqt33HehLEj53wQn5xqWUU5Jqs5S
	 mcf5lZdieO2i7k7JpJ4jNkbz1fASLB3PSIUNF311JMwGABtuIyvagWa8NAL0wmiscKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797174094;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=/S8I1dZ97uQUnMiOu37EX+YtPSEcl1C68m3/PDTN88A=;
	b=t00a8Q+09PiWPynfje8JW2ZA+W9ZJeDctz/E0XI606ZuvNLvhyiH83oNxDzYLMs73Tjn
	 OkLfrfTjhVNGltGMZuBQKHZTwbGzXSeKVOSgteR6gCEGkYZ6yRjws06ZSPOI5iapDaltG
	 7+bOggt6YX1VGFdboQ8pT8JRJfoXt8gtsw3GGNehDUzRA7JN2Br5+TmJQbalqyp+titA6
	 6Mln9dKGicuW9SSwI8tWQo4fDcOLCyV46RgbM0yd6P7bpLDWgkY49YkBAPgPogjqRL3Yn
	 YREpB4KOFq6GRqsS8iquzpRlUeQmYW87aRJe3nFyFk2k5vqQ8pfZ+N6kvomKajh8gew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LneLkVJ1;
	arc=none smtp.remote-ip=209.85.221.199
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CED33606A31D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 15:01:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CED33606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LneLkVJ1
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f03d5f2a49so2172501e0c.2
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 07:01:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797174093; x=1797778893; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/S8I1dZ97uQUnMiOu37EX+YtPSEcl1C68m3/PDTN88A=;
        b=LneLkVJ1htDvYPRfQw7BzKdyAVLv32LD6Z/0qfWuXtJF9Y9xv6xjYm64CUsPq2b7F/
         6bsMlHPzmyYthVotN9aSdx7lRwVoHGekMd6oJi2GELVC8fti1opMjwju0Ls1OD5sClwh
         Mhqp42LEm/UGxrfk9fYR/t2MxXAXw9KiNO506dU0NLndpddweP714pE2WjRTTQxIEXpy
         a7/+JTT1wgUUf+Wst81MB4VJ+vnnMALgu7G1j3gf5anN1iy7KarP+Gmvs6+oErZFib9g
         fsahMqRg+pmrxUVwez8qodcCSYQEshNx/PVh38CK9TkTRZE1kt22fKoWzFYM+xhJbYXR
         EbJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797174093; x=1797778893;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/S8I1dZ97uQUnMiOu37EX+YtPSEcl1C68m3/PDTN88A=;
        b=Yk/zt+cwiUm6Bc/ezB3EsSUdzJ5jwKvVfKI3WKjBAg4HZMaFX33PvjSKyw59gutmvD
         MPQM0ZraNHj0ADho2Z0LpoliixY53cqqe9A48P/4K6RIMFFMFnSElHZsHIepu5Z8UFhQ
         2NJV8TpbrCp7fmesdA4K8raPZhb+mxXcQCu/XjTXlAOGaZhalyM+sXMqc1v3zqfEJodV
         I7RwpbLrwqhaKj1LxiEcFw/fLqFEywujTWBDbT9cih+USNeP2YXMI5BFgziXTqy4LHOk
         rCRAVCNX91uzwifqJ1cltmCGhGnhP2k6AwXVabVnC/vWX+z9OjAX/PtRf01gA36F9bIB
         RPRw==
X-Forwarded-Encrypted: i=1; AL+hErE8yxaejYxVXOs/MZmmTjvqTg6ZsTPzINvx0osl0ju1UNRHRvFJmz/munmVZ/M2LH5iFe124DE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpY8hi/fJdDvD/aXj/xNqnI2amx0tM6+EHsAgdsMADJooQpKcV
	M71CBdlbf2KrcLOdnU4tzPFA+jcMZetsV/CvnBEulrIc3PpGdhUe7ytv3e0Yt3jA+qZ8rPEsctA
	SSuf9jVB2dw==
X-Received: from qvct2.prod.google.com ([2002:a05:6214:21a2:b0:923:f5a0:6758])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6122:3a06:b0:5f0:424d:6a72
 with SMTP id 71dfb90a1353d-5f17eac2adamr2430080e0c.21.1797174092205; Sun, 13
 Dec 2026 07:01:32 -0800 (PST)
Date: Sun, 13 Dec 2026 10:01:31 -0500
In-Reply-To: <CAMr8Ngq__+=c9+HPY-juA0fNro4n7Ng3qjOavtT0D2+_hm9mZw@mail.gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <CAMr8Ngr05M4bD_PbgLRYBNAkS2VAK8uYv7J3VBXj+BEdyS99fw@mail.gmail.com>
 <willemb.76fe6f67aae4@google.com> <CAMr8Ngq__+=c9+HPY-juA0fNro4n7Ng3qjOavtT0D2+_hm9mZw@mail.gmail.com>
Message-ID: <willemb.239756264b590@google.com>
Subject: Re: [PATCH] net/sched: em_meta: reject out-of-range INT shift values
From: Willem de Bruijn <willemb@google.com>
To: azaalijani06@gmail.com, Willem de Bruijn <willemb@google.com>
Cc: jhs@mojatatu.com, jiri@resnulli.us, netdev@vger.kernel.org, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	horms@kernel.org
Content-Type: text/plain; charset="utf-8"

azaalijani06@ wrote:
> Hi Willem,
> 
> Thanks for the review.
> 
> On the identity question: yealux is the name I use consistently,
> including on GitHub, and I intend to keep using the same name and
> email address for future contributions. Would that qualify as a known
> identity for the Signed-off-by, or is a more traditional name
> required?

I believe that qualifies.
 
> On `git send-email`: I did try it first, but I could not complete
> Gmail SMTP authentication, as creating an App Password requires a
> 2-Step Verification step I do not currently have access to. The
> original was therefore sent as single-part plain text with the patch
> unwrapped. I can resend the same patch as `[PATCH net v2]` in plain
> text so CI runs. Would that be acceptable, or is `git send-email`
> itself required?

git send-email is not required, as long as patches arrive in good order.

> Thanks
> 
> On Sat, 12 Dec 2026 23:08:39 -0500, Willem de Bruijn <willemb@google.com> wrote:
> > yealux wrote:
> > > The meta ematch stores the shift values from the userspace-supplied
> > > header without any validation. When a packet is classified,
> > > meta_int_apply_extras() shifts an unsigned long by that value, so a
> > > shift of 64 or more is undefined behaviour and triggers a UBSAN
> > > shift-out-of-bounds splat.
> > >
> > > Reject such configurations in em_meta_change(): if either value is
> > > of INT type and its shift is >= BITS_PER_LONG, fail with -EINVAL so
> > > the invalid filter is never created. Reproduced with the syzbot C
> > > reproducer: UBSAN splat before this change, clean run after.
> > >
> > > Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> > > Reported-by: syzbot+7721fa414292e0f5af61@syzkaller.appspotmail.com
> > > Cc: stable@vger.kernel.org
> > > Signed-off-by: yealux <azaalijani06@gmail.com>
> >
> > Do you have a more traditional known identity, per
> >
> > https://docs.kernel.org/process/submitting-patches.html#sign-your-work-the-developer-s-certificate-of-origin
> >
> > Also, please resend using git send-email (to avoid line wrapping) with an
> > explicit [PATCH net] or [PATCH net-next] tag so CI runs.
> >
> > pw-bot: cr
> >


