Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796695303;
	b=J3k5QMizBh99SJzEj2TrpW0KqmAUBNAozSI7yQAOFUuzEfwNvjoPz5xo8TA5eTHUW/pq
	 drFqVoSo62CvVNUhMV88A7L63DVEAxAD+kyqPIDC5Xbcc33mCZiQizo5bSCkZ/nRWjutw
	 MAe+GJuvFgzBte5ucZ/Amw0l/2zSP9hWFEy9ucCTJBd2p+t0UeMiqrGJKxmAjAgU+evl9
	 erib6GYLE1An2SdrNB9WiPr9RuM5Hqu3MS/jOKll97hhVgfq99XgCS++X1CCFfUUJRBso
	 HfjIK8RDp7izp1Bg2pfSPxatiUsTM338sriUTAdjtfL2FksPazx/PjoDvg07qLKvmJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796695303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Pq1usGkdXl5gxjt6gciKKh45D20358kEciT9iN6uXeI=;
	b=BJArziX6pSuyTN+rzQlQ71MiIHOvifojZ7OMKSoINUzcesBzO20IGOjcL+cFIX+je7rd
	 TopgwyWl5Gla94j1tFfOdTibRL56c+tNYyA0neJ7WRZNtIoTE0pcXtZDgR3UDBRcqbyI2
	 zwNkPEvPhdg+oNa0xNXtaaqk4QhR7k59iUWlg6AQp/Mtf4BZP0qmKmmZui1gLq6zIXlE0
	 2UzP6Vh55oQXLy4Bc6oJafnw3T2ciB5enibVY+0ocNE+MyH1gCs931AZD0N45yClKjLRV
	 qcE+sjZxYPbMlYi18qA7rHyMOd53SyiqRbKbvFGUtVPgEms6bBZHzP6IoiuugUWbmVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="SLxJ/Az2";
	arc=none smtp.remote-ip=209.85.222.200
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE73B606A686
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 02:01:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE73B606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SLxJ/Az2
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f32050e72so1146054785a.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 18:01:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796695302; x=1797300102; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pq1usGkdXl5gxjt6gciKKh45D20358kEciT9iN6uXeI=;
        b=SLxJ/Az2pDorLxeW/CYqi5lUouv7q+xMCi0Vd63CILAPCxj/MFtdBnaJ+nZythi2tS
         yhyQukrGgJEc62mThlcGPj5KHBgzc4ygR83eApkFaewxL0caALsrOL8sQ6wC7su4Ku4v
         D07JyEvBoPIft4xHJE8pPMiU93Z6OEFIa8dq3STpa7NSRyHRfvsS4LkyK8/Z6lqMDePj
         C+1eOzjZ8lGb5+9XaylMK5V418RYVv+oSnyWkIWgDtUdzHc9JcMNjRzWrNBSyw2Zi5Jv
         0OCLg4jyK3FB5xNFaq+LKRRwQJEbKyun1pr8R+82SRiz0DlLsJaQeHoPb/NET/DDtoXB
         zuHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796695302; x=1797300102;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pq1usGkdXl5gxjt6gciKKh45D20358kEciT9iN6uXeI=;
        b=fnViVzKc63vP/lLh7J3zWzlDR0435iIFJ8QO5Blx8rf3qJa7iydyVyn0qPrNp0OUlL
         8327wHHm1yHkKQd6ODc/8Wrx69ZsULxo3Ftk+AOQpc2G4cgqvusZ3fW9u35aLWtm1zwf
         d9LoTJhPKh8bUCBQdFhIXh6wtyJgn9dOGyWjWqwWQSwNP6XNfIbMtl/Nv7+dLq6sx76C
         3ioePGZQlFiJH4KeaxV7QsKehIb6hd00a+l64D3LSFuJgg/jCvlVAGE0gMtL5HyCNEMm
         Dri2LpZRkhfTi6seNLO40s6i+w12t099ceJP0wjmKahX6pvIug+Iho/9uwogkj5vvdM4
         Zv2A==
X-Forwarded-Encrypted: i=1; AL+hErH+mt0PZ4RHT4DqWs7k4nzisoWelQrrF0jMZ41gkTBDdU/zTAt/Pmj3977aOrbAEG+otfdxpXg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Ycw/7W4Vr+P8oi9nYCceyf86Y4L/T80gCCSIvrF7t5/y14/te
	PY9uVpIBRT94Ys9BHEAeilpf0a7iBgsiPIutcEHe0Ctu+yz06GhD6PqgFC+ZXrVG+USgnwpI3nj
	oifdLHiR9Fg==
X-Received: from qkau25-n1.prod.google.com ([2002:a05:620a:a1d9:10b0:93f:3244:fe19])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:1725:b0:93e:f931:a886
 with SMTP id af79cd13be357-94a82dfe4a6mr1869963985a.57.1796695301478; Mon, 07
 Dec 2026 18:01:41 -0800 (PST)
Date: Mon, 07 Dec 2026 21:01:40 -0500
In-Reply-To: <b97689c0-d15d-4089-ba64-a7cb5ba3f9f0@tu-dortmund.de>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130094000.2022376-1-hawk@kernel.org> <b97689c0-d15d-4089-ba64-a7cb5ba3f9f0@tu-dortmund.de>
Message-ID: <willemb.2df9ee67dfb4f@google.com>
Subject: Re: [PATCH net 0/3] veth: fix lost NAPI wakeup with threaded NAPI
From: Willem de Bruijn <willemb@google.com>
To: Simon Schippers <simon.schippers@tu-dortmund.de>, hawk@kernel.org, netdev@vger.kernel.org
Cc: bpf@vger.kernel.org, mkroemeke@cloudflare.com, matt@readmodwrite.com, 
	kernel-team@cloudflare.com, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, John Fastabend <john.fastabend@gmail.com>, 
	Stanislav Fomichev <sdf@fomichev.me>, Toshiaki Makita <toshiaki.makita1@gmail.com>
Content-Type: text/plain; charset="utf-8"

Simon Schippers wrote:
> On 11/30/26 10:39, hawk@kernel.org wrote:
> > From: Jesper Dangaard Brouer <hawk@kernel.org>
> > 
> > On ARM64 servers (Ampere Altra Max) with threaded NAPI, veth TX queues
> > can stall permanently. The peer rq has rx_notify_masked set while its
> > NAPI is idle. Producers then skip scheduling NAPI, and nothing drains
> > the ptr_ring. With a qdisc, the TXQ stays stopped, because of commit
> > dc82a33297fc ("veth: apply qdisc backpressure on full ptr_ring to
> > reduce TX drops"). Without a qdisc, veth silently drops all packets for
> > that queue.
> > 
> > The cause is a missing write barrier. __veth_xdp_flush() stores
> > rx_notify_masked = true, then __napi_schedule() sets
> > NAPI_STATE_SCHED_THREADED with a relaxed set_bit(). On ARM64 the second
> > store can become visible first. An awake NAPI kthread on another CPU
> > then runs a full poll and stores rx_notify_masked = false, and the late
> > true store lands after it. Commit 68468d8c4cd4 ("veth: fix races around
> > rq->rx_notify_masked") opened this window, when it moved
> > napi_schedule_prep() before the store.
> > 
> 
> Nit: Please state in the comments what exactly the smp_wmb() pairs with
> in napi_complete_done().
> 
> FYI: netdev/contest couldn't apply the series, see patchwork.

+1 for both.

Please also defer patch 1 to net-next as it is not a fix.

> For the series:
> 
> Reviewed-by: Simon Schippers <simon.schippers@tu-dortmund.de>

