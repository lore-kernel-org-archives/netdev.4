Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.73
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796110512;
	b=FvtChnrINN40Rdhwe6c8LKv1Vpxf11+5G6PHUpgvCxSKh/dGBzJAvBxU8Udw6CwqDMPz
	 RxJf9K019qLNoeSw0mt7Ps5MTeutAV+FvU09z20ktkUA20o+GNXMADciY0q+JfpkYmNnW
	 mZwClLZ/J+LWapCvPD1N3uEz+WeUfRQX9oI0iFjSMGluupY+0/VlX6kDfViFUqtA95wEO
	 hlx3PWqyeJPzZARBMZtb/J7cjckbvxgWbykxUP08bQrXk4ikpUSX7QlgYO/19LDIWv6+0
	 KdF+REnSt5smfHl/l66X6Y/x28JkxdSjI6okqLysn89gJwm2Fw5ePmkbRP2+on295XA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796110512;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oEn4GXbU4wEBtgAy1tvd/9p/xKExjOi0hyBCAG9sa1A=;
	b=AC8W/r7wgdR7bX0TagNWVxxIcxYVib/WatKIFv9FWR+VsMamJuRatqWVJemtwI0bEJ8T
	 adPht2FbxQhE5FlBYQteQDcTFxSZ4RokAlzsYNhYrIEtA+CSCkcLXn57KB84D73onfv2t
	 7INi1xkyjtxdUFBo4XZ39qc0GmqcFI7QykgPPpYtCUXzIy5wy/F1MCOQQKAB3yP8QqpKb
	 wP5pyOe1m+PDlzvYZl9inOcK9zljvwamrZpvwbm6syNH9ClBTDjkBQOVUK5B0uAmrznm7
	 L+sbw5tpOCWJJZiI33qI35UA1kJwo/6jNxtSukUtZwHtC/Nl167tFyKhc1rXIvkz+XA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DsIWmpJR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.73
Received: from mail-lr2-f9.google.com (mail-lr2-f9.google.com [74.125.230.73])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED242606A692
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 07:35:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED242606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DsIWmpJR
Received: by mail-lr2-f9.google.com with SMTP id 38308e7fff4ca-3ad106d6cbfso50373211fa.1
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 23:35:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796110510; cv=none;
        d=google.com; s=arc-20260327;
        b=MWb/LztebmcFaHu7PJB1Wh4yYbWYASuBFgNzdc5HLageNm4gFOmCNnygPYf+9d1tiR
         b/77Qe9ONOVCJF8tAMUHBT8ROiSxBW6jEmxnvVB9IUNt8Q78gMOKFQ8k5Qh/CPuxrhgi
         rTXBJ6VlcSd6CTBBsyNLyt/PyaYkU5M2kdq2z6xTv7bjJxtCoIYiNPmdn3UWMyDxlmk7
         2mGKyu9nlRasqWkSOpbzQntHjMSPT/dJKomZJ4bGV+hQHNhIbbseH1dFuX4wan+VRG3M
         3cCdxhm4W/AnGLUhW1u5dx79NPcLsgvghy3+fPyHNd+T95FqQAL5xdfmcaymha7QhNij
         2Urw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oEn4GXbU4wEBtgAy1tvd/9p/xKExjOi0hyBCAG9sa1A=;
        fh=RGCth/lD+QUJNlimgNMGRlvNCL8eurhKIpUGkhOT0V0=;
        b=pAzCCdhMwmDXTtX7FiDJMQkhnWyDrY4FdMS1sx6Yz47n1Mk/tRLRXRHqeQfyY/mTCC
         Cq0ZIf/9xXnYqZOXyYRMZjyCKsQjOnvKHXu1un1pHZp/vGlA8bBrJEiQeGER3SobllkM
         FAkG+eewm5EbBqfIn4mE0SGY0ZddIMcT69u1uvZg94+F4Nyz6ElNR/B4N/ctycVzCuLj
         FLOW7C2HwUpFP1uyKZJom8flPtU/5P877kpPFjKWoZJXhuykoXwErJ3/ZR8gzVoCD2/v
         ECy+d5NDV3q8scshzqHXGzD5tQW0s9hzKu2v0zJH/vCgjAmqe0Cf8/5yBaMY7EcWKuoy
         Jyhg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796110510; x=1796715310; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oEn4GXbU4wEBtgAy1tvd/9p/xKExjOi0hyBCAG9sa1A=;
        b=DsIWmpJRkMK96skEJK2rzXGbMFyaJte97fb4oJWbVs3YrnkZevIYmVcP4XD7yQnAQ6
         aSitn675+xvoWhViCt5YKBqCFQIOt3eM3gkrNkqfyFcx/unOkIIvS4ZK0IVGqsxVQJt6
         Y//ojxCtk5/tV0vxxdM/dHyiEZ4vqnhYVxLHuYmD4QaN26ybHCcvGgckyVskGf3d8uHn
         3F4d/EyHupL0x4jP3v/CmkIRXahtC0HtmeqHlNgRWxi49VmS/32/q0OSpWIMHVyAkWyM
         WUeKa05KLyvLm4yDAMnl2/UwtTR7XbGsR9NBsA3ZZp1pe/RzhDRvnSC0MfX2BgBOhtHd
         jFMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796110510; x=1796715310;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oEn4GXbU4wEBtgAy1tvd/9p/xKExjOi0hyBCAG9sa1A=;
        b=Q9j99+/TTjxGduu3JSW8AP1BlBmLI2m1IEq9T0kmGMLncROzjIdu3xaUfafH7bgqDK
         XjF6VE1XnWB9jveW3lJogusI9E5vuXD96KO0LvYFGgwby6gnv+wMX8fRwZuOG0tBuKPU
         24IS+5E4Qtj0jd4YQeIJD8p8VVk1DJJoTwuMF7kHMDjtEObNVN/AL4FficMSK4qzXHpN
         ESoPFvYuUKnIGqbQpwXnMfpGj2jl+OYHfPiQxOv66fcerUvZMLxj/8ShT448OLUGP3sg
         KRdwE/bz6BHozJ0vVVxSeJXsdlioz4BJrZIMTxBUz42eTiAYrTa3vJi46mBjaQvtCYzD
         kFhg==
