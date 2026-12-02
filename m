Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205049;
	b=x+DF7WR3KAD2KtYH2L/urMprfXuCez0AXXDQycSq09YbXk+0zQVufwBB8hsuwmdnsak3
	 Ej8N+xgiye1ud6e+G+oa0BsAyVieF2RZacnSg4g2eUMYA2IKDBUqpKnzcVb7rikeFoG+R
	 FecIj4+qkdOgcyIJpX9QfrF/kccJjlPd0inAqOEDTEke/+US4K1gKA5/SayAeS/mhHHb0
	 9iURUH1BMAiUjQZzmt09tna1fF99GslZN0u/NUBGrUE05bIDdUiGgHkYK+TP+6U9n+569
	 ugnnBRcl6Rxkbp8ioUCL/T1r7bvUwQ4HbB1EZEr+ikhJqg8jPKsTX9kWCOingiptp9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205049;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=HUeeeMlwgOfKkH27sydbO60l4Fz4qvbi/reUcLO/txI=;
	b=EjCKEwD/lD0uw/mJrIvEG8e53KBEEAVDuX47Rx/TKUJbFEHXBb2wSrWr5c6u3/PgMZan
	 5fts9hVkNz0juV1QVQqDfIBkWuKvW+TMq+C4UBT2ShMw1BzqIF/pOKTYtWlO04rCt1g+8
	 Pxj+T09u0hy+HWH7fiLTFd3rSkMujJ/sMUJaZHwmyqgwJOTghAJ+YY+jcr4ZAdlb+OmsM
	 2sggHwZqItSHUIv+SZzQdYNchZDUy+qm0D1Se9f/uaeScthdpbXFe6VefvaSSNjk5Hx7P
	 fnvAE5QrS7DjAY6YjdOxDTZE0hd7XgFDTyLckPPrrzb3xz82ijwBAAnfrPuzHWYHCrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PzFXGEB1;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=NGiwYYpe;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 054BD606A323
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 09:50:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 054BD606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PzFXGEB1;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=NGiwYYpe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796205049;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HUeeeMlwgOfKkH27sydbO60l4Fz4qvbi/reUcLO/txI=;
	b=PzFXGEB1tm0P4x05s8uGFodV8kdVmQGZWLljrD2m3HIczzDD3yeo8aT9hc8Dit8IUmzG7m
	4kj924abY+3mwAxX1CFGQ9N9EwOw5U1XaluHII9yfZztINAN8YkTE71NcQlH4ldS4L5nJI
	x4Z5+N1SxflmeH50CXrFTFMzz9dkBS0=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-453-BrWDxZR9NA-3gXzaxuDwTw-1; Wed, 2 Dec 2026 09:50:46 +0000
X-MC-Unique: BrWDxZR9NA-3gXzaxuDwTw-1
X-Mimecast-MFC-AGG-ID: BrWDxZR9NA-3gXzaxuDwTw_1796205045
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4b764ffc014so107760345e9.0
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 01:50:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796205045; x=1796809845; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HUeeeMlwgOfKkH27sydbO60l4Fz4qvbi/reUcLO/txI=;
        b=NGiwYYpezy6xB2xm4KsNfK9Jh4HXXO85EpT0+V3FZCYPJUeJqJ4syK6q/VyEYl7DWB
         2JzCPFF6ll9yS5JACjnxO4tRu9cfCSMUy+2jBgLikm3hoHaP9uOVn8t3tYsEBJtBi7zo
         YdAoo1PkbzaObpqxE5OfalaqT3EHvaynwxJrgbZ6e6saWO1ZzOBegjCzwNqm8atma6KE
         bteaGd4ogNXg6Z8xhr8wo6dCoHIGpuMNdxd4lW+Xlj8C3dBCOmCbTcvEJUkLKfbykN6G
         O7ZjYYQnJS638L+y7OWZZ8HCExTgtiHqpK5a0JdDYv6bRqRqUNEE8Q4z6bL6DoTN2bja
         tNeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205045; x=1796809845;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HUeeeMlwgOfKkH27sydbO60l4Fz4qvbi/reUcLO/txI=;
        b=BRBf9pZQUcdKYXp6jygU4XS46ieEr5zjVKCNjIqHIZHPwSvvyG+LoxyH1u8VnUIAKS
         2R8hQAHBDTlop4sUutSQiOQyUZuQOy5tbq5Rc7jJ9LNMVWyw902e9GB1tu6GCrwCh6Sq
         N54evxelNBnMh5EdBfWe6OHMk5+WkKFyhxnJF76/f4qXdQJXQ9LxbK2tEEmeVTmBG7FP
         pF+QE6NZvR+YiedJwVLkAzRdodv4muLFKh0N+5Nxd4DxF7zaHIWXGq4N0iYKGiFB16F1
         7Ogmi8F8ei3HN9BUMF41ac9vv1yOV+x1wQI27fdPny7HLCV/XNDnvGWhn94L8i2X/hbl
         MZJA==
