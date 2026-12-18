Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797576676;
	b=u6Sf3KXyw/DQ5uxFpFftrCoWQybYTsrjh5mPHbIocjrdKgSRVMWsPwYUobhN57yH9Mum
	 Ei0ontc2zwBzPL91UJWgnulVBBO3S7U45wZbx3t+29t/gmWUiV4Mliv6avrqAKd2DYxZe
	 +E2N2vQmsHDU1RtqykvRajW+TwAnyGuL/TWTqrgjYrSlOSdx7e+iTY1XGlYCiu8X/39/G
	 UoN6iJnGJvkoPr2WtgEZIaR5vpArDsrcCThJ/0wj5beABGAJoCJNRr6oarC1zJSQbrmHY
	 aQMxBuPRrelo6cnsY7UnCqwburfY+5Fj6OrBUwWAVzT41/5mh0//Bmvmo8Uqy7RaPxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=QY4OMUIfoJZs714zZyoIGsqVdRbqCf9q8ZWHmpJObxs=;
	b=LhNewUqJRSkC1QcQo4VEUHDLyAO6LJWQiXTnsrULfLIjSYkg+t5t4nZffqn0r70p2Uvg
	 /ToExDc1+VnWZQpg2YLDl+7u+3Rv1A4FcEd5uBLy9HdCanHYSOKaxhZfgjAdEi59FyM4d
	 ts6OsS+kBxzOEuBX6Y4Ft9OpOFtmba77zP1sQyjZbof7JR1X31FaCdtyZOP+yUNgq7zT8
	 bNg1oelWwPDqlVwV4UWTWNqUlT4etHljM+pAN2vjpZdZKeOfOkMFYIrQH4bYs75iPVuc2
	 oNL1sI3M8XP/XyOIoCbxp4wennAsOi6cGeayIs0tK/5RScF7zD8Ef+KS6MO0F3gDurQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=etsalapatis.com;
	spf=pass smtp.mailfrom=etsalapatis.com;
	dkim=pass header.d=etsalapatis.com header.i=@etsalapatis.com header.a=rsa-sha256 header.s=google header.b=BPMhysl6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BA6A606A331
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 06:51:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BA6A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=etsalapatis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=etsalapatis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=etsalapatis.com header.i=@etsalapatis.com header.a=rsa-sha256 header.s=google header.b=BPMhysl6
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-920fed989b2so14808476d6.2
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 22:51:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797576670; cv=none;
        d=google.com; s=arc-20260327;
        b=PoJEJNDosF9Z2EGHuGeYBKf5wDlBPtkaa4K3ZHtRJUNJuFw175c+tdTP9RHir9OlOo
         /X3iMCvzExIVk8aVoWZbIElF3qZQDVSbmiRi1/tQM5YbFaihVfJXNtSXhkNTOBV58mpS
         eKSTk9v4yRa9h0ShkJUAHJ8cBttVljN9l39aq95MAE7/ZHInqHp2l6BiOaUEq1PcMwPO
         4i9xmFAthek9TX6oKR+yywy2bGU4vGTxPi/nyRyguWo0NQjxTcHFScoRG7BzNLbohuWw
         1T+4hJpnpSY6qaAgxhIUdNSpSpMxYgOpJtrbWpfglL7XKQaC7ApLyBJIcgp6qKpp1+dG
         Pfhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QY4OMUIfoJZs714zZyoIGsqVdRbqCf9q8ZWHmpJObxs=;
        fh=keAmI709NVoQrROi3I1prxa4NDePO2JlxRyFzJ7DXB4=;
        b=OosUiSTAzca3I6W1LeE5qXxAk2aa9JrxyWOz9m22xK3l8Lvr5a2CkdOU4AtSNoKT9o
         yeH9nxqk7D73X3KhcOv43N+GyI/Z9ty8N4tKGNWRAjm0GHH9fBELiloiIbzBw8Yi6D90
         loYbxxMZybBYR0AIs8KSoh9LNPxyLnnFU/oLP5QX6ZmlknrpuUFw1n5cHFVax+ecXCg3
         iWDSfVGcMLiexssGCGVuwmWfMBidR5NTGa/kXAxEoq/NWWtJY4tP2Doo0aDt6n5CJSA8
         YYcAwKLKziJ/z9guok9ewvSv2FIw0SL6ewgDAo9qrXbHvUeYMYZqRwz/T2d7MJew/q86
         Vb+g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=etsalapatis.com; s=google; t=1797576670; x=1798181470; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QY4OMUIfoJZs714zZyoIGsqVdRbqCf9q8ZWHmpJObxs=;
        b=BPMhysl6gyxLyIlMbT/hTE/HoYEGCgOoboO/4MCKIAap/uj/PmvPtqdx44l1TscVyA
         jRdyNuFhGbv2LfYzXMXC5zamgZA3zUyC8WPRnU8+0SeZpEIILsqjJqi6dLzeBo141CYI
         xj0Tjux231v14YmjkQVg1/atfEPTbB2LCBXoXfK2nTpc2tfKmZpXKcWGSzur9F/oy44U
         0p0pl5o07pPLHXdUN0pG7QcTQh2G+kIXpluIUzbbO0r4DasnfnHqTqTvjlWroywlDj/4
         n4qn2CRagUsjIYzXhMRPKtN8tpf+UM/2NCZOUoE/ZDGnJN2r6Bc5ErSkwheP9aQiK9cG
         UwOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576670; x=1798181470;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QY4OMUIfoJZs714zZyoIGsqVdRbqCf9q8ZWHmpJObxs=;
        b=LGIB3cp61pIIAbrYI6XUk9qL+qozNxiGR7H0OsjmImt1gzAKTiKvzrIVSrQBBAf/zg
         PDeoOPpvdcY5UaLYJ9/864yoGMWTVbvyIW9ATrqru9Nv46xdAzOPJZdkbWXRCvCNzNrV
         Dccfryo1MeTRTybtCVdIwRnqGGlLtLXr1mXxpaHjfg18IUfWfeCF2j8Qsdmi3Lv9Zz9p
         qONMRm8/xvooLJLBsLLA1vFTKg00foUYZSd88gVvm5Fdilq723/cBd4iVYxCn3zPo+FQ
         vZfRXyR6vymH867WOhxe8crksWT4b0ecdIbu+3php6DFFjd68sm/duCennZ/qHImmHUE
         G8UA==
