Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796846294;
	b=GgQiYxcciru+6NlLruqasr2lAzMogqBM3+nIbbSbFDxqHlQtNccOdhWKS7waEanwJ0mA
	 Gsxg7wUpBDQWhwR4j7sGqtKO6h0fOOMSZMNa3BCErAAnaHSSLLrgBHSxhD2iAwccZg1Au
	 3+K9fkRBLNoAIY5T8wcyI6pZ/U13Kc/HVvpZ4OAZwHY1D4rigwlutYLZBLxNXpLE41Edz
	 mTYoZJhWBLGdGovfTFwZsCvPVB41Zg8Je/+JYrZNjmGBPCB5R88l5dvqTDGpmUaw+oSge
	 r6yjhv5dYqcBatiD1xZgtPnR61AzLzHXnvzeHjOI8TIKEdtzgD6aXo5RybM3wyamleA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846294;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=7iFASKAKP+MKCtKCSS+ssT5qd6xAFZkBIjaeG3K3L7I=;
	b=C76kmys1jrERYOb9O0+e4PXgPOkJMGxxyITvzmWPVWj2Ih0zeu7YPOdDmXyGJ1gCYa/T
	 U6uI3qD9oc5Tb1gICvPkisl7sDZHuYRPJjmyurTMJY0UF8RQA39Npi4nZbK5Aq++cfiGI
	 rOMz8sA3QOMirZofNhQBpi2OmgEYUgBItzLn2EgR+oWHymkpCcrZpq9udYQlCbOl9vtor
	 FFYLZicEWXE3lQMpZf/XgjCWhiC92H08LOxojKSpySn8vLjLXadakBRgFUt6stvFpqPJE
	 TdGkOMaVTH5TI50U7g5NEErzSGSc1dtSxvXQQsccIHgawTKuoYAXrackhu/y1GYkJjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XzwuijQx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7B73606A32E
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 19:58:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XzwuijQx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5BE61F00A07;
	Wed,  9 Dec 2026 19:58:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796846294;
	bh=7iFASKAKP+MKCtKCSS+ssT5qd6xAFZkBIjaeG3K3L7I=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=XzwuijQxqzuZJl9RKA16aHIg+sT7gdnu/6c9boY9dBhAS31UIKYWjQFGIv1s8gKN3
	 u9+xcIeejEt7wBpIzC7nT1pR2fM15g2g10P0XMVnV7ukQSoxL7r2Wh4N/XaV4n8n0J
	 +87mpm2bSUPaNTPMISjaI5+iwQui7w/rJXkLjpx7JM9PvaxL+Vde3Oa8AY0JbyYox7
	 7GDoFU49rDNe6TVmVP31ynbJKB+/20OE8IJ0FnI0yipLWcr94wRUGmsjIvE/EAqWre
	 vjIUWHcZB7KYfpLSKX9FRpX60MqfFKaPq/zdzMyYUpycWrH5KR8z1pTv5RhkzM6g0h
	 r+UGZixdhUVuQ==
Subject: Re: [PATCH net v3] tls: avoid blocking sends from workqueue context
From: netdev-bot+sashiko@kernel.org
To: dickson.wu@certik.com
Cc: netdev@vger.kernel.org, john.fastabend@gmail.com, kuba@kernel.org,
 sd@queasysnail.net, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, vakul.garg@nxp.com,
 jiayuan.chen@linux.dev, syzbot+ca1345cca66556f3d79b@syzkaller.appspotmail.com,
 security@kernel.org
Date: Wed, 09 Dec 2026 19:58:13 +0000
Message-ID: <179684629318.3148.12352657718231382027@kernel.org>
In-Reply-To: <20261207-ktls-close-v3-v3-1-45861e42ea9f@certik.com>
References: <20261207-ktls-close-v3-v3-1-45861e42ea9f@certik.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] This patch makes the exit and kthread close flush in
  tls_sw_release_resources_tx() (net/tls/tls_sw.c:2341-2342) discard TLS…
- [Medium] tls: PF_EXITING check in tls_sw_release_resources_tx() misses
  io_uring exit

--

tls: avoid blocking sends from workqueue context

The patch makes tx_work_handler() push pending TLS records with
MSG_DONTWAIT. If it gets -EAGAIN while the TCP queues are empty, the
handler requeues itself one tick later. The patch also makes the close
flush in tls_sw_release_resources_tx() use MSG_DONTWAIT when the closing
task is a kthread or has PF_EXITING set.

Link: https://lore.kernel.org/netdev/20260227063231.168520-1-jiayuan.chen@linux.dev/

> diff --git a/net/tls/tls_sw.c b/net/tls/tls_sw.c
> index efff7a02aef2f..93e317eb743c5 100644
> --- a/net/tls/tls_sw.c
> +++ b/net/tls/tls_sw.c
> @@ -2338,7 +2338,8 @@ void tls_sw_release_resources_tx(struct sock *sk)
>  	/* Wait for any pending async encryptions to complete */
>  	tls_encrypt_async_wait(ctx);
>  
> -	tls_tx_records(sk, -1);
> +	tls_tx_records(sk, current->flags & (PF_KTHREAD | PF_EXITING) ?
> +		       MSG_DONTWAIT : -1);

