Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797540227;
	b=WbH2U9t5jyrp3Tvbik4GIFPVTZZNk41aPt5MTZ3yzc4SDRgkSVo5w79KEsE1SPDlYgz4
	 63AcJ2ngbXAfrInq7EFN2AzzwMmNKQlVqaAV/EVf3RZ9EM87uj9cwvXSbTCJEmLppo3/5
	 Ubg7ZaG/RiIyLM0iIElUobKl3GOyx3NocwMqF14ejHwL5ezXAjh8PiEBeumO5sTW8y5fd
	 BRh5gj60jB0sL0nIBlPfITmrOukLGmHlup7lKHUFHbfqbatFQp9Wr/v6TxwjaxQgG0oW9
	 8jjUhlzTQwzRSjGh2QxRh/oz68xlzcW98FF7AfY9FwJC3vmEoYqcTeedDDq8aQKAisw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=gt6TUduhZia9BQdMor42JP0EcwvvrOS94l0V6zZzC1o=;
	b=UUz0e+eSpTtYHhLgfRF8eC8UJeBX11jiN0fZ6fGL4r+nL+WQUhR86xKCBTBnnovIOw57
	 HSHaktsBGbv3oQxCyIr7gK5cPqy3NIXriVZ3tK1ML4RBssdlyOSdMmpUsFo3dQOdBImfX
	 xkPGNWwn1QdcCaU/cqbn1ww9U6lLTYkClt75jZT1TVUYv820bqqayAZVN3e7zJYpu/L3y
	 WhdvWjsu2FnBXB+IDW4rnquKAfHBuAxLPTuMn9LTFtBCkE9tB7Bz+3Mvcibf3L5Fcxy37
	 8IgKIC9oZxSMvGCWScT6BwWXU9+pHbE65ROu0s7PfsyTQ6F2pjCEJkmgmWLcxxYEgew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M1mAajw+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 228F9606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 20:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 228F9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M1mAajw+
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6c930481f2cso1739822a12.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 12:43:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797540225; cv=none;
        d=google.com; s=arc-20260327;
        b=kLnVM7vkOoKJgsggMSmFseS5HcMjNtK4J21sFPqhyQSIPxsBH6y11pLj9C16F90+7G
         EzmlbDrnRcej/VG9zwmjUvTyh8jCD65oPycP6yYN7OdE3Y4afXBZR9yf73FuIpRFjcsf
         0YHR//XwC6CaSr/MftrVL/KnBdJLbRKBDz1jIfeEeLBuLj7GlBm48eIlRVBd7MNtzv6E
         z2iDIFiHonYT/U8b3mauz65tss4voGFCbmsKO7nxqTQEHLp4maTK6waULPP28SBrnG9g
         3oYa/2/k/aJOVYUiO4+tCswpQyEo//eleatjzJ8wtpSGgZqWYGQgvVH21PtiZkyzBimP
         nSSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=gt6TUduhZia9BQdMor42JP0EcwvvrOS94l0V6zZzC1o=;
        fh=rz1PVNKQzjWMMxI3TjITg7g4WSWB52SGPYuQLVXOiVw=;
        b=sjc9OKyvfjae8C51+FRFDimPWYjqj7fhkWvNhoLYGr+YfpLA3IK1JgejRESvo7RyF0
         fSyiIKxHkFVk+wi1EFwT7v0L/wspUxNzR9E850G1DNq3VAkyw1997BC7d5FuDN9aVGh/
         BHf46WqmyMtRonLnQrCRFZ+50rYThoc2qNbmhGf4kZIgehksjb939MhbP4lPjGFvFn4K
         v6Xzi/BBZudCyIjf8dP2LI7GUCV5o/hhR2F3mD8Mbhw5S45r+76ay9P7yNWi+1d0Mlp9
         41c1g9qugtKL3FoF/wQbOZj1UWGgZ+6E7t0T6tKqrJiUfYX2i5YfBFcMJ5geP/35aJnY
         fAtw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797540225; x=1798145025; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gt6TUduhZia9BQdMor42JP0EcwvvrOS94l0V6zZzC1o=;
        b=M1mAajw+QiVvt7poJ3jhdP4w8bxySSBuyjulf2ax2UiG7nd64StZ/B7msaJ1GduE/c
         lJPNjBx159wLu6dFeLnn0j/s7lfGV4jPvVBp3WeFRNmuw6MQLcjzqWRXSX8vQOLu4qyU
         Ea0QX/eIS9G+GcBSNMSkAztFDI1ABaUleieSgLqLh6UhM8fSr2Pcm2JCcvpVsybHxTGS
         gotWViK86VC48u7jD47H7DiMBQ8r96975H3CpHcTJg6KlCVuQdcjm/bznhXzDk1uR3av
         YUJywh94lEgj1Go6qzBfxvBzgVMC+MwIMPJq3Xl3tfJobhcgpyt0QRCsW2sFXS7+2jZ3
         vIZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797540225; x=1798145025;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gt6TUduhZia9BQdMor42JP0EcwvvrOS94l0V6zZzC1o=;
        b=xRRh03AIc98ZvafRdYJFQe/7Q4c9RDGdJ6AQGE+hkKq69UHiN/5EqG8G68rcDlvddR
         8WyUYux8Z6ZlrBfVxLahfwfaaOb5tJzf8vO/HG/3SnCRn/Mt3y4oVfTK6FCoAP5U36MI
         AcViKgMkZiY47UoaJr4bjgQi3EtYLbb0SzjvNePUzejQR9OWtG300lyEJlzUGoAPjc2N
         xqEHNK6YBUB+mj39DDy3bxidBrLTAdLfSIPt9AAUPjD5+7WfCHQmBdiRvMbCMHTSesRC
         TaiR9lHH2hC3dgY6YLxhfn7kutQ4eMylVixU+A2e1mJp1GecBEgbx0yjrWZ1jv76QvEw
         JPDA==