X-Forwarded-Encrypted: i=1; AL+hErEcgs4lkpRYEGjRBf/YYH7qjYOdlUxsF//8hSTyj0IdWzH2zwYIWEadBix5Xw+ygxbIgB43OwU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWpATo3G80FMxGx3Iqdnm/EFWTiGJqOhSaSnNEV6e+OTcyav1T
	2azu5vbcioj2UPhSphuo7Z8s0tTcTqWTWqx6z9nWbGSvsUdDzhfNQAkCde1F5BkEgCLDvj41qHT
	EHEi4r4btYOP63yYnx3onBEwtgrae+S0uI3H3A+Mq9g==
X-Gm-Gg: AZFdTZc7jDHICBynYCxPiKyGvz4/qvQUNf3cTipBErVVG+bRU/ZI/PCJ8khKbEwUgPJ
	kUMvaDTcFdATVtgtCze2E2L2bu1ntdtsWCNkW/hp1mkF1eUvi8uvXoJG6jDfMUm1Iysvj9Xhoij
	FeSUSH8UwR1NVVAj0z3un2B0dyEqXzi5djVh+Otfvutiq6USFwNCgibjFnciKxo0GKwDhv3s/a/
	+OIHBowC/nMLve6jN6yS4nLpA9tZJvErt3UJ5U0nzL3dtnGDLshHnahLgjtOqkjjq9XwGuajmtk
	ltLZLWDJ+N7aP23X5eTSxISPe/63NjKkgz07UPNOwKdW7i3WI/tGBiWVn2e0/OcFiK5eGRSiPdE
	Fyhgwl9ZjjROkPsxcBHQxULPDlG4jOm6K8ywnDoManK/IibgDeLV+g7eeeZEIRsJ+FI++JCbm+N
	/F7Efn7ToXKLGsporglQ==