X-Forwarded-Encrypted: i=1; AL+hErHtyH+YBgYG9LUUkuK4l3BqK+8uipWyddVEBsVx1fRnTKpUezE38oF013kVfO10l453giCO8Ek=@vger.kernel.org
X-Gm-Message-State: APuU4Z+MfwtGr43OgHMzZWVFR0iDoAtUi7Veobuxt8oKWdsNLfzZoSwU
	HEzPZUtA8SfIoTSa2aRTwPoOr7q/mCb8sR93IMcIXy/M0U+r2gSwK/e6G0toNa+bvYTzgPB66gR
	IHSVfCGsw9DOSheDdLbQ1iG+mYg1rQpQarsSFEOB2zvvB8lpMgowez2Kkug==
X-Gm-Gg: AZFdTZev2rBNzhDUQzalVKNBtVBscrSFz0BknM2CKLwn6w1UUiAZJdcWL6Vqb6tuZvd
	jqYVD3HJj1dmZGxKrUAcbgrpNxHHD9wLw0HKuSO/fxxsGW2Tv1uIwVB9jrvSbwP8K96lcdmOWxw
	GdSP6lehpeANmtNp395wHNQre0AY8Vtct8tOfC8+hXGveHqY2RjmHLZPBE08zr8Ce0/zz5FlmR3
	95TQtTIg4VAuIij3MLGQvFXm6KIzXyeHZsrATrx9E85o3kICmHw1t3ZmAz26CKp6dfjc5HdxX9w
	/SCiO7D86Bz79BdK2bzF43nK2P5qRhqQSMJkL291kESRQA6Wpm2vO6Ll8E+X4moUCM5g7J7PSpf
	1ohtA/+cGA0MiGG0AB8k0QhJYVaDYUUzratqzfMs2bIWpMDKplgmur43npkdd1Ye82uDB3BpQAR
	QMkzdMBYhvsdSOxAEiWinEcoELHnO2Fn/HZKOsmGz5wXg=
X-Received: by 2002:a05:600c:4e93:b0:4a2:190f:cf6a with SMTP id 5b1f17b1804b1-4bb8894283emr791163655e9.35.1796205044048;
        Wed, 02 Dec 2026 01:50:44 -0800 (PST)
X-Received: by 2002:a05:600c:4e93:b0:4a2:190f:cf6a with SMTP id 5b1f17b1804b1-4bb8894283emr791163125e9.35.1796205043535;
        Wed, 02 Dec 2026 01:50:43 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b2437sm1451407525e9.13.2026.12.02.01.50.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:50:43 -0800 (PST)
Message-ID: <a678597e-5c1b-4a78-a5b6-df2f0fbb8271@redhat.com>
Date: Wed, 2 Dec 2026 10:50:41 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH bpf] bpf: Use the checked TCP header length in the
 syncookie helpers
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>,
 =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>,
 "David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
 Willem de Bruijn <willemb@google.com>,
 Jesper Dangaard Brouer <hawk@kernel.org>, bpf@vger.kernel.org,
 netdev@vger.kernel.org
