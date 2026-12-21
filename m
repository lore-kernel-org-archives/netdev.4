Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859219;
	b=SiiZ5/F6bPR+dQwx1OfOsnCc1zJ7puvQ+VgqTV8Mnepk99+JYQEFfKBM64ngTeTIe8zI
	 1m/QewvWLG3IDMeQ1HGoY+YOUOww3R4sfDyO70P8vZvQxnzFr5whFsW3OFWzN+9SS+Jpy
	 Zss11GD5d8qO+8M+cjKfozLXQAuE50AEnK+7F6ENb+6GLb+56ugvMPYLIxQD+YszCTjH4
	 Tmk7SUyeE+N2dtlA+wONbteMQYx8ACSsdpznKtV12hRqsSMP/YeAZ3BiQYty5bLPswBEP
	 xdrXqXD6N0e9jwdJ58Qpm5IZnq1b5JYUoOPuTORghEWpYpxp/L/sPhkXndZzGayhjuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=Slo9dZnQn3EQnHjDCuzDllAOWhMloTNlNsluL0C0oUk=;
	b=3JT8IFZvLwC9Dj59zlq48kVbIdFK1RcMdvbBxnLnMG67Pj8aVZDMfAoPzej22K7//i+9
	 2VyvgKV85jfI3FBUq+nmbID7ZPzDZofQltsQcIOVCwXVD5g/0fBkLizFOUPjEvzFKA12a
	 e4qvy/KtAllEuBWm6ypkk/DlqKZ9jiM7Fg/gaWydAIX8GDGIgQnG+d4/qysnKvXdPa8O2
	 7sLiHIw9pU2q3hYEUszsrc+411uEJVRUH5523AIZrnRVSeNvNLVFk9Meg5Cm6FcZXwn6C
	 yzyeRwxWj5u5rTIa2OCgUYiB4eY8/LhocyolqBrngV1TKv4SCHbEz70brt39FYijxBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=RFE40QQX;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF741606A681
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 13:20:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF741606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=RFE40QQX
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so4949367a12.0
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 05:20:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1797859217; x=1798464017; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:user-agent:references
         :in-reply-to:subject:cc:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Slo9dZnQn3EQnHjDCuzDllAOWhMloTNlNsluL0C0oUk=;
        b=RFE40QQX5JSH1BB+YYXQCptRckIOIedzFy73jk9hL8Yc2bEy/sGly0NyIwTckAUHaB
         oewfuMbEev0E1HgCWAgMEozfMXDuEIo2Svu4K7EyyPLgFIJy3LWl45zDDdaWUknPRm47
         kbS+miZNaX6Bl85JDLpfisAYXmmQUuQeVsuw+1utj7TayinXhcF/jNnNu53oe/9bjXU1
         AlZepNq2R6Xps6RjMjrPTOtS3RkmnFDRjp1TrJ/KXsju1hg5WcqCNc+CwH8be98zlVjg
         4m3UHyoc9ileVTz+uHAxldHChUybunUTtghYhn26rsHUunqpmAjPJFdTXxKcmKToQKWH
         rD6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797859217; x=1798464017;
        h=content-type:mime-version:message-id:date:user-agent:references
         :in-reply-to:subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Slo9dZnQn3EQnHjDCuzDllAOWhMloTNlNsluL0C0oUk=;
        b=QeVDtjACTJ72MzDhP0/JiGBpvtCy3D7PhOKy+AnbFTLCyLcBesKnG6qiGx7bXVADLk
         kFxKYcu3fDN0FJ9JPJwSHwVNW2u4CAX8/8PkKWseZ81AzmN3mK5E+C3wH8igtcYZQI1a
         VqMh/VI0sGcaB4Dv9X6OYWUxmfZ/Rtn5Gzr2rcDCSmQpJqq8XLvlVwXEomF/qWPSMLCQ
         pZrlqKkyhc0buXoZabsOsX85dIIF2H/M0xxE8mjukCgr95GIXPABIMCpuiSzWdkM+njc
         xn2aae2XRlCR2iT01hggMMBvC04ee/aibDWhXmp9wLfgDSKrIug70TTBKaNA3hxlGwvC
         HqZg==
X-Forwarded-Encrypted: i=1; AL+hErFbSWIIwrpUTYcNk3rSYfQRCb0oT2lVdhqhDzgazqjpZpW5ho2dP3XQq2m1+8Bw7Z9sYfjejgg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhESS40/JUYF6bOiNnG43wxuUQ1iiICraldMgm8BJ86L29uKXV
	HOuaf6Pyrw1VcUK6nFzg0p+4e3R+7p0U8Iw8nnpCEMo7w8QgPVT7rxbPEYKjxHgUUeA=
X-Gm-Gg: AZFdTZfkZbHUbX0am1+P3YNNm3tePq2sbtnH/UK7dZl2lri6+c1NizUxePAo1M+rI2r
	w8Nntq40RmKAKDf3IocOjnYUf2WMRN2AGdZnAFp8YST4OqpkiOWop3azD4iTnswwas8sCTNCBP5
	DAgiyA+P8zx9lVsURaIkxv92XrchjEKfouiDLUkL3AONDIPFMc4QLxkwdOFNaAXlFZPy6I6NmDj
	rmZ6VW1GkSqoKMtVgS8G6lSkqXeT8o0uFFQiOXYHeMMTwhqgVwSLvoiT4h4rw1fXO2pVWZcFV7i
	/tvePAE0N1hTd0erFEoRXaaLIGqfVM/F4s4IFFaJqy2F1nvkLMBGCEdVrjGV/0IvxxmOhP5HloE
	yT9o9ZS3oIHC2N6B/UImvDinSGU2r2nSVU2Ju10tZvKZ6XrvE2oF2CQIo+pYxQHo9/y6Ek1nwtP
	vZNuXpBoFG1DsX0N6kda/KO2K62f9T2DzuSsmCwg4MmLpG+1JljyIPjTdXyxzrMiOxATWkZMuBq
	zMwZxKVcPtRf36C9L0rJulrXOf7JJ5HK3jhCDXAaABxme7KChfak8MiYyXzk2Oeke/KEwBYt6cs
	Js01bdnuyY2NEU1+/G6K1tXjo2ChKqQSnTcGm5lRmaaUO5cV+XIjGE3wQguR3Hcn
