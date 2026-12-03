Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796332029;
	b=J0UHdgMbbr5Wr5brSXTwzUas7oRpB46+rTfWJqm0cA+iiKEGDno3De3RJwcc2NBQeHYO
	 +BPzDbJjsemjJC5tAkkOjt8VHOm8dfRq4Xo6FV2uy0hT+ROez09JwlUEc2tjbBSIj2eiN
	 Zd+zGq5nTen4dGGUs6desFZiXvuXya01fBFe5dge0NWgNZpd+XYjQpgDt/omwnTMrKZW1
	 f+Z/rbvX5XwBTET72IDWLlVCkP/sZ6GfcLZGQ+lMmhsi12XwO5bPqCS6h+3//1OLzo/Jb
	 Xy3lUhz6+3jaBec2NAfid8ZMfExgWybJUsbaQOYRPDsH59ZbHlJhx/r7NO+iKUjxJig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796332029;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=sG6uqQAQ9RJSvyYr46fvRlffiDKp5Il770VJjY5aN/M=;
	b=spH+fEBrf+AbXBR5xgnjIgbuBcYIul4RIRP9rK+PglxG5MBEEawwwootfVzoDtEXZNQ8
	 fGg5QtPT6ywTDPolbjsNmmaVk7gfn77qSKnkPTRS/qLwbkrbdwzCWx6FJe2qrrDnUTGki
	 q2LKlVb3V+aBs4qAP7NCJB0AyEodhJ/ficXcYwKdtiOSw8b9GURdYvcxccgJHrRg5kRbb
	 4u2zFMdygC8eq5EOLFxNljV8lwJcDGaXmmQIlcdl2nECYfhF4a6kLEtXrpnVntNIA5pQo
	 yfSY1Q32ap5ky+dDwgX3irRoDAo6RCp8HfTlxiiOyzWxyHnrzTyD9zZ8J1Nuz0HBwYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XFr1lBJ9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE3F3606A322
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 21:07:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE3F3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XFr1lBJ9
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-150ef97e790so619c88.1
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 13:07:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796332028; cv=none;
        d=google.com; s=arc-20260327;
        b=SYyt7I9isLEwyeraqH3aUIqkztKXH61izbQyfTvABfIiGj9NTLtvbRMJ6eVDbRTo/X
         +lP8PgcoKzwi/nYJQNs5nmzliOSv8d+qZEi9+9wtsWrv9CHPpmYRsTC2/IH5djCHS6xf
         7ymoso55PRxrlokQR8dsIAC+eyVyejhVNo8LejSG2n1SUWW6mrPLz5dro+ZV+HegIyxp
         UBbdQk47GyMv+vIVW6j5A2k6bv6lQD7CybZmbV3WaMf3zJxjA9GrtH3K9aNWXQcfZ9Du
         9cOL5J1FjHM0kBi8m9BnoUugi7c5B6IvJNVRXuKgFtwD/S49kn5FWmGxnXgyNhvYZde8
         7p0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sG6uqQAQ9RJSvyYr46fvRlffiDKp5Il770VJjY5aN/M=;
        fh=kIY/8vQiiujVx4ouvROAhM4ji35YL31VpTtUEKol67Q=;
        b=hE+rolB/tuZ+cadvJ9GjzDmCYkGcE68/LNTbmzps9UTR20WPJsp1Js75mUAz7zVsxR
         njKTR9kndGz+pCmp3FwL+lMkeySk80SL09wJ+nWwCSS3UPJ5orZnBs/AukqPq2ujTGfg
         a6C1DMJHIQuV1oF6wbY/UTwKAbQ8BegFP6wjgRBsNeFgBcp7OeSozcaYF+GIQO1z293r
         1iS3OiTmaBsiH7cJuZCrUHleeHpjFX1jUojlm4UN5+s88G+UIpE7xZl/bGbC7WB/dE77
         JGv1wYbeEQO5vQmPg+TlQKF1sBIVLpuUDLTGroZwhaK2V6BzsX/nmuh4eb/L6hkZWFZm
         f/yA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796332028; x=1796936828; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sG6uqQAQ9RJSvyYr46fvRlffiDKp5Il770VJjY5aN/M=;
        b=XFr1lBJ9rtdSHcScJqn+RKhKeGTlZ1cCIKybbXHv1k0Eqy6PWsUJVU5xdVuYAcKLs/
         jnbwpaeaMMSOLntuIzYAExTq1vu95yNB3qmYwDUCM6R3sz6mP7f2/oi46k/kydP4AXtN
         pmAH9yGkRvjjRbieT3baycrESucjxDjjYZ4eIecNuokKRkVCQoGvSaAxgsMm7+ZnGgcN
         S2OOCsMdOniV0o02ks7jtxZxexpZkwrmyOaO04k11gtEnaAerlLK6a4/HJ53F79e33nV
         vFtkhgOPb13W60sxHcJzQRBjvUSMOtRvgivOuciplnEo+jiraSs5tbJvp/O65xuDaOic
         yRjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796332028; x=1796936828;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sG6uqQAQ9RJSvyYr46fvRlffiDKp5Il770VJjY5aN/M=;
        b=Ug+JZtxkRAlN556ifnRc91Qxa4Y+C0tEVu1g4ovpNFAwGYPxgN39RdINQ5AWJSoPga
         QhfuPL0xay+u7mRDvKSancWZi+NohdfSWpPf1rTAAlYaIR+54HfqfM9PfFlNsv/adGqy
         1RjaxryJ8NkaAVGpG6lbba0mlWke475qFn4no3GglAde+AoQk4imqyWQvNiY6cyCmtlV
         onwdjiU5eAgf3BsiFKBW4rkX7d7OqMThwpyt+laYqtdtLCOJBve6FUcmBfYVJTWEImb1
         u43NR80wy6BThNIfgPkJm+vPNo531A8/a5zI/IXThOuPBy6tW9ny9osi5jAWLBML4sJj
         F21w==
