Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.215.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796639488;
	b=ADD2JR1NEK31HPjwmdNobI56U2SaGUyg2Qi7IIYvu4sHueTi+rDJ9Fhm/qqGcR5yk+uT
	 A/IF6HmN3N5ljicRqxwNaIWiuDXyM9CUXr2fOCoBTkIwzT3OmmPrhlUEfgydDa4symkGy
	 4Z6Axhv8aj8DPbV07j/LBxEqHd9JBVhTj5Y4oWukvLR05Abj/oDeTbmtizG7aSMlvabLL
	 qRFZJ4XEvXu/DjPnK9pKzOrbofHtGTSsaipFtVuv8M8FhHQ3zI4GOO/4GcUoEs9jcx/zr
	 9xIrbRLCA3mx37mg1UzKkC5iqdDh5nF0pXmCdbFc4ZzghUnetB5sI2UPUHmaNP/bp/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=/Aapv/2kxgmopiUXzE3F/3mwV4pLGtoIFtnDfisrK0Y=;
	b=26HhlN8exjQXAA4dvoch6NaqTxBOsJHE8SVk7gXWIOVCfNgAmVXFsb33STc7bFIvj+Bg
	 oB2dhNhAilC3rJmIjgmHw8uTa3LEg2Zwk9U/MSOVyhPKFySe5LGcFNMbkyJkHbXyLz8Ba
	 MCpfMRYi+sbBj5TOu0gVCbJH/oZOjh2QN+BpqjlfYB5iE2cr6dUaxrYWs2T8uHBlwb2Xg
	 NHnLadE/rWGvFrtUC/3irBED6IdQ4W0mj9IU05pjoQ6JiZwRg7zBsl72flgHHlPThjU/c
	 bMz/N2nH/rGbvfPoxmH99hlbK37UdeZzTHe+FjnXFmGSIyYUYwHRgt6ugrNk1yj1oIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=py7DijVi;
	arc=fail smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AAF9606A322
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 10:31:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AAF9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=py7DijVi
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cdba1bbde0bso1183576a12.2
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 02:31:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796639487; cv=none;
        d=google.com; s=arc-20260327;
        b=D72t7vSjpx+haLqIpExcsrBKkok7ckRe9cE37r8a+9vYtmvaS3qZ2KGScjn3QbWJVq
         krC0dGvlO1jb4qpn/P3/SFRWIz6O7IJIUeSsxmImhCxgNTfxYJh+yVhx77wJoN4+i0dq
         ChBY9XCI1//fyGMOi7nQ+YguL68CTg4BHjS+Mea3VfaNpHvjVKu7WnN4H98yimkmKKfk
         uOGlxY8/+ZcZltKQGthnGO0iiE7heLoWOBi4I3lVmh++oxYewbWAqBblw8vEXcPJ5Qt6
         iOnb5Z1n+LnArmYXp6XP4jlPEgwiRSUjrbaGNj8G0A5OaoR+JivL2a+IMpfXGgasgB3F
         M39g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=/Aapv/2kxgmopiUXzE3F/3mwV4pLGtoIFtnDfisrK0Y=;
        fh=mgrvePIRI92GPGhjCLOkCiuzdtElhqtLrZ6ag9YoMT4=;
        b=HhzyJdAYsMw8qDaBkhc2X+ocjjaOss+ZlHetnmm1jZ53AFegUEsTM8kflYbZEkhymu
         U9jt47dbtvIbpQc41oDy1ha3IB39TnvnpDpamO3n884OhEzEbfmzT//zhhobkXqV/zQ5
         6OCDbGQvVf9alkDKMsCiTeQhpwkVhPK9x31/Alg39nSV5SvXuwZ7MbZ9u1sOPALFMMSH
         H32JYRL7pwPFCHCOCagEA8wegraUFPnF7vrz1kfUtVYgSKkbnj7XPTZdPkSSYZ2xqqm8
         +LzPAKN3pPVztV2xs+c1abrKu1I3mk5oef1kfYPVwu59UJv2ctUfmYySXX2WnZSqd+A2
         cgmA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796639487; x=1797244287; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/Aapv/2kxgmopiUXzE3F/3mwV4pLGtoIFtnDfisrK0Y=;
        b=py7DijViUz9bvVogi/ib/uDQX4iPTJr6Pr00vOCh+1tOyakiS8NvTzr4WfzuCNOnJ5
         JZqvvj0LzImjn7eMgGtyAJIM4eJmvqULEb+bSpNj+z6M1X/QkCxIizcgo/WwV4665Jyr
         eA7MT+zWy0nHfYgMXYRuP5LPH2LVDs/brI1RCO/JBmiUzLkGBwaM0R9fCcsL0GqcclQm
         Q4NDWuF8qyKYKSaj5Wb1mVK6L6vwHOW1BAtxgig3qceLgEcNL8KydCzYLP7VSjvShOm/
         8jLIB7Ttymx0IuVT0GoeQgSSiwf2ZJ1l/sf3i2kkUnhUdz8yQ2pFlCNtMcpP8PnepSzG
         Da8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639487; x=1797244287;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/Aapv/2kxgmopiUXzE3F/3mwV4pLGtoIFtnDfisrK0Y=;
        b=R6YzIu9ARLvB478P9llekTOXcm78WkS16VUiDVHo17buQ9aXzCs9uEbJtKU9Xt3YPk
         2PEnAavni428lE5vjPu/9Ityp5lAM24iZrnFafqxt059+wjoqNoqRpuegoIR9Zwg2XBL
         evr4xeIM3PQmFWkxks6lCgvGndxPOX+l8oMuYVoOaDAbpjloEwoV9TrfXkId8trpOWEs
         n7JidM/Lvehk0B9++w3+VNrE5EojY2bcezYGULWsPpDJX/I3T5BQ4GUcXsBKSTCMadyl
         sjsH1LjoEjrGuMsLow7PNmgSN8xRECHTVd+oU27cHlfRGDZkMSY+cZlJ8hO4Ao0t6jWs
         K4NA==