X-Forwarded-Encrypted: i=1; AL+hErEFgTkIc6MR4AuXD76DGHmyueDGX1PxxBF6fPH5glI84PkelAoSIzGJ0/ptCmtENZzGGGPJbL0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMOGHZ5SM/ir6l78tvx0Ywa7ovO5n7PqdY1Ni+40AqU7nbc7SN
	dU1m34lsOmc4qCrP3eEVIDtPmUPQpwNWrlEOp1zJOmrjw1g+ltytXb3QZb+xHTiO5mjTizE69M1
	Pwd9pNYw0Gjf7hyoiNLtoLAST8lTEhomj8VoeNMnNSuCD
X-Gm-Gg: AZFdTZfkmkUrISiNHaxH4CztD6LFxyCIpeDzEadhUtGMVD+KmdAIIs/K3G8enyvExlH
	FuntC3DPxHUzZQgBIF/fw5vHsc1d7eBb+uh/9CsW6ahMJANqJMaXegkByxzBmyd1LOvAGCS9T6c
	68rvPKhqAeC8HzlrI6N6bPe8XUsPpEiGgj4Cw8hpK+pdhqK1CRgcA00gE0R6f9HYRZYe+UdS7Mg
	x7BcVaaGU0adntFBha5SdRUOc4DCXWo8fHzSCfRKqALlCZSuyvgFtlnuPxWyyPV4yQJ3HB1nOP1
	VrGSbrPO7Xx3+ycAKDhC5djKBZtKsQG8+vjZpIIKOaBf4FbCiHuTxowDMMidkPiLYWwRnIZbanI
	Qd1fYYZKQe7cHS0Ls0EBs5LYocChMbLL0GkthZqaxQHHK/EUeGdyMUAFPAs01gN7eMwzwb07UT0
	DUiYyioSv3OHwzcRk=