Cc: Kuniyuki Iwashima <kuniyu@google.com>, Simon Horman <horms@kernel.org>,
 Martin KaFai Lau <martin.lau@linux.dev>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>, Lorenz Bauer <lmb@cloudflare.com>,
 Petar Penkov <ppenkov@google.com>, Tariq Toukan <tariqt@nvidia.com>,
 Alice Mikityanska <alice.kernel@fastmail.im>
References: <20261201091755.1130605-1-bjorn@kernel.org>
 <DN9TALTRFHMA.1SEQ9R930YVX@gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <DN9TALTRFHMA.1SEQ9R930YVX@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/2/26 01:14, Alexei Starovoitov wrote:
> On Tue Dec 1, 2026 at 9:17 AM UTC, Björn Töpel wrote:
>> Each call to bpf_tcp_gen_syncookie(), bpf_tcp_raw_gen_syncookie_ipv4()
>> or bpf_tcp_raw_gen_syncookie_ipv6() reads th->doff twice. The helper
>> first checks that th->doff matches th_len, the header length that the
>> verifier allowed. tcp_parse_mss_option(), called directly or through
>> tcp_get_syncookie_mss(), then reads th->doff again to find the end of
>> the options.
>>
>> The header can change between the two reads when userspace can write
>> the memory it lives in. That is the case for packets in the UMEM of an
>> AF_XDP zero-copy socket, and for values of a BPF_F_MMAPABLE array map.
>> If th->doff grows from 5 to 15 in between, the option walk reads 40
>> bytes past the header that the verifier allowed, and faults when the
>> header ends a mapping.
>>
>> Pass the checked length to tcp_parse_mss_option(), so that each call
>> reads th->doff once.
>>
>> A header that changes during the call can still give another MSS or
>> cookie, as any rewritten packet would, but the walk stays within
>> th_len. The helpers that check cookies read no length from the header
>> and stay as they are. The functions that take the new argument have no
>> other callers.
>>
>> Overhead; This costs nothing measurable. A BPF_PROG_TEST_RUN loop that
>> calls bpf_tcp_raw_gen_syncookie_ipv4() on a 40-byte header takes 136
>> ns per run with and without this patch.
>>
>> Found by an AI code review agent, and reproduced in QEMU without
>> kernel changes. An XDP program on an igb zero-copy queue calls the raw
>> IPv4 helper on a header in the last 20 bytes of the UMEM, while a
>> userspace thread flips th->doff between 5 and 15. The kernel oopses in
>> tcp_parse_mss_option() on the guard page after the UMEM within
>> seconds. A BPF_PROG_TEST_RUN program with the header at the end of an
>> mmap()ed array map value oopses the same way. With this patch, neither
>> oopses, and the test_progs tests xdp_synproxy, btf_skc_cls_ingress,
>> tcp_custom_syncookie and cls_redirect pass.
>>
>> Fixes: 70d66244317e ("bpf: add bpf_tcp_gen_syncookie helper")
>> Fixes: 33bf9885040c ("bpf: Add helpers to issue and check SYN cookies in XDP")
>> Signed-off-by: Björn Töpel <bjorn@kernel.org>
>> ---
>>   include/net/tcp.h    | 8 ++++----
>>   net/core/filter.c    | 8 ++++----
>>   net/ipv4/tcp_input.c | 8 ++++----
>>   net/ipv4/tcp_ipv4.c  | 4 ++--
>>   net/ipv6/tcp_ipv6.c  | 4 ++--
>>   5 files changed, 16 insertions(+), 16 deletions(-)
> 
> This is more net tree material. If so Ack.
> Or we can wait for netdev folks to ack it.

AFAICS the original code landed via the bpf tree, I think this one
could go the same way.

The change LGTM.

Acked-by: Paolo Abeni <pabeni@redhat.com>
