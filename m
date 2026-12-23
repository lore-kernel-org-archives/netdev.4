Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798024732;
	b=WFmmLzWMfaeA9eaHSP1fZtKCMOGdpqAboJWViX2x48co6gwZ8B+yr/Obs+3kCblZXwPq
	 sDMnYOqA0IQgHFGXIw5J69rFHq9CyCYfFrqk3Qjbb/cm7GwPVe0NwC3UDsnFwX5mT7Ng8
	 YfpivdDlMKPxPNBW6ECFLyiTtoe/gAZKNxy/J71p7bNsdkueXJ5u0dJIGJO4D2W3xhJNe
	 /FStjMkCFj8u/TkkbpbXCXfUsnzKnJiTXEz/czEYO7gipiDtg8issBQsS411tKVjXC3Qn
	 OlXCSYzimIXMN9bhyXWyAgtjKN9l04AmpovcdvPljI+g4IQcbafpSGDkjtZS6Q8MyNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798024732;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HKNF2xaEm+vgvJxPN5Ntff4fMrj+h0kmHW8Gw6lohyk=;
	b=hYnRCEowRgxNa5fVrDWiFsDcdkOqRL3KUKKB1ltUwG1kUO1ZB0zPY6wPN4XydaP2QiBO
	 o7r4kLtd+qYJUyP9SGWkaEOrzFA+LniwOZcbuQyBZAF7Sp84IhE2+CCHapUFR0WN4fMBM
	 dbDn+40657OKnNhYWvqu1QWIznEu3PM4aO+BuJsSJjKsIa3CEMpOstQklUr+RlWOfzYQF
	 lABAQ69BBcoF1faqJvMErqcQgIE15+wePnf1fUSgkUpwEongNM066YeJ4rYOGMl8Dqo4J
	 zRrmqFiHyVZO67oxTX+5GFQojrwTLSRy2sPgHcgdsO5sZ6YBURuc/68u+Jjh54Z1Qfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QOTbKHnB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EB66606A33B
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 11:18:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EB66606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QOTbKHnB
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-7215fde316dso988421eaf.0
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 03:18:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798024731; cv=none;
        d=google.com; s=arc-20260327;
        b=VRaSrlWM1/MvYJFCo/M+a5nZ/qrbLi0E93Nwu5MiT58ZKivsgNYHO7wx4jfoSaKV7+
         RdCXv/Caw5y7jFwJXyqnXYNqz6ittkpsBHOg9VX3vl/r/eJ4yTddffftjOyJNVNrtHrY
         Wno1LZvkshqAQBbw4uuPBYutFb6RLBazb8GL9B7XsPkLVfrJfujBS2NF2Y6vNRSQ6Rio
         7ngUksa2lLAfVTRzYTgPs2+WdNd5PnGCTEBrDLoSoOM6mbx8EUhVu5cCX9CWKjsD8nJY
         oe/IOLucYEnZkA+4a51oaVAv8qtED5rjBb0DCQG/Wjxf8B+dApnqq42cLzOshYFRPXDM
         iQkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HKNF2xaEm+vgvJxPN5Ntff4fMrj+h0kmHW8Gw6lohyk=;
        fh=zM6C4D+8LywnKFCwusKf7q8M5ic9DE0hVfS74uk6Bj8=;
        b=eeI3p1ytfXGXY1UgxKvsYN4p7GH4qUKHR3Cc5bHiA/ZZGFPypbiGh4S5YYma/eLvaU
         Oi1vtLWL1u6CRjrp4DvTo+oGSaGKNiUlYNfhOpVU6oYHfFQU0XAeeEz2hKQpuSaiCPwn
         g+KW31+uyEMRgxNsqU4gGUsQk6eYHqEwBIkaqIqPMqZ/HsxNSa0Eu1gbJL69+NmXHI20
         mlRX6S/Ea4h7zTHQjadX8l/Mj4FUKyB08wfCghIYG2SOF1/Ga/oPaovFPvJAj4+o118i
         NR4vESSz2RkcsPat/SORWB8X7z6MktANFA/2gjMP9JN8o90SNkn2O4YXQ/ohpaYSXOKL
         FAoA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798024731; x=1798629531; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HKNF2xaEm+vgvJxPN5Ntff4fMrj+h0kmHW8Gw6lohyk=;
        b=QOTbKHnBYfnf26OMEyQ1RFrWiFEpWOIgq5lnoqpCOacD379zJp2nPZfZEjszPH8iwm
         wuFObbty5WdopQq1WtleSiZnezfRybsEq62/ieXihsmUvX5LddSMyxGL8boeUqRUxr+j
         pGfprG3md/ZEDNmreopvW36zuZ+GbtN2djRf/To9Bu6xmYvX39W3h9SbJNGE5BfLLIHJ
         jUNl6U5zZGP7eavZ42mbsUfxtTomhE9EM4JFRbv7cdJDL5yzxvGYXTW4tmP5YdZqgRMo
         GjqPE+xStns0+Myi9BBxrl7at9p4XtVkm8QLhXYKMMxaTEWk9ytSRVY13xRcRt8ZhKC4
         vWzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798024731; x=1798629531;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HKNF2xaEm+vgvJxPN5Ntff4fMrj+h0kmHW8Gw6lohyk=;
        b=oiFcRgESDwXo/wce6eyHdLZ8U1/Vgf3leS5eT6eJQJocnew8PjW5QKtYvwTeEA1PzC
         pUPBSHruFpDo17kuj2RirYJbD6Iui4MTPc5vOElFMn2Vuu+RdyD6PeBWsofrZAU5uY8b
         64NVj/16o4ZCMOnB8gdhJGvE3atV7soQML7WEMivO8T3mkauvU6GpoBCUgg/ze4wNS1Y
         NE3DA+Spjoe9DL/zCNg2BvpX3ftiMA4rmBgi/Laf+vNk2KLzp/wZCQrOWPV0rcRuHQGs
         JsrhwRlCjVZtTlAaVjDnQo1knoin+M6QiPDkMUfJYl03+Mf2lcndkwAlNXu4J5nq0a+f
         141Q==