X-Received: by 2002:a05:6402:4416:b0:6b1:ef16:1855 with SMTP id
 4fb4d7f45d1cf-6cb345d6971mr1831259a12.18.1797540225291; Thu, 17 Dec 2026
 12:43:45 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 12:43:44 -0800
In-Reply-To: <179753965868.3303.2660577048787623124@kernel.org>
References: <20261217202748.8783-1-devnakx@gmail.com> <179753965868.3303.2660577048787623124@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Beyonme Devnak <devnakx@gmail.com>
Date: Thu, 17 Dec 2026 12:43:44 -0800
X-Gm-Features: Aa3M54rao0pxU7vZ5N9hxb8xR4F2Hgb4iac9V8RCw0OjVaTV-FR9JlMs5b5w6fc
Message-ID: <CAAkBwc0p8TxQL48yZrDKBSc9XnTRPqkyBV9Bo60ZyLHqnpGa8Q@mail.gmail.com>
Subject: Re: [PATCH net] net/sched: sch_cake: initialize cobalt rec_inv_sqrt
 in cobalt_vars_init()
To: netdev-bot+sinfo@kernel.org, Beyonme Devnak <devnakx@gmail.com>, 
	=?UTF-8?B?VG9rZSBIw7hpbGFuZC1Kw7hyZ2Vuc2Vu?= <toke@toke.dk>, 
	Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Thanks for the reminder. Here are the details on how this issue was
discovered and verified at runtime:

1. How it was discovered:
Hit in a real home router setup running OpenWrt (Linux 6.12.122 x86_64)
while troubleshooting poor single-stream TCP upload throughput from LAN
clients to a remote VPS (~166 ms RTT) through an egress CAKE shaper.
After reproducing the drop via simultaneous LAN/WAN packet captures and
tc -s qdisc counters, I traced the behavior in net/sched/sch_cake.c
with AI-assisted code inspection and identified the missing
rec_inv_sqrt initialization in cobalt_vars_init().

2. Runtime reproduction and verification:
The issue was triggered and reproduced reliably at runtime (not
theoretical).

Setup:
- Router: OpenWrt (Linux 6.12.122 x86_64), 2.5 Gbps LAN -> PPPoE WAN
- Egress qdisc on pppoe-wan:
  cake bandwidth 65Mbit diffserv4 dual-srchost nat nowash ack-filter
  split-gso rtt 100ms noatm overhead 44 (non-ECN)
- Clients: Windows 11 and WSL2 (Linux 6.6) running single-stream TCP
  CUBIC iperf3 to a ~166 ms RTT remote host.

Observed symptoms before the fix:
- On freshly initialized CAKE flow buckets (e.g. after SQM restart), a
  LAN-to-WAN slow-start burst pushed queue sojourn past the 5 ms target
  (5.01 ms measured between eth0 and pppoe-wan captures), and the very
  next packet (0.18 ms later) was immediately dropped by CAKE without
  waiting for the 100 ms interval (drops incremented by +1 in
  tc -s qdisc). Increasing rtt to 150 ms still dropped on the first
  burst because cobalt_control(now, interval, 0) evaluated to now.
- That single premature drop cut CUBIC cwnd to ~131 KB in second 1,
  holding 15s single-stream throughput down to ~8.4-9.6 Mbps (whereas
  local router-originated CUBIC had 0 drops and reached ~59 Mbps).

After applying this patch (sch_cake.ko rebuilt and hot-swapped on
Linux 6.12.122, default rtt 100ms):
- No premature drop in second 1 (Retr = 0 during initial slow start).
- 15s single-stream CUBIC upload improved from 8.39 Mbps to 38.2 Mbps
  on WSL2 (Linux 6.6, total Retr = 5, av_delay 527 us) and from
  9.58 Mbps to 36.4 Mbps on Windows 11 (av_delay 400 us).

Best regards,
Beyonme Devnak
