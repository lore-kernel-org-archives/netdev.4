Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797473779;
	b=r6OlW5QLQY/WB1/NkapbXGx4zgk9j9EQrkXb6HiHs01hJ687TVTQIi6X05Etvven4qpu
	 XqRG1Zf/TRGCwGAJ+CYmT+abihV5lns2NyKBv5gO2sLrkeh2l6a7P+hNNVrUoqv2dA1vZ
	 WncfxgHO6/o/1aTQaSQjthDoNtzWJB/qrJ8Ulr/QXHJhsgFKGEN0YJbnGCd2PvMLkiXTt
	 5KZ24UdZyqEsFk6dloVAPHAD+0YJRoino7kgrClYkx6KixCABwa5zT31TBgN/gYJg7sS9
	 I9NkcwiM6MEmNBswkdUfN6gq6plN9GSLDcXStCWV8Co/BnZrmZSssfov//n/mPXv3Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797473779;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=o3HygVthy0GnDkIrFfrxed7wblWG2os9oPwILpZZCQ0=;
	b=rV9magTuDujNN5yQ74ttcBx4xjWcCCXswv1JwJKLrnmrcuMMcxMfNxFSgD3VIHjut5AS
	 oZgPb4MkkF2hfPnM7vaLQKvDxV8h8XJ0vyfrCTNamCl880WKhabGwxwLEm5jRCrrcRICW
	 Uc4yuLqcMdpTpcXZyfH1zLGGTlAf9n6YXOit5d8aRf7qcgk8V5vMAcE6OUMyFrWMFg8Vr
	 AQKdTNbb/FoXJItRMAeWDP1lTayDaCLZr+DeFanZoi9XNH1HowqorlM0ujC4ffQ/3Vcnc
	 SPODF/3SEFU3n0DjO7iJn54zL86TNMDcTUuJaoA+VGZtVoWhJwQWWmWDYfgd3kh67VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FLkYShGe;
	arc=none smtp.remote-ip=209.85.160.200
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA88C606A321
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 02:16:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA88C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FLkYShGe
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5363763b556so5308611cf.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 18:16:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797473778; x=1798078578; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o3HygVthy0GnDkIrFfrxed7wblWG2os9oPwILpZZCQ0=;
        b=FLkYShGeA6Fi/4kYeoiEU5AxblnQcYlzNI45BwaYXnZGJ5/WCpkVSqqK0w2ddKQxST
         VS1hn9m16RWsj0x3cPsfFrTY3b22MMPUYwKQDCXSYbq9LhOqzst9JZnVavIfcpctM0U0
         P3aDAEBS7Kle09UikKJU0ZFtF1UUmn8xmaUgBh9Hq+M4TF3wRghCB2ykQA1otx7VmEAJ
         k74CImQ5lyfBcrgma++vhfk74x01Xo0HlwAqjKLpO0D8n93VUBqdaSJQg21yi7dmq5cJ
         /1v0E0xN1JN/mn9RtZbuYBFZnYWvpoER0WHFK51VVBDeg2MUSQbHhxsuc2XOaRNKdHuz
         xqVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797473778; x=1798078578;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o3HygVthy0GnDkIrFfrxed7wblWG2os9oPwILpZZCQ0=;
        b=jE7eXpy26jXglE8Lf3HgSAr4yhKbEdw8GYfTiyrEf5ARVcL3ewQrnThcXHMQiK772K
         ONRoWG1Ey8ZMCKp2xtauwbsoY/nAY95WG+So/Sh3A7/4XbIwCqW+7YYUVeYE/oZSZEpJ
         MU2OSC/2XX/YmNn44orUXy1+1+D9NWC+OkKbpajgZig2eLQVubNMtZildAojk/3KygEE
         Yj0ys9rPMWA/hZB/jcThgidVm+mWB6bUjeJ5jm2v1js4VCDYPSOOp5QCFnUd1XtIt9qO
         mtUU1DuOxdYY+gFE9A8l8lUpkSiCle9fB6hZEE7F7R9Qd9gwO81tL+IrXLBKvh6ORN9C
         iyUw==