X-Forwarded-Encrypted: i=1; AL+hErHEDo3On2RKN0DZj1dPOro6CCmbadtfga6O34a4T1YArDa9Lt/jpHpJg3ZO5fFwQQcwGxAlp1g=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8nQgw96uf7buDXNHZkiSBUF9bPlMF+zpQkG4pxpR9nokQLcU3
	q/+Xv6RlLJvTDzWVMQVMHW88igFfQ0IEBFOIMaUruJVXVR3bOQeso7FNoPSRo3ZVSaOtfCe6kT7
	q6K2c6YXm4Q6iLDmKNKqVlQ3jVEdHeVI=
X-Gm-Gg: AZFdTZezU6NT27pcGfR6RrKqcD09lpj/s6mvFq3Pg8KBUe3pOtq/3XYTQZbwKzSXAVI
	oTp6GMG74MOhI9q7iZlHQEBAatPzcfzdz4wCKcp1QEuMkGNggt9xD1Y9DRXKwiLAIhmfJz15ywe
	DVXPIZwxc4Xu+uI71/YyRKBxFZV4Oc7ZGrKe+fQx1roMthFN+5FoJB9SJTfxD2fCjO/VT9FBBTv
	FuUgLdZi/ElCTOjQ4xSLF93MKaLxZsQKj3xAnr8WC2w5xSnaVGxUvrJpEhxCnYrvq1iUkOncBrX
	CdYpeuMmmpL8ptbSh9x/alaLqJooSjKIWS97+mVT+gxDJTufCVvZfZ0HAeuuMhEv5rxz6adhvVj
	TxuRuGpbkMM1dfrTB1qz2XrnNQ2c5tIRwgKA6g0XdhqfBRBvfnpZ3pGKqlBjv35X1jA2U0RCw+3
	tBXUBGklqNBW/HAOb0hHWX4j52Cj0DvaajbSi9tAxR2+OhYA+P9SM8IUcevWyFm0/XxAeuCRa5
X-Received: by 2002:a05:6820:2205:b0:6dd:5306:d1a1 with SMTP id
 006d021491bc7-73abd60c941mr3766798eaf.3.1798024731200; Wed, 23 Dec 2026
 03:18:51 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223080456.110997-1-gang.yan@linux.dev> <b56df307-3705-4788-8b34-6c6e86326875@linux.dev>
In-Reply-To: <b56df307-3705-4788-8b34-6c6e86326875@linux.dev>
From: Jason Xing <kerneljasonxing@gmail.com>
Date: Wed, 23 Dec 2026 19:18:12 +0800
X-Gm-Features: Aa3M54phHwp_8iyRyGj7zC9HVIY8nEs0etqHHeu49qQO4F2Q1sGT-1Sefz1vGzQ
Message-ID: <CAL+tcoBQjS5eKHBL2p_tnE0+GMR7+AFqCQDF1GgnJYqbPZKU5Q@mail.gmail.com>
Subject: Re: [PATCH net-next] tcp: fix Sparse warning in congestion control default
To: Xuanqiang Luo <xuanqiang.luo@linux.dev>
Cc: Gang Yan <gang.yan@linux.dev>, edumazet@kernel.org, ncardwell@google.com, 
	kuniyu@google.com, davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, horms@kernel.org, Gang Yan <yangang@kylinos.cn>, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 5:49=E2=80=AFPM Xuanqiang Luo <xuanqiang.luo@linux.=
dev> wrote:
>
> On 2026/12/23 at 17:04 Gang Yan wrote:
> > From: Gang Yan <yangang@kylinos.cn>
> >
> > Use the RCU pointer conversion helpers when atomically replacing the
> > per-network default congestion control algorithm. This preserves the
> > existing xchg() semantics while making the address-space transition
> > explicit to Sparse.
> >
> > Signed-off-by: Gang Yan <yangang@kylinos.cn>
>
> Just a heads-up: net-next is currently closed (until Jan 4), so this will
> need to be reposted once it reopens.
>
> When reposting, could you move the sparse warning into the commit message
> itself (rather than below '---')?

Agreed.