X-Received: by 2002:a05:6402:50ce:b0:6bd:b1f:2ed6 with SMTP id 4fb4d7f45d1cf-6ce613e5399mr3833502a12.2.1797859216984;
        Mon, 21 Dec 2026 05:20:16 -0800 (PST)
Received: from cloudflare.com ([2a09:bac6:5067:2969::420:71])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cfb284ede9sm1141054a12.6.2026.12.21.05.20.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:20:15 -0800 (PST)
From: Jakub Sitnicki <jakub@cloudflare.com>
To: Joonwon Kang <joonwonkang@google.com>
Cc: 163wangjack@gmail.com,  andrii@kernel.org,  ast@kernel.org,
  bpf@vger.kernel.org,  daniel@iogearbox.net,  davem@davemloft.net,
  eddyz87@gmail.com,  edumazet@google.com,  emil@etsalapatis.com,
  fw@strlen.de,  hawk@kernel.org,  horms@kernel.org,
  john.fastabend@gmail.com,  jolsa@kernel.org,  kernel-team@cloudflare.com,
  kuba@kernel.org,  kuniyu@google.com,  martin.lau@linux.dev,
  memxor@gmail.com,  netdev@vger.kernel.org,  pabeni@redhat.com,
  sdf@fomichev.me,  song@kernel.org,  willemdebruijn.kernel@gmail.com,
  yonghong.song@linux.dev
Subject: Re: [PATCH net-next v2 01/14] bpf: Introduce per-packet metadata
 storage for BPF programs
In-Reply-To: <20261218221040.94340-1-joonwonkang@google.com> (Joonwon Kang's
	message of "Fri, 18 Dec 2026 22:10:40 +0000")
References: <20260910-bpf-meta-inside-skb-ext-v2-1-0b21e42180b0@cloudflare.com>
	<20261218221040.94340-1-joonwonkang@google.com>
User-Agent: mu4e 1.14.1; emacs 30.2
Date: Mon, 21 Dec 2026 14:20:13 +0100
Message-ID: <87y09iu5wy.fsf@cloudflare.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Fri, Dec 18, 2026 at 10:10 PM GMT, Joonwon Kang wrote:
> Hi Jakub, thank you for this patch that I also need for my work.
>
>> @@ -11824,7 +11831,8 @@ static bool is_kfunc_bpf_preempt_enable(struct bpf_call_arg_meta *meta)
>>  
>>  bool bpf_is_kfunc_pkt_changing(struct bpf_call_arg_meta *meta)
>>  {
>> -	return meta->func_id == special_kfunc_list[KF_bpf_xdp_pull_data];
>> +	return meta->func_id == special_kfunc_list[KF_bpf_xdp_pull_data] ||
>> +	       meta->func_id == special_kfunc_list[KF_bpf_dynptr_from_skb_ext];
>>  }
>
> This check may invalidate the packet pointers more conservatively than needed.
> For example, when a BPF program gets a packet pointer and then calls
> bpf_dynptr_from_skb_ext() without BPF_SKB_EXT_F_CREATE, the verifier will
> invalidate the packet pointer anyway although that call is actually not meant
> to change the packet at all as the slice returned is read-only. So, can we mark
> it as packet changing only if the call comes with the flag or the flag is not
> found?

Thanks for feedback, Joonwon.
Agree we shouldn't have this side effect.
It's on my radar. Poped up during a local Sashiko run (included below).
I might have stop piggybacking on DYNPTR_TYPE_SKB_META...
Will repost the series after the holiday break.

--8<--

> @@ -705,6 +705,7 @@ static enum bpf_type_flag get_dynptr_type_flag(enum bpf_dynptr_type type)
>       case BPF_DYNPTR_TYPE_XDP:
>               return DYNPTR_TYPE_XDP;
>       case BPF_DYNPTR_TYPE_SKB_META:
> +     case BPF_DYNPTR_TYPE_SKB_EXT:
>               return DYNPTR_TYPE_SKB_META;
>       case BPF_DYNPTR_TYPE_FILE:
>               return DYNPTR_TYPE_FILE;

[Severity: Medium]
Does mapping SKB_EXT to SKB_META here make writable extension slices
trigger unnecessary packet-head copy-on-write?

For a SCHED_CLS program, bpf_dynptr_slice_rdwr() calls
may_access_direct_pkt_data(BPF_WRITE), setting seen_direct_write.
bpf_convert_ctx_accesses() then emits bpf_unclone_prologue(), which calls
bpf_skb_pull_data(skb, 0) on cloned packets. That can reach
pskb_expand_head() and copy the whole linear head, adding allocation and
copying cost plus an allocation-failure drop path. The independent
extension block already has its own copy-on-write through skb_ext_add(),
so none of this is needed for a metadata-only write.
