Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798508341;
	b=QmNZH5RrnLZEICLkr/kaPKsNumqUNdRPLvqZAN1/CvIDxppuaN64biWCn5rsPNaIHcuU
	 TtZ0d6zEukI9zDUUeJQfqLhbIPstWEuusDBYQSIGMKbq6PRQGQ5kpomTwpqMfKUtAebiI
	 Sk0U5a7BObN6DEs6YjtV+vaI/qZtXYq5ptj3QMu5UPZJ7vNOI0yuZ4B8Cken5yX6kVz7i
	 LmWaw7ZKwVPYWEx0nQTuWQlnw3BGQeNXMj5rLG3myCy5QpbigZlDNdbeZ1cbOvPA8ut1/
	 ptFxUMK2/405fl57F3SRJqeJaVRWrv4Mx+S2KCv+oWNrOmaZwcEZNEVXJX7fP/TnCrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798508341;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=tkl8RtOsdgCjUuTVDhS0lKiqTOjoHrPxDS1dMKdlqcQ=;
	b=Ty7zFVfH+F2ejN403AOOh1yYFEoeSoPGlNst+EKyrNKeJY2p73QVtJSU0jHERCn9GDtQ
	 VsN/5apwOfPFFJbqM6XP3MD4n3DhDiewq9sdYRZkByzzp4C+e80V2fiDp53kRjsODv7OJ
	 p+SyKa0JTY62G0OymDSmyQ2Wt5ULtWt2KC0jFF5wzEyAcvL06POdDNLMpKOow3cCM1+hO
	 ZdfiETGP/M/cUTmRAPNwplufUhh8qqB7LJu850eQnAzfXqHMDM/mIOaQNF7KdbkzLUr5x
	 YZJaQ0oclEDoVNM8cIqfFo9ZWkEittYv2ILim95H6ik1jogoxGp/PWNRj7vqMcxLsjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WX3DmM5b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDAE7606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 01:39:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WX3DmM5b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D143F1F000DB;
	Tue, 29 Dec 2026 01:39:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798508341;
	bh=tkl8RtOsdgCjUuTVDhS0lKiqTOjoHrPxDS1dMKdlqcQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=WX3DmM5b6IGaSAT8TgzTzFpdWR/6KMYfP1J2X0zaj6+gI/CWV1y7sBGBD3zruNgdE
	 ForkYSch4gtNdksFIdv0jjcN6MAHlfJHXXER1lgo8Go9TEfKubLuNzsWRorGQFLBaN
	 K4aETythbLVTWA+IrIM4E0xJet+rfy29c0hTkgm2V9OosDGTwPrHAv+qpEGLpeowFC
	 vS4x7KCVKIwANiMs3Wmb701P9HnEz2ddZsNNVUf5epteBL5NRyuU3YoM6lYiapr1MZ
	 svxxUntnjjNot8kFn7maQ2TOROKiZkE1aiZyJGIJanQIdRB9zUBAr6PFbR7KNUFwKQ
	 okDp3YhnT1gow==
Date: Mon, 28 Dec 2026 17:39:00 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Cc: dickson.wu@certik.com, netdev@vger.kernel.org, John Fastabend
 <john.fastabend@gmail.com>, Sabrina Dubroca <sd@queasysnail.net>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon
 Horman <horms@kernel.org>, Vakul Garg <vakul.garg@nxp.com>, Jiayuan Chen
 <jiayuan.chen@linux.dev>,
 syzbot+ca1345cca66556f3d79b@syzkaller.appspotmail.com, Neal Cardwell
 <ncardwell@google.com>, Kuniyuki Iwashima <kuniyu@google.com>
Subject: Re: [PATCH net v6] tls: avoid blocking sends from workqueue context
Message-ID: <20261228173900.234401cc@kernel.org>
In-Reply-To: <20261217-tls-close-nowait-v6-1-d07151fc657c@certik.com>
References: <20261217-tls-close-nowait-v6-1-d07151fc657c@certik.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 17 Dec 2026 11:54:05 +0000 Dickson Wu via B4 Relay wrote:
> tx_work_handler() can inherit flags from a blocking send. With a peer
> holding its window closed, it can sleep in sk_stream_wait_memory() while
> holding the TLS TX lock. A huge finite SO_SNDTIMEO still permits that
> wait. A timeout precheck could race with a later TCP read: each
> tcp_sendmsg_locked() call samples the timeout again. Add MSG_DONTWAIT
> whenever the worker pushes records, preserving saved MSG_EOR, MSG_MORE
> and MSG_NOSIGNAL flags. If a nonblocking push gets -EAGAIN with empty
> TCP queues, retry one tick later because TCP's synchronous write-space
> callback runs while TLS is splicing pages. Foreground send and splice
> flushes rearm the retry if they consume it and also get -EAGAIN. All TX
> work queuers use system_percpu_wq, so close waits for the worker.
> 
> The last file reference can be dropped in delayed_fput or during task
> exit. io_uring cancellation can drop it before PF_EXITING is set;
> PF_POSTCOREDUMP already marks that early exit path, even without a core
> dump. SQPOLL and io-wq threads have PF_IO_WORKER rather than PF_KTHREAD.
> On every close with software TLS TX from a kthread, io_uring worker or
> exiting task, use zero for the pending-writer wait. After pending
> asynchronous encryption finishes, make one ordinary MSG_DONTWAIT attempt
> to hand ready TLS records to TCP. Request abortive TCP close only if a
> partial or queued encrypted TLS record must then be discarded. An
> unfinalized MSG_MORE open record alone is freed as on base, and TCP can
> send FIN after dropping that tail. A skipped pending writer alone does
> not request a reset. Pass zero to lower TCP close in these contexts, so
> positive SO_LINGER does not wait for the peer. Zero linger is also
> requested when encrypted TLS data remains; TCP's close rules still
> decide whether a reset is sent. Ordinary task close, hardware TLS TX and
> receive-only close retain their existing behavior and timeout.
> 
> The ordinary nonblocking TLS drain can allocate TCP send memory and
> enter reclaim, but does not wait for peer window or socket send memory.
> It uses TCP's existing send-memory checks and adds no forced allocation
> or separate reserve. TCP can still allocate a FIN or RST during its own
> teardown. An abort can also discard data already queued in TCP. Ordinary
> close may still discard records, including on crypto error, and then
> send FIN. An io_uring synchronous completion fput in an ordinary task
> can still wait in the TLS close flush while holding uring_lock and delay
> the CQE. This patch does not change that path.

This commit message is complete slop. I read Jiayuan Chen's patch you
linked to and it's immediately obvious what the problem is. Please try
harder to make commit messages readable or don't submit code to Linux
kernel.

Regarding the change itself is seems like a lot of complexity to address
a harmless syzbot hung task report. I don't think it's worth it.

For commit message at the very laest:
-- 
pw-bot: cr