X-Forwarded-Encrypted: i=1; AL+hErHEQgoDAycFC6xwKYDbU4gHi3dAq5p0RbMcSDXP+gTegjDXs9xdfyOqFJQeXfAzgi6jOsgSkto=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtgKba5CmjX00AU39WsVvQoxlTocJdDSUJzpArbCfBDMfuAIl9
	0Jc5pMD+4AOEpNmKhrPTvYVnDQvHmiMwbdXyP6hYFdBCRry4UVomjQMFPxojsY64hQXd73Ipp2K
	3HoUuzslqNw==
X-Received: from qtqt2.prod.google.com ([2002:ac8:7602:0:b0:54e:b49:7e28])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:ac8:5d0a:0:b0:536:35e1:b5
 with SMTP id d75a77b69052e-560508ed562mr3373511cf.1.1797473777555; Wed, 16
 Dec 2026 18:16:17 -0800 (PST)
Date: Wed, 16 Dec 2026 21:16:16 -0500
In-Reply-To: <autogen-java-8fd83f72-7f69-4fc7-939c-834f4481f127@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <autogen-java-8fd83f72-7f69-4fc7-939c-834f4481f127@google.com>
Message-ID: <willemb.2521fe1592ab1@google.com>
Subject: Re: [PATCH net v6] net/smc: serialize clcsock release against CDC
 receive path
From: Willem de Bruijn <willemb@google.com>
To: Qican Ma <goonsomeway@gmail.com>, sashiko-bot@kernel.org
Cc: alibuda@linux.alibaba.com, dust.li@linux.alibaba.com, 
	sidraya@linux.ibm.com, mjambigi@linux.ibm.com, tonylu@linux.alibaba.com, 
	guwen@linux.alibaba.com, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, willemb@google.com, 
	linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

Qican Ma wrote:
> Hi,
> 
> Thank you for the careful review. The re-queue window you describe is
> real, and the code facts are accurate: smc_cdc_msg_validate() neither
> checks conn->freed nor holds bh_lock_sock(&smc->sk), and
> smc_lgr_unregister_conn() runs after the cancel_work_sync() inside
> smc_conn_free(), so the connection remains discoverable throughout the
> cancel.
> 
> I would argue, however, that this is exactly the pre-existing deadlock
> pattern the commit message already disclaims, rather than a regression
> introduced by this patch:
> 
> " The pre-existing deadlock pattern in the remaining smc_conn_free()
>    callers is unchanged by this patch and deserves its own fix."
> 
> In unpatched mainline, every smc_conn_free() caller (smc_close.c:159,
> smc_close.c:171, smc_close.c:454, af_smc.c:1020) runs cancel_work_sync(
> while holding lock_sock(), and a peer can re-queue abort_work through
> the failover validation path at any time while the connection is still
> registered. The resulting lock_sock()-vs-cancel_work_sync() deadlock
> exists identically with or without this patch; nothing in v5/v6 widens
> that window.
> 
> The scope of the cancel added in __smc_release() is narrower and
> specific: v4 moved smc_conn_free() ahead of the clcsock release, which
> removed the lock-drop window that previously allowed an *already
> queued* abort_work to make progress and complete before the cancel.
> Canceling first with the lock dropped restores that pre-v4 timing for
> work that was queued before release. It does not claim to close the
> re-queue race, which is a separate, older problem.
> 
> It is also worth noting that the suggested partial fixes do not fully
> close the window either: gating smc_cdc_msg_validate() on
> READ_ONCE(conn->freed) still leaves the small race between re-acquiring
> lock_sock() and conn->freed being set at the top of smc_conn_free(),
> during which a re-queued work can start and block on the lock. A
> complete fix requires structural changes - unregistering the connection
> from lgr->conns_all before canceling, and reworking the lookup lifetime
> so that in-flight handlers cannot reference a connection that is being
> torn down. That is precisely the direction of Mahanta Jambigi's
> net-next series ("net/smc: fix clcsock lifetime vs asynchronous
> paths"), and merging a partial version of it into this stable-targeted
> fix would both expand the patch beyond the minimal stable scope and
> collide with that work.
> 
> If there is interest, I am happy to follow up with a separate patch
> for the re-queue/unregister ordering once the dust settles on the
> net-next lifetime rework, since that is where the durable fix belongs.
> 
> Thanks,
> Qican Ma

This response predates the clashiko thread, which has a few unanswered
findings.

https://lore.kernel.org/all/sashiko-outbox-257817@kernel.org/

Also, minor point, but as you can see there the response is not to the
actual review email.