[Severity: Medium]
Does the PF_EXITING test cover every close that happens during exit?

In do_exit(), io_uring_files_cancel() runs before exit_signals() sets
PF_EXITING:

kernel/exit.c:do_exit() {
    ...
	io_uring_files_cancel();
	sched_mm_cid_exit(tsk);
	exit_signals(tsk);  /* sets PF_EXITING */
    ...
}

Suppose an io_uring request, such as a POLL_ADD on the socket fd, holds
the last reference to a kTLS socket file after the task has closed its
fd. The cancel path can then drop that reference synchronously.
Cancelling the request runs task work, and
__io_submit_flush_completions() calls io_req_put_file(req, true). That
goes through __fput_sync(), sock_close() and inet_release() to
tls_sk_proto_close() and tls_sw_release_resources_tx(), with
ctx->uring_lock held. Dropping a registered ring fd and releasing its
fixed files looks like it can reach the same place.

At that point neither PF_KTHREAD nor PF_EXITING is set, so the flush
still uses rec->tx_flags. Take a partially sent record, the default
infinite sk_sndtimeo and a peer that keeps its window closed. The task
then sleeps in sk_stream_wait_memory().

Nothing wakes it there. After exit_group(), or after a thread-directed
SIGKILL that get_signal() has already dequeued, TIF_SIGPENDING is clear.
io_run_task_work() has also cleared TIF_NOTIFY_SIGNAL, so
signal_pending() is false. A later SIGKILL does not help either.
SIGNAL_GROUP_EXIT is already set and there is no core_state, so
prepare_signal() drops the signal.

The task stays in do_exit() until the peer opens its window or resets.
That is the hang v3 was meant to fix. Any other task using the same
ring is also stuck behind ctx->uring_lock.

The commit message says an exiting task closes its files in
exit_files() after exit_signals() has set PF_EXITING. That does not
hold for files whose last reference belongs to io_uring.

Would it be better to choose the non-blocking flush from the group exit
state? synchronize_group_exit() sets SIGNAL_GROUP_EXIT and
PF_POSTCOREDUMP before io_uring_files_cancel() runs, so either could be
used. Or is there a way to avoid relying on task flags here at all?

[Severity: Medium]
Can this drop data that sendmsg() already reported as written?

The return value of tls_tx_records() is ignored here. Any record TCP
cannot take right away falls through to tls_free_partial_record() and
the tx_list free loop below. That includes the unsent tail of a
partially sent record.

Records can be left on tx_list after a send that reported success. In
tls_sw_sendmsg_locked(), -EAGAIN from bpf_exec_tx_verdict() is ignored,
and -EINTR/-ERESTARTSYS go to send_end. In both cases the function ends
with:

net/tls/tls_sw.c:tls_sw_sendmsg_locked() {
    ...
end:
	ret = sk_stream_error(sk, msg->msg_flags, ret);
	return copied > 0 ? copied : ret;
}

At that point copied already includes the record's bytes. So a blocking
send whose last push is cut short by a non-fatal signal or by
SO_SNDTIMEO returns the full count, and the record stays on tx_list
with partially_sent_record set.

There are two ways the close can then take the MSG_DONTWAIT path. The
process can exit without calling close(), so the release runs from
exit_task_work() with PF_EXITING set. Or the last fput can happen in a
kworker, for example delayed_fput, AF_UNIX GC of an SCM_RIGHTS cycle,
or io_uring ring exit.

In either case, sk_stream_wait_memory() returns -EAGAIN at once whenever
the send buffer is full, and a slow reader is enough for that. The
records are freed, tcp_close() sends FIN after a cut-off TLS record, and
the peer sees a decrypt error or missing data.

Before this patch the flush used rec->tx_flags. With a finite
SO_SNDTIMEO that was a bounded wait that usually delivered the data, so
that case changes too, from delivering the data to dropping it at once.

The change to tx_work_handler() also matters here. The worker now gives
up with -EAGAIN instead of blocking, so leftover records are more likely
to still be on tx_list when this flush runs.

The commit message says:

    Use MSG_DONTWAIT for the close flush when the task is a kthread or
    is exiting, as inet_release() does for SO_LINGER.

Does that comparison hold? inet_release() only skips the linger wait
for PF_EXITING:

net/ipv4/af_inet.c:inet_release() {
    ...
	timeout = 0;
	if (sock_flag(sk, SOCK_LINGER) &&
	    !(current->flags & PF_EXITING))
		timeout = sk->sk_lingertime;
	sk->sk_prot->close(sk, timeout);
    ...
}

With timeout 0, tcp_close() still sends the data already queued on the
orphaned socket, so TCP does not drop accepted data because the task is
exiting.

The commit message says records that cannot be pushed are freed. It
does not say that this loses data from successful writes on a normal
process exit, or that the finite SO_SNDTIMEO case changes too. Should
that be stated, or could these records be handed to TCP some other way
rather than freed?

>  
>  	/* Free up un-sent records in tx_list. First, free
>  	 * the partially sent record if any at head of tx_list.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207-ktls-close-v3-v3-1-45861e42ea9f%40certik.com
