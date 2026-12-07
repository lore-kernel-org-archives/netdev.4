Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680021;
	b=IaN/J2ldTCyDuQ4N2AEhfNfY2bhm0kAiP6SvZSrvMyAc8I6hZ2pGl1Rwi2FIZUKm+D3J
	 HFOOGcbjdPfdekJuzKsskA5Moh3wvl5xNjBAzKKWGaWsQUElHGPXUvKsoU7/Aa0j5Rur+
	 2s2iKQKkHQyBk+PF8URYfxzAsTkYv17+8YAungx5BAmQaZeU/RJ7nZLvE+a3voIK4a8Xi
	 QkK9Irb8sagUgl1CB1gd2DdrjisX7qEiF9oZlsk/Xg2J1sTrkvhHb3b1kGAISgvBoHbc7
	 kLXWTk1XdHjGCYSOTWVsKZlvt95UFTtsbTsg/XNC0qutFHypwfqqqGWvYJte+yzrZKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=6dtIi6Fg68jq/qNVWdzJm/8/9ltrf3LFh2vaG7mNjrE=;
	b=eUov+vN52ESrkWJJ5QFdjpLa9d2XPlfwe0fmQbvFHKa274vRZKUx0C38xaex9wIkTPrV
	 18OLOaARZAg9+3bD+0DgoX9KS/SDO/O++/tyK87g20ACYJUPNO+ml5p3npSvZEYO8vveZ
	 f0O5qT7bvWEmz7g0Lpx6dtVxS9y7eSfA3FzPkPusnzQjj68EmKPFpeuZTw/HvZG3/6wJH
	 FfJeRDGpG03nriSnkiQNYrsFpNLe9n3EAZ7sNCdbYVC2gXqag4xao4fDlzq4gLQy0m/cK
	 1Zk2cFD/D7ukoxS4EUC7XS47aBvJXiuCMd7duQpXu16Rzy6dl9YJMWQMOY1e0cZSd/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="icQAM/GQ";
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E6AC606A69F
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 21:47:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E6AC606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=icQAM/GQ
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b532f8a51eso1952174a91.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 13:47:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796680020; x=1797284820; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6dtIi6Fg68jq/qNVWdzJm/8/9ltrf3LFh2vaG7mNjrE=;
        b=icQAM/GQnPoQQSit121SoGg+sN8PKkxR8sPiXn+KBVItZbsNkKyDmPf4VBOaCv+44K
         pyxhVt4L7rm4ixTmholRjlJzPjG4as5jUN0a0AqzCXT9hAfYp7Lf1rN8mbPIGd2Brd2i
         MObQYWc4VCfRMntD5DXwLtJIOJ4zIcO8rcI9slubxKLUiz7ZROaN+Wnf1Nbq6XKIjbsD
         XQDtQZqscXDAMCEar08qGeBIP+PtgCdUJCJVsZ/NDUeZ9n94P4WOgPRM5SKEaY7tQ2Cs
         chA9XKBd8I4StowH9JwjkWyhRBHgYxsJxiGjO9Jo/LdwFynEUeq9fkBqAZFw9p62qbd9
         o3uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796680020; x=1797284820;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6dtIi6Fg68jq/qNVWdzJm/8/9ltrf3LFh2vaG7mNjrE=;
        b=C0Ve2fV8Bs1hO6q04M83N0alEDZ6MfU9GKKY9rBdFEKlI/Bxd/PGYDH+rNJRp8u3Jh
         BYSnm/4lAdpUO49LULwjmKdiRGafgQBskSfY6iGDzpxUSBxRzfCOLcHc+l9PbfMTcJ0h
         SJRqBM7RSUtI9naBiJC/yziW21HOlyw60CIQIGD7cMQYoZdStYwkryw4yrnxo8AYTyX8
         iptaME6997WN5vYikxpaTvMH870KZ2dwxh9NTStiH8lJ+1nDHST2rrskuD4n/AV7VayY
         XN7Z90/kB5scNbjkOB+GHhOmLE35lsDfPmQk1MOBmiMgwDxJ83uyiYQkZh4XSheGmKXh
         Z6lA==
X-Forwarded-Encrypted: i=1; AL+hErE0P9hkwHBnT1FJgsLg7aHO+Csvxixrqgaexv7HCZkyOfZSb18Sa1a/zA9Hq0qI42YF3qc+ABo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlbOKMk6/pDXlPheOcHSI+mbFTngxjq1NLUdXLWFUA/yKe1Sse
	3V+L4DDvYvUIAR0tzqmCJA76gQML48v4Ol2lHrrLtvnmm9aNGjT5XRQ2