X-Gm-Message-State: APuU4Z9pmhy1x9InoDxPEmArd6Z4Pe06odNDhm0st5dGWzAt5hF7XWFH
	wsPGdyxC45eHKy9U8wb7BYjk6yLre0jxTZ6RJPsUrex8U95FpAwy74TDTiKHeEFlQzm5spfMhkP
	fgQ9XC4EALCRXXEv/QeSXMNk2lCIiETLRm1GHaNhs
X-Gm-Gg: AZFdTZdqSASL22LXtP53IqFynS5uoKpEzhLDXFxhJey2porZKHW3rWrxOA5aYPYs0an
	o4gCPLDBw4DGOYlQIjE0pF8BBbAXT6SD2JV6EIl8puVOuVW4aujhDffPheLu8BrnkwIi4KIOHzV
	h3+w++GjVQFr0Vtohdgawd8tzuf+wmO4O1dReC4gJ5MpoBhXEdHFFCYUwKjXSCVtWGyKJ2l8MAo
	oJTecs1c053Mhd7AruGp6zcqE7oKepV/ZbvIhr2ELMpQer1u07LMBVRQ8wVwg7iCthAR7ExSwNl
	mB4xlUoGyHeipBvZ7zYcyWgSaHxHrJDkWzE7er1JUdk2f53Z/oFE46hVNNy6yRJzNc3NKqG+lgd
	N/n7F0ZCsnTKogdPuIM4wOBLzZXVP2gsKULWTHCWMFZNT0aFNguiRyvI5FGLV7rk5NKCIWmXcar
	PrdMHfbB/MOIu7tvUKn5tTuX2SKp8e+arzFGkVt8aZUVFN3kM0
X-Received: by 2002:a05:701b:4508:10b0:1b5:d73f:48d0 with SMTP id
 a92af1059eb24-1b5d73f53e4mr35185c88.8.1796332027078; Thu, 03 Dec 2026
 13:07:07 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120201408.3445445-1-almasrymina@google.com>
 <willemdebruijn.kernel.18018d6cd8e06@gmail.com> <CAHS8izPs7Up8DQ9=wLVcaEzpcCXbBey=Eij0qOoNz5stm1ywhA@mail.gmail.com>