X-Forwarded-Encrypted: i=1; AL+hErG/MB9oaXesPPlf7KuXbdt02tpegjaXgyi/YB/kraIzzTk5OGfwbKBlkJ/6NUJaJj6gPUy2Hww=@vger.kernel.org
X-Gm-Message-State: APuU4Z8M38GeiJu5ndIMHCAivJCV7QrnpY9Ala0mCtVs4x0YEZzvwPF0
	M5b38XYPxMCXLVeN8QbfNj9ONaJ/bUyMkyXMV4NKSudMN6Tnz9g3kYrsNo4f98M8gH9PvgP8/ML
	r00ZTC24dYXKcVFtSok+kihSNHkXYAVg=
X-Gm-Gg: AZFdTZffoV30dEyDsB29izhitfo9U3hqsZ2J4sp2JV6OMv/MRsoko6ZEEL5B2HCGUr3
	lukIUTBm7Wmm2EEo5PmSdpi+R3nuD6ALzcb3DGHybYXku0oCD5GcU6zcBZgCarRqNsI0GW/K7fA
	BNUUl16wvO+KilgF+WjIElxASbWi1IuKJORfT4A2wxHdvZWkzKpHXRVZyoqejFqKPxDmFIR7kYE
	vh5LLsaklIEc1uyIuawYoO3c2gU+vbgASd76dRVmDdq3pYz5Dv4e7qGa/QVEWVkUVvzMIGBtCdW
	reMub//hp1AtgKEnh65BiCp3Ysgthb24wqVVpDobI65phqxVEF2Dlcu2KJNMT4MeYUNgLdoKmQJ
	u7PD5NGgVCVhFa9eTetTM+KpUYVl2TXnHcJTq7KM=
X-Received: by 2002:a05:6512:1282:b0:5c3:3e1f:54a4 with SMTP id
 2adb3069b0e04-5c33e1f5582mr5517569e87.27.1796110509843; Mon, 30 Nov 2026
 23:35:09 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128143710.811389-1-bsdhenrymartin@gmail.com>
 <CAEnQdOpWPRRjNepc4zoL56hQqPFr32UoUbuaGmHKj8TPRkADjg@mail.gmail.com> <awtP0lW3xmefK1Ol@chamomile>
In-Reply-To: <awtP0lW3xmefK1Ol@chamomile>
From: henry martin <bsdhenrymartin@gmail.com>
Date: Tue, 1 Dec 2026 15:34:58 +0800
X-Gm-Features: Aa3M54qRhnKyD7F-rWxmWImDvrDg6txzMlUMBIFcHG3Hg_tvLVrePI2xdeJG9I8
Message-ID: <CAEnQdOrbc=hkgtq=Xg9_wfZof+yba-nciuemnKV0hPc9NLfVJg@mail.gmail.com>
Subject: Re: [PATCH net] netfilter: ipv6: fix out-of-bounds write in fragment reassembly
To: Pablo Neira Ayuso <pablo@netfilter.org>
Cc: David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Florian Westphal <fw@strlen.de>, 
	Phil Sutter <phil@nwl.cc>, Peter Oskolkov <posk@google.com>, netdev@vger.kernel.org, 
	netfilter-devel@vger.kernel.org, coreteam@netfilter.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Pablo Neira Ayuso <pablo@netfilter.org> =E4=BA=8E2026=E5=B9=B411=E6=9C=8829=
=E6=97=A5=E5=91=A8=E6=97=A5 06:04=E5=86=99=E9=81=93=EF=BC=9A
>
> On Sun, Nov 29, 2026 at 01:04:26AM +0800, henry martin wrote:
> > Sorry for the noise - this posting is a duplicate of
> >
> >     https://lore.kernel.org/netdev/20261128144437.819730-1-bsdhenrymart=
in@gmail.com/
> >
> >  Please disregard this copy and follow up in the other thread instead.
> >  The patch content is identical in both postings.
>
> Yes.
>
> We're now see a flood of duplicated reports from "security AI folks"
> that do not follow the mailing list.

Agreed on the noise. Would you mind taking a look at the bug itself when
you get a chance =E2=80=94 that one-byte controlled OOB write looks like it=
 might
be usable for privilege escalation.

Thanks,
Henry