X-Forwarded-Encrypted: i=1; AL+hErFKOtUYXKZWvedgJE2Y/7HypA+R0y76j3O1PJ51Gnys8ssccNtedkb5RzD9DcNlU1vEn+EdNdg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgokSCib/ZBT/RuQV7eqqclpxKfFhTjTCBTPwuuQ609xrJPdz0
	FIJVSqQMfNXNc8OSAblY2JWK2HXbULwDHwFXMODzVRieWR6GdVNbUKwIwAAxXjx/wndSDUivIeS
	QfInN9fPSAdrDEzB8gqeq2Qpyb1mKqF0=
X-Gm-Gg: AZFdTZcraQ7l7rD+nkqk0kfQlOYbSdCNbx9P3rLpeux5yV7QZqpKa+Dk1DVv97q1VMN
	/lSA29d+TfQ/ZaQaDwxam4w1iVqlCyGHCcjFAVcs03PoqButGZr6FhsUQ2jztA3sUrHdwDtnxPt
	QThhYs5p/d0UMDDz2He3ajCCRZhcgMrqhfVmvoJK0WXWqTDUsBDJSwJ3V09NkU6Z56KrQsJ0/M6
	5V6r44/0UGh+MxRKdszsH4QVqOo6mpHieVZHJtIYO+GNzU8qPcH1CgIczlvdeD+vyQMlKmo+85m
	6RSDwOLpHZ2RODG8QV44VaAiwVouiZ2AoYtSP69Vc0Pydqm2S2Kc3brTyhk6yseoPkTDU6mFZKi
	6vd6a33HhFdkm5xygLRTwgEQnQhw0IB0/cBabr0cGy1+ZJ/ivl9waKQSe8of/eeD5Hb8=
X-Received: by 2002:a17:90b:5808:b0:3a7:9e3d:b3 with SMTP id
 98e67ed59e1d1-3b5e06c5e5bmr9117421a91.66.1796639487240; Mon, 07 Dec 2026
 02:31:27 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-veth-napi-rt-v1-1-02b900f75067@gmail.com>
 <20261204092007.CKM9zFQP@linutronix.de> <CAJuRqcAyCDyxi3ijhPvpJQth85BnEzD7PWRcnOtV5FRcxp3L1A@mail.gmail.com>
 <20261207093623.1JEfL_Wn@linutronix.de>