X-Received: by 2002:a05:6214:2685:b0:921:5fda:931c with SMTP id
 6a1803df08f44-924534e2eeemr87720756d6.33.1797576669889; Thu, 17 Dec 2026
 22:51:09 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209094532.72177-1-jiayuan.chen@linux.dev>
 <DNHCB1ELJQSW.A9T0VTSJJKCI@gmail.com> <dd5c1c7c-354b-42ce-9e71-25c76c044a75@linux.dev>
 <DNHM77LQM2YG.39LDH8WJ0AC1@gmail.com> <0a83445a-3f5f-4aaa-b9ea-10f561518071@linux.dev>
In-Reply-To: <0a83445a-3f5f-4aaa-b9ea-10f561518071@linux.dev>
From: Emil Tsalapatis <emil@etsalapatis.com>
Date: Fri, 18 Dec 2026 06:50:59 +0000
X-Gm-Features: Aa3M54rcGz9fzi3SipECEc2VKU4vt4tAHI8K__vv5TdWBJ8f6En_D3I6M1Q8eAA
Message-ID: <CABFh=a5np8-9gRD2TriW=VqFo1QgR2pwOoCUyr3ZY3KEi1vNKg@mail.gmail.com>
Subject: Re: [PATCH bpf v2] bpf, sockmap: Disable the stream parser
To: Jiayuan Chen <jiayuan.chen@linux.dev>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Ihor Solodrai <ihor.solodrai@linux.dev>, Shuah Khan <shuah@kernel.org>, 
	Jakub Sitnicki <jakub@cloudflare.com>, Sechang Lim <rhkrqnwk98@gmail.com>, 
	Michal Luczaj <mhal@rbox.co>, Mattia Meleleo <mattia.meleleo@coralogix.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 3:39=E2=80=AFPM Jiayuan Chen <jiayuan.chen@linux.de=
v> wrote:
>
>
>
> On 12/11/26 12:22 PM, Alexei Starovoitov wrote:
> > On Thu, Dec 10, 2026 at 08:11 PM Jiayuan Chen <jiayuan.chen@linux.dev> =
wrote:
> >> sk_skb verdict and sk_msg have real users, so I'd rather not disable
> >> them. How about disabling only strparser here, and fixing the bare FIN
> >> case with Eli's patch? The rest of the table is not strparser related,
> >> I can resend those fixes without the strparser parts.
> >
> > Can you disable most of the sockmap and keep sk_skb/sk_msg only?
>
>
> The map itself, as a container of sockets, is stable. What is not is
> the sk_skb/sk_msg progs on top of it. They run on several protocols,
> and TCP is the one I know is in use.
>
> So my idea is to disable the parser plus the corner cases below, and
> fix the rest:
>
> bug                                       this patch  how to solve
> ----------------------------------------  ----------  -------------------=
-------
> 1: copied_seq passes rcv_nxt              gone        -
> 1: recvmsg() moves copied_seq back        stays       fix (few lines)
> 3: empty sk_msg blocks recvmsg()          stays       disable empty redir=
ect
> 4: UAF of psock->cork with two senders    stays       fix (tx mutex)
> 5: old data after reconnect               stays       disable reconnect
> 6: redirect locks child before accept()   stays       disable redirect to=
 child

Can we try to make this case work without disabling the redirect? It looks
possible and is needed if we want to use the sockmap to bounce data
between local TCP sockets.

> 6: map free locks child before accept()   stays       fix (unlink without=
 lock)
> 7: apply_bytes after a partial redirect   stays       later, not a memory=
 bug
> EPIPE on a bare FIN                       stays       skip empty skb in b=
acklog
>
> Disabling the parser also makes 1, 5 and 6 easier. The copied_seq
> accounting between read_sock and recvmsg() is gone, and so is
> strp_done() on a child.
>
> The parser patch stays a single patch for bpf. The rest of the table
> comes as one series after it.
>
> I'm fine with cutting more, but that needs more input on what is
> still in use. UDP and af_unix are the next ones to look at.
