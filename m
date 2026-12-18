Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797631843;
	b=LPp3TMKlY7jIowg2GCGBfTYtyZ5P40jTILB9NxI1v7M1zkmipq2ZhZqMIIYzW3VsA14Y
	 /IXShL1W0o6kX3oin9rfs0tA7cD3MwJl8PX9EFHarLUy3TIdofT7Xo3rw4k4gWFQ8x0fN
	 o/kZd+pzTpOdN+0yPh+OnyzJRC5kw/OgJfW1GWZ4jemm08WDKjbpchJIWoMyIGZ+MVpVQ
	 ps+xOcVJyUDOoy+xVjdzY2HcXj4Z8FQiur4XO3fnDnGtvntS/u1jGPUGKY4iGm8n9YGrY
	 LHQpv+8G+iMAmvuHJrmA0TlVt64VxgSI/4DH/rn3rN9mXuZIm9U/TPk5QFI1JS6FN3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797631843;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=coP5UQu1lNVS8ibKHRBsH4f9kHvmmRdzeZqM44vJUKQ=;
	b=2cFXPACRhUffY/5dbObVqhre2jxGFgCEarSCJP77w0ecKAoD0G6hKS3vTI+EPx638YlE
	 Fxk1EiyBqQLeVtDqoCoge20SA2qNtUtz/bbN77h/C1eswBgn69PcEr1wVLMx4XxM3b1le
	 hmbykI0Ly98WvuRNMcNSjl2AKiRR6RU6XMNs2dTpzeI7Qy0hJWgVYyckueeaE2XUVfMrt
	 PHwEUlRk1McDjC65GwEvBT2lnjZicEJuzRDhdPTbavuUzDjPw8WmTMb8vtyoGvLt9QEWt
	 uTm8Tgva83CqCTEPOPb6NYC6OdqqypkiVNGwA1pc6+hM6Ri3jkRmrL3S40YTLvLRMsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--joonwonkang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YPgqYL25;
	arc=none smtp.remote-ip=209.85.215.197
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C748C606A333
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 22:10:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C748C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--joonwonkang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YPgqYL25
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd652c0385bso1755394a12.2
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 14:10:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797631842; x=1798236642; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=coP5UQu1lNVS8ibKHRBsH4f9kHvmmRdzeZqM44vJUKQ=;
        b=YPgqYL25V6F0FpgVkXxlGXvYcxnE5wXluHDIEV/4Fk44Knxh2EW5/vmHvmGhn7eMjW
         M8OQcFAn/fM8RSKkxi0loKjGjtPX9lWMsSdY2/9gNKGe5Gz0NhdcLuAca/sv1N+2cC7a
         JTfensiv53jjZW78vmpX9TsO5FmYC6KBxqyPO4rGifbSIzRDpu25zSfSay7cpLep1PW0
         eWA7g1VZpgNaWBzB+z2gyyEoLhvyfnt4+5YfoF1jwrki90tNru1X+eg6cfF9pS1VmSaI
         Ftf2VME8u0k8DcaXHAcKP50rurhX90egEu+cOsYo06yV+Tfl7+NZZjLQMAlf29RBv3SR
         Pisg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797631842; x=1798236642;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=coP5UQu1lNVS8ibKHRBsH4f9kHvmmRdzeZqM44vJUKQ=;
        b=aaF7VZV23uweWtSYom7Xjbo4eOx6NrnWX26uXAAl/b1Hq2cwIgnHNY0qM9G4srK4C8
         vT+ylYKk4g0j6PPkyNedDqPR5M3j/jEu+2qY7T+GtM+zliWFc11WkGFnKasZ6nD9dQST
         l9BMHsedFqOK1ihLIQylDono8xF2wL0boWtnEayvuvsbY3seqjPfZFXYGmtXrcugH+DR
         fumDK8U5YufA0J0FODPEx98bpwhk7OTFWUjYLEJz1eaiOSEJSTFlqTG2jpiSpm2QLCQq
         uR1VUcei6mlfL+fKrNqm19Y8LnST/My2KPWlpXFNyU+gib3CnLPk9f4wEBgfq3AwmLYR
         tExQ==
X-Forwarded-Encrypted: i=1; AL+hErG+HeN/CpGlWFBA140Eao7KKpH/m5Q0C2E4oL+XPe4aBeNwQvGJxqiHtL4y6IurL2V1Ru38Vlc=@vger.kernel.org
X-Gm-Message-State: AB4q+uERnuXXnQt82QNb8q7Yg8IM2rUsGHbY92yEu5yJg3V98kWmNNJN
	vx+szpKoQHt18t3ESxsrXQs38qLN26OWgWpyzSqZ0X2qV8iCCdiMavZkyR1z30/LbNGFS1vwmJG
	Y+o62kzxfj/57zBzja4qhNmgr7w==
X-Received: from pgbeq4.prod.google.com ([2002:a05:6a02:2684:b0:ce3:e5ef:ffff])
 (user=joonwonkang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:3b90:b0:41b:352d:8496 with SMTP id adf61e73a8af0-429e85a633fmr7403992637.45.1797631841849;
 Fri, 18 Dec 2026 14:10:41 -0800 (PST)
Date: Fri, 18 Dec 2026 22:10:40 +0000
In-Reply-To: <20260910-bpf-meta-inside-skb-ext-v2-1-0b21e42180b0@cloudflare.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20260910-bpf-meta-inside-skb-ext-v2-1-0b21e42180b0@cloudflare.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261218221040.94340-1-joonwonkang@google.com>
Subject: Re: [PATCH net-next v2 01/14] bpf: Introduce per-packet metadata
 storage for BPF programs
From: Joonwon Kang <joonwonkang@google.com>
To: jakub@cloudflare.com
Cc: 163wangjack@gmail.com, andrii@kernel.org, ast@kernel.org, 
	bpf@vger.kernel.org, daniel@iogearbox.net, davem@davemloft.net, 
	eddyz87@gmail.com, edumazet@google.com, emil@etsalapatis.com, fw@strlen.de, 
	hawk@kernel.org, horms@kernel.org, john.fastabend@gmail.com, jolsa@kernel.org, 
	kernel-team@cloudflare.com, kuba@kernel.org, kuniyu@google.com, 
	martin.lau@linux.dev, memxor@gmail.com, netdev@vger.kernel.org, 
	pabeni@redhat.com, sdf@fomichev.me, song@kernel.org, 
	willemdebruijn.kernel@gmail.com, yonghong.song@linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi Jakub, thank you for this patch that I also need for my work.

> @@ -11824,7 +11831,8 @@ static bool is_kfunc_bpf_preempt_enable(struct bpf_call_arg_meta *meta)
>  
>  bool bpf_is_kfunc_pkt_changing(struct bpf_call_arg_meta *meta)
>  {
> -	return meta->func_id == special_kfunc_list[KF_bpf_xdp_pull_data];
> +	return meta->func_id == special_kfunc_list[KF_bpf_xdp_pull_data] ||
> +	       meta->func_id == special_kfunc_list[KF_bpf_dynptr_from_skb_ext];
>  }

This check may invalidate the packet pointers more conservatively than needed.
For example, when a BPF program gets a packet pointer and then calls
bpf_dynptr_from_skb_ext() without BPF_SKB_EXT_F_CREATE, the verifier will
invalidate the packet pointer anyway although that call is actually not meant
to change the packet at all as the slice returned is read-only. So, can we mark
it as packet changing only if the call comes with the flag or the flag is not
found?

Thanks,
Joonwon Kang