In-Reply-To: <20261207093623.1JEfL_Wn@linutronix.de>
From: Florent Carli <fcarli@gmail.com>
Date: Mon, 7 Dec 2026 11:31:15 +0100
X-Gm-Features: Aa3M54qtXYLm6rr6Xcn4FFQp20qA649E5sXEG3tBBE3GzDc3nMW-GFzh__74AHY
Message-ID: <CAJuRqcBR=HpZ+ExWe485JFzuXMU=XzY2raPZEO6hS-HC8J9aDQ@mail.gmail.com>
Subject: Re: [PATCH net] veth: disable preemption between the NAPI mark and
 its wake-up
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>, 
	Stanislav Fomichev <sdf@fomichev.me>, netdev@vger.kernel.org, linux-rt-devel@lists.linux.dev, 
	bpf@vger.kernel.org, Toshiaki Makita <toshiaki.makita1@gmail.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> While this reduces the window, you can still have "low prio
> sender" sends a lot of data and "high prio sender" gets at the back of
> the queue.

Yes, but that wait is bounded: the ring has 256 entries and the NAPI
thread drains it at its own RT priority, in about 100 us for a full
ring in the reproducer. When the sender that owns the wake-up is
preempted, the wait lasts as long as the preemption.

> veth is not real hardware. Why not have two interfaces, one for low and
> one for high priority.
[...]
> This part I don't follow.

I agree that the two should be separated, and two interfaces help. They
leave a case open, which I explained badly. I also got one thing wrong
in my previous mail: on PREEMPT_RT, the backlog runs in the
backlog_napi threads only for packets queued from another CPU. For a
packet queued locally, ____napi_schedule() goes to use_local_napi, and
the task that runs NET_RX on that CPU handles it.

With two interfaces, one of them for RT traffic only:

1. An ordinary task B, which only sends on the other interface, is in
   process_backlog(). The RT sender A preempts it, on the same CPU.
2. A sends. Its packet first crosses a veth without NAPI, so it goes
   to the backlog of this CPU. B already owns that backlog
   (NAPI_STATE_SCHED), so A only queues the packet.
3. A sleeps. B continues, finds A's packet in the backlog, forwards it
   and calls veth_xmit() on the RT interface.
4. B is preempted again, between napi_schedule_prep() and
   __napi_schedule(). The RT packets that other CPUs send to the RT
   interface now wait for B.

I checked steps 1 to 3 in a PREEMPT_RT guest of the net tree, with A
(SCHED_FIFO) sending 1000 packets/s and B (nice 19) sending constantly
on the other interface. Of the 20000 transmits on the RT interface,
6226 were done by B.

The patch does not help A's own packet, which waits for B in step 3.
It helps all the other RT senders, whose packets no longer wait for B
in step 4.

> Conceptually it looks wrong if the two classes (RT and non-RT) of
> traffic can affect each other. On the other hand it just affects veth
> and is not a class-problem for all drivers. So if this closes the small
> hole, why not.

Thanks. I will send v2 with preempt_disable_nested() and the commit
message limited to threaded NAPI.

> If it is contained with the nested version then it wouldn't even affect
> !RT traffic. It might yell if there is a preemptible path, I think
> ndo_start_xmit could be preeptible. I'm not entirely sure.

I went through the callers and found no preemptible path. netdevices.rst
documents ndo_start_xmit as called with BH disabled (interrupts
disabled for netconsole), and veth already relies on it: without NAPI,
veth_xmit() calls __netif_rx(), which has a lockdep assert for it.

I also ran v2 on !RT with PROVE_LOCKING through dev_queue_xmit() with
and without a qdisc, dev_direct_xmit(), pktgen, a tc redirect, generic
and native XDP redirect, and XDP_TX: no splat.

Florent