X-Gm-Gg: AZFdTZfKh5N/vZtG6DIRogX02TFPEUUGRz8+kxkM5bgBilnY/8FRwyt/z93DXFyjWCW
	ZTjRE0tk9ho/VhSK8yVYISKXqjRzi/y68SE0P1UaFD362/D8qjXBPPSDR3LQtTv9mP4K6h5Gskk
	ngk/R2j8QCFkO75tchVZ2HwIq4eENDxfUK++fnkK6QFVrVQVMTyKfGLwd6UZotrgONS7+hPEpGI
	AHZlII0rn6HUiKah8lahowzQReneRsW/V/iE5iIaQ1mFZOhoJH6Pdpy81t/H/IeFjEr2tgqWNAA
	w4JExLVt4POBPH7XuOQ/4s222SJRDZEGmNMIiQl71I+gVcMrktMOMF19GjI4pSKBB2SXUjv9YQz
	eMZwcuYVESP6WtFzQbRso8Tzhs8CzuBdPhxzpX5vXOTpGBXzbsaesqz6eLyUWcWD/UvSGjnwi19
	WqX+Lijs0qSQ1QdFLSSoRfM7PgY621o7o+E5rLzaa94H6T1fEBrS2o8ghQPTcHtp+PhnZDrHl7U
	jVz338IBEUNpJaWz0lUYbyiSNXeF0lf4z36tVk3bv46RSwj9s6RkGRbmSFsKVMnT7/N2Os6XjQ1
	CcRJ/iLoUgwPDOCmJEa6u7bDaI2f600nYW5dFol2whBcTnCmeabsHpL6i3vFbOXQCuMN3bzxbiF
	90qSLGZV3WS/2JAhenO1XFH7HKQ9Lxz3Z1w==
X-Received: by 2002:a17:90b:4490:b0:3ac:7556:8eed with SMTP id 98e67ed59e1d1-3b5e0626070mr10387798a91.44.1796680020498;
        Mon, 07 Dec 2026 13:47:00 -0800 (PST)
Received: from localhost ([153.61.198.253])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e0c77eab9esm3185690b3a.11.2026.12.07.13.46.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 13:46:59 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 21:46:59 +0000
Message-Id: <DNETWU894459.MXG4RIXG1QAN@gmail.com>
Cc: <bpf@vger.kernel.org>, <netdev@vger.kernel.org>,
 <linux-pci@vger.kernel.org>, <iommu@lists.linux.dev>,
 <gregkh@linuxfoundation.org>, <kuba@kernel.org>, <bhelgaas@google.com>,
 <robin.murphy@arm.com>, <saeedm@nvidia.com>, <leonro@nvidia.com>,
 <tariqt@nvidia.com>, <mbloch@nvidia.com>
Subject: Re: [PATCH bpf-next 07/12] net: bpf_nic: Add a driver for igb
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Linus Torvalds" <torvalds@linux-foundation.org>
In-Reply-To: <CAHk-=wjhFNqv9CYa8FVhsZeQ5MHysk9Far4ONPK-YQ_cWZfWzA@mail.gmail.com>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com> <20261207205900.4033348-8-alexei.starovoitov@gmail.com> <CAHk-=wjhFNqv9CYa8FVhsZeQ5MHysk9Far4ONPK-YQ_cWZfWzA@mail.gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, Dec 7, 2026 at 1:21 PM Linus Torvalds <torvalds@linux-foundation.org> wrote:
>
> This looks interesting, but does bpf really have to have this
> disgusting pattern where you have typeless initializers?
>
> It's not the 80's any more. We use proper types. Why can't bpf structs do it?
>
> Having to cast to 'void *' is a sign o fa design problem. Could
> whatever design that forces this be improved on?

tbh that 'void *' cast wasn't on my radar as something to fix,
since the verifier does full type check of bpf prog args vs what struct-ops
declares as an interface in the kernel, so compiler cast like 'void *'
are there just to shut up C compiler.

The underlying reason for the cast is now historical.

BPF ISA used to have 5 args max, but struct-ops needed 6+ args,
so bpf trampoline saves all args on the stack and bpf prog gets
a pointer to them.

So BPF_PROG() macro hides it from humans, but not from the compiler.

  int BPF_PROG(igb_poll, struct bpf_nic *nic, struct bpf_nic_poll *poll)

is really

  int igb_poll(unsigned long long *ctx)
  {
          return ____igb_poll(ctx, ctx[0], ctx[1]);
  }

and igb_poll() doesn't match .poll in struct bpf_nic_ops. Hence the cast.

As a stopgap we can add a macro like 

  #define BPF_NIC_OP(name, args...)                                     \
  __prog_##name(unsigned long long *ctx) asm(#name);                    \
  typeof(__prog_##name(0)) name(args);                                  \
  static __always_inline typeof(__prog_##name(0))                       \
  ____##name(unsigned long long *ctx, ##args);                          \
  typeof(__prog_##name(0)) __prog_##name(unsigned long long *ctx)       \
  {                                                                     \
          _Pragma("GCC diagnostic push")                                \
          _Pragma("GCC diagnostic ignored \"-Wint-conversion\"")        \
          return ____##name(___bpf_ctx_cast(args));                     \
          _Pragma("GCC diagnostic pop")                                 \
  }                                                                     \
  static __always_inline typeof(__prog_##name(0))                       \
  ____##name(unsigned long long *ctx, ##args)


and the casts will be gone:

  -int BPF_PROG(igb_poll, struct bpf_nic *nic, struct bpf_nic_poll *poll)
  +int BPF_NIC_OP(igb_poll, struct bpf_nic *nic, struct bpf_nic_poll *poll)

  -       .poll           = (void *)igb_poll,
  +       .poll           = igb_poll,

but I suspect you won't like it and I don't like it either.

Now BPF has support for 6+ arguments. So both bpf trampoline and
struct_ops can be redesigned to pass arguments in a natural way.
Then the prog will be a normal C function without macros and casts:

  SEC("struct_ops")
  int igb_poll(struct bpf_nic *nic, struct bpf_nic_poll *poll)

This might improve performance too, since copy to stack
will be gone and the cost of bpf trampoline and calling from
kernel into bpf via struct-ops will be lower.

I'll start on that. That was a good nudge.