In-Reply-To: <CAHS8izPs7Up8DQ9=wLVcaEzpcCXbBey=Eij0qOoNz5stm1ywhA@mail.gmail.com>
From: Mina Almasry <almasrymina@google.com>
Date: Thu, 3 Dec 2026 13:06:50 -0800
X-Gm-Features: Aa3M54rwajHRH1LdhrE51hZUDc9C2-9RVU0tcI2wjrlFRbuCooyQVW7TgM0l6Oo
Message-ID: <CAHS8izNc2E0n0bm_J0si1dE+wFt-DPLh-efy+5c-3efJmAtyng@mail.gmail.com>
Subject: Re: [PATCH net-next v6 0/7] net: prevent mixing incompatible memory
 providers in skbs
To: Willem de Bruijn <willemdebruijn.kernel@gmail.com>
Cc: netdev@vger.kernel.org, Eric Dumazet <edumazet@kernel.org>, 
	Neal Cardwell <ncardwell@google.com>, Kuniyuki Iwashima <kuniyu@google.com>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>, Kaiyuan Zhang <kaiyuanz@google.com>, 
	Willem de Bruijn <willemb@google.com>, Daniel Borkmann <daniel@iogearbox.net>, 
	Josef Bacik <josef@toxicpanda.com>, Stanislav Fomichev <sdf.kernel@gmail.com>, 
	Dragos Tatulea <dtatulea@nvidia.com>, Pavel Begunkov <asml.silence@gmail.com>, 
	Bobby Eshleman <bobbyeshleman@meta.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 25, 2026 at 8:58=E2=80=AFAM Mina Almasry <almasrymina@google.co=
m> wrote:
>
> On Tue, Nov 24, 2026 at 6:38=E2=80=AFAM Willem de Bruijn
> <willemdebruijn.kernel@gmail.com> wrote:
> >
> > Mina Almasry wrote:
> > > Enforce that all fragments in a nonlinear skb come from compatible
> > > memory providers (and for devmem, the exact same binding).
> >
> > Is the following correct. Not an automatic need for respin. Can also be
> > addressed in a follow-up.
> >
> >     IP defragmentation (inet_frag_reasm_finish() in net/ipv4/inet_fragm=
ent.c) is
> >     still a gap for the frag_list invariant this series enforces in
> >     skb_gro_receive_list() and skb_segment(). Neither ip_frag_queue() n=
or
> >     ipv6_frag_rcv() rejects unreadable skbs, and when skb_try_coalesce(=
head, fp,
> >     ...) returns false because head and fp come from incompatible provi=
ders (or
> >     readable + unreadable), inet_frag_reasm_finish() falls through to i=
ts else
> >     branch and chains fp onto head->frag_list anyway without propagatin=
g
> >     fp->unreadable to head->unreadable. If head is readable and fp is u=
nreadable,
> >     the resulting reassembled skb has head->unreadable =3D=3D 0 with an=
 unreadable
> >     frag_list member, bypassing validate_xmit_unreadable_skb() on forwa=
rding.
> >     Please clarify whether IP defrag is intentionally left to a follow-=
up (like
> >     head_frag-on-unreadable) or handle/reject unreadable fragments in d=
efrag.
> >
>
> A quick review says all of the following are true. Unforutanetly there
> is a lot of places where we need to check unreadable rejections and
> coalescing, etc. I should do those in a follow up though. The series
> already grew quite a bit and I dropped head_frag handling as well to a
> follow up.
>
> > NB fragments here has two meanings, skb frags and IP fragments. Where
> > possible, please use unambiguous wording.
>
> I meant SKB frags, in the future I will make the distniction.

Hi Willem!

This needs a respin, because it conflicts with pending net patches
anyway. It's marked as NEW on patchwork still, so I'm a bit unsure
what to do. I'll respin unless I hear otherwise.

There is 1 non-low finding, and it's a preexisting issue on patch 6.
The fix seems simple enough that I'll just pick it up.

Just letting you know in case the NEW state on patchwork was
intentional and you wanted to take another look, but I think that's
unlikely.

--=20
Thanks,
Mina
